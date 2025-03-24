
import Foundation
import Alamofire

class RequestManager {
    
    static var jwtHeader: HTTPHeaders? {
        guard let jwt = ConfigurationManager.shared.getValue(key: .jwt) as? String else {
            return nil
        }
        return HTTPHeaders(["Authorization": "Bearer \(jwt)"])
    }
    
    // post json and no response data
    static func requestDataWithoutResponseData(webPath: WebPath, webParameters: WebParameters, completionHandler: @escaping (CustomError?)->()) {
        AF.request(webPath.path, method: webPath.httpMethod, parameters: webParameters.parameters, encoding: JSONEncoding.default, headers: jwtHeader).responseJSON { response in
            debugPrint(response)
            
            switch response.result {
            case .success(let data):
                print(type(of: data))
                completionHandler(nil)
            case .failure(let error):
                let customErr = CustomError(errorCode: NetworkLayerError.serverError, innerError: error, description: error.localizedDescription)
                completionHandler(customErr)
            }
        }
    }
    
    
    // post json and get json data
    static func requestDataWithJsonResponse(webPath: WebPath, webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        AF.request(webPath.path, method: webPath.httpMethod, parameters: webParameters?.parameters, encoding: JSONEncoding.default, headers: jwtHeader).responseJSON { response in
            debugPrint(response)
            
            switch response.result {
            case .success(let data):
                print(type(of: data))
                if let responseData = response.value as? [String: Any] {
                    completionHandler(nil, responseData)
                } else {
                    completionHandler(nil, nil)
                }
            case .failure(let error):
                let customErr = CustomError(errorCode: NetworkLayerError.serverError, innerError: error, description: error.localizedDescription)
                completionHandler(customErr, nil)
            }
        }
    }
    
    // post json get decodable
    static func requestJsonWithDecodableResponse<T:Decodable>(type: T.Type, webPath: WebPath, webParameters: WebParameters? = nil, completionHandler: @escaping (Result<T?, CustomError>) -> Void) {
        AF.request(webPath.path, method: webPath.httpMethod, parameters: webParameters?.parameters, encoding: JSONEncoding.default, headers: jwtHeader).responseDecodable(of: T.self) { response in
            debugPrint(response)
            
            switch response.result {
                case .success(let obj):
                completionHandler(.success(obj))
                case .failure(let error):
                let error = CustomError(errorCode: NetworkLayerError.serverError, innerError: error, description: error.localizedDescription)
                completionHandler(.failure(error))
            }
        }
    }
    
    // get and response decodable
    static func requestDecodableWithDecodableResponse<T:Decodable>(type: T.Type, webPath: WebPath, webParameters: WebParameters?, completionHandler: @escaping (Result<T?, CustomError>) -> Void) {
        
        AF.request(webPath.path, method: webPath.httpMethod, parameters: webParameters?.parameters, headers: jwtHeader).responseDecodable(of: T.self) { response in
            switch response.result {
                case .success(let obj):
                completionHandler(.success(obj))
                case .failure(let error):
                let error = CustomError(errorCode: NetworkLayerError.serverError, innerError: error, description: error.localizedDescription)
                completionHandler(.failure(error))
            }
        }
    }
     
    // upload image
    static func uploadImage(images: [UIImage: String], webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        let imgData = images.map { (key: UIImage, value: String) in
            
            let targetQuality = 50
            var imageData =  key.jpegData(compressionQuality: 1)!
            var arg = 1.0
            if imageData.count > targetQuality {
                arg =  Double(targetQuality) / Double(imageData.count)
            }
            
            let compressedData = key.jpegData(compressionQuality: CGFloat(arg))!
            return(compressedData, value)
        }
        
       AF.upload(multipartFormData: { multipartFormData in
           for (imgData, imgID) in imgData {
               multipartFormData.append(imgData, withName: "images",fileName: imgID, mimeType: "image/jpg")
           }

           if let params = webParameters?.parameters as? [String: String]  {
               for (key, value) in params {
                   multipartFormData.append(key.data(using: String.Encoding.utf8)!, withName: value)
               } //Optional for extra parameters
           }
        },
                 to: WebPath.uploadImage.path,
                 headers: jwtHeader).responseJSON
        { response in
           switch response.result {
           case .success(_):
               let dict = response.value as? [String: Any]
               print("Image upload succeed: \(String(describing: dict))")
               completionHandler(nil, dict)
           case .failure(let encodingError):
               print(encodingError)
               let customErr = CustomError(errorCode: NetworkLayerError.serverError, innerError: response.error, description: encodingError.localizedDescription)
               completionHandler(customErr, nil)
           }
       }
    }
    
    // download image
    static func downloadImage(imageID: String, completionHandler: @escaping (UIImage?, CustomError?) -> Void) {
        // check local first
        if let image = LocalStorageManager.getImage(imageID: imageID) {
            completionHandler(image, nil)
            return
        }
        AF.request(WebPath.downloadImage(imageID: imageID).path, method: .get).response{ response in

          switch response.result {
           case .success(let responseData):
              if let image = UIImage(data: responseData!, scale:1) {
                  let _ = LocalStorageManager.saveImageToLocal(image: image, with: imageID)
                  completionHandler(image, nil)
              }
              completionHandler(nil, nil)
           case .failure(let error):
              let customErr = CustomError(errorCode: NetworkLayerError.serverError, innerError: error, description: error.localizedDescription)
              completionHandler(nil, customErr)
           }
       }
    }
    
    static func loadImage(id: String?, completionHandler: @escaping (UIImage?) -> Void) {
        guard let id = id, !id.isEmpty else {
            completionHandler(nil)
            return
        }
        if let image = LocalStorageManager.getImage(imageID: id) {
            completionHandler(image)
            return
        }
        RequestManager.downloadImage(imageID: id) { image, error in
            if let img = image {
                completionHandler(img)
            }else {
                completionHandler(nil)
                print("Image Download Failed")
            }
        }
    }
}
