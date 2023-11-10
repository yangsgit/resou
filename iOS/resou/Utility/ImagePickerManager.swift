//
//  PhotoPicker.swift
//  chastar
//
//  Created by Yang Li on 3/28/20.
//  Copyright © 2020 Yang Li. All rights reserved.
//

import Foundation
import UIKit

protocol ImagePickerProvider {
    var  viewController: UIViewController? { get }
    var imageHandler: (UIImage) -> Void { get }
}

class ImagePickerManager: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    weak var viewController: UIViewController?
    var imageHandler: (UIImage) -> Void
    
   let imagePickerViewController = UIImagePickerController()
    
    init(viewController: UIViewController, imageHandler: @escaping (UIImage) -> Void) {
        self.viewController = viewController
        self.imageHandler = imageHandler
        super.init()
        imagePickerViewController.delegate = self
    }
    
    func showActionSheet(title: String?, message: String?) {
        let actionSheet = UIAlertController(title: title, message: message, preferredStyle: .actionSheet)
        actionSheet.addAction(UIAlertAction(title: "Camera", style: .default, handler: { (alert:UIAlertAction!) -> Void in
            self.openCamera()
        }))
        actionSheet.addAction(UIAlertAction(title: "album", style: .default, handler: { (alert:UIAlertAction!) -> Void in
            self.openAlbum()
        }))
        actionSheet.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        self.viewController?.present(actionSheet, animated: true, completion: nil)
    }
    
    private func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            imagePickerViewController.sourceType = .camera
            self.viewController?.present(imagePickerViewController, animated: true, completion: nil)
         }
    }
    
    private func openAlbum() {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            imagePickerViewController.delegate = self
            imagePickerViewController.sourceType = .photoLibrary
            self.viewController?.present(imagePickerViewController, animated: true, completion: nil)
        }
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let image = info[.originalImage] as? UIImage  else { return }
        imagePickerViewController.dismiss(animated: true, completion: nil)
        self.imageHandler(image)
    }
}
