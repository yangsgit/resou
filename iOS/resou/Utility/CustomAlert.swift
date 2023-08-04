//
//  CustomAlert.swift
//  chastar
//
//  Created by Yang Li on 9/27/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class CustomAlert {
    
    static func warningAlert(title: String, description: String) -> UIAlertController {
        let alert = UIAlertController(title: title, message: description, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        return alert
    }
}
