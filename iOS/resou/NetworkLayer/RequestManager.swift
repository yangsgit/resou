
import Foundation
import Alamofire

class RequestManager {
    
    static var jwtHeader: HTTPHeaders? {
        guard let jwt = ConfigurationManager.shared.getValue(key: .jwt) as? String else {
            return nil
        }
        return HTTPHeaders(["Authorization": "Bearer \(jwt)"])
    }
    
    // post
    static func postData(webPath: WebPath, webParameters: WebParameters, completionHandler: @escaping (CustomError?)->()) {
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
    
    // get
    static func loadDecodable<T:Decodable>(type: T.Type, webPath: WebPath, webParameters: WebParameters?, completionHandler: @escaping (Result<T?, CustomError>) -> Void) {
        
        AF.request(webPath.path).responseDecodable(of: T.self) { response in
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
    static func uploadImage(userID: Int, images: [UIImage: String], webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        let imgData = images.map { (key: UIImage, value: String) in
            return (key.jpegData(compressionQuality: 0.5)!, value)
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
                 to: WebPath.uploadImage(userID: userID).path,
                 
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
    
    static func downloadImage(imageID: String, completionHandler: @escaping (UIImage?, CustomError?) -> Void) {
        AF.request(WebPath.,method: .get).response{ response in

          switch response.result {
           case .success(let responseData):
             completionHandler(UIImage(data: responseData!, scale:1), nil)

           case .failure(let error):
              let customErr = CustomError(errorCode: NetworkLayerError.serverError, innerError: error, description: error.localizedDescription)
              completionHandler(nil, customErr)
           }
       }
    }
    
    
    static func loadData(webPath: WebPath, webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        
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
}
