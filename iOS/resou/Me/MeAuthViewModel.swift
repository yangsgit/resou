import Foundation
import UIKit

class MeAuthViewModel {
    let authenticationManager = AuthenticationManager.shared
    let configurator = ConfigurationManager()
    var portraitImageID: String {
        guard let myuserID = ConfigurationManager.shared.myUserID else { return "" }
        let myPortraitID = "portrait" + "." + String(myuserID)
        return myPortraitID
    }
    
    var profileImage: UIImage? {
        return LocalStorageManager.getImage(imageID: portraitImageID)
    }
    func logout() {
        authenticationManager.logout()
    }
    
    
    func storeAndUploadPortraitImagePicked(image: UIImage) {
        
        RequestManager.uploadImage(images: [image: portraitImageID]) {[weak self]error, dict in
            if error != nil {
                print("Failed to upload image \(error!.description)")
            }
            else {
                RequestManager.requestDecodableWithDecodableResponse(type: User.self, webPath: .updatePortrait(portraitID: self!.portraitImageID), webParameters: nil) { result in
                    switch result {
                    case .success(let user):
                        print(user ?? "success")
                    case .failure(let err):
                        print(err)
                    }
                }
            }
        }
        let _ = LocalStorageManager.saveImageToLocal(image: image, with: portraitImageID)
    }
}
