
import UIKit

class HotTopicViewController: UIViewController {
    
    
    private var titleButton: UIButton = {
        let button =  UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: 100, height: 40)
        button.backgroundColor = .red
        button.setTitle("今日", for: .normal)
        button.setImage(UIImage(named: "arrow-down"), for: .normal)
        button.semanticContentAttribute = .forceRightToLeft
        button.imageView?.contentMode = .scaleAspectFit
        button.imageEdgeInsets = UIEdgeInsets(top: 30, left: 150, bottom: 30, right: 150)
        return button
    }()
        
    override func viewDidLoad() {
        titleButton.addTarget(self, action: #selector(clickOnButton), for: .touchUpInside)
        navigationItem.titleView = titleButton
    }
    
    private var narrowDown: Bool = true {
        didSet {
            let downImage = UIImage(named: "arrow-down")
            let upImage = UIImage(named: "arrow-up")
            if narrowDown {
                titleButton.setImage(downImage, for: .normal)
            }else {
                titleButton.setImage(upImage, for: .normal)
            }
        }
    }

    @objc func clickOnButton() {
        narrowDown = !narrowDown
    }
}
