//
//  FeedEmptyViewController.swift
//  Grintafy
//
//  Created by admin on 03/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class FeedEmptyViewController: UIViewController {

    @IBOutlet weak var lblSubtitle: UILabel!
    func getBackgroundImage(type:ENUM_FEED_TYPES )-> UIImage?{
        
        switch (type){
            
        case .grintafy,.feedTab:
            
           return UIImage(named: "winner_bg")
            
        case .saff:
            
            return UIImage(named: "video_bg")
        }
        
    }
    
    var type:ENUM_FEED_TYPES = .grintafy
    @IBOutlet weak var imageViewBG: UIImageViewCustom!
    
    override func viewDidLoad() {
        super.viewDidLoad()

          
        imageViewBG.image = getBackgroundImage(type: type)
        
        switch (type){
        case .feedTab:
            lblSubtitle.isHidden = true
        default:
            break
        }
        
        // Do any additional setup after loading the view.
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
