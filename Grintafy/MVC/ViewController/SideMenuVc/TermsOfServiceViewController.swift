//
//  TermsOfServiceViewController.swift
//  Grintafy
//
//  Created by OSX on 07/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import WebKit

class TermsOfServiceViewController: BaseViewController {

    @IBOutlet weak var webViewTerms: WKWebView!
    
    @IBOutlet weak var lblTopTitle: UILabel!
    var isFromLogin = false
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        
        if isFromLogin {
        
            lblTopTitle.text = "TermsAndConditions".localized
        }
        let request = URLRequest(url: URL(string: isFromLogin ? APIConstants.termsCondition : APIConstants.termsOfServices)!)
        
        webViewTerms.load(request)
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        
        if isFromLogin {
            
            if #available(iOS 13.0, *) {
                let tag = 3848245

                let keyWindow = UIApplication.shared.connectedScenes
                    .map({$0 as? UIWindowScene})
                    .compactMap({$0})
                    .first?.windows.first
                
                if let statusBar = keyWindow?.viewWithTag(tag) {
                    statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                } else {
                    let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                    let statusBarView = UIView(frame: height)
                    statusBarView.tag = tag
                    statusBarView.layer.zPosition = 999999
                    statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                    keyWindow?.addSubview(statusBarView)
                    
                }

            }else{
            
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            }
        
            
        }
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        
        super.viewDidDisappear(animated)
        
        if isFromLogin {
            
            if #available(iOS 13.0, *) {
                    let tag = 3848245

                    let keyWindow = UIApplication.shared.connectedScenes
                        .map({$0 as? UIWindowScene})
                        .compactMap({$0})
                        .first?.windows.first
                    
                    if let statusBar = keyWindow?.viewWithTag(tag) {
                        statusBar.backgroundColor = .clear
                    } else {
                        let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                        let statusBarView = UIView(frame: height)
                        statusBarView.tag = tag
                        statusBarView.layer.zPosition = 999999
                        statusBarView.backgroundColor = .clear
                        keyWindow?.addSubview(statusBarView)
                        
                    }

                }else{
                
                UIApplication.shared.statusBarStyle = .lightContent
                let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
                statusBar.backgroundColor = .clear
                }
            
        }
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}
