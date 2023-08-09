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
    
    let tabBarViewController: UITabBarController = {
        let mainStoryboard : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let tabBarController: UITabBarController = mainStoryboard.instantiateViewController(withIdentifier: "ROOTTABBAR") as! UITabBarController
        return tabBarController
    }()
    let discoverCoordinator = DiscoverCoordinator.shared
    let meCoordinator = MeCoordinator.shared
    let authentication = AuthenticationManager.shared
}
