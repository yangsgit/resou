import UIKit

class TopicWholeTableViewCell: UITableViewCell {
    
    @IBOutlet weak var topic: UILabel!
    @IBOutlet weak var content: UILabel!
    @IBOutlet weak var userPortrait: UIButton!
    @IBOutlet weak var userName: UILabel!
    
    func render(viewModel: TopicCellViewModel) {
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

