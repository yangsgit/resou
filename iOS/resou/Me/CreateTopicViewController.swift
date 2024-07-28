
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
        guard let topic = topicTextField.text else {
            return
        }
        guard let content = contentTextView.text else { return }
        
        var dict = [UIImage: String]()
        var imageIDs = [String]()
        if let p1 = image1.image {
            dict[p1] = LocalStorageManager.generateImageID()
            imageIDs.append(dict[p1]!)
        }
        if let p2 = image2.image {
            dict[p2] = LocalStorageManager.generateImageID()
            imageIDs.append(dict[p2]!)
        }
        if let p3 = image3.image {
            dict[p3] = LocalStorageManager.generateImageID()
            imageIDs.append(dict[p3]!)
        }
        if let p4 = image4.image {
            dict[p4] = LocalStorageManager.generateImageID()
            imageIDs.append(dict[p4]!)
        }
        
        if let userID = ConfigurationManager.shared.getValue(key: .userID) as? String {
            RequestManager.uploadImage(userID: userID, images: dict) { error, response in
                if error != nil {
                    //alert
                }else {
                    //uploaded
                    let images = imageIDs.joined(separator: ",")
                    RequestManager.loadData(webPath: .createTopic(userID: userID, images: images, Topic: topic, Content: content)) { error, responseDict in
                        print(responseDict)
                    }
                }
            }
        }
        
        
    }
}
