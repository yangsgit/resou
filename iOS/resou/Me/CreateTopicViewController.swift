
import Foundation
import UIKit

class CreateTopicViewController: UIViewController {
    @IBOutlet weak var topicTextField: UITextField!
    
    @IBOutlet weak var image1: UIImageView!
    @IBOutlet weak var image2: UIImageView!
    @IBOutlet weak var image3: UIImageView!
    @IBOutlet weak var image4: UIImageView!
    
    @IBOutlet weak var contentTextView: UITextView!
    
    var imagePicker: ImagePickerManager?
    
    override func viewDidLoad() {
        self.imagePicker = ImagePickerManager(viewController: self, imageHandler: nil)
        image1.contentMode = .scaleAspectFit
        image2.contentMode = .scaleAspectFit
        image3.contentMode = .scaleAspectFit
        image4.contentMode = .scaleAspectFit

    }
    
    @IBAction func tapPhoto1(_ sender: UIButton) {
        imagePicker?.showActionSheet(title: nil, message: nil)
        imagePicker?.imageHandler = { [weak self] image in
            self?.image1.image = image
        }
    }
    
    @IBAction func tapPhoto2(_ sender: UIButton) {
        imagePicker?.showActionSheet(title: nil, message: nil)
        imagePicker?.imageHandler = { [weak self] image in
            self?.image2.image = image
        }
    }
    
    @IBAction func tapPhoto3(_ sender: UIButton) {
        imagePicker?.showActionSheet(title: nil, message: nil)
        imagePicker?.imageHandler = { [weak self] image in
            self?.image3.image = image
        }
    }
    
    @IBAction func tapPhoto4(_ sender: UIButton) {
        imagePicker?.showActionSheet(title: nil, message: nil)
        imagePicker?.imageHandler = { [weak self] image in
            self?.image4.image = image
        }
    }
    
    @IBAction func createTopic(_ sender: UIBarButtonItem) {
        let topic = topicTextField.text
        
        let p1 = image1.image
        let p2 = image2.image
        let p3 = image3.image
        let p4 = image4.image
        
        let content = contentTextView.text
    }
}
