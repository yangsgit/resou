import UIKit

class CommentViewController: UIViewController {

    @IBOutlet weak var commentTableView: UITableView!
    var blogID: String?
    var viewModel: CommentViewModel = CommentViewModel(comments: []) {
        didSet {
            self.commentTableView.reloadData()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        guard let currentBlog = blogID else { return }
        RequestManager.requestDecodableWithDecodableResponse(type: [Comment].self, webPath: .comments(blogID: currentBlog), webParameters: nil) {[weak self] result in
            switch result {
            case .success(let comments):
                self?.viewModel = CommentViewModel(comments: comments ?? [])
            case .failure(let error):
                print(error)
            }
        }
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


struct Comment: Decodable {
    let userID: String
    let content: String
    let liked: Int
}
