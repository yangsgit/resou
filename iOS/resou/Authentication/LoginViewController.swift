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
    @IBOutlet weak var code: UITextField!
    let authManager = AuthenticationManager.shared
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func sendVerificationCode(_ sender: UIButton) {
        if let email = email.text {
            authManager.sendVerificationCode(email: email) { error in
                if let err = error {
                    self.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
                }else {
                    self.present(CustomAlert.warningAlert(title: "Succeed", description: "The verification code has been sent, please check your email."), animated: true, completion: nil)
                }
            }
        }
    }
    
    @IBAction func LoginBtnTap(_ sender: UIButton) {
        guard let email = email.text else { return }
        guard let code = Int(code.text ?? "0") else { return }
        authManager.login(email: email, code: code) { [weak self] error in
            if let err = error {
                self?.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
            } else {
                self?.dismiss(animated: true, completion: nil)
            }
        }
    }

    @IBAction func cancel(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
}
