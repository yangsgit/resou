
import Foundation
import Alamofire

class RequestManager {
    static func loadData(webPath: WebPath, webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        
        var headers = HTTPHeaders()
        if let jwt = webPath.jwtHeader { headers.add(jwt) }
        AF.request(webPath.path, method: webPath.httpMethod, parameters: webParameters?.parameters, encoding: JSONEncoding.default, headers: headers).responseJSON { response in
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
     
    static func uploadImage(userID: String, images: [UIImage: String], webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        let imgData = images.map { (key: UIImage, value: String) in
            return (key.jpegData(compressionQuality: 0.5)!, value)
        }
       AF.upload(multipartFormData: { multipartFormData in
           
           for (imgData, imgID) in imgData {
               multipartFormData.append(imgData, withName: "images",fileName: imgID, mimeType: "image/jpg")
           }
           
           if let params = webParameters?.parameters as? [String: String]  {
               for (key, value) in params {
                   multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
               } //Optional for extra parameters
           }
        },
        to: WebPath.uploadImage(userID: userID).path).responseJSON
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
}
