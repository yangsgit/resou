import UIKit

class TopicWholeTableViewCell: UITableViewCell {
    
    @IBOutlet weak var topic: UILabel!
    @IBOutlet weak var content: UILabel!
        
    func render(model: Topic) {
        self.topic.text = model.Title
        self.content.text = model.Content
    }
}

struct TopicCellModel {
    let topic: String
    let content: String
    let images: [String]
}

