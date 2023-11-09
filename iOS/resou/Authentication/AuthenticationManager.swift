//
//  AuthenticationManager.swift
//  chastar
//
//  Created by Yang Li on 6/21/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class AuthenticationManager {
    static let shared = AuthenticationManager()
    
    
    public let configuration = ConfigurationManager.shared
    public var isAuthenticated: Bool {
        guard let jwtstr = configuration.getValue(key: .jwt) as? String, jwtstr.count > 0 else { return false }
        return true
    }
    public var authController: AuthenticationEntryController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let auth = storyboard.instantiateViewController(withIdentifier: "AuthenticationEntryController") as! AuthenticationEntryController
        auth.isModalInPresentation = true
        return auth
    }
    
    // Server Api
    
    public func sendVerificationCode(email: String, completionHandler: @escaping (CustomError?)->()) {
        let path = WebPath.verifyEmail(email: email)
        RequestManager.loadData(webPath: path) { error, dict in
            completionHandler(error)
        }
    }
    
    public func login(email: String, code: Int, completionHandler: @escaping (CustomError?)->()) {
        let path = WebPath.login
        let parameters = WebParameters.login(email: email, code: code)
        RequestManager.loadData(webPath: path, webParameters: parameters) { [weak self] (error, responseDict) in
            if let error = error {
                completionHandler(error)
            } else if let token = responseDict?["token"] as? String {
                let _ = self?.configuration.setValue(key: .jwt, value: token)
                completionHandler(nil)
            }
        }
    }
    
    public func logout() {
        let _ = configuration.setValue(key: .jwt, value: "")
    }
    

}
