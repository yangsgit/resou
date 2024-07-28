
import UIKit

class BlogViewController: UIViewController {
        
    @IBOutlet weak var blogTableView: UITableView!
    
    var blogTableViewModel: BlogTableViewModel!
    
    override func viewDidLoad() {
        self.blogTableView.delegate = self
        self.blogTableView.dataSource = self
    }
    
}

extension BlogViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell =  tableView.dequeueReusableCell(withIdentifier: "TOPICCELL", for: indexPath) as! TopicWholeTableViewCell
            cell.render(model: blogTableViewModel.topic)
        }
        let cell = tableView.dequeueReusableCell(withIdentifier: "BLOGCELL", for: indexPath) as UITableViewCell
        return cell
    }
}


