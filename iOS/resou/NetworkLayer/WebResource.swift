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

let domain: String = "http://127.0.0.1:8000"

//enum WebMethod {
//    case verifyEmail
//    case register
//    case login
//
//    var httpMethod: HttpMethod {
//        switch self {
//        case .verifyEmail:
//            return .get
//        case .login, .register:
//            return .post
//        }
//    }
//}


enum WebPath {
    case verifyEmail(email: String)
    case register(code: String)
    case login
    case uploadJourney
    
    var httpMethod: HTTPMethod {
        switch self {
        case .verifyEmail:
            return .get
        case .login,
            .register,
            .uploadJourney:
            return .post
        }
    }
    
    var path: String {
        let restPath:String
        switch self {
        case .login:
            restPath = "/login/"
        case .verifyEmail(let email):
            restPath = "/users/email_verify_code/\(email)/"
        case .register(let code):
            restPath = "/users/register/\(code)/"
        case .uploadJourney(let journey):
            restPath = ""
            
        }
        return domain + restPath
    }
}

enum WebParameters {
    case verifyEmail
    case register(name: String, mobile: String?, portrait: UIImage?, email: String, password: String)
    case login(username: String, password: String)
    
    var parameters: [String: String] {
        switch self {
        case .register( let name, _,  _, let email, let password):
            return ["username": name, "email": email, "password": password]
        case .login(let username, let password):
            return ["username": username, "password": password]
        default:
            return [:]
        }
    }
}



