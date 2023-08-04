//
//  CustomError.swift
//  chastar
//
//  Created by Yang Li on 9/20/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation

protocol CustomErrorType: Error {
    var errorCode: NativeErrorCode { get }
    var innerError: Error? { get }
    var description: String { get }
}

protocol NativeErrorCode {
    var description: String { get }
}

struct CustomError: CustomErrorType {
    var errorCode: NativeErrorCode
    var innerError: Error?
    var description: String
}
