//
//  EndPoint.swift
//  chastar
//
//  Created by Yang Li on 8/23/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit
import Alamofire

let domain: String = "http://127.0.0.1:3000"

enum WebPath {
    case verifyEmail(email: String)
    case register(code: Int)
    case login
    case uploadImage(userID: String)
    case createTopic(userID: String, images: [String], Topic: String, Content: String)
    
    var httpMethod: HTTPMethod {
        switch self {
        case .verifyEmail:
            return .get
        case .login,
            .register,
            .uploadImage,
            .createTopic:
            return .post
        }
    }
    
    var path: String {
        let restPath:String
        switch self {
        case .login:
            restPath = "/signin"
        case .verifyEmail(let email):
            restPath = "/sendEmailCode?email=\(email)"
        case .register(let code):
            restPath = "/users/register/\(code)/"
        case .uploadImage(let userID):
            restPath = "/images/\(userID)"
        case .createTopic:
            restPath = "/create-topic"
        }
        return domain + restPath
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



