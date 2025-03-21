
import UIKit

class BlogViewController: UIViewController {
        
    @IBOutlet weak var blogTableView: UITableView!
    
    var blogTableViewModel: BlogTableViewModel!
    var blogs: [Blog] = [] {
        didSet {
            self.blogTableView.reloadData()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.blogTableView.delegate = self
        self.blogTableView.dataSource = self
        
        // load data
        RequestManager.loadDecodable(type: [Blog].self, webPath: .blogs(topicID: blogTableViewModel.topic.ID), webParameters: nil, completionHandler: {[weak self] result in
            switch result {
            case .success(let blogs):
                self?.blogs = blogs ?? []
            case .failure(let error):
                print(error)
            }
        })
        
        let rightButtonItem = UIBarButtonItem.init(
              title: "回答",
              style: .plain,
              target: self,
              action: #selector(rightButtonAction(sender:))
              )
        self.navigationItem.rightBarButtonItem = rightButtonItem
    }
    
    @objc func rightButtonAction(sender: UIBarButtonItem) {
        if let createBlogVC = AppCoordinator.shared.initializeViewController(with: "CREATEBLOG") as? CreateBlogViewController {
            createBlogVC.topID = blogTableViewModel.topic.ID
            self.navigationController?.pushViewController(createBlogVC, animated: true)
        }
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
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "BLOGCELL", for: indexPath) as! BlogTableViewCell
            cell.render(model: BlogCellMode(model: blogs[indexPath.row]))
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}


