//
//  ImageSenderCell.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//
    
import UIKit
import ActiveLabel

class ImageSenderCell: BaseMessageCell {

    @IBOutlet weak var imgView: UIImageView?
    @IBOutlet weak var txtMessage: UITextView?
    @IBOutlet weak var btnPlay: UIButton?
    @IBOutlet weak var imgVideoIcon: UIImageView?
    
    var thumbUrlStr: String?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        txtMessage?.delegate = self
        txtMessage?.textContainerInset = .zero
        txtMessage?.textContainer.lineFragmentPadding = 0 //to remove left padding
        txtMessage?.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    override func configureCellUI() {
        super.configureCellUI()
    
        txtMessage?.text = ^item?.text
        imgVideoIcon?.isHidden = item?.type != .video
        
        txtMessage?.textContainerInset = (^item?.text).isEmpty ? .zero : UIEdgeInsets(top: 19, left: 0, bottom: 8, right: 0)
        
        imgView?.image = nil
        if item?.type == .video {
            imgView?.loadImageWithUrl(with: URL(string : ^item?.video?.thumbnail), placeholderImage: nil, options: .highPriority, completed: nil)
        } else {
            if let img = item?.image?.original , let thumb =  item?.image?.thumbnail {
                thumbUrlStr = thumb
                let imgUrl = URL(string : img)
                let thumbUrl = URL(string : thumb)
                
                imgView?.loadImageWithUrl(with: thumbUrl, placeholderImage: nil, options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                    if self?.thumbUrlStr == url?.absoluteString {
                        self?.imgView?.loadImageWithUrl(with: imgUrl, placeholderImage: image, options: .highPriority, completed: nil)
                    }
                })
            }
        }
    }
    
    @IBAction func playBtnAction() {
        if item?.type == .video {
            let url = (item?.localMediaUrl != nil) ? item?.localMediaUrl : URL(string: ^item?.video?.original)
            delegate?.playVideo(url: url)
        } else {
            delegate?.showImageViewer(original: item?.image?.original, thumbnail: item?.image?.original, refernceView: self, thumbnailImg: imgView?.image, caption: item?.text)
        }
    }
}

extension ImageSenderCell:UITextViewDelegate{
    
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
