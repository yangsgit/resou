//
//  BlogTableViewCell.swift
//  resou
//
//  Created by Yang Li on 12/22/23.
//

import UIKit

class BlogTableViewCell: UITableViewCell {

    @IBOutlet weak var content: UILabel!
    
    @IBOutlet weak var image1: UIButton!
    @IBOutlet weak var image2: UIButton!
    @IBOutlet weak var image3: UIButton!
    @IBOutlet weak var image4: UIButton!
    
    @IBAction func imageBtn1(_ sender: UIButton) {
    }
    @IBAction func imageBtn2(_ sender: UIButton) {
    }
    @IBAction func imageBtn3(_ sender: UIButton) {
    }
    @IBAction func imageBtn4(_ sender: UIButton) {
    }
    
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    
    func render(model: BlogCellMode) {
        self.content.text = model.content
        
        if model.images.isEmpty {
            imageHeight.constant = 0
        }else {
            imageHeight.constant = 80
        }
        
        if let i1 = model.images.first {
            image1.setBackgroundImage(UIImage(named: i1), for: .normal)
        }
        if model.images.indices.contains(1) {
            image1.setBackgroundImage(UIImage(named: model.images[1]), for: .normal)
        }
        if model.images.indices.contains(2) {
            image1.setBackgroundImage(UIImage(named: model.images[2]), for: .normal)
        }
        if model.images.indices.contains(3) {
            image1.setBackgroundImage(UIImage(named: model.images[3]), for: .normal)
        }
    }
}

struct BlogCellMode {
    let title: String
    let content: String
    let images: [String]
    
    init(model: Blog) {
        title = model.Title
        content = model.Content
        images = model.Images?.components(separatedBy: " ") ?? []
    }
}
