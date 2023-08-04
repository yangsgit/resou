//
//  NetworkManager.swift
//  chastar
//
//  Created by Yang Li on 6/21/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation

class RequestManager {
    static func loadData(webPath: WebPath, webParameters: WebParameters? = nil, completionHandler: @escaping (CustomError?,[String: Any]?)->()) {
        AF.request(webPath.path, method: webPath.httpMethod, parameters: webParameters?.parameters).responseJSON { response in

            guard let statusCode = response.response?.statusCode else {
                completionHandler(CustomError(errorCode: NetworkLayerError.httpRequestError, innerError: response.error, description: "Failed to make http request"), nil)
                return
            }
            if statusCode >= 200 && statusCode < 400 {
                if let responseData = response.value as? [String: Any] {
                    completionHandler(nil, responseData)
                } else {
                    completionHandler(nil, nil)
                }
            } else {
                var errorDescription: String =  "Unknow error from server"
                if let dic = response.value as? [String: Any], let message = getErrorMessage(responseValue: dic) {
                    errorDescription = message
                }
                let customErr = CustomError(errorCode: NetworkLayerError.serverError, innerError: response.error, description: errorDescription)
                completionHandler(customErr, nil)
            }
        }
    }
     
    
    static func loadDecodable<A:Decodable>(webPath: WebPath, webParameters: WebParameters?, completionHandler: @escaping (CustomError?, A?) -> ()) {
        AF.request(webPath.path).responseDecodable(of: A.self) { response in
            
            if let status = response.response?.statusCode {
                switch status {
                case 200:
                    print("request success")
                default:
                    let error = CustomError(errorCode: NetworkLayerError.serverError, innerError: nil, description: "error with response status: \(status)")
                    completionHandler(error, nil)
                    return
                }
            }
            
            if let obj = response.value {
                completionHandler(nil, obj)
            } else {
                let error = CustomError(errorCode: NetworkLayerError.deserializeError, innerError: nil, description: "Failed to deserialize data")
                completionHandler(error, nil)
            }
        }
    }
    
    static func getErrorMessage(responseValue: [String: Any]) -> String? {
        if let error = responseValue["error"] as? String {
            return error // this error is difined by developer
        }
        // this error is from django exception handler
        return responseValue.compactMap({ (key, value) -> String in
            return "\(key):\(value)"
        }).joined(separator: ";")
    }
}
