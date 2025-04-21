import UIKit

class BlogTableViewCell: UITableViewCell {
    var viewModel: BlogCellViewModel?
    var thumbUpTapped: ((ThumbUp, Bool) -> Void)?
    var showAuthViewController: (() -> Void)?
    
    @IBOutlet weak var content: UILabel!
    
    @IBOutlet weak var userNameLable: UILabel!
    
    @IBOutlet weak var portraitButton: UIButton!
    
    @IBOutlet weak var thumbUpButton: UIButton!
    
    @IBOutlet weak var thumbUpCountLabel: UILabel!
    
    @IBAction func thumbUp(_ sender: UIButton) {
        if !AuthenticationManager.shared.isAuthenticated {
            showAuthViewController?()
            return
        }
        if let vm = viewModel, let myID = ConfigurationManager.shared.myUserID {
            RequestManager.requestJsonWithDecodableResponse(type: Bool.self, webPath: .thumbUpTapped, webParameters: .thumbUpTapped(blogID: vm.blog.ID, userID: myID)) {[weak self] result in
                switch result {
                case .success(let liked):
                    if let l = liked, l {
                        DispatchQueue.main.async {
                            self?.thumbUpButton.setImage(UIImage(named: "like2"), for: .normal)
                            self?.thumbUpTapped?(ThumbUp(UserID: myID, BlogID: vm.blog.ID), true)
                        }
                    }else {
                        DispatchQueue.main.async {
                            self?.thumbUpButton.setImage(UIImage(named: "like1"), for: .normal)
                            self?.thumbUpTapped?(ThumbUp(UserID: myID, BlogID: vm.blog.ID), false)
                        }
                    }
                case .failure(_):
                    self?.thumbUpButton.setBackgroundImage(UIImage(named: "like1"), for: .normal)
                }
            }
        }
    }
    
    func render(model: BlogCellViewModel) {
        self.viewModel = model
        self.userNameLable.text = model.user?.Name
        self.content.text = model.blog.Content
        portraitButton.layer.cornerRadius = 10
        portraitButton.clipsToBounds = true
        self.thumbUpCountLabel.text = model.thumbUpCount > 0 ? String(model.thumbUpCount) : ""
        if model.isThumbUp {
            let image = UIImage(named: "like2")
            self.thumbUpButton.setImage(image, for: .normal)
        }else {
            let image = UIImage(named: "like1")
            self.thumbUpButton.setImage(image, for: .normal)
        }
        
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
    let thumbUpCount: Int
    let isThumbUp: Bool
}
