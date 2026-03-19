//
//  CommentReplyCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/20/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions
import ActiveLabel
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import SDWebImage


class CommentReplyCell: UITableViewCell {
    @IBOutlet weak var trailingConstraint: NSLayoutConstraint!

    @IBOutlet weak var lblTimeSince: UILabel!
    @IBOutlet weak var imageViewUser: GrintafyPlayerCardImageView?
    @IBOutlet weak var lblUserName: UILabel?
    @IBOutlet weak var lblComment: ActiveLabel?
    @IBOutlet weak var btnDelete: UIButton?
    @IBOutlet var buttonLikeReply: UIButton!
    
    var likeDislikeReplyCallBack: ((Bool,Int)->Void)?
    var indexPath: IndexPath?
    weak var delegate : CommentsTableViewCellDelegate?
    var replyObj: CommentReply? {
        didSet {
            configureCell()
        }
    }
    let disposeBag = DisposeBag()

        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
    //        btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
            
            imageViewUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnDelete?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_delete_white") : #imageLiteral(resourceName: "ic_delete"), for: .normal)
//            btnReplyy?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
//            btnReply?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)

                themeService.rx
    //                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
    //                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//                    .bind({ $0.editProfileButtonTitleColor }, to: ((lblComment?.rx.textColor)!))
                    .disposed(by: self.disposeBag)
            }

    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewUser?.image = nil
        imageViewUser?.imageData = nil
        
    }
    
    override func awakeFromNib() {
        
        super.awakeFromNib()
        setUpTheme()

        lblUserName?.textAlignment = L102Language.isRTL ? .right : .left
        lblComment?.enabledTypes = [.mention, .url,.hashtag]
        
        // Attach a block to be called when the user taps a user handle
        lblComment?.handleMentionTap { [weak self] (handle) in
            guard let arrTaggUser = self?.replyObj?.taggedUsers  else {return}
            print(arrTaggUser)
            
            for model in arrTaggUser {
                
                let str = handle.replacingOccurrences(of: "@", with: "")
                
                if str == model.tagedUserName {
                    
                    self?.openOtherUserProfile(userId : model.tagedId)
                }
            }
            
            NSLog("User handle \(handle) tapped")
        }
        
        lblComment?.handleHashtagTap { [weak self] (handle) in
          
            
            debugPrint("tapped on #tag -",handle)
            
         /*   let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        self.lblComment?.handleURLTap { [weak self] (url) in
            self?.openLinkInBrowser(url: url.absoluteString)
        }
        
        
        if L102Language.isRTL {
            
            lblComment?.textAlignment = .right
        } else {
            
            lblComment?.textAlignment = .left
            
        }
        imageViewUser?.addTapGesture(action: { [weak self] (gesture) in
            self?.openOtherUserProfile(userId: self?.replyObj?.senderData?._id)
        })
        
    }
    
    func configureCell() {
        
        btnDelete?.isHidden = replyObj?.senderData?._id != UserSingleton.shared.loggedInUser?.data?._id
        
        imageViewUser?.data = replyObj?.senderData
        imageViewUser?.image = ^replyObj?.senderData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = replyObj?.senderData?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
            imageViewUser?.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imageViewUser?.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        }
        self.imageViewUser?.shield = ^replyObj?.senderData?.shield
        self.imageViewUser?.isFemale = ^replyObj?.senderData?.isFemale

        lblUserName?.text = replyObj?.senderData?.userName
        lblComment?.text  = replyObj?.reply
        buttonLikeReply.setTitle("\(replyObj?.replyLike as? CVarArg ?? "0") \("Likes".localized)", for: .normal)
        let existUser = checkLikeDislike(likeReplyUser: replyObj?.likedReplyUser ?? [])
        buttonLikeReply.isSelected = existUser
        getTimeDifference(model: replyObj)
        
//        trailingConstraint?.constant = /btnDelete?.isHidden ? 24 : 16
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
    
    @IBAction func deleteReply(_ sender: Any) {
        delegate?.deleteCommentReply(indexPath: indexPath, replyId: replyObj?._id)
    }
    
    @IBAction func actionLikes(_ sender: UIButton) {
        likeDislikeReplyCallBack?(sender.isSelected,((indexPath?.row ?? 0) - 1))
    }
    
    // MARK: - getTimeDifference
    //2021-07-22T07:21:03.280Z
    func getTimeDifference(model : CommentReply?) {

        let date = model?.repliedOn?.stringToFullDateFormat()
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
