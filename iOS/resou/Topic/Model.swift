import Foundation

struct Topic: Codable {
    let ID: Int
    let UserID: Int
    let Title: String
    let Content: String
    let Images: String?
}

struct Blog: Codable, Hashable {
    let ID: Int
    let UserID: Int
    let Title: String?
    let Content: String
    let TopicID: Int
    let Images: String?
}


struct User: Codable {
    let ID: Int
    let Name: String
    let Email: String
    let Portrait: String?
}

struct FollowedTopic: Codable {
    let UserID: Int
    let TopicID: Int
}

struct ThumbUp: Codable {
    let UserID: Int
    let BlogID: Int
}
