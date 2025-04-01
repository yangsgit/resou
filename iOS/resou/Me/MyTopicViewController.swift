import UIKit

class MyTopicViewController: UIViewController {
    
    @IBOutlet weak var topicTableView: UITableView!
    var topics = [Topic]()
    
    override func viewDidLoad() {
        guard let userID = ConfigurationManager.shared.myUserID else {return}
        RequestManager.requestDecodableWithDecodableResponse(type: [Topic].self, webPath: .topicsOfUser(userID: userID), webParameters: nil) {[weak self] result in
            switch result {
            case .success(let topics):
                self?.topics = topics ?? []
                self?.topicTableView.reloadData()

            case .failure(let err):
                self?.present(CustomAlert.warningAlert(title: "Failed to Load", description: err.description), animated: true)
            }
        }
        self.topicTableView.delegate = self
        self.topicTableView.dataSource = self
    }

}

extension MyTopicViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return topics.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TOPICCELL", for: indexPath) as! TopicTableViewCell
        cell.topicLabel.text = topics.map{$0.Title}[indexPath.row]
        cell.rankingLabel.text = "\(indexPath.row + 1)"
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedTopic = topics[indexPath.row]
        
        let vc = Coordinator.initializeViewController(with: "BlogViewController") as! BlogViewController
        vc.viewModel = BlogTableViewModel(topic: selectedTopic, topicUser: ConfigurationManager.shared.getMyself, isMy: true)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
