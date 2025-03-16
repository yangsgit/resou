import Foundation
import UIKit
import Alamofire

let domain: String = "http://127.0.0.1:3000"

enum WebPath {
    case verifyEmail(email: String)
    case register(code: Int)
    case login
    case uploadImage(userID: String)
    case createTopic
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
    
    var jwtHeader: HTTPHeader? {
        guard let jwt = ConfigurationManager.shared.getValue(key: .jwt) as? String else {
            return nil
        }
        return HTTPHeader(name: "Authorization", value: "Bearer \(jwt)")
    }
}

enum WebParameters {
    case verifyEmail
    case register(name: String, email: String)
    case login(email: String, code: Int)
    case uploadImage(imageID: String)
    case createTopic(userID: Int, images: String, Topic: String, Content: String)
    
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
        default:
            return [:]
        }
    }
}



