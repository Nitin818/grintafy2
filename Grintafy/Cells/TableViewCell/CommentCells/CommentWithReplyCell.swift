//
//  CommentWithReplyCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/20/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import ActiveLabel
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SDWebImage
import EZSwiftExtensions


class CommentWithReplyCell: CommentsTableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var trailingConstraintReply3: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraintReply2: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraintReply1: NSLayoutConstraint!
    @IBOutlet weak var trailingConstraintCommentBy: NSLayoutConstraint!
    @IBOutlet weak var lblReply4: UILabel!
    @IBOutlet weak var lblReply3: UILabel!
    @IBOutlet weak var lblReply2: UILabel!
    @IBOutlet weak var lblReply1: UILabel!
    @IBOutlet var subViewPreviousReplies: UIView?
    @IBOutlet var subViewReply1: UIView?
    @IBOutlet var subViewReply2: UIView?
    @IBOutlet var subViewReply3: UIView?
    @IBOutlet var subViewReply4: UIView?
    @IBOutlet var imageViewsReply: [GrintafyPlayerCardImageView]?
    @IBOutlet var lblNamesReply: [UILabel]?
    @IBOutlet var lblCommentsReply: [ActiveLabel]?
    @IBOutlet var btnsDeleteReply: [UIButton]?
    @IBOutlet weak var imageViewArrowReplies: UIImageView!
    @IBOutlet weak var labelShowHideReplies: UILabel!
    
    // MARK: - Properties
    var replyFirst: CommentReply?
    var replySecond: CommentReply?
    var replyThird: CommentReply?
    var replyFourth: CommentReply?
   
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()
        
        lblNamesReply?.forEach({ (lbl) in
            lbl.textAlignment = L102Language.isRTL ? .right : .left
        })
        
        lblCommentsReply?.forEachEnumerated({ [weak self] (index, label) in
            
            
            label.enabledTypes = [.mention, .url,.hashtag]
            
            label.handleMentionTap { [weak self] (handle) in
                guard ((^self?.modelComment?.replies?.count) > index), let arrTaggUser = self?.modelComment?.replies?[index].taggedUsers  else {return}
                print(arrTaggUser)
                
                for model in arrTaggUser {
                    
                    let str = handle.replacingOccurrences(of: "@", with: "")
                    
                    if str == model.tagedUserName {
                        
                        self?.openOtherUserProfile(userId : model.tagedId)
                    }
                }
                
                NSLog("User handle \(handle) tapped")
            }
            
            label.handleHashtagTap { [weak self] (handle) in
                guard let _ = self else {return}
                
                debugPrint("tapped on #tag -",handle)
                
           /*     let vc = StoryboardScene.Home2.searchViewController.instantiate()
                vc.searchText = handle
                vc.fromTag = .hash
                ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
                
            }
            
            label.handleURLTap { [weak self] (url) in
                self?.openLinkInBrowser(url: url.absoluteString)
            }
        })
        
        
        lblCommentsReply?.forEach({ (label) in
            label.textAlignment = L102Language.isRTL ? .right : .left
        })
        
        imageViewsReply?.first?.addTapGesture(action: { [weak self] (gesture) in
            self?.openOtherUserProfile(userId: self?.replyFirst?.senderData?._id)
        })
        
        imageViewsReply?[1].addTapGesture(action: { [weak self] (gesture) in
            self?.openOtherUserProfile(userId: self?.replySecond?.senderData?._id)
        })
        
        imageViewsReply?[2].addTapGesture(action: { [weak self] (gesture) in
            self?.openOtherUserProfile(userId: self?.replyThird?.senderData?._id)
        })
        
        imageViewsReply?.last?.addTapGesture(action: { [weak self] (gesture) in
            self?.openOtherUserProfile(userId: self?.replyFourth?.senderData?._id)
        })
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewsReply?.forEach({ img in
            img.imageData = nil
            img.image = nil
        })
        
    }
    
    override func configureCommentCell (model : CommentList , indexPath : IndexPath) {
        super.configureCommentCell(model: model, indexPath: indexPath)
        labelShowHideReplies.text = "comments.showreplies".localized
        btnsDeleteReply?.forEach() { $0.isHidden = true }
        
        //show first 3 replies
        guard let replies = model.replies, !replies.isEmpty else {
            repliesHideShow(isHide: true)
            subViewPreviousReplies?.isHidden = true
            return
        }
        
        subViewPreviousReplies?.isHidden = replies.count <= 4
        
        if replies.count >= 4 {
            setupFirstReply(reply: replies[replies.count - 4])
            setupSecondReply(reply: replies[replies.count - 3])
            setupThirdReply(reply: replies[replies.count - 2])
            setupFourthReply(reply: replies.last)
            if replies.count > 4 {
//                let diff = replies.count - 4
//                //                btnPreviousReplies.setTitle("\("View".localized) \(diff) \((diff == 1) ? "more reply".localized : " more replies".localized)", for: .normal)
//
//                imageViewArrowReplies.image = UIImage(systemName: "chevron.down")
//                labelShowHideReplies.text = "comments.showreplies".localized + " (\(diff))"
            }
            
        } else if replies.count >= 3 {
            setupFirstReply(reply: replies[replies.count - 3])
            setupSecondReply(reply: replies[replies.count - 2])
            setupThirdReply(reply: replies.last)
            subViewReply4?.isHidden = true
            //            if replies.count > 3 {
            //                let diff = replies.count - 3
            //                btnPreviousReplies.setTitle("\("View".localized) \(diff) \((diff == 1) ? "more reply".localized : " more replies".localized)", for: .normal)
            //            }
            
        }  else if replies.count == 2 {
            setupFirstReply(reply: replies.first)
            setupSecondReply(reply: replies.last)
            subViewReply3?.isHidden = true
            subViewReply4?.isHidden = true
            
        } else if replies.count == 1 {
            setupFirstReply(reply: replies.last)
            subViewReply2?.isHidden = true
            subViewReply3?.isHidden = true
            subViewReply4?.isHidden = true
        }
        if !(subViewPreviousReplies?.isHidden ?? false) {
            if selectedHideShowReply == "1" {
                let diff = replies.count - 4
                labelShowHideReplies.text = "comments.hidereplies".localized + " (\(diff))"
                imageViewArrowReplies.image = UIImage(systemName: "chevron.up")
                repliesHideShow(isHide: false)
            } else {
                imageViewArrowReplies.image = UIImage(systemName: "chevron.down")
                labelShowHideReplies.text = "comments.showreplies".localized + " (\(replies.count))"
                repliesHideShow(isHide: true)
            }
        }
    }
    
    
    override func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        //        btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
        //        btnPreviousReplies.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        btnsDeleteReply?[0].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_delete_white") : #imageLiteral(resourceName: "ic_delete"), for: .normal)
        btnsDeleteReply?[1].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_delete_white") : #imageLiteral(resourceName: "ic_delete"), for: .normal)
        btnsDeleteReply?[2].setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_delete_white") : #imageLiteral(resourceName: "ic_delete"), for: .normal)
        btnReplyy?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        btnReply?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        btnDelete.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_delete_white") : #imageLiteral(resourceName: "ic_delete"), for: .normal)
        
        //        imageViewUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        themeService.rx
        //                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
        //                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
        //                .bind({ $0.editProfileButtonTitleColor }, to: ((lblCommentsReply?[0].rx.textColor)!))
        //                .bind({ $0.editProfileButtonTitleColor }, to: ((lblCommentsReply?[1].rx.textColor)!))
        //                .bind({ $0.editProfileButtonTitleColor }, to: ((lblCommentsReply?[2].rx.textColor)!))
        //                .bind({ $0.editProfileButtonTitleColor }, to: (lblComment.rx.textColor))
        
            .disposed(by: self.disposeBag)
    }
    
    
}

// MARK: - Action
extension CommentWithReplyCell {
    
    @IBAction func deleteFirstReply(_ sender: Any) {
        self.delegate?.deleteCommentReply(indexPath: self.indexPath, replyId: replyFirst?._id)
    }
    
    @IBAction func deleteSecondReply(_ sender: Any) {
        self.delegate?.deleteCommentReply(indexPath: self.indexPath, replyId: replySecond?._id)
    }
    
    @IBAction func deleteThirdReply(_ sender: Any) {
        self.delegate?.deleteCommentReply(indexPath: self.indexPath, replyId: replyThird?._id)
    }
    
    @IBAction func deleteFourthReply(_ sender: Any) {
        self.delegate?.deleteCommentReply(indexPath: self.indexPath, replyId: replyFourth?._id)
    }
    
    @IBAction func actionShowHideReplies(_ sender: UIButton) {
        if !(subViewPreviousReplies?.isHidden ?? false) {
            reloadCell?()
        }
    }
}

// MARK: - Custom Methods
extension CommentWithReplyCell {
    
    func repliesHideShow(isHide:Bool) {
        subViewReply1?.isHidden = isHide
        subViewReply2?.isHidden = isHide
        subViewReply3?.isHidden = isHide
        subViewReply4?.isHidden = isHide
    }
    
    func setupFirstReply(reply: CommentReply?) {
        subViewReply1?.isHidden = false
        btnsDeleteReply?[0].isHidden = reply?.senderData?._id != UserSingleton.shared.loggedInUser?.data?._id
        buttonLikeReplies?[0].setTitle("\(reply?.replyLike as? CVarArg ?? "0") \("Likes".localized)", for: .normal)
        let userExist = checkLikeDislike(likeReplyUser: reply?.likedReplyUser ?? [])
        buttonLikeReplies?[0].isSelected = userExist
        
        replyFirst = reply
        if let reply1 = reply {
            lblNamesReply?[0].text = reply1.senderData?.userName
            lblCommentsReply?[0].text = reply1.reply
            
            guard let imgView = imageViewsReply?[0] else {return}
            
            imgView.data = reply1.senderData
            imgView.image = R.image.ic_place_holder()
            if let imageUrl = reply1.senderData?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
                imgView.sd_imageIndicator = SDWebImageActivityIndicator.gray
                imgView.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
                imgView.shield = reply1.senderData?.shield
                imgView.isFemale = ^reply1.senderData?.isFemale
            }
        }
        getTimeDifference(model: reply,lbl: lblReply1)
    }
    
    func setupSecondReply(reply: CommentReply?) {
        subViewReply2?.isHidden = false
        btnsDeleteReply?[1].isHidden = reply?.senderData?._id != UserSingleton.shared.loggedInUser?.data?._id
        buttonLikeReplies?[1].setTitle("\(reply?.replyLike as? CVarArg ?? "0") \("Likes".localized)", for: .normal)
        let userExist = checkLikeDislike(likeReplyUser: reply?.likedReplyUser ?? [])
        buttonLikeReplies?[1].isSelected = userExist
        replySecond = reply
        if let reply2 = reply {
            lblNamesReply?[1].text = reply2.senderData?.userName
            lblCommentsReply?[1].text = reply2.reply
            
            guard let imgView = imageViewsReply?[1] else {return}
            
            imgView.data = reply2.senderData
            imgView.image = R.image.ic_place_holder()
            if let imageUrl = reply2.senderData?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
                imgView.sd_imageIndicator = SDWebImageActivityIndicator.gray
                imgView.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
//                imgView.isFemale = false
                imgView.shield = ^reply2.senderData?.shield
                imgView.isFemale = ^reply2.senderData?.isFemale
            }
        }
        getTimeDifference(model: reply,lbl: lblReply2)
    }
    
    func setupThirdReply(reply: CommentReply?) {
        subViewReply3?.isHidden = false
        btnsDeleteReply?[2].isHidden = reply?.senderData?._id != UserSingleton.shared.loggedInUser?.data?._id
        buttonLikeReplies?[2].setTitle("\(reply?.replyLike as? CVarArg ?? "0") \("Likes".localized)", for: .normal)
        let userExist = checkLikeDislike(likeReplyUser: reply?.likedReplyUser ?? [])
        buttonLikeReplies?[2].isSelected = userExist
        replyThird = reply
        if let reply3 = reply {
            lblNamesReply?[2].text = reply3.senderData?.userName
            lblCommentsReply?[2].text = reply3.reply
            
            guard let imgView = imageViewsReply?[2] else {return}
            
            imgView.data = reply3.senderData
            imgView.image = R.image.ic_place_holder()
            if let imageUrl = reply3.senderData?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
                imgView.sd_imageIndicator = SDWebImageActivityIndicator.gray
                imgView.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
                imgView.shield = reply3.senderData?.shield
                imgView.isFemale = ^reply3.senderData?.isFemale
            }
        }
        
        getTimeDifference(model: reply,lbl: lblReply3)
    }
    
    func setupFourthReply(reply: CommentReply?) {
        subViewReply4?.isHidden = false
        btnsDeleteReply?[3].isHidden = reply?.senderData?._id != UserSingleton.shared.loggedInUser?.data?._id
        buttonLikeReplies?[3].setTitle("\(reply?.replyLike as? CVarArg ?? "0") \("Likes".localized)", for: .normal)
        let userExist = checkLikeDislike(likeReplyUser: reply?.likedReplyUser ?? [])
        buttonLikeReplies?[3].isSelected = userExist
        replyFourth = reply
        if let reply3 = reply {
            lblNamesReply?[3].text = reply3.senderData?.userName
            lblCommentsReply?[3].text = reply3.reply
            
            guard let imgView = imageViewsReply?[3] else {return}
            
            imgView.data = reply3.senderData
            imgView.image = R.image.ic_place_holder()
            if let imageUrl = reply3.senderData?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
                imgView.sd_imageIndicator = SDWebImageActivityIndicator.gray
                imgView.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
                imgView.shield = reply3.senderData?.shield
                imgView.isFemale = ^reply3.senderData?.isFemale
            }
        }
        
        getTimeDifference(model: reply,lbl: lblReply4)
    }
    
    func getTimeDifference(model : CommentReply?,lbl:UILabel){
        
        let date = model?.repliedOn?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second,lbl:lbl)
        }
    }
    
    func checkLikeDislike(likeReplyUser:[String]) -> Bool {
        var isExistUser = false
        for replyUser in likeReplyUser {
            if replyUser == (UserSingleton.shared.loggedInUser?.data?._id ?? "") {
                isExistUser = true
                break
            }
        }
        return isExistUser
    }
    
    // func get Time Difference
    
    func offsetTimeCalculation (offset : Double , type : TimeType,lbl:UILabel)  {
        
        switch type {
            
        case .second:
            
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized,lbl:lbl)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute,lbl:lbl)
            }
            
        case .minute:
            
            if (offset < 60 ) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.m".localized,lbl:lbl)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour,lbl:lbl)
            }
            
        case .hour :
            
            if (offset < 24) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.h".localized,lbl:lbl)
                
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day,lbl:lbl)
                
            }
            
        case .day:
            
            if (offset < 30 ) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.day".localized,lbl:lbl)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month,lbl:lbl)
                
            }
            
//        case .month:
//            
//            self.timeSet(time: Int(offset).toString + " " + "LabelTitle.Month".localized,lbl:lbl)
//            
//        }
            
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
    }
    
     func timeSet(time : String?,lbl:UILabel) {
        
        lbl.text = time
        lbl.textAlignment = L102Language.isRTL ? .left : .right
    }
    
}
