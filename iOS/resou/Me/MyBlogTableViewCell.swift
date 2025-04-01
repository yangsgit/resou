import UIKit

class MyBlogTableViewCell: UITableViewCell {
    
    @IBOutlet weak var topicLabel: UILabel!
    @IBOutlet weak var blogLabel: UILabel!
    
    @IBOutlet weak var ThumbUpButton: UIButton!
    
    func render(viewModel: MyBlogCellVeiwModel) {
        topicLabel.text = viewModel.topic
        blogLabel.text = viewModel.blog
        ThumbUpButton.setTitle(viewModel.thumbUp, for: .normal)
    }
}

struct MyBlogCellVeiwModel {
    let topic: String
    let blog: String
    let thumbUp: String
}

