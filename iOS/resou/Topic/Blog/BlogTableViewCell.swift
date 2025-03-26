import UIKit

class BlogTableViewCell: UITableViewCell {

    @IBOutlet weak var content: UILabel!
    
    @IBOutlet weak var userNameLable: UILabel!
    
    @IBOutlet weak var portraitButton: UIButton!
    
    func render(model: BlogCellViewModel) {
        self.userNameLable.text = model.user?.Name
        self.content.text = model.blog.Content
        portraitButton.layer.cornerRadius = 10
        portraitButton.clipsToBounds = true
        DispatchQueue.global(qos: .background).async {
            RequestManager.loadImage(id: model.user?.Portrait) { image in
                DispatchQueue.main.async {
                    if let img = image {
                        self.portraitButton.setImage(img, for: .normal)
                    }else {
                        self.portraitButton.setImage(UIImage(named: "portrait"), for: .normal)
                    }
                }

            }
        }
    }
}

struct BlogCellViewModel {
    let blog: Blog
    let user: User?
}
