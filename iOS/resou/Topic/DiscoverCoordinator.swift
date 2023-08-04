//
//  discoverCoordinator.swift
//  chastar
//
//  Created by Yang Li on 9/10/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit
class DiscoverCoordinator {
    static let shared = DiscoverCoordinator()
    var rootViewController: DiscoverRootNavigationViewController = {
        return UIStoryboard.init(name: "Discover", bundle: nil).instantiateViewController(withIdentifier: "DiscoverRootNavigationViewController") as! DiscoverRootNavigationViewController
    }()
}
