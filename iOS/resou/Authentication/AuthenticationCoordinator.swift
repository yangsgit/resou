//
//  AuthenticationCoordinator.swift
//  chastar
//
//  Created by Yang Li on 9/11/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class AuthenticationCoordinator {
    var rootView: AuthenticationNavigationViewController = {
        return UIStoryboard.init(name: "Authentication", bundle: nil).instantiateViewController(withIdentifier: "AuthenticationNavigationViewController") as! AuthenticationNavigationViewController
    }()
}
