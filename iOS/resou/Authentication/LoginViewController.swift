//
//  LoginViewController.swift
//  chastar
//
//  Created by Yang Li on 8/2/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import UIKit

class LoginViewController: UIViewController {
    
    @IBOutlet weak var email: UITextField!
    @IBOutlet weak var password: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func sendVerificationCode(_ sender: UIButton) {
        
    }
    
    @IBAction func LoginBtnTap(_ sender: UIButton) {
        guard let username = email.text else { return }
        guard let password = password.text else { return }
        AuthenticationManager.shared.login(username: username, password: password) { error in
            if let err = error {
                self.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
            } else {
                self.dismiss(animated: true, completion: nil)
            }
        }
    }

    @IBAction func cancel(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
}
