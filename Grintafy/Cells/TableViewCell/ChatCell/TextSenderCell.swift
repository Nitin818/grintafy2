//
//  TextSenderCell.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ActiveLabel
//import Branch
import BranchSDK

class TextSenderCell: BaseMessageCell {

    //MARK:- Outlets
    @IBOutlet weak var txtMessage: UITextView?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        txtMessage?.delegate = self
        txtMessage?.textContainerInset = .zero
        txtMessage?.textContainer.lineFragmentPadding = 0 //to remove left padding
        txtMessage?.textAlignment = L102Language.isRTL ? .right : .left
        
    }
    
    override func configureCellUI() {
        super.configureCellUI()
        
        if ^item?.tryOut{
            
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
            txtMessage?.text = ^item?.text
        }
        
    }
}

extension TextSenderCell:UITextViewDelegate{
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
//        let myURLString = URL.absoluteString
//
//        do {
//            let myHTMLString = try String(contentsOf: URL, encoding: .utf8)
//            print("HTML : \(myHTMLString)")
//        } catch {
//            print("Error : \(error)")
//        }
        
        
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
            
           _ = appDelegate.application(UIApplication.shared, open: URL, options: [:])
            
            return false
          
        }
        
        return true
    }
    
}
