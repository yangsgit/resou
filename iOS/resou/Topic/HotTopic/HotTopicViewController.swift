
import UIKit

class HotTopicViewController: UIViewController {
    @IBOutlet weak var topicTableView: UITableView!
    let refreshControl = UIRefreshControl()

    var viewModel: HotTopicViewModel = HotTopicViewModel()
    
    private var titleButton: UIButton = {
        let button =  UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: 100, height: 40)
        button.setTitle("热门话题", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.setImage(UIImage(named: "arrow-down"), for: .normal)
        button.semanticContentAttribute = .forceRightToLeft
        button.imageView?.contentMode = .scaleAspectFit
        button.imageEdgeInsets = UIEdgeInsets(top: 30, left: 160, bottom: 30, right: 160)
        return button
    }()
        
    override func viewDidLoad() {
        setupRefresher(refreshControl: refreshControl, tableView: self.topicTableView)
        viewModel.dataLoadComletionHander = {[weak self] error in
            if let err = error {
                let alert = CustomAlert.warningAlert(title: "Load Data Failed", description: err.description)
                self?.present(alert, animated: true)
            }
            self?.topicTableView.reloadData()
            self?.refreshControl.endRefreshing()
            self?.stopSpin()
        }
        
        self.startSpin()
        viewModel.loadTopics()
        titleButton.addTarget(self, action: #selector(clickOnButton), for: .touchUpInside)
        navigationItem.titleView = titleButton
        self.topicTableView.delegate = self
        self.topicTableView.dataSource = self
    }
    
    @objc override func refresh(_ sender: AnyObject) {
        viewModel.refreshData()
    }
    
    private var narrowDown: Bool = true {
        didSet {
            let downImage = UIImage(named: "arrow-down")
            let upImage = UIImage(named: "arrow-up")
            if narrowDown {
                titleButton.setImage(downImage, for: .normal)
            }else {
                titleButton.setImage(upImage, for: .normal)
            }
        }
    }

    @objc func clickOnButton() {
        narrowDown = !narrowDown
        selectScope()
    }
    
    
    private func selectScope() {
        let alert = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        
        alert.addAction(UIAlertAction(title: "热门话题", style: .default , handler:{ (UIAlertAction)in
            self.changeTitle(with: "热门话题")
            self.viewModel.topicType = .HotTopic
            self.viewModel.loadTopics()
        }))
        
        alert.addAction(UIAlertAction(title: "最新话题", style: .default , handler:{ (UIAlertAction)in
            self.viewModel.topicType = .LatestTopic
            self.viewModel.loadTopics()
            self.changeTitle(with: "最新话题")
        }))

        if AuthenticationManager.shared.isAuthenticated {
            alert.addAction(UIAlertAction(title: "关注的话题", style: .default , handler:{ (UIAlertAction)in
                self.viewModel.topicType = .FollowedTopic
                self.viewModel.loadTopics()
                self.changeTitle(with: "关注的话题")
            }))
        }
        alert.addAction(UIAlertAction(title: "取消", style: .cancel, handler:{ (UIAlertAction)in
            self.narrowDown = !self.narrowDown
        }))

        self.present(alert, animated: true, completion: {
            print("completion block")
        })
    }
    
    private func changeTitle(with title: String) {
        self.titleButton.setTitle(title, for: .normal)
        narrowDown = !narrowDown
    }
    
    override func viewWillAppear(_ animated: Bool) {
    }
    

}

extension HotTopicViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.topicsArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TOPICCELL", for: indexPath) as! TopicTableViewCell
        cell.topicLabel.text = self.viewModel.topicsArray.map{$0.Title}[indexPath.row]
        cell.rankingLabel.text = "\(indexPath.row + 1)"
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedTopic = viewModel.topicsArray[indexPath.row]
        
        let vc = Coordinator.initializeViewController(with: "BlogViewController") as! BlogViewController
        vc.viewModel = BlogTableViewModel(topic: selectedTopic, topicUser: viewModel.usersOfTopic.first{$0.ID == selectedTopic.UserID})
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {

        // UITableView only moves in one direction, y axis
        let currentOffset = scrollView.contentOffset.y
        let maximumOffset = scrollView.contentSize.height - scrollView.frame.size.height

        // Change 10.0 to adjust the distance from bottom
        if maximumOffset - currentOffset <= 10.0 {
            self.startSpin()
            self.viewModel.loadMore()
        }
    }
    
}
