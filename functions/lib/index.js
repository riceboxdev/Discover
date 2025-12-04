"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.search = exports.getRecommendations = exports.processContent = void 0;
const functions = __importStar(require("firebase-functions"));
const admin = __importStar(require("firebase-admin"));
const mongodb_1 = require("mongodb");
const openai_1 = __importDefault(require("openai"));
const cors_1 = __importDefault(require("cors"));
const express_1 = __importDefault(require("express"));
const dotenv = __importStar(require("dotenv"));
dotenv.config({ path: '.env.local' });
// Initialize Firebase
admin.initializeApp();
// MongoDB connection
const mongoUri = process.env.MONGODB_URI || '';
const mongoDbName = process.env.MONGODB_DB_NAME || 'discover';
let mongoClient;
// OpenAI client
const openai = new openai_1.default({
    apiKey: process.env.OPENAI_API_KEY,
});
/**
 * Initialize MongoDB connection
 */
async function getMongoDb() {
    if (!mongoClient) {
        mongoClient = new mongodb_1.MongoClient(mongoUri);
        await mongoClient.connect();
    }
    return mongoClient.db(mongoDbName);
}
/**
 * HTTP Function: Process uploaded image
 * Extracts metadata, generates embedding, saves to MongoDB
 */
exports.processContent = functions
    .runWith({ timeoutSeconds: 300, memory: '512MB' })
    .storage.object()
    .onFinalize(async (object) => {
    const filePath = object.name;
    const bucket = admin.storage().bucket();
    if (!filePath || !filePath.startsWith('users/')) {
        console.log('Skipping non-user file:', filePath);
        return;
    }
    try {
        const file = bucket.file(filePath);
        const [buffer] = await file.download();
        const metadata = object.metadata || {};
        // Extract title and description from file metadata
        const title = metadata.title || filePath.split('/').pop() || 'Untitled';
        const description = metadata.description || '';
        const userId = metadata.userId || 'unknown';
        console.log(`Processing image: ${title} for user ${userId}`);
        // Generate embedding using OpenAI
        let embedding = [];
        try {
            const response = await openai.embeddings.create({
                model: 'text-embedding-3-small',
                input: `${title} ${description}`,
            });
            embedding = response.data[0].embedding;
        }
        catch (error) {
            console.error('Failed to generate embedding:', error);
            embedding = new Array(1536).fill(0); // Placeholder
        }
        // Save to MongoDB
        const db = await getMongoDb();
        const pinsCollection = db.collection('pins');
        const pinDoc = {
            title,
            description,
            userId,
            storageUrl: `gs://${object.bucket}/${filePath}`,
            embedding,
            tags: [],
            createdAt: new Date(),
            updatedAt: new Date(),
        };
        const result = await pinsCollection.insertOne(pinDoc);
        console.log(`Pin created with ID: ${result.insertedId}`);
        // Update user profile
        const usersCollection = db.collection('users');
        await usersCollection.updateOne({ uid: userId }, {
            $inc: { pinCount: 1 },
            $set: { lastActivityAt: new Date() },
        }, { upsert: true });
    }
    catch (error) {
        console.error('Error processing content:', error);
        throw error;
    }
});
/**
 * HTTP Function: Get recommendations for a user
 * POST /getRecommendations
 * Body: { userId: string, limit?: number }
 */
const recommendationApp = (0, express_1.default)();
recommendationApp.use((0, cors_1.default)({ origin: true }));
recommendationApp.post('/', async (req, res) => {
    const { userId, limit = 20 } = req.body;
    if (!userId) {
        res.status(400).json({ error: 'userId is required' });
        return;
    }
    try {
        const db = await getMongoDb();
        // Get user's interest profile
        const user = await db.collection('users').findOne({ uid: userId });
        if (!user || !user.interestProfile) {
            // Return popular pins for new users
            const pins = await db
                .collection('pins')
                .aggregate([
                { $sample: { size: limit } },
                {
                    $project: {
                        title: 1,
                        description: 1,
                        userId: 1,
                        storageUrl: 1,
                        tags: 1,
                        createdAt: 1,
                    },
                },
            ])
                .toArray();
            res.json({ recommendations: pins });
            return;
        }
        // Vector search: find pins similar to user's interests
        const userEmbedding = user.interestProfile.embedding || [];
        // MongoDB Atlas Vector Search query
        const pipeline = [
            {
                $search: {
                    cosmosSearch: true,
                    vector: userEmbedding,
                    k: limit,
                },
                returnStoredSource: true,
            },
            {
                $project: {
                    title: 1,
                    description: 1,
                    userId: 1,
                    storageUrl: 1,
                    tags: 1,
                    createdAt: 1,
                    similarityScore: { $meta: 'searchScore' },
                },
            },
        ];
        const recommendations = await db
            .collection('pins')
            .aggregate(pipeline)
            .toArray();
        res.json({ recommendations });
    }
    catch (error) {
        console.error('Error getting recommendations:', error);
        res.status(500).json({ error: 'Failed to get recommendations' });
    }
});
exports.getRecommendations = functions.https.onRequest(recommendationApp);
/**
 * HTTP Function: Search with guided suggestions
 * POST /search
 * Body: { query: string, userId?: string }
 */
const searchApp = (0, express_1.default)();
searchApp.use((0, cors_1.default)({ origin: true }));
searchApp.post('/', async (req, res) => {
    const { query, userId } = req.body;
    if (!query) {
        res.status(400).json({ error: 'query is required' });
        return;
    }
    try {
        const db = await getMongoDb();
        // Simple text search in pins
        const results = await db
            .collection('pins')
            .find({ $text: { $search: query } })
            .project({ score: { $meta: 'textScore' } })
            .sort({ score: { $meta: 'textScore' } })
            .limit(50)
            .toArray();
        // Extract top tags from results for guided suggestions
        const tagCounts = {};
        results.forEach((pin) => {
            (pin.tags || []).forEach((tag) => {
                tagCounts[tag] = (tagCounts[tag] || 0) + 1;
            });
        });
        const guides = Object.entries(tagCounts)
            .sort(([, a], [, b]) => b - a)
            .slice(0, 5)
            .map(([tag]) => tag);
        res.json({
            results: results.map((pin) => ({
                id: pin._id,
                title: pin.title,
                description: pin.description,
                storageUrl: pin.storageUrl,
            })),
            guides,
        });
    }
    catch (error) {
        console.error('Error searching:', error);
        res.status(500).json({ error: 'Search failed' });
    }
});
exports.search = functions.https.onRequest(searchApp);
