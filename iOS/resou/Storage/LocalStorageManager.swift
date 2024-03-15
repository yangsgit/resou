//
//  FileStorageManager.swift
//  chastar
//
//  Created by Yang Li on 3/24/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

class LocalStorageManager {
    // MARK: -File Persistence
    static func saveImageAtDocumentsDirectory(image : UIImage, with imageID: String) -> Bool {
        let fileManager = FileManager.default
        let paths = (NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString).appendingPathComponent(imageID)
        let fixedImage = fixOrientation(img: image)
        let imageData = fixedImage.jpegData(compressionQuality: 0.25)
        return fileManager.createFile(atPath: paths as String, contents: imageData, attributes: nil)
    }
    
    static func saveImageAndGenerateID(image: UIImage) -> String? {
        let id = Date().timeIntervalSinceReferenceDate.description
        let fileManager = FileManager.default
        let paths = (NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString).appendingPathComponent(id)
        let fixedImage = fixOrientation(img: image)
        let imageData = fixedImage.jpegData(compressionQuality: 0.25)
        if fileManager.createFile(atPath: paths as String, contents: imageData, attributes: nil) {
            return id
        } else {
            NSLog("Error: failed to save file")
            return nil
        }
    }
    
    static func saveImagesAndGenerateIDs(images: [UIImage]) -> [String] {
        return images.map{
            Self.saveImageAndGenerateID(image: $0) ?? "Failed to save image"
        }
    }
    
    static func generateImageID() -> String {
        return Date().timeIntervalSinceReferenceDate.description
    }
        
    static func getImage(imageID: String, completionHandler: @escaping (UIImage?) -> Void) {
        let fileManager = FileManager.default
        let imagePath = (NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString).appendingPathComponent(imageID)
        DispatchQueue.main.async {
            if fileManager.fileExists(atPath: imagePath){
                completionHandler(UIImage(contentsOfFile: imagePath))
            }
        }
    }
    
    static func getImage(imageID: String) -> UIImage? {
        let fileManager = FileManager.default
        let imagePath = (NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString).appendingPathComponent(imageID)
        if fileManager.fileExists(atPath: imagePath) {
            return UIImage(contentsOfFile: imagePath)
        }
        return nil
    }
        
    static func deleteImageAtDocumentsDirectory(imageID: String) {
        let fileManager = FileManager.default
        let imagePath = (NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as NSString).appendingPathComponent(imageID)
        if fileManager.fileExists(atPath: imagePath){
            do {
                try fileManager.removeItem(atPath: imagePath)
            }catch{
                print("error: \(error)")
            }
        }else{
            print("No Image")
        }
    }
    
    private static func fixOrientation(img: UIImage) -> UIImage {
        if (img.imageOrientation == .up) {
            return img
        }
        UIGraphicsBeginImageContextWithOptions(img.size, false, img.scale)
        let rect = CGRect(x: 0, y: 0, width: img.size.width, height: img.size.height)
        img.draw(in: rect)
        
        let normalizedImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return normalizedImage
    }
}
