import Foundation
import UIKit
import Alamofire

let domain: String = "http://127.0.0.1:3000"

enum WebPath {
    case verifyEmail(email: String)
    case register(code: Int)
    case login
    case uploadImage(userID: String)
    case createTopic(userID: String, images: String, Topic: String, Content: String)
    case hotTopic
    case blogs(topicID: Int)
    case comments(blogID: String)
    
    var httpMethod: HTTPMethod {
        switch self {
        case .verifyEmail,
            .hotTopic,
            .blogs,
            .comments:
            return .get
        case .login,
            .register,
            .uploadImage,
            .createTopic:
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
        case .uploadImage(let userID):
            path = "/images/\(userID)"
        case .createTopic:
            path = "/create-topic"
        case .hotTopic:
            path = "/hot-topics"
        case .blogs(let topicID):
            path = "/blog-of-topic/\(topicID)"
        case .comments(let blogID):
            path = "/comment-of-blog/\(blogID)"
        }
        return domain + path
    }
}

enum WebParameters {
    case verifyEmail
    case register(name: String, email: String)
    case login(email: String, code: Int)
    case uploadImage(imageID: String)
    
    var parameters: [String: Any] {
        switch self {
        case .register( let name, let email):
            return ["Name": name, "Email": email]
        case .login(let username, let code):
            return ["Email": username, "Code": code]
        case .uploadImage(let imageID):
            return ["imageID": imageID]
        default:
            return [:]
        }
    }
}



