import UIKit

class BlogTableViewCell: UITableViewCell {

    @IBOutlet weak var content: UILabel!
    
    @IBOutlet weak var userNameLable: UILabel!
    
    @IBOutlet weak var portraitButton: UIButton!

    
    func render(model: BlogCellViewModel) {
        self.userNameLable.text = model.user?.Name
        self.content.text = model.blog.Content
        RequestManager.loadImage(id: model.user?.Portrait) { img in
            self.portraitButton.setImage(img, for: .normal)
        }
    }
}

struct BlogCellViewModel {
    let blog: Blog
    let user: User?
}
