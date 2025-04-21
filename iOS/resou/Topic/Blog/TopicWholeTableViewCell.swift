import UIKit

class TopicWholeTableViewCell: UITableViewCell {
    
    @IBOutlet weak var topic: UILabel!
    @IBOutlet weak var content: UILabel!
    @IBOutlet weak var userPortrait: UIButton!
    @IBOutlet weak var userName: UILabel!
    
    @IBOutlet weak var followTopicButton: UIButton!
    
    
    var topicID = -1
    var followed: Bool? {
        didSet {
            if let f = followed, f {
                self.followTopicButton.setTitle("已关注", for: .normal)
            }else {
                self.followTopicButton.setTitle("关注", for: .normal)
            }
        }
    }
    
    @IBAction func followTheTopic(_ sender: UIButton) {
        if !AuthenticationManager.shared.isAuthenticated {
            return
        }
        if topicID > 0 {
            if let f = followed, f {
                RequestManager.requestJsonWithDecodableResponse(type: FollowedTopic.self, webPath: .unFollowTheTopic, webParameters: .unfollowTopic(userID: ConfigurationManager.shared.myUserID!, topicID: topicID)) {[weak self] result in
                    switch result {
                    case .success(let followedTopic):
                        if followedTopic != nil {
                            DispatchQueue.main.async {
                                self?.followed = false
                            }
                        }
                    case .failure(_): break
                        
                    }
                }

            }else {
                RequestManager.requestJsonWithDecodableResponse(type: FollowedTopic.self, webPath: .followTheTopic, webParameters: .followTopic(userID: ConfigurationManager.shared.myUserID!, topicID: topicID)) {[weak self] result in
                    switch result {
                    case .success(let followedTopic):
                        if followedTopic != nil {
                            DispatchQueue.main.async {
                                self?.followed = true
                            }
                        }
                    case .failure(_): break
                        
                    }
                }
            }
        }
    }
    
    
    func render(viewModel: TopicCellViewModel) {
        followTopicButton.layer.cornerRadius = 10
//        followTopicButton.layer.borderWidth = 1
//        followTopicButton.layer.borderColor = UIColor.black.cgColor
        self.topicID = viewModel.topic.ID
        self.topic.text = viewModel.topic.Title
        self.content.text = viewModel.topic.Content
        self.userName.text = viewModel.topicUser?.Name
          
        if let imgID = viewModel.topicUser?.Portrait {
            DispatchQueue.main.async {
                RequestManager.downloadImage(imageID: imgID) { image, error in
                    if let img = image {
                        self.userPortrait.setImage(img, for: .normal)
                    }
                }
            }
        }
        
        if followed == nil {
            guard AuthenticationManager.shared.isAuthenticated else {
                followed = false
                return
            }
            RequestManager.requestJsonWithDecodableResponse(type: FollowedTopic.self, webPath: .checkIfFollowedTopic, webParameters: .checkIfFlowedTopic(user: ConfigurationManager.shared.myUserID!, topicID: topicID)) {[weak self] result in
                DispatchQueue.main.async {
                    switch result {
                    case .success( _):
                        self?.followed = true
                    case .failure( _):
                        self?.followed = false
                    }
                }
                
            }
        }

    }
}

struct TopicCellViewModel {
    let topic: Topic
    var topicUser: User?
}

