import UIKit

class MyBlogViewController: UIViewController {

    
    @IBOutlet weak var myBlogTableView: UITableView!
    var viewModel: MyBlogViewModel!
    
    override func viewDidLoad() {
        self.myBlogTableView.delegate = self
        self.myBlogTableView.dataSource = self
    }
}

extension MyBlogViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return UITableViewCell()
    }
}


