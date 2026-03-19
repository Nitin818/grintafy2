//
//  MainPageViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/03/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class MainPageViewController: UIPageViewController,UIScrollViewDelegate,UIGestureRecognizerDelegate {
    //
    var scrollView:UIScrollView?
    var orderedViewControllers: [UIViewController] = []
    var increment = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: "PROFILE_FEED"), object: nil, queue: nil) { (notification) in
//
//            if let userInfo = notification.userInfo as? [String:String] {
                
//                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "HIDE_FROM_FEED"), object: nil, userInfo: nil)

/*
                if /self.orderedViewControllers.last?.isKind(of: ProfileViewController.self){
                    self.orderedViewControllers.removeLast()
                }
                
                
                let profileFeedVC1 = StoryboardScene.SideMenu.profileViewController.instantiate()
                profileFeedVC1.isLikeInsta = true
                self.orderedViewControllers.append(profileFeedVC1)
                
                profileFeedVC1.otherUserId = userInfo["userid"]
 */
 
                
//            }
//
//        }
        
//        NotificationCenter.default.addObserver(forName: NSNotification.Name.init(rawValue: "FEED_SWIPE_GESTURE"), object: nil, queue: nil) { (notification) in
//            
//            if let data = notification.userInfo as? [String:Bool]{
//                
//                self.EnablePageController(isEnable: data["value"] ?? false)
//                
//            }
//            
//        }
        
//        NotificationCenter.default.addObserver(forName: NSNotification.Name.init(rawValue: "RELOAD_PAGE"), object: nil, queue: nil) { (notification) in
            
//            DispatchQueue.main.async {
//                
//                let firstViewController = self.orderedViewControllers[2]
//                
//                self.setViewControllers([firstViewController],
//                                        direction: .forward,
//                                        animated: false,
//                                        completion: nil)
//                
//            }
            
            
//        }
        
        delegate = self
        dataSource = self
        
        if (orderedViewControllers.count >= 2){
            
            let firstViewController = orderedViewControllers[1]
            
            setViewControllers([firstViewController],
                               direction: .forward,
                               animated: true,
                               completion: nil)
            
            
            for v in self.view.subviews{
                if v.isKind(of: UIScrollView.self){
                    self.scrollView = (v as! UIScrollView)
                    (v as! UIScrollView).delegate = self
                }
            }
        }
        // Do any additional setup after loading the view.
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        
    }
    
   
    func EnablePageController(isEnable:Bool){
        
        let view = self.view
        for subview in view?.subviews ?? [] {
            if let scrollview = subview as? UIScrollView {
                scrollview.isScrollEnabled = isEnable
                break
            }
        }
        
    }
    
}

extension MainPageViewController: UIPageViewControllerDataSource,UIPageViewControllerDelegate {
    

    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        guard let viewControllerIndex = orderedViewControllers.firstIndex(where: {$0 == viewController}) else {
            return nil
        }
        
        let nextIndex = viewControllerIndex + 1
        let orderedViewControllersCount = orderedViewControllers.count
        
        guard orderedViewControllersCount != nextIndex else {
            return nil
        }
        
        guard orderedViewControllersCount > nextIndex else {
            return nil
        }
        
        return orderedViewControllers[nextIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        
        
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        guard let viewControllerIndex = orderedViewControllers.firstIndex(where: {$0 == viewController}) else {
            return nil
        }
        
        let previousIndex = viewControllerIndex - 1
        
        guard previousIndex >= 0 else {
            return nil
        }
        
        guard orderedViewControllers.count > previousIndex else {
            return nil
        }
        
        return orderedViewControllers[previousIndex]
        
    }
    
    
    
    
}
