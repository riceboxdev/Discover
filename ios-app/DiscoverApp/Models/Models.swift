// User.swift
// User model

import Foundation

struct User: Codable, Identifiable {
    let id: String
    let email: String
    let displayName: String?
    let profileImageUrl: String?
    let createdAt: Date?
    let interestProfile: [String: Double]?
    
    enum CodingKeys: String, CodingKey {
        case id = "uid"
        case email
        case displayName
        case profileImageUrl
        case createdAt
        case interestProfile
    }
    
    init(uid: String, email: String) {
        self.id = uid
        self.email = email
        self.displayName = nil
        self.profileImageUrl = nil
        self.createdAt = Date()
        self.interestProfile = nil
    }
}

// Pin model
struct Pin: Codable, Identifiable {
    let id: String
    let title: String
    let description: String
    let userId: String
    let storageUrl: String
    let tags: [String]
    let embedding: [Float]?
    let createdAt: Date
    
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title
        case description
        case userId
        case storageUrl
        case tags
        case embedding
        case createdAt
    }
}

// Board model
struct Board: Codable, Identifiable {
    let id: String
    let name: String
    let description: String?
    let userId: String
    let pins: [String]
    let coverImageUrl: String?
    let isPublic: Bool
    let createdAt: Date
    
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
        case description
        case userId
        case pins
        case coverImageUrl
        case isPublic = "public"
        case createdAt
    }
}
