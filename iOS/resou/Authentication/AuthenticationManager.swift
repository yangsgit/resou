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
    
    // Server Api
    public func sendVerificationCode(email: String, completionHandler: @escaping (CustomError?)->()) {
        let path = WebPath.verifyEmail(email: email)
        RequestManager.requestDataWithJsonResponse(webPath: path) { error, dict in
            completionHandler(error)
        }
    }
    
    public func login(email: String, code: Int, completionHandler: @escaping (CustomError?)->()) {
        let path = WebPath.login
        let parameters = WebParameters.login(email: email, code: code)
        
        RequestManager.requestJsonWithDecodableResponse(type: TokenModel.self, webPath: .login, webParameters: parameters) {[weak self] result in
            switch result {
            case .success(let tokenModel):
                if let model = tokenModel {
                    let _ = self?.configuration.setValue(key: .jwt, value: model.token)
                    let _ = self?.configuration.setValue(key: .userID, value: model.user.ID)
                    let _ = self?.configuration.setValue(key: .email, value: model.user.Email)
                    let _ = self?.configuration.setValue(key: .profileImage, value: model.user.Portrait)
                }
                completionHandler(nil)
                AppCoordinator.shared.authController.popSelf()
            case .failure(let error):
                    completionHandler(error)
            }
        }
        
        RequestManager.requestDataWithJsonResponse(webPath: path, webParameters: parameters) { [weak self] (error, responseDict) in
            if let error = error {
                completionHandler(error)
            }
            if let token = responseDict?["token"] as? String,
            let userID = responseDict?["userID"] as? Int {
                let _ = self?.configuration.setValue(key: .jwt, value: token)
                let _ = self?.configuration.setValue(key: .userID, value: userID)
                completionHandler(nil)
                AppCoordinator.shared.authController.popSelf()
            }
        }
    }
    
    public func logout() {
        let _ = configuration.setValue(key: .jwt, value: nil)
        let _ = configuration.setValue(key: .userID, value: nil)
        let _ = configuration.setValue(key: .email, value: nil)
        let _ = configuration.setValue(key: .profileImage, value: nil)
        
    }
    
    struct TokenModel: Decodable {
        let token: String
        let user: User
    }
}
