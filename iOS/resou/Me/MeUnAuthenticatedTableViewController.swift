//
//  MeUnAuthenticatedTableViewController.swift
//  chastar
//
//  Created by Yang Li on 9/11/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import UIKit

class MeUnAuthenticatedTableViewController: UITableViewController {
    let authenticationCoordinator = AuthenticationCoordinator()
    var viewModel: MeUnAuthViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(indexPath)
        // present authentication module
        if indexPath.section == 1 {
            if indexPath.row == 0 {
                self.present(authenticationCoordinator.rootView, animated: true, completion: nil)
            }
        }
    }
}
