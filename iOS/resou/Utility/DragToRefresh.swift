//
//  DragToRefresh.swift
//  resou
//
//  Created by Yang Li on 3/23/25.
//

import Foundation
import UIKit

extension UIViewController {
    func setupRefresher(refreshControl: UIRefreshControl, tableView: UITableView) {
        refreshControl.attributedTitle = NSAttributedString(string: "Pull to refresh")
        refreshControl.addTarget(self, action: #selector(self.refresh(_:)), for: .valueChanged)
        tableView.addSubview(refreshControl) // not required when using UITableViewController
    }
    
    @objc func refresh(_ sender: AnyObject) {
    }
}
