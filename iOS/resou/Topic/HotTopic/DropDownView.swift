import UIKit

class DropDownView: UIView {
    let button: UIButton = {
        let button =  UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: 100, height: 40)
        button.backgroundColor = .white
        button.setTitle("Button", for: .normal)
        button.addTarget(DropDownView.self, action: #selector(clickOnButton), for: .touchUpInside)
        return button
    }()
    
    @objc func clickOnButton() {
    }
}
