//
//  RegistrationViewController.swift
//  chastar
//
//  Created by Yang Li on 8/2/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import UIKit

class RegistrationViewController: UIViewController {

    @IBOutlet weak var usernameField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var confirmPasswordTextField: UITextField!
    @IBOutlet weak var verifyCodeTextField: UITextField!
    @IBOutlet weak var sendVerifyCodeBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func sendVerifyCode(_ sender: UIButton) {
        guard let email = emailTextField.text else { return }
        let path = WebPath.verifyEmail(email: email)
        RequestManager.loadData(webPath: path) { [weak self] error, dic  in
            if let result = dic, let code = result["code"] as? Int {
                self?.sendVerifyCodeBtn.titleLabel?.text = "Send Code Again"
                print(code)
            }
        }
    }
    
    @IBAction func signup(_ sender: UIButton) {
        guard let code = verifyCodeTextField.text, let email = emailTextField.text, let password = passwordTextField.text, let username = usernameField.text
            else {
                self.present(CustomAlert.warningAlert(title: "", description: "Please fill all fields"), animated: true, completion: nil)
                return
        }
        let path = WebPath.register(code: code)
        let parameters = WebParameters.register(name: username, mobile: nil, portrait: nil, email: email, password: password)
        RequestManager.loadData(webPath: path, webParameters: parameters) { error, responseDict in
            if let err = error {
                self.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
            } else {
                // login
                let path = WebPath.login
                let parameters = WebParameters.login(username: username, password: password)
                RequestManager.loadData(webPath: path, webParameters: parameters) { (error, _) in
                    if let err = error {
                        self.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
                    } else {
                        self.present(CustomAlert.warningAlert(title: "Success", description: "You have been signed in"), animated: true) {
                            self.dismiss(animated: true, completion: nil)
                        }
                    }
                }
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
