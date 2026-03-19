//
//  ExtensionFeedViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/08/20.
//  Copyright © 2020 com.example. All rights reserved.
//



import UIKit
import EZSwiftExtensions
import SideMenu

enum ENUM_TAG_TYPE:String{
    case hash = "#"
    case mention = "@"
}

extension FeedViewController:UITextViewDelegate{
    
    func setupTextView(textView:ReadMoreTextView) {
        
        textView.delegate = self
        textView.resolveHashTags2(forceDarkMode: true)
        
        if let constraint = (textView.constraints.filter{$0.firstAttribute == .height}.first) {
            constraint.constant = ^textView.contentSize.height
        }
        
        textView.isScrollEnabled = false
      
        textView.font = UIFont(name: AppFontName.normal.get(), size: 14.0)

        textView.attributedReadMoreText = NSAttributedString(string: "", attributes: [NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) ,NSAttributedString.Key.font:UIFont(name: AppFontName.bold.get(), size: 14.0)!])
        textView.attributedReadLessText = NSAttributedString(string: "", attributes: [NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) ,NSAttributedString.Key.font:UIFont(name: AppFontName.bold.get(), size: 14.0)!])

        textView.textAlignment = L102Language.isRTL ? .right : .left
        
        textView.isSelectable = true
        
        textView.onSizeChange = { [weak self] (size) in

            debugPrint("size changed")
            self?.readmoreTapped = true

            ez.runThisAfterDelay(seconds: 2) {
                self?.readmoreTapped = false
            }

        }
       
        
        self.view.layoutIfNeeded()
        
    }
    
    func detectHashMentionAlert(tagType:String,tag:String){
        
        debugPrint("******** \(tagType)-\(tag)")
    /*    let tagtype1 = ENUM_TAG_TYPE(rawValue: ^tagType)
        let vc = StoryboardScene.Home2.searchViewController.instantiate()
        vc.searchText = tagtype1 == .mention ? tag : tagType + tag
        vc.fromTag = tagtype1
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
        
        (SideMenuManager.default.leftMenuNavigationController)?.enableSwipeToDismissGesture = false*/

    }
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        // check for our fake URL scheme hash:helloWorld
        
        if readmoreTapped{
            readmoreTapped = false
            return true
        }
        
        
        switch URL.scheme {
            
        case "hash" :
            
            if let tag = URL.absoluteString.replacingOccurrences(of: "\(^URL.scheme):", with: "").removingPercentEncoding{
                
                detectHashMentionAlert(tagType: "#", tag: tag)
            }
            
        case "mention" :
            
            if let tag = URL.absoluteString.replacingOccurrences(of: "\(^URL.scheme):", with: "").removingPercentEncoding{
                
                detectHashMentionAlert(tagType: "@", tag: tag)
            }
            
        default:
            
            print("just a regular url")
            
        }
        
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
            
            _ = appDelegate.application(UIApplication.shared, open: URL, options: [:])
            
            return false
            
        }
        
        return true
        
    }
    
    func textView(_ textView: UITextView, shouldInteractWith textAttachment: NSTextAttachment, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        return false
    }
    
}
