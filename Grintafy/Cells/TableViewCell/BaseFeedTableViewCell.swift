//
//  BaseFeedTableViewCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/24/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ActiveLabel

enum TimeType: String {
    case second = "second"
    case minute = "minute"
    case hour   = "hour"
    case day    = "day"
    case month  = "month"
    case year  = "year"
}

protocol FeedsCellDelegate: class {
    func actionPostLikeCommentAndShare(indexpath : IndexPath? , tag : Int?)
    func actionViewProfile(id : String?)
    func actionVideo(url : URL?)
    func deletePost (indexPath : IndexPath? , type : String)
    func actionViewMore(model:Advertisement)
    func actionFilterBtnPressed(senderTag: Int?)
}

extension FeedsCellDelegate {
    func actionVideo(url : URL?) {
    }
    
    func deletePost (indexPath : IndexPath? , type : String) {
    }
    func actionPostLikeCommentAndShare(indexpath : IndexPath? , tag : Int?){}
    func actionViewProfile(id : String?){}
    func actionFilterBtnPressed(senderTag: Int?){}
    func actionViewMore(model:Advertisement){}

    
}

class BaseFeedTableViewCell: UITableViewCell {

    @IBOutlet var imageViewCommentUser1: GrintafyPlayerCardImageView!
    @IBOutlet var imageViewCommentUser2: GrintafyPlayerCardImageView!
    
  
    @IBOutlet weak var lblCommentUserName1: UILabel?
    @IBOutlet weak var lblCommentUserName2: UILabel?
    @IBOutlet weak var lblCommentUser1: ActiveLabel?
    @IBOutlet weak var lblCommentUser2: ActiveLabel?
    @IBOutlet weak var viewCommentSection: UIView?
    @IBOutlet weak var lcSecondCommentHieght: NSLayoutConstraint!
    @IBOutlet weak var viewStackViewSecondComment: UIStackView!
    @IBOutlet weak var lblCommentCount: UILabel?
    @IBOutlet weak var lblLikeCount: UILabel?
    @IBOutlet weak var viewBottomPostDes: UIView!
    @IBOutlet weak var btnPostLike: UIButton!
    @IBOutlet weak var btnPostComment: UIButton!
    @IBOutlet weak var btnPostShare: UIButton!
    @IBOutlet weak var lblImagePostTypeDescription: ActiveLabel!
    @IBOutlet var btnLoadPrevious: UIButton!
    @IBOutlet var btnReadMore1: UIButton?
    @IBOutlet var btnReadMore2: UIButton?
    @IBOutlet weak var lblSizePlaceholder1: UILabel?
    @IBOutlet weak var lblSizePlaceholder2: UILabel?
    
    weak var delegate : FeedsCellDelegate?
    var selectedIndexPath : IndexPath?
    var modelFeeds : Feeds?
    var isInWaiting = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblSizePlaceholder1?.isHidden = true
        lblSizePlaceholder2?.isHidden = true
        lblCommentUser2?.enabledTypes = [.mention, .url]
        lblCommentUser1?.enabledTypes = [.mention, .url]
//        imageViewCommentUser2?.image = #imageLiteral(resourceName: "ic_place_holder")
        lblCommentUserName2?.text = ""
        lblCommentUser2?.text = ""
        viewStackViewSecondComment.isHidden = true
        lcSecondCommentHieght.constant = 0
        
        // comment section
        // Attach a block to be called when the user taps a user handle
        lblCommentUser1?.handleMentionTap { [weak self] (handle) in
            
            guard let arrTaggUser = self?.modelFeeds?.commentList?[0].tagedUsers else {return}
            print(arrTaggUser)
            
            for model in arrTaggUser {
                
                let str = handle.replacingOccurrences(of: "@", with: "")
                
                if str == model.tagedUserName {
                    self?.delegate?.actionViewProfile(id : model.tagedId)
                    break
                }
            }
            
            NSLog("User handle \(handle) tapped")
        }
        
