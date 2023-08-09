
import UIKit

class HotTopicViewController: UIViewController {
    
    override func viewDidLoad() {
        let button =  UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: 100, height: 40)
        button.backgroundColor = .red
        button.setTitle("每日", for: .normal)
        button.addTarget(self, action: #selector(clickOnButton), for: .touchUpInside)
        navigationItem.titleView = button
    }
    
    @objc func clickOnButton() {
        print("button tapped")
    }
}
