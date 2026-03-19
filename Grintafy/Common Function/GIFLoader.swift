//
//  GIFLoader.swift
//  Grintafy
//
//  Created by Sierra 4 on 18/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GIFLoader: NSObject   {
    
    static let shared = GIFLoader()
    var topControllerView = ez.topMostVC?.view
    var loaderContainerView = (UINib(nibName: "GIFLoaderView", bundle: nil).instantiate(withOwner: nil, options: nil)[0] as? GIFLoaderView)
//    let window = UIApplication.shared.keyWindow
    var numberOfLoaders: Int = 0
    
    override init() {
        
        super.init()
        
        var window = UIApplication.shared.windows.filter {$0.isKeyWindow}.first

        
        loaderContainerView?.center = (topControllerView?.center) ?? CGPoint(x: 0, y: 0)
        loaderContainerView?.frame = window?.frame ?? .zero//CGRect(x: 0, y: 0, width: Screen.WIDTH, height: Screen.HEIGHT)
    }

    func showGIFLoaderXib() {
        
        DispatchQueue.main.async {
            
            var window = UIApplication.shared.windows.filter {$0.isKeyWindow}.first
            
            self.numberOfLoaders += 1
            self.loaderContainerView?.imgViewGIf.image = UIImage.gifImageWithName(AppMode.isDarkMode ? "lgog_majdi" : "lgog_majdi_old")
            self.loaderContainerView?.imgViewGIf.startAnimating()
            
            ez.runThisAfterDelay(seconds: 0.005) { [weak self] in
                self?.loaderContainerView?.isHidden = false
            }
            
            guard let loaderContainerView = self.loaderContainerView  else { return }
            
            if (window?.subviews.contains(loaderContainerView) ?? false) {
                window?.bringSubviewToFront(loaderContainerView)
                
            } else {
                
                window?.addSubview(loaderContainerView)
                window?.bringSubviewToFront(loaderContainerView)
            }
            
            loaderContainerView.isHidden = false
            
        }
        
       
    }
    
    func hideGIFLoaderXib() {
        
        DispatchQueue.main.async {
            
            self.numberOfLoaders -= 1
            if self.numberOfLoaders > 0 {
                return
            }
            ez.runThisAfterDelay(seconds: 1.0) { [weak self] in
                self?.loaderContainerView?.isHidden = true
                self?.loaderContainerView?.imgViewGIf.stopAnimating()
                self?.loaderContainerView?.removeFromSuperview()
            }
            
        }
        
       
    }
}
