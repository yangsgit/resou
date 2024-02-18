//
//  BlogTableViewCell.swift
//  resou
//
//  Created by Yang Li on 12/22/23.
//

import UIKit

class BlogTableViewCell: UITableViewCell {

    @IBOutlet weak var content: UILabel!

    @IBOutlet weak var image1: UIImageView!
    @IBOutlet weak var image2: UIImageView!
    @IBOutlet weak var image3: UIImageView!
    @IBOutlet weak var image4: UIImageView!
    
    @IBAction func imageBtn1(_ sender: UIButton) {
    }
    @IBAction func imageBtn2(_ sender: UIButton) {
    }
    @IBAction func imageBtn3(_ sender: UIButton) {
    }
    @IBAction func imageBtn4(_ sender: UIButton) {
    }
    
    func render(model: BlogCellMode) {
        self.content.text = model.content
        if let i1 = model.images.first {
            image1.image = UIImage(named: i1)
        }
        if model.images.indices.contains(1) {
            image2.image = UIImage(named: model.images[1])
        }
        if model.images.indices.contains(2) {
            image2.image = UIImage(named: model.images[2])
        }
        if model.images.indices.contains(3) {
            image2.image = UIImage(named: model.images[3])
        }
    }
}

struct BlogCellMode {
    let content: String
    let images: [String]
}
