
import UIKit

class BlogViewController: UIViewController {
        
    @IBOutlet weak var blogTableView: UITableView!
    
    var blogTableViewModel: BlogTableViewModel!
    var blogs: [Blog] = [] {
        didSet {
            self.blogTableView.reloadData()
        }
    }
    
    override func viewDidLoad() {
        self.blogTableView.delegate = self
        self.blogTableView.dataSource = self
        
        RequestManager.loadDecodable(type: [Blog].self, webPath: .blogs(topicID: blogTableViewModel.topic.ID), webParameters: nil, completionHandler: {[weak self] result in
            switch result {
            case .success(let blogs):
                self?.blogs = blogs ?? []
            case .failure(let error):
                print(error)
            }
        })
    }
}


extension BlogViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 1
        }else {
            return blogs.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell =  tableView.dequeueReusableCell(withIdentifier: "TOPICCELL", for: indexPath) as! TopicWholeTableViewCell
            cell.render(model: blogTableViewModel.topic)
            return cell
        }
        let cell = tableView.dequeueReusableCell(withIdentifier: "BLOGCELL", for: indexPath) as! BlogTableViewCell
        cell.render(model: BlogCellMode(model: blogs[indexPath.row]))
        return cell
    }
}


