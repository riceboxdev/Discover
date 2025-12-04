#!/usr/bin/env python3
"""
Seed script for populating MongoDB with sample pins and boards.
Run from functions/ directory: python seed.py
"""

import os
import json
from datetime import datetime
from pymongo import MongoClient
from dotenv import load_dotenv

load_dotenv('.env.local')

MONGODB_URI = os.getenv('MONGODB_URI')
DB_NAME = os.getenv('MONGODB_DB_NAME', 'discover')

if not MONGODB_URI:
    print("Error: MONGODB_URI not found in .env.local")
    exit(1)

# Sample data
SAMPLE_PINS = [
    {
        'title': 'Modern Kitchen Design',
        'description': 'Sleek minimalist kitchen with island',
        'userId': 'demo-user-1',
        'storageUrl': 'gs://bucket/pins/kitchen1.jpg',
        'embedding': [0.1] * 1536,  # Placeholder
        'tags': ['kitchen', 'modern', 'design', 'minimalist'],
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
    {
        'title': 'Cozy Living Room',
        'description': 'Warm and inviting living room space',
        'userId': 'demo-user-2',
        'storageUrl': 'gs://bucket/pins/living-room1.jpg',
        'embedding': [0.15] * 1536,
        'tags': ['living-room', 'cozy', 'interior-design', 'furniture'],
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
    {
        'title': 'Apartment Decor Ideas',
        'description': 'Small space decorating tips and tricks',
        'userId': 'demo-user-1',
        'storageUrl': 'gs://bucket/pins/apartment-decor.jpg',
        'embedding': [0.12] * 1536,
        'tags': ['apartment', 'decor', 'small-space', 'tips'],
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
    {
        'title': 'Modern Bedroom Setup',
        'description': 'Contemporary bedroom with elegant furnishings',
        'userId': 'demo-user-3',
        'storageUrl': 'gs://bucket/pins/bedroom-modern.jpg',
        'embedding': [0.11] * 1536,
        'tags': ['bedroom', 'modern', 'interior-design', 'furniture'],
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
    {
        'title': 'Boho Apartment Aesthetic',
        'description': 'Bohemian style apartment with plants and art',
        'userId': 'demo-user-2',
        'storageUrl': 'gs://bucket/pins/boho-apartment.jpg',
        'embedding': [0.09] * 1536,
        'tags': ['boho', 'apartment', 'plants', 'aesthetic'],
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
]

SAMPLE_BOARDS = [
    {
        'name': 'My Dream Home',
        'description': 'Inspiration for future home design',
        'userId': 'demo-user-1',
        'pins': [],  # Will be filled with pin IDs
        'public': False,
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
    {
        'name': 'Apartment Decor',
        'description': 'Ideas for decorating my apartment',
        'userId': 'demo-user-2',
        'pins': [],
        'public': True,
        'createdAt': datetime.utcnow(),
        'updatedAt': datetime.utcnow(),
    },
]

SAMPLE_USERS = [
    {
        'uid': 'demo-user-1',
        'email': 'user1@example.com',
        'displayName': 'Design Lover',
        'pinCount': 3,
        'createdAt': datetime.utcnow(),
        'lastActivityAt': datetime.utcnow(),
    },
    {
        'uid': 'demo-user-2',
        'email': 'user2@example.com',
        'displayName': 'Interior Enthusiast',
        'pinCount': 2,
        'createdAt': datetime.utcnow(),
        'lastActivityAt': datetime.utcnow(),
    },
    {
        'uid': 'demo-user-3',
        'email': 'user3@example.com',
        'displayName': 'Home Decor',
        'pinCount': 1,
        'createdAt': datetime.utcnow(),
        'lastActivityAt': datetime.utcnow(),
    },
]

def seed_database():
    """Populate MongoDB with sample data"""
    try:
        client = MongoClient(MONGODB_URI)
        db = client[DB_NAME]
        
        print(f"Connected to MongoDB: {DB_NAME}")
        
        # Clear existing data
        print("\nClearing existing collections...")
        for collection_name in ['pins', 'boards', 'users', 'engagements']:
            db[collection_name].delete_many({})
            print(f"  ✓ Cleared {collection_name}")
        
        # Insert users
        print("\nInserting sample users...")
        user_result = db['users'].insert_many(SAMPLE_USERS)
        print(f"  ✓ Inserted {len(user_result.inserted_ids)} users")
        
        # Insert pins
        print("\nInserting sample pins...")
        pin_result = db['pins'].insert_many(SAMPLE_PINS)
        pin_ids = pin_result.inserted_ids
        print(f"  ✓ Inserted {len(pin_ids)} pins")
        
        # Create text index on pins
        print("\nCreating text index on pins...")
        db['pins'].create_index([
            ('title', 'text'),
            ('description', 'text'),
            ('tags', 'text')
        ])
        print("  ✓ Text index created")
        
        # Insert boards and associate pins
        print("\nInserting sample boards...")
        SAMPLE_BOARDS[0]['pins'] = [str(pin_ids[0]), str(pin_ids[2])]
        SAMPLE_BOARDS[1]['pins'] = [str(pin_ids[1]), str(pin_ids[4])]
        
        board_result = db['boards'].insert_many(SAMPLE_BOARDS)
        print(f"  ✓ Inserted {len(board_result.inserted_ids)} boards")
        
        # Print summary
        print("\n" + "="*50)
        print("SEED COMPLETE")
        print("="*50)
        print(f"Users: {db['users'].count_documents({})}")
        print(f"Pins: {db['pins'].count_documents({})}")
        print(f"Boards: {db['boards'].count_documents({})}")
        print("\nSample user credentials (for testing):")
        for user in SAMPLE_USERS:
            print(f"  - {user['email']} (UID: {user['uid']})")
        
        client.close()
        print("\n✓ Database seeding complete!")
        
    except Exception as e:
        print(f"✗ Error seeding database: {e}")
        exit(1)

if __name__ == '__main__':
    seed_database()
