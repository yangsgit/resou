
import UIKit

class BlogViewController: UIViewController {
    let refreshControl = UIRefreshControl()
    @IBOutlet weak var blogTableView: UITableView!
    
    var viewModel: BlogTableViewModel!
    
    override func viewWillAppear(_ animated: Bool) {
        self.blogTableView.delegate = self
        self.blogTableView.dataSource = self
        
        let button =  UIButton(type: .custom)
        button.setImage(UIImage(named: "edit"), for: .normal)
        button.addTarget(self, action: #selector(rightButtonAction), for: .touchUpInside)
            button.frame = CGRectMake(0, 0, 53, 31)
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: -10, bottom: 0, right: 10)//move image to the right
        button.setTitle("回答", for: .normal)
        button.setTitleColor(.black, for: .normal)
    
        let label = UILabel(frame: CGRectMake(3, 5, 50, 20))
        label.font = UIFont(name: "Arial-BoldMT", size: 15)
        label.text = "回答"
        label.textAlignment = .center
        label.textColor = UIColor.black
        label.backgroundColor =   UIColor.clear
        let barButton = UIBarButtonItem(customView: button)
        if !viewModel.isMyTopic {
            self.navigationItem.rightBarButtonItem = barButton
        }
    
        let left = UIBarButtonItem(image: UIImage(named: "left"), style: .plain, target: self, action: #selector(leftButtonAction))
        left.tintColor = .darkGray
        self.navigationItem.leftBarButtonItem = left
        
    }
    
    
    
    @objc func leftButtonAction(sender: UIBarButtonItem) {
        self.navigationController?.popViewController(animated: true)
    }
    
    override func viewDidLoad() {
        self.navigationItem.backButtonTitle = nil
        setupRefresher(refreshControl: refreshControl, tableView: blogTableView)
        viewModel.loadDataCompletionHandler = { [weak self] error in
            if let err = error {
                self?.present(CustomAlert.warningAlert(title: "Load Data Failed", description: err.description), animated: true)
            }
            self?.blogTableView.reloadData()
            self?.refreshControl.endRefreshing()
            self?.stopSpin()
        }
        
        self.startSpin()
        viewModel.startToloadBlogs()
    }

    @objc override func refresh(_ sender: AnyObject) {
        viewModel.startToloadBlogs()
    }
    
    @objc func rightButtonAction() {
        if !AuthenticationManager.shared.isAuthenticated {
            AppCoordinator.showAuthController(parent: self)
            return
        }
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
            let isThumbUp = viewModel.thumbUPs.first{$0.BlogID == blog.ID}
            let thumbCount = viewModel.thumbCount[blog] ?? 0
            let cellVM = BlogCellViewModel(blog: blog, user: user, thumbUpCount: thumbCount, isThumbUp: (isThumbUp != nil))
            cell.render(model: cellVM)
            cell.thumbUpTapped = {[weak self] thumbUp, added  in
                self?.viewModel.thumbUpTapped(thumbUp: thumbUp, added: added)
                self?.blogTableView.reloadData()
            }
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {

        // UITableView only moves in one direction, y axis
        let currentOffset = scrollView.contentOffset.y
        let maximumOffset = scrollView.contentSize.height - scrollView.frame.size.height

        // Change 10.0 to adjust the distance from bottom
        if maximumOffset - currentOffset <= 10.0 {
            self.startSpin()
            self.viewModel.loadMoreBlogs()
        }
    }
}


