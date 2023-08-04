//
//  CSGuidanceVC.swift
//  chastar
//
//  Created by Yang Li on 3/13/19.
//  Copyright © 2019 Yang Li. All rights reserved.
//

import UIKit

class CSGuidanceVC: UIViewController, UIScrollViewDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print(scrollView.frame)
        print(scrollView.bounds)
        configScrollView()
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        get {
            return .portrait
        }
    }
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var pageControl: UIPageControl!
    
    @IBAction func completeGuide(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
    
    
    func configScrollView() {
        scrollView.contentSize.width = scrollView.bounds.width * 4
        var imageViewFrame = CGRect(x:0, y:0, width:0, height:0)
        imageViewFrame.size = self.scrollView.bounds.size
        
        for index in 1...4{
            let x = self.scrollView.bounds.size.width * CGFloat(index - 1)
            let imageView = UIImageView(frame: CGRect(x: x, y: 0, width: scrollView.bounds.width, height: scrollView.bounds.height))
            imageView.contentMode = .scaleAspectFit
            imageView.isOpaque = true
            imageView.image = UIImage(named: "intro\(index)")
            self.scrollView.addSubview(imageView)
        }
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        self.pageControl.currentPage = Int(scrollView.contentOffset.x / scrollView.bounds.width)
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
