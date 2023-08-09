//
//  meCoordinator.swift
//  chastar
//
//  Created by Yang Li on 9/10/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class MeCoordinator {
    static let shared = MeCoordinator()
    
    let navigationViewController: UINavigationController = UIStoryboard.init(name: "Me", bundle: nil).instantiateViewController(withIdentifier: "MeNavigation") as! MeAuthenticatedNavigation
    
//    var meAuthenticatedViewController: MeAuthenticatedTableViewController {
//        let vc = UIStoryboard.init(name: "Me", bundle: nil).instantiateViewController(withIdentifier: "MeAuthenticated") as! MeAuthenticatedTableViewController
//        let vm = MeAuthViewModel()
//        vc.viewModel = vm
//        vm.updateMeRootViewController = { [weak self] in
//            self?.updateRootViewInNavigationController()
//        }
//        return vc
//    }
//    
//    var meUnAuthenticatedViewController: MeUnAuthenticatedTableViewController {
//        let vc = UIStoryboard.init(name: "Me", bundle: nil).instantiateViewController(withIdentifier: "MeUnAuthenticated") as! MeUnAuthenticatedTableViewController
//        vc.viewModel = MeUnAuthViewModel()
//        return vc
//    }
//        
//    var rootViewController: UINavigationController {
//        updateRootViewInNavigationController()
//        return self.navigationViewController
//    }
    
//    func updateRootViewInNavigationController() {
//        if authentication.isAuthenticated {
//            navigationViewController.setViewControllers([meAuthenticatedViewController], animated: false)
//        } else {
//            navigationViewController.setViewControllers([meUnAuthenticatedViewController], animated: false)
//        }
//    }
}
