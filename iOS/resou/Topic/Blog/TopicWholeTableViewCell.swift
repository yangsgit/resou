import UIKit

class TopicWholeTableViewCell: UITableViewCell {
    
    @IBOutlet weak var topic: UILabel!
    @IBOutlet weak var content: UILabel!
    
    @IBOutlet weak var imageBtn1: UIButton!
    @IBOutlet weak var imageBtn2: UIButton!
    @IBOutlet weak var imageBtn3: UIButton!
    @IBOutlet weak var imageBtn4: UIButton!
    
    @IBAction func imageBtn1(_ sender: UIButton) {
    }
    @IBAction func imageBtn2(_ sender: UIButton) {
    }
    @IBAction func imageBtn3(_ sender: UIButton) {
    }
    @IBAction func imageBtn4(_ sender: UIButton) {
    }
        
    @IBOutlet weak var imageStackHeight: NSLayoutConstraint!
    
    func render(model: Topic) {
        self.topic.text = model.Title
        self.content.text = model.Content
        
        if let images = model.Images, !images.isEmpty {
            imageStackHeight.constant = 80
            let imageStrings = images.components(separatedBy: "")
            if let i0 = imageStrings.first, let img0 = UIImage(named: i0) {
                imageBtn1.setBackgroundImage(img0, for: .normal)
            }
            if imageStrings.indices.contains(1), let img1 = UIImage(named: imageStrings[1]) {
                imageBtn2.setBackgroundImage(img1, for: .normal)
            }
            if imageStrings.indices.contains(2), let img2 = UIImage(named: imageStrings[2]) {
                imageBtn3.setBackgroundImage(img2, for: .normal)
            }
            if imageStrings.indices.contains(3), let img3 = UIImage(named: imageStrings[3]) {
                imageBtn4.setBackgroundImage(img3, for: .normal)
            }
        }else {
            imageStackHeight.constant = 0
        }
    }
}

struct TopicCellModel {
    let topic: String
    let content: String
    let images: [String]
}

