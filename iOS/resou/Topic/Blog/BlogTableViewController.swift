
import UIKit

class BlogViewController: UIViewController {
    let refreshControl = UIRefreshControl()
    @IBOutlet weak var blogTableView: UITableView!
    
    var viewModel: BlogTableViewModel!
    
    override func viewWillAppear(_ animated: Bool) {
        self.blogTableView.delegate = self
        self.blogTableView.dataSource = self
        
        let rightButtonItem = UIBarButtonItem.init(
              title: "回复",
              style: .plain,
              target: self,
              action: #selector(rightButtonAction(sender:))
              )
        self.navigationItem.rightBarButtonItem = rightButtonItem
    }
    
    override func viewDidLoad() {
        setupRefresher(refreshControl: refreshControl, tableView: blogTableView)
        viewModel.loadDataCompletionHandler = { [weak self] error in
            if let err = error {
                self?.present(CustomAlert.warningAlert(title: "Load Data Failed", description: err.description), animated: true)
            }
            self?.blogTableView.reloadData()
            self?.refreshControl.endRefreshing()
        }
        viewModel.startToloadBlogs()
    }

    @objc override func refresh(_ sender: AnyObject) {
        viewModel.startToloadBlogs()
    }
    
    @objc func rightButtonAction(sender: UIBarButtonItem) {
        if let createBlogVC = AppCoordinator.shared.initializeViewController(with: "CREATEBLOG") as? CreateBlogViewController {
            createBlogVC.topicID = viewModel.topic.ID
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
            return viewModel.blogs.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell =  tableView.dequeueReusableCell(withIdentifier: "TOPICCELL", for: indexPath) as! TopicWholeTableViewCell
            
            cell.render(viewModel: TopicCellViewModel(topic: viewModel.topic, topicUser: viewModel.topicUser))
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "BLOGCELL", for: indexPath) as! BlogTableViewCell
            
            let blog = viewModel.blogs[indexPath.row]
            let user = viewModel.blogUsers.first{$0.ID == blog.UserID} 
            let cellVM = BlogCellViewModel(blog: blog, user: user)
            cell.render(model: cellVM)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}


