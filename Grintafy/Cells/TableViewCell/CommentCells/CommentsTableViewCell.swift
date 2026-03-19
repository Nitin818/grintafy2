//
//  CommentsTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 12/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import  EZSwiftExtensions
import ActiveLabel
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SDWebImage


protocol CommentsTableViewCellDelegate: AnyObject {
    func openCommentDetails(comment: CommentList?, indexPath: IndexPath?, shouldOpenKeyboard: Bool)
    func deleteCommentReply (indexPath : IndexPath?, replyId: String?)
}

class CommentsTableViewCell: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var trailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblTimeSince: UILabel!
    @IBOutlet weak var imageViewUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblComment: ActiveLabel!
    @IBOutlet weak var btnDelete: UIButton!
    @IBOutlet weak var btnReplyy: UIButton?
    @IBOutlet weak var btnReply: UIButton?
    @IBOutlet weak var buttonLikes: UIButton!
    @IBOutlet var buttonLikeReplies: [UIButton]!
    @IBOutlet weak var viewMainImage: UIView!
    @IBOutlet weak var imageViewAttachment: UIImageView!
    @IBOutlet weak var imageViewAttachmentHeightConstraint: NSLayoutConstraint! //150
    @IBOutlet weak var imgViewGif: UIImageView!
    
    
    // MARK: - Properties
    var indexPath: IndexPath?
    var modelComment : CommentList?
    weak var delegate : CommentsTableViewCellDelegate?
    let disposeBag = DisposeBag()
    var reloadCell: (() -> Void)?
    var selectedHideShowReply = "0"
    var likeDislikeCallBack: ((Bool)->Void)?
    var likeDislikeReplyCallBack: ((Bool,Int)->Void)?
    
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        
        lblUserName.textAlignment = L102Language.isRTL ? .right : .left
        setUpTheme()
        imageViewUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblComment.enabledTypes = [.mention, .url,.hashtag]
        
        // Attach a block to be called when the user taps a user handle
        lblComment.handleMentionTap { [weak self] (handle) in
            guard let arrTaggUser = self?.modelComment?.tagedUsers  else {return}
            print(arrTaggUser)
            
            for model in arrTaggUser {
                
                let str = handle.replacingOccurrences(of: "@", with: "")
                
                if str == model.tagedUserName {
                    
                    self?.openOtherUserProfile(userId : model.tagedId)
                }
            }
            
            NSLog("User handle \(handle) tapped")
        }
        
        lblComment.handleHashtagTap { [weak self] (handle) in
            
            debugPrint("tapped on #tag -",handle)
            
       /*     let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        self.lblComment.handleURLTap { [weak self] (url) in
            self?.openLinkInBrowser(url: url.absoluteString)
        }
        
        
        if L102Language.isRTL {
            
            lblComment.textAlignment = .right
        } else {
            
            lblComment.textAlignment = .left
            
        }
        
        imageViewUser?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile(userId: self?.modelComment?.userId)
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewUser?.image = nil
        imageViewUser?.imageData = nil
        
    }
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imageViewUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnReplyy?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        btnReply?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        
        btnDelete.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_delete_white") : #imageLiteral(resourceName: "ic_delete"), for: .normal)
        
        themeService.rx
        //                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
        //                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblComment.rx.textColor))
            .disposed(by: self.disposeBag)
    }
    
    //MARK: - Configure CommentTableView Cell
    
    func configureCommentCell (model : CommentList , indexPath : IndexPath) {
        
        self.indexPath = indexPath
        self.modelComment = model
        
        imageViewUser.data = model
        imageViewUser.image = model.gender == "female" ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = model.userImage, let imgUrl = URL(string: imageUrl) {
            imageViewUser.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imageViewUser.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            imageViewUser.shield = model.shield
            imageViewUser.isFemale = model.gender == "female"
        }
        viewMainImage?.isHidden = true
        if  model.commentMedia?.original ?? "" != "" {
            if let mediaImageData = model.commentMedia?.original{
                if mediaImageData.contains("gif") || mediaImageData.contains("GIF"){
                    imageViewAttachmentHeightConstraint?.constant = 96
                    imageViewAttachment?.isHidden = true
                    imgViewGif?.isHidden = false
                    imgViewGif?.loadImageWithUrl(with: URL(string: model.commentMedia?.original ?? ""))
                }else{
                    imageViewAttachment?.loadImageWithUrl(with: URL(string: model.commentMedia?.original ?? ""))
                    imageViewAttachment?.isHidden = false
                    imgViewGif?.isHidden = true
                    imageViewAttachmentHeightConstraint?.constant = 150
                }
            }
            viewMainImage?.isHidden = false
        }
        
      
        lblUserName.text = model.userName
        lblComment.text  = model.comment
        buttonLikes.setTitle("\(model.commentLike as? CVarArg ?? "0") \("Likes".localized)", for: .normal)
        let existUser = checkLikeDislike(likeCommentUser: model.likedCommentUsers ?? [])
        buttonLikes.isSelected = existUser
        
        if L102Language.isRTL {
            buttonLikes.contentEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 10)
            buttonLikes.imageEdgeInsets = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 0)
        }
        
        getTimeDifference(model: model)
        
        //        trailingConstraint?.constant = btnDelete.isHidden ? 24 : 16
    }
    

}
// MARK: - Action
extension CommentsTableViewCell {
    @IBAction func relpyButtonAction(_ sender: UIButton) {
        sender.isUserInteractionEnabled = false
        delegate?.openCommentDetails(comment: modelComment, indexPath: indexPath, shouldOpenKeyboard: true)
        sender.isUserInteractionEnabled = true
    }
   
    @IBAction func actionLikes(_ sender: UIButton) {
        if sender == buttonLikes {
            likeDislikeCallBack?(buttonLikes.isSelected)
        } else {
            likeDislikeReplyCallBack?(sender.isSelected,sender.tag - 10)
        }
    }
}

// MARK: - Custom Methods
extension CommentsTableViewCell {
    
    func checkLikeDislike(likeCommentUser:[String]) -> Bool {
        var isExistUser = false
        for commentUser in likeCommentUser {
            if commentUser == (UserSingleton.shared.loggedInUser?.data?._id ?? "") {
                isExistUser = true
                break
            }
        }
        return isExistUser
    }

    // open Other User Profile
    
    func openOtherUserProfile(userId : String?){
        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen
        
        ez.topMostVC?.presentVC(navigationController)
      //  ez.topMostVC?.pushVC(vc)
        
        //        self.delegate?.openOtherUserProfiles(userId: id)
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
    
    // MARK: - getTimeDifference
    
    func getTimeDifference(model : CommentList?) {
        
        let date = model?.commentedOn?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    // func get Time Difference
    
    func offsetTimeCalculation (offset : Double , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
            //        case .month:
            //            self.timeSet(time: Int(offset).toString + " " + "LabelTitle.Month".localized)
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
    
    func timeSet(time : String?) {
        
        lblTimeSince.text = time
        lblTimeSince.textAlignment = L102Language.isRTL ? .left : .right
    }
}
