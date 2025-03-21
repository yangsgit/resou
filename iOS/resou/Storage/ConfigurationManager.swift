//
//  ConfigurationManager.swift
//  chastar
//
//  Created by Yang Li on 9/9/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation

class ConfigurationManager {
    static var shared = ConfigurationManager()
    
    enum ConfigurationKey: String {
        case jwt
        case userID
        case profileImage
    }
    
    var myUserID: Int? {
        return self.getValue(key: .userID) as? Int
    }
    
    func getValue(key: ConfigurationKey) -> Any? {
        guard let value = self.configurationDictionary.value(forKey: key.rawValue) else {
               return nil
           }
           return value
    }
    
    func setValue(key: ConfigurationKey, value: Any?) -> Bool {
        let dic = self.configurationDictionary
        dic.setValue(value, forKey: key.rawValue)
        let success = dic.write(toFile: configurationPath, atomically: true)
        if !success { NSLog("failed to save plist")}
        return success
    }
    
    private var configurationPath: String {
        let documentDirectory = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as String
        return documentDirectory + "/Configuration.plist"
    }
    
    private var configurationDictionary: NSDictionary {
        let documentDirectory = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as String
        let path = documentDirectory + "/Configuration.plist"
        let fileManager = FileManager.default
        if !fileManager.fileExists(atPath: path) {
            NSDictionary(dictionary:["jwt": ""]).write(toFile: path, atomically: true)
        }
        return NSMutableDictionary(contentsOfFile: path)!
    }
}
