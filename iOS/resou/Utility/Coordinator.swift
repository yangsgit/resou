//
//  Coordinator.swift
//  resou
//
//  Created by Yang Li on 7/30/24.
//

import Foundation
import UIKit

class Coordinator {
    static func initializeViewController(with identifier: String) -> UIViewController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: identifier)
        return vc
    }
}


