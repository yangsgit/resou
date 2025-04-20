//
//  Spinner.swift
//  resou
//
//  Created by Yang Li on 4/18/25.
//

import Foundation
import UIKit

extension UIViewController {
    func startSpin() {
        let loadingIndicator = UIActivityIndicatorView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        self.view.addSubview(loadingIndicator)

        loadingIndicator.translatesAutoresizingMaskIntoConstraints = false
        loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        loadingIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        loadingIndicator.hidesWhenStopped = true
        loadingIndicator.style = UIActivityIndicatorView.Style.large
        loadingIndicator.startAnimating()
        self.view.addSubview(loadingIndicator)
    }
    
    func stopSpin() {
        let spiner = view.subviews.compactMap{$0 as? UIActivityIndicatorView}
        spiner.map{$0.stopAnimating()}
    }
}
