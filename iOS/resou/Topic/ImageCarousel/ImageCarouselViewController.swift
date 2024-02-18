//
//  ImageCarouselViewController.swift
//  resou
//
//  Created by Yang Li on 12/27/23.
//

import UIKit

class ImageCarouselViewController: UIViewController {

    private var pageController: UIPageViewController?
    private var viewModel: ImageCarouselViewModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    private func setupPageController() {
        self.pageController = UIPageViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
        self.pageController?.dataSource = self
        self.pageController?.delegate = self
        self.pageController?.view.backgroundColor = .clear
        self.pageController?.view.frame = CGRect(x: 0,y: 0,width: self.view.frame.width,height: self.view.frame.height)
        self.addChild(self.pageController!)
        self.view.addSubview(self.pageController!.view)
        let initialVC = PageViewController()
        self.pageController?.setViewControllers([initialVC], direction: .forward, animated: true)
        self.pageController?.didMove(toParent: self)
    }
    
}


extension ImageCarouselViewController: UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard viewController is PageViewController else {
                    return nil
                }

        let vc: PageViewController = PageViewController.instantiate(image: viewModel?.preImage, index: viewModel?.preIndex ?? 0)
        return vc
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard viewController is PageViewController else {
            return nil
        }
        let vc: PageViewController = PageViewController.instantiate(image: viewModel?.nextImage, index: viewModel?.nextIndex ?? 0)
        return vc
    }
    
    func presentationCount(for pageViewController: UIPageViewController) -> Int {
        return self.viewModel?.images.count ?? 0
    }
    
    func presentationIndex(for pageViewController: UIPageViewController) -> Int {
        return self.viewModel?.currentIndex ?? 0
    }
}


struct ImageCarouselViewModel {
    let images: [UIImage]
    let currentIndex: Int
    var preImage: UIImage {
        return images[preIndex]
    }
    var nextImage: UIImage {
        return images[nextIndex]
    }
    
    var nextIndex: Int {
        var nextIndex = (currentIndex + 1)
        if nextIndex >= images.count { nextIndex = 0 }
        return nextIndex
    }
    
    var preIndex: Int {
        var preIndex = (currentIndex - 1)
        let lastIndex = images.count - 1
        if preIndex == -1 { preIndex = lastIndex }
        return preIndex >= 0 ? preIndex : 0
    }
}
