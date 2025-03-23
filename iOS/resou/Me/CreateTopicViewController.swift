
import Foundation
import UIKit

class CreateTopicViewController: UIViewController {
    @IBOutlet weak var topicTextField: UITextField!
    @IBOutlet weak var contentTextView: UITextView!
    
    var imagePicker: ImagePickerManager?
    
    override func viewDidLoad() {
    }
    
    @IBAction func createTopic(_ sender: UIBarButtonItem) {
        guard let topic = topicTextField.text else {
            return
        }
        guard let content = contentTextView.text else { return }
        if let userID = ConfigurationManager.shared.getValue(key: .userID) as? Int {
            //uploaded
            RequestManager.requestDataWithJsonResponse(webPath: .createTopic, webParameters: .createTopic(userID: userID, images: "", Topic: topic, Content: content)) { error, responseDict in
                if let err = error {
                    self.present(CustomAlert.warningAlert(title: "Error", description: err.description), animated: true)
                }
                print(responseDict)
            }
        }
    }
}
