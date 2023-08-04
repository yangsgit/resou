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
         return UIApplication.shared.windows[0].rootViewController as! RootTabBarViewController
    }()
    let discoverCoordinator = DiscoverCoordinator.shared
    let meCoordinator = MeCoordinator.shared
    let authentication = AuthenticationManager.shared

    func initTabViewController() {
        let discover = discoverCoordinator.rootViewController
        let me = meCoordinator.rootViewController
        tabBarViewController.viewControllers = [discover, me]
    }
}
