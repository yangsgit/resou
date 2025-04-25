import Foundation
import UIKit

class AuthenticationEntryController: UIViewController {
    let authManager = AuthenticationManager.shared
    var willDismiss: (() -> Void)?
    
    override func viewDidAppear(_ animated: Bool) {
        if let tabBarController = self.tabBarController, let items = tabBarController.tabBar.items {
                items[1].isEnabled = false
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        if let tabBarController = self.tabBarController, let items = tabBarController.tabBar.items {
                items[1].isEnabled = true
        }
    }
    
    func loginCompleteCallBack() {
        self.navigationController?.popToRootViewController(animated: false)
    }
}
