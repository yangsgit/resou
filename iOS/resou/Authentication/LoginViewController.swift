//
//  LoginViewController.swift
//  chastar
//
//  Created by Yang Li on 8/2/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var emailOrUsername: UITextField!
    @IBOutlet weak var password: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func LoginBtnTap(_ sender: UIButton) {
        guard let username = emailOrUsername.text else { return }
        guard let password = password.text else { return }
        AuthenticationManager.shared.login(username: username, password: password) { error in
            if let err = error {
                self.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
            } else {
                self.dismiss(animated: true, completion: nil)
//                MeCoordinator.shared.updateRootViewInNavigationController()
            }
        }
    }
    
    @IBAction func cancel(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
