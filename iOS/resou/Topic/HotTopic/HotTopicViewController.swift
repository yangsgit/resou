
import UIKit

class HotTopicViewController: UIViewController {
    @IBOutlet weak var topicTableView: UITableView!
    let refreshControl = UIRefreshControl()

    var viewModel: HotTopicViewModel = HotTopicViewModel()
    
    private var titleButton: UIButton = {
        let button =  UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: 100, height: 40)
        button.setTitle("关注的话题", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.setImage(UIImage(named: "arrow-down"), for: .normal)
        button.semanticContentAttribute = .forceRightToLeft
        button.imageView?.contentMode = .scaleAspectFit
        button.imageEdgeInsets = UIEdgeInsets(top: 30, left: 150, bottom: 30, right: 150)
        return button
    }()
        
    override func viewDidLoad() {
        setupRefresher()
        viewModel.dataLoadComletionHander = {[weak self] error in
            if let err = error {
                let alert = CustomAlert.warningAlert(title: "Load Data Failed", description: err.description)
                self?.present(alert, animated: true)
            }
            self?.topicTableView.reloadData()
            self?.refreshControl.endRefreshing()
        }
        viewModel.loadTopics()
        titleButton.addTarget(self, action: #selector(clickOnButton), for: .touchUpInside)
        navigationItem.titleView = titleButton
        self.topicTableView.delegate = self
        self.topicTableView.dataSource = self
    }
    
    func setupRefresher() {
        refreshControl.attributedTitle = NSAttributedString(string: "Pull to refresh")
        refreshControl.addTarget(self, action: #selector(self.refresh(_:)), for: .valueChanged)
        topicTableView.addSubview(refreshControl) // not required when using UITableViewController
    }
    
    @objc func refresh(_ sender: AnyObject) {
        viewModel.loadTopics()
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

        alert.addAction(UIAlertAction(title: "最新", style: .default , handler:{ (UIAlertAction)in
            self.changeTitle(with: "最新")
        }))
        
        alert.addAction(UIAlertAction(title: "热门", style: .default , handler:{ (UIAlertAction)in
            self.changeTitle(with: "热门")
        }))
        
        alert.addAction(UIAlertAction(title: "关注的话题", style: .default , handler:{ (UIAlertAction)in
            self.changeTitle(with: "关注的话题")
        }))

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
    
}
