//
//  MeAuthViewModel.swift
//  chastar
//
//  Created by Yang Li on 1/17/21.
//  Copyright © 2021 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class MeAuthViewModel {
    let authenticationManager = AuthenticationManager.shared
    let configurator = ConfigurationManager()
    
    var updateMeRootViewController: () -> Void = {}
    var profileImage: UIImage? {
        guard let imageID = configurator.getValue(key: .profileImage) as? String else { return nil }
        return LocalStorageManager.getImage(imageID: imageID)
    }
    func logout() {
        authenticationManager.logout()
        updateMeRootViewController()
    }
    
    func storeProfileImagePicked(image: UIImage) {
        guard let imageID = LocalStorageManager.saveImageAndGenerateID(image: image) else { return }
        let _ = configurator.setValue(key: .profileImage, value: imageID)
    }
}
