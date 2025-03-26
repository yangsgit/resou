import UIKit

class TopicWholeTableViewCell: UITableViewCell {
    
    @IBOutlet weak var topic: UILabel!
    @IBOutlet weak var content: UILabel!
    @IBOutlet weak var userPortrait: UIButton!
    @IBOutlet weak var userName: UILabel!
    
    @IBOutlet weak var followTopicButton: UIButton!
    
    func render(viewModel: TopicCellViewModel) {
        followTopicButton.layer.cornerRadius = 10
//        followTopicButton.layer.borderWidth = 1
//        followTopicButton.layer.borderColor = UIColor.black.cgColor
        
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
    }
}

struct TopicCellViewModel {
    let topic: Topic
    var topicUser: User?
}

