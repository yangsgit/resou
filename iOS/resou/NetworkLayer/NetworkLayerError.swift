//
//  NetworkLayerError.swift
//  chastar
//
//  Created by Yang Li on 9/20/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation

enum NetworkLayerError: String, NativeErrorCode {
    case httpRequestError //failed to make request
    case serverError // error responded from server
    case deserializeError //
    
    var description: String {
        switch self {
        case .httpRequestError:
            return "Failed to make http request"
        case .serverError:
            return "Server responded error"
        case .deserializeError:
            return "Failed to decode response"
        }
    }
}
