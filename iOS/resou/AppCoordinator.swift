import Foundation
import UIKit

class AppCoordinator {
    static let shared = AppCoordinator()
    let authentication = AuthenticationManager.shared

    var authController: AuthenticationEntryController = {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let auth = storyboard.instantiateViewController(withIdentifier: "AuthenticationEntryController") as! AuthenticationEntryController
        return auth
    }()
    
    func initializeViewController(with identifier: String) -> UIViewController? {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: identifier)
        return vc
    }
    
    static func showAuthController(parent: UIViewController) {
        if !AuthenticationManager.shared.isAuthenticated {
            let auth = AppCoordinator.shared.authController
            parent.present(auth, animated: true)
            auth.navigationItem.hidesBackButton = true
        }
    }
}
