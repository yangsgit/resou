import UIKit
import Foundation


class CreateBlogViewController: UIViewController {

    var topicID: Int!
    let myUserID = ConfigurationManager.shared.myUserID
    
    @IBOutlet weak var contentTextView: UITextView!
    
    override func viewWillAppear(_ animated: Bool) {
        
        let leftButtonItem = UIBarButtonItem.init(
              title: "取消",
              style: .plain,
              target: self,
              action: #selector(leftButtonAction(sender:))
              )
        self.navigationItem.rightBarButtonItem = leftButtonItem
        
        let rightButtonItem = UIBarButtonItem.init(
              title: "提交",
              style: .plain,
              target: self,
              action: #selector(rightButtonAction(sender:))
              )
        self.navigationItem.rightBarButtonItem = rightButtonItem
        self.contentTextView.addDoneButton(title: "完成", target: self, selector: #selector(textInputDone))
    }
    
    @objc func textInputDone() {
        self.contentTextView.endEditing(true)
    }
    
    @objc func leftButtonAction(sender: UIBarButtonItem) {
        self.dismiss(animated: true)
    }
    
    @objc func rightButtonAction(sender: UIBarButtonItem) {
        guard let myID = myUserID else { return }
        RequestManager.requestDataWithoutResponseData(webPath: .createBlog(userID: myID),
                                webParameters: .createBlog(userID: myID, content: self.contentTextView.text, topicID: topicID, title: nil, images: nil)) {  error in
            if let e = error {
                self.present(CustomAlert.warningAlert(title: "Failed to submit", description: e.description), animated: true)
            }
            self.navigationController?.popViewController(animated: true)
        }
    }
}
