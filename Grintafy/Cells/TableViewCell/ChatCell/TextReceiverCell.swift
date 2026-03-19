//
//  TextReceiverCell.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import ActiveLabel
import EZSwiftExtensions

class TextReceiverCell: BaseMessageCell, UITextViewDelegate {
    
    //MARK:- Outlets
    @IBOutlet weak var txtMessage: UITextView?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        txtMessage?.textContainerInset = .zero
        txtMessage?.textContainer.lineFragmentPadding = 0 //to remove left padding
        txtMessage?.textAlignment = L102Language.isRTL ? .right : .left
        txtMessage?.delegate = self
    }
    
    override func configureCellUI() {
        super.configureCellUI()
        
        
        if item?.type == MessageType.links{
            
            var arr:[String]?
            
            if L102Language.isRTL {
                arr = item?.info?.ar?.split("\n")
            }
            else{
                arr = item?.info?.en?.split("\n")
            }
            
            if let arrSplit = arr {
                let attibutedString = NSMutableAttributedString()
                for (indx,item) in arrSplit.enumerated(){
                    
                    if indx == arrSplit.count - 2{
                        
                        let attributes = [NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 18)!,
                                          NSMutableAttributedString.Key.foregroundColor: RatingStarColor.red.colour]
                        let atriString = NSMutableAttributedString(string:item + "\n", attributes: attributes)
                        
                        let _ = atriString.setAsLink(textToFind: item, linkURL: "www.google.com")
                        
                        attibutedString.append(atriString)
                        
                    }
                    else  if indx == arrSplit.count - 1{
                        let attributes = [NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 18)!,
                                          NSMutableAttributedString.Key.foregroundColor: RatingStarColor.red.colour]
                        let atriString = NSMutableAttributedString(string:item + "\n", attributes: attributes)
                        let _ = atriString.setAsLink(textToFind: item, linkURL: "www.apple.com")
                        attibutedString.append(atriString)
                    }
                    else{
                        
                        let attributes = [NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 14)!,
                                          NSMutableAttributedString.Key.foregroundColor: UIColor.black]
                        
                        let atriString = NSAttributedString(string:item + "\n", attributes: attributes)
                        attibutedString.append(atriString)
                    }
                }
                
                txtMessage?.attributedText = attibutedString
                txtMessage?.isSelectable = true
            }
        }else if /item?.tryOut{
            
            let form1Url = URL(string: "https://cdn-assets.grintafy.com/docs/Form+1.pdf")!
            let form2Url = URL(string: "https://cdn-assets.grintafy.com/docs/Form+2.pdf")!
            let form3Url = URL(string: "https://cdn-assets.grintafy.com/docs/Form+3.JPG")!
            
            let form1String = "استمارة تقديم لاعب مستجد"
            let form2String = "نموذج الافصاح و الالتزام"
            let form3String = "نتيجة تحليل كرونا"
            
            
            
            item?.text = item?.text?.replacingOccurrences(of: form1Url.absoluteString, with: form1String)
            item?.text = item?.text?.replacingOccurrences(of: form2Url.absoluteString, with: form2String)
            item?.text = item?.text?.replacingOccurrences(of: form3Url.absoluteString, with: form3String)
            
            debugPrint(^item?.text)
            
            let attributes = [NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 14)!,
                              NSMutableAttributedString.Key.foregroundColor: UIColor.black]
            
            let attributedString = NSMutableAttributedString(string: ^item?.text, attributes: attributes)
            
            
            
            
            let paragraph = NSMutableParagraphStyle()
            paragraph.alignment = L102Language.isRTL ? .right : .left
            
            if let rangeForm1 = item?.text?.range(of: form1String){
                // Set the 'click here' substring to be the link
                attributedString.setAttributes([.link: form1Url,NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 18)!,NSMutableAttributedString.Key.paragraphStyle:paragraph], range: NSRange(rangeForm1, in: ^item?.text))
            }
            if let rangeForm2 = item?.text?.range(of: form2String){
                
                attributedString.setAttributes([.link: form2Url,NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 18)!,NSMutableAttributedString.Key.paragraphStyle:paragraph], range: NSRange(rangeForm2, in: ^item?.text))
            }
            
            if let rangeForm3 = item?.text?.range(of: form3String){
                
                attributedString.setAttributes([.link: form3Url,NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: 18)!,NSMutableAttributedString.Key.paragraphStyle:paragraph], range: NSRange(rangeForm3, in: ^item?.text))
            }
            
            self.txtMessage?.attributedText = attributedString
            self.txtMessage?.isUserInteractionEnabled = true
            self.txtMessage?.isEditable = false
            
            // Set how links should appear: blue and underlined
            self.txtMessage?.linkTextAttributes = [
                .foregroundColor: RatingStarColor.red.colour,
                .underlineStyle: NSUnderlineStyle.single.rawValue
            ]
            
        }else{
            txtMessage?.textColor = .black
            txtMessage?.text = ^item?.text
        }
    }
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        if URL.absoluteString == "www.google.com"{
        //    guard let vc = R.storyboard.myGames.playedGameDetailsViewController() else{return false}
        //    guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return false}
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.isRedirectedFromChat = true
            vc.gameSectionType = .Played
            vc.isRedirectedFromChatToRatePlayer = true
            vc.gameIdFromChat = item?.requestId
            vc.gameId = commonGameId//^item?.gameId?.id
            ez.topMostVC?.pushVC(vc)
            return false
        }
        else if URL.absoluteString == "www.apple.com"{
         //   guard let vc = R.storyboard.myGames.playedGameDetailsViewController() else {return false}
           // guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return false}
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.isRedirectedFromChat = true
            vc.isRedirectedFromChatToRatePlayer = false
//            vc.isOpenVoting = true
            vc.gameSectionType = .Played
            vc.gameIdFromChat = ^item?.requestId
            vc.gameId = commonGameId//^item?.gameId?.id
            ez.topMostVC?.pushVC(vc)
            return false
        }
        
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
            
            _ = appDelegate.application(UIApplication.shared, open: URL, options: [:])
            
            return false
            
        }
        
        return true
        
    }
}

extension NSMutableAttributedString {
    
    public func setAsLink(textToFind:String, linkURL:String) -> Bool {
        
        let foundRange = self.mutableString.range(of: textToFind)
        if foundRange.location != NSNotFound {
            self.addAttribute(NSAttributedString.Key.link, value: linkURL, range: foundRange)
            return true
        }
        return false
    }
}
