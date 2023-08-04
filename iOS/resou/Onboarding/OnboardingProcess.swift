//
//  AppDidLaunched.swift
//  chastar
//
//  Created by Yang Li on 9/8/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit
class OnboardingProcess {
    let appCoordinator = AppCoordinator.shared
    let authentication = AuthenticationManager.shared
     func applicationDidFinishLaunch() {
        appCoordinator.initTabViewController()
    }
}
