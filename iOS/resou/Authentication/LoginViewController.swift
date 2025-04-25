//
//  LoginViewController.swift
//  chastar
//
//  Created by Yang Li on 8/2/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import UIKit

class LoginViewController: UIViewController {
    let authManager = AuthenticationManager.shared
    var timer: Timer?
    var secondsRemaining: Int = 60 // Start with 1 minute
    @IBOutlet weak var email: UITextField!
    @IBOutlet weak var code: UITextField!
    
    @IBOutlet weak var timerLabel: UILabel!
    @IBOutlet weak var sendVerificationButton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func sendVerificationCode(_ sender: UIButton) {
        if let email = email.text {
            authManager.sendVerificationCode(email: email) {[weak self] error in
                if let err = error {
                    self?.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
                }else {
                    self?.startTimer()
                }
            }
        }
    }
    
    func startTimer() {
        secondsRemaining = 60
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTime), userInfo: nil, repeats: true)
    }
    
    @objc func updateTime() {
        if secondsRemaining > 0 {
            secondsRemaining -= 1
            timerLabel.text = String(format: "%02d",secondsRemaining)
        } else {
            stopTimer()
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
        timerLabel.text = "请再次发送"
    }
    
    @IBAction func LoginBtnTap(_ sender: UIButton) {
        guard let email = email.text else { return }
        guard let code = Int(code.text ?? "0") else { return }
        authManager.login(email: email, code: code) { [weak self] error in
            if let err = error {
                self?.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true, completion: nil)
            } else {
                self?.dismiss(animated: true, completion: nil)
                AppCoordinator.shared.authController.loginCompleteCallBack()
            }
        }
    }

    @IBAction func cancel(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
}
