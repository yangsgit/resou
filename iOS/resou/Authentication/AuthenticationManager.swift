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
    
    
    let configuration = ConfigurationManager.shared
    var isAuthenticated: Bool {
        guard let jwtstr = configuration.getValue(key: .jwt) as? String, jwtstr.count > 0 else { return false }
        return true
    }
    
    func login(username: String, password: String, completionHandler: @escaping (CustomError?)->()) {
        let path = WebPath.login
        let parameters = WebParameters.login(username: username, password: password)
        RequestManager.loadData(webPath: path, webParameters: parameters) { [weak self] (error, responseDict) in
            if let error = error {
                completionHandler(error)
            } else if let token = responseDict?["token"] as? String {
                let _ = self?.configuration.setValue(key: .jwt, value: token)
                completionHandler(nil)
            }
        }
    }
    
    func logout() {
        let _ = configuration.setValue(key: .jwt, value: "")
    }
    
    var authController: AuthenticationEntryController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let auth = storyboard.instantiateViewController(withIdentifier: "AuthenticationEntryController") as! AuthenticationEntryController
        auth.isModalInPresentation = true
        return auth
    }
}
