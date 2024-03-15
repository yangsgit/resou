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
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return UITableViewCell()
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
