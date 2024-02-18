//
//  CommentViewController.swift
//  resou
//
//  Created by Yang Li on 12/28/23.
//

import UIKit

class CommentViewController: UIViewController {

    @IBOutlet weak var commentTableView: UITableView!
    var viewModel: CommentViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }

}

extension CommentViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        <#code#>
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
    }
    
    
}

struct CommentViewModel {
    let comments: [Comment]
}


struct Comment {
    let userID: String
    let content: String
    let liked: Int
}