        lblCommentUser1?.handleHashtagTap { [weak self] (handle) in
          
            
            debugPrint("tapped on #tag -",handle)
            
        /*    let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        self.lblCommentUser1?.handleURLTap { [weak self] (url) in
            self?.openLinkInBrowser(url: url.absoluteString)
        }
        
        // Attach a block to be called when the user taps a user handle
        lblCommentUser2?.handleMentionTap { [weak self] (handle) in
            
            guard let arrTaggUser = self?.modelFeeds?.commentList?[1].tagedUsers else {return}
            print(arrTaggUser)
            
            for model in arrTaggUser {
                
                let str = handle.replacingOccurrences(of: "@", with: "")
                
                if str == model.tagedUserName {
                    self?.delegate?.actionViewProfile(id : model.tagedId)
                    break
                }
            }
            NSLog("User handle \(handle) tapped")
        }
        
        lblCommentUser2?.handleHashtagTap { [weak self] (handle) in
          
            
            debugPrint("tapped on #tag -",handle)
            
       /*     let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        self.lblCommentUser2?.handleURLTap { [weak self] (url) in
            self?.openLinkInBrowser(url: url.absoluteString)
        }
        
        // tap gesture on lable CommentCount
        lblCommentCount?.addTapGesture(action: { [weak self] (gesture) in
            self?.delegate?.actionPostLikeCommentAndShare(indexpath: self?.selectedIndexPath, tag: 2)
        })
        
        // tap gesture on lable LikeCount to see Likes listing
        lblLikeCount?.addTapGesture(action: { [weak self] (gesture) in
            self?.delegate?.actionPostLikeCommentAndShare(indexpath: self?.selectedIndexPath, tag: 4)
        })
        
        gestureForViewProfile()
        
//        btnPostLike.imageView?.contentMode = .scaleAspectFit
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
    
        viewBottomPostDes.isHidden = true
        viewCommentSection?.isHidden = true
        imageViewCommentUser1?.imageData = nil
        imageViewCommentUser2?.imageData = nil
    }
    
    //MARK: - Open Browser
    func openLinkInBrowser (url : String) {
        
        var link = "http://"
        
        if url.contains("http") || url.contains("Http") {
            link = url
            
        } else {
            link.append(url)
        }
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        DispatchQueue.main.async(execute: {
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
        })
    }

    //MARK: - Gesture Handler
    func gestureForViewProfile() {
        
        imageViewCommentUser1?.addTapGesture { [weak self] (gesture) in
        
            self?.delegate?.actionViewProfile(id : self?.modelFeeds?.commentList?[0].userIdObject?._id)
        }
        
        imageViewCommentUser2?.addTapGesture { [weak self] (gesture) in
            
            self?.delegate?.actionViewProfile(id : self?.modelFeeds?.commentList?[1].userIdObject?._id)
        }
    }
    
    //MARK: - Likes , Comments
    @IBAction func actionPostLikeCommentAndShare(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() && sender.tag != 2 { // to open comment section - 2 for comment
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if sender.isSelected {
            print("selected")
        }
        
//        if (isInWaiting){
//            return
//        }
//        
//        isInWaiting = true
        
        delegate?.actionPostLikeCommentAndShare(indexpath: selectedIndexPath, tag: sender.tag)
        
        ez.runThisAfterDelay(seconds: 1.2) {
            
            self.isInWaiting = false
            
        }
    }
    
    @IBAction func readMore1Action(_ sender: UIButton) {
        self.delegate?.actionPostLikeCommentAndShare(indexpath: self.selectedIndexPath, tag: 2)
    }
    
    @IBAction func readMore2Action(_ sender: UIButton) {
        self.delegate?.actionPostLikeCommentAndShare(indexpath: self.selectedIndexPath, tag: 2)
    }
    
    @IBAction func actionLoadComments(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() && sender.tag != 2 { // to open comment section - 2 for comment
            Utility.shared.showGuestLoginPopUp()
            return
        }
        delegate?.actionPostLikeCommentAndShare(indexpath: selectedIndexPath, tag: sender.tag)
    }
}


import FaveButton
extension FeedTableViewCell: FaveButtonDelegate {
    
    func faveButton(_ faveButton: FaveButton, didSelected selected: Bool) {
        let img = faveButton.state == .selected ? #imageLiteral(resourceName: "ic_like_selected") : #imageLiteral(resourceName: "ic_like_unselected")
        faveButton.setImage(img, for: faveButton.state)
        likeCountUpdate(selected: faveButton.state == .selected)
        delegate?.actionPostLikeCommentAndShare(indexpath: selectedIndexPath, tag: faveButton.tag)
    }
    
    func faveButtonDotColors(_ faveButton: FaveButton) -> [DotColors]? {
        if faveButton == btnPostLike {
           return faveButton.favColors
        }
        return nil
    }
}
