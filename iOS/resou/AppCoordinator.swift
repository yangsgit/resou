//
//  AppCoordinator.swift
//  chastar
//
//  Created by Yang Li on 9/11/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class AppCoordinator {
    static let shared = AppCoordinator()
    let authentication = AuthenticationManager.shared

    let authController: AuthenticationEntryController = {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let auth = storyboard.instantiateViewController(withIdentifier: "AuthenticationEntryController") as! AuthenticationEntryController
        return auth
    }()
    
}
