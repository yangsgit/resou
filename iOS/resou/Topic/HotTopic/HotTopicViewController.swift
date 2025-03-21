
import UIKit

class HotTopicViewController: UIViewController {
    
    @IBOutlet weak var topicTableView: UITableView!
    
    var topicsArray: [Topic] = [] {
        didSet {
            self.topicTableView.reloadData()
        }
    }
    
    private var titleButton: UIButton = {
        let button =  UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: 100, height: 40)
//        button.backgroundColor = .red
        button.setTitle("今日", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.setImage(UIImage(named: "arrow-down"), for: .normal)
        button.semanticContentAttribute = .forceRightToLeft
        button.imageView?.contentMode = .scaleAspectFit
        button.imageEdgeInsets = UIEdgeInsets(top: 30, left: 150, bottom: 30, right: 150)
        return button
    }()
        
    override func viewDidLoad() {
        titleButton.addTarget(self, action: #selector(clickOnButton), for: .touchUpInside)
        navigationItem.titleView = titleButton
        self.topicTableView.delegate = self
        self.topicTableView.dataSource = self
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

        alert.addAction(UIAlertAction(title: "今日", style: .default , handler:{ (UIAlertAction)in
            self.changeTitle(with: "今日")
        }))
        
        alert.addAction(UIAlertAction(title: "7天", style: .default , handler:{ (UIAlertAction)in
            self.changeTitle(with: "7天")
        }))
//
//        alert.addAction(UIAlertAction(title: "30天", style: .default , handler:{ (UIAlertAction)in
//            self.changeTitle(with: "30天")
//        }))
//
//        alert.addAction(UIAlertAction(title: "", style: .default , handler:{ (UIAlertAction)in
//            self.changeTitle(with: "30天")
//        }))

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
        RequestManager.loadDecodable(type: [Topic].self, webPath: .hotTopic, webParameters: nil) {[weak self] result in
            switch result {
            case .success(let topics):
                self?.topicsArray = topics ?? []
            case .failure(let error):
                print(error)
            }
        }
    }
}

extension HotTopicViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.topicsArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TOPICCELL", for: indexPath) as! TopicTableViewCell
        cell.topicLabel.text = self.topicsArray.map{$0.Title}[indexPath.row]
        cell.rankingLabel.text = "\(indexPath.row + 1)"
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedTopic = topicsArray[indexPath.row]
        
        let vc = Coordinator.initializeViewController(with: "BlogViewController") as! BlogViewController
        vc.blogTableViewModel = BlogTableViewModel(topic: selectedTopic)
        
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
