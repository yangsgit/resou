import Foundation
import UIKit
import Alamofire

let domain: String = "http://yang.local:3000"

enum WebPath {
    case verifyEmail(email: String)
    case register(code: Int)
    case login
    case updatePortrait(portraitID: String)
    
    // User
    case getUser(id: Int)
    case getUsers
    
    // Image
    case uploadImage
    case downloadImage(imageID: String)
    
    // Topic
    case createTopic
    case hotTopic
    case topicsOfUser(userID: Int)

    case blogs(topicID: Int)
    case blogsOfUser(userID: Int)
    case comments(blogID: String)
    case createBlog(userID: Int)
    
    var httpMethod: HTTPMethod {
        switch self {
        case .verifyEmail,
            .hotTopic,
            .blogs,
            .blogsOfUser,
            .comments,
            .downloadImage,
            .getUser,
            .updatePortrait,
            .topicsOfUser
            :
            return .get
        case .login,
            .register,
            .uploadImage,
            .createTopic,
            .createBlog,
            .getUsers
            :
            return .post
        }
    }
    
    var path: String {
        let path:String
        switch self {
        case .login:
            path = "/signin"
        case .verifyEmail(let email):
            path = "/sendEmailCode?email=\(email)"
        case .register(let code):
            path = "/users/register/\(code)/"
        case .uploadImage:
            path = "/images"
        case .createTopic:
            path = "/create-topic"
        case .hotTopic:
            path = "/hot-topics"
        case .blogs(let topicID):
            path = "/blog-of-topic/\(topicID)"
        case .comments(let blogID):
            path = "/comment-of-blog/\(blogID)"
        case .createBlog(let userID):
            path = "/create-blog/\(userID)"
        case .updatePortrait(let portraitID):
            path = "/update-portrait/\(portraitID)"
        case .downloadImage(let imageID):
            path = "/images/\(imageID)"
        case .getUser(id: let id):
            path = "/get-user/\(id)"
        case .getUsers:
            path = "/get-users"
        case .topicsOfUser(let userID):
            path = "/topics-of-user/\(userID)"
        case .blogsOfUser(userID: let userID):
            path = "/blogs-of-user/\(userID)"
        }
        return domain + path
    }
}

enum WebParameters {
    case verifyEmail
    case register(name: String, email: String)
    case login(email: String, code: Int)
    case uploadImage(imageID: String)
    case createTopic(userID: Int, images: String, Topic: String, Content: String)
    case createBlog(userID: Int, content: String, topicID: Int, title: String?, images: String?)
    case getUsers(usersID: [Int])
    
    var parameters: [String: Any] {
        switch self {
        case .register( let name, let email):
            return ["Name": name, "Email": email]
        case .login(let username, let code):
            return ["Email": username, "Code": code]
        case .uploadImage(let imageID):
            return ["imageID": imageID]
        case .createTopic(let userID, let images, let topic, let content):
            return ["UserID": userID, "Title": topic, "Content": content, "Images": images]
        case .createBlog(let userID, let content, let topicID, let title, let images):
            var dic: [String: Any] = ["UserID": userID, "Content": content, "TopicID": topicID]
            if let t = title {dic["Title"] = t}
            if let i = images {dic["Images"] = i}
            return dic
        case .getUsers(let usersID):
            return ["UsersID": usersID]
        default:
            return [:]
        }
    }
}



