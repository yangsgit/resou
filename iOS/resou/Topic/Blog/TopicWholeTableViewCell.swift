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
    func render(model: TopicCellModel) {
        self.topic.text = model.topic
        self.content.text = model.content
        if let i0 = model.images.first, let img0 = UIImage(named: i0) {
            imageBtn1.setBackgroundImage(img0, for: .normal)
        }
        if model.images.indices.contains(1), let img1 = UIImage(named: model.images[1]) {
            imageBtn2.setBackgroundImage(img1, for: .normal)
        }
        if model.images.indices.contains(2), let img2 = UIImage(named: model.images[2]) {
            imageBtn3.setBackgroundImage(img2, for: .normal)
        }
        if model.images.indices.contains(3), let img3 = UIImage(named: model.images[3]) {
            imageBtn4.setBackgroundImage(img3, for: .normal)
        }
    }
}

struct TopicCellModel {
    let topic: String
    let content: String
    let images: [String]
}
