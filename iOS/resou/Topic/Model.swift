import Foundation

struct Topic: Codable {
    let ID: Int
    let UserID: Int
    let Title: String
    let Content: String
    let Images: String?
}

struct Blog: Codable {
    let UserID: Int
    let Title: String?
    let Content: String
    let TopicID: Int
    let Images: String?
}
