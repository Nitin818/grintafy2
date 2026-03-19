//
//  PrivacyPolicyViewController.swift
//  Grintafy
//
//  Created by OSX on 07/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import WebKit

class PrivacyPolicyViewController: BaseViewController {

   

    @IBOutlet weak var webViewPrivacy: WKWebView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        

        let request = URLRequest(url: URL(string: APIConstants.privacyTermsUrl)!)
        
        webViewPrivacy.load(request)
      
//        webViewPrivacy.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
}
