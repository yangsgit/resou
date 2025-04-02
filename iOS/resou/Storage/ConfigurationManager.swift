import Foundation

class ConfigurationManager {
    static var shared = ConfigurationManager()
    
    enum ConfigurationKey: String {
        case jwt
        case userID
        case profileImage
        case userName
        case email
    }
    
    static var getMyself: User {
        let myself = ConfigurationManager.shared
        return User(ID: myself.getValue(key: .userID) as! Int,
                    Name: myself.getValue(key: .userName) as? String ?? "",
                    Email: myself.getValue(key: .email) as! String,
                    Portrait: myself.getValue(key: .profileImage) as? String
        )
    }
    
    var getMyself: User {
        return User(ID: self.getValue(key: .userID) as! Int,
                    Name: self.getValue(key: .userName) as? String ?? "",
                    Email: self.getValue(key: .email) as! String,
                    Portrait: self.getValue(key: .profileImage) as? String
        )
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
