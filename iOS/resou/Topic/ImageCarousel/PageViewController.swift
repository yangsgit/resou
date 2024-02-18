//
//  PageViewController.swift
//  resou
//
//  Created by Yang Li on 12/27/23.
//

import UIKit

class PageViewController: UIViewController {

    @IBOutlet weak var imageView: UIImageView!
    var currentIndex: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    static func instantiate(image: UIImage?, index: Int) -> PageViewController
    {
        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "PageViewController") as! PageViewController
        vc.imageView.image = image
        vc.currentIndex = index
        return vc
    }
    
}

