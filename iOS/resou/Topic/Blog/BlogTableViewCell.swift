import UIKit

class BlogTableViewCell: UITableViewCell {

    @IBOutlet weak var content: UILabel!
    
    @IBOutlet weak var userNameLable: UILabel!
    
    @IBAction func profileThumbnail(_ sender: UIButton) {
    }
    
    func render(model: BlogCellMode) {
        self.content.text = model.content
    }
}

struct BlogCellMode {
    let title: String?
    let content: String
    let images: [String]
    
    init(model: Blog) {
        title = model.Title
        content = model.Content
        images = model.Images?.components(separatedBy: " ") ?? []
    }
}
