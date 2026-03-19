//
//  TeamOfTheWeekMonthCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/17/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ActiveLabel
import SDWebImage

class TeamOfTheWeekMonthCell: BaseFeedTableViewCell {
    
    @IBOutlet weak var topPositionConstraint: NSLayoutConstraint!
    @IBOutlet var xAlignConstraintCDM: NSLayoutConstraint!
    @IBOutlet var xAlignConstraintRAM: NSLayoutConstraint!
    @IBOutlet weak var buttonFilter: UIButton!
    @IBOutlet weak var viewTeamCard: UIView!
    @IBOutlet var imgViewbg: UIImageView!
    @IBOutlet var lblTitle: UILabel!
    @IBOutlet var imgGK: GrintafyPlayerCardImageView!
    @IBOutlet var imgCB1: GrintafyPlayerCardImageView!
    @IBOutlet var imgCB2: GrintafyPlayerCardImageView!
    @IBOutlet var imgLB: GrintafyPlayerCardImageView!
    @IBOutlet var imgRB: GrintafyPlayerCardImageView!
    @IBOutlet var imgCDM: GrintafyPlayerCardImageView!
    @IBOutlet var imgLW: GrintafyPlayerCardImageView!
    @IBOutlet var imgRAM: GrintafyPlayerCardImageView!
    @IBOutlet var imgRW: GrintafyPlayerCardImageView!
    @IBOutlet var imgST1: GrintafyPlayerCardImageView!
    @IBOutlet var imgST2: GrintafyPlayerCardImageView!
    @IBOutlet var imgVwLogo: UIImageView!

    var isFromElite = false
    var selectedAgeGroup = [Int]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if (L102Language.isRTL){
            xAlignConstraintCDM?.constant -= 12
            xAlignConstraintRAM?.constant = 12
            topPositionConstraint.constant = 12
        }
        
        viewStackViewSecondComment.isHidden = true
        lcSecondCommentHieght.constant = 24.0
        
        imgVwLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_logo_home_tom_new") : #imageLiteral(resourceName: "ic_logo_elite")
        
        imgGK.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgCB1.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgCB2.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgLB.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRB.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgCDM.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgLW.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRAM.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRW.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgST1.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgST2.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//        btnPostLike.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "Path") : #imageLiteral(resourceName: "ic_like_unselected")), for: .normal)
//        btnPostLike.borderColor = #colorLiteral(red: 0.9411764706, green: 0.1882352941, blue: 0.1882352941, alpha: 1)
//        btnPostLike.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "like_red_unselected") : #imageLiteral(resourceName: "ic_like_unselected")), for: .normal)
//        btnPostLike.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_selected") : #imageLiteral(resourceName: "ic_like_selected")), for: .selected)
        
//        btnPostLike.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_new") : #imageLiteral(resourceName: "ic_like_feeds_white"), for: .normal)
//        btnPostLike.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_active_feeds_new") : #imageLiteral(resourceName: "ic_like_active_feeds_white"), for: .selected)

        
        btnPostLike.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "Path") : #imageLiteral(resourceName: "ic_like_unselected")), for: .normal)
        btnPostLike.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_selected") : #imageLiteral(resourceName: "ic_like_selected")), for: .selected)

        btnPostComment.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "Group") : #imageLiteral(resourceName: "ic_messages_feed")), for: .normal)
        btnPostShare.setImage((AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_share-1") : #imageLiteral(resourceName: "ic_share")), for: .normal)

        addTapGesturesOnImages()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let lines = lblCommentUser1?.calculateMaxLines()
        self.btnReadMore1?.isHidden = ^lines <= 1
        let lines2 = lblCommentUser2?.calculateMaxLines()
        self.btnReadMore2?.isHidden = ^lines2 <= 1
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        btnReadMore1?.isHidden = true
        btnReadMore2?.isHidden = true
        self.setNeedsLayout()
    }
    
    func configureFeedCell (model : Feeds , indexpath : IndexPath , isForMonth: Bool) {
        self.modelFeeds = model
        btnLoadPrevious.isHidden = ^model.comments < 3
        setUpPlayers()
        imgViewbg.image = isForMonth ? R.image.rectangle_expand_green() : R.image.rectangle_epand_grey()
        
        if isFromElite{
            self.buttonFilter.isHidden = false
        }else{
            self.buttonFilter.isHidden = false
        }
        
        self.buttonFilter.tag = indexpath.row
        
        lblTitle.text = isForMonth ? "TEAM OF THE\nMONTH".localized : "TEAM OF THE\nWEEK".localized
        
        viewBottomPostDes.isHidden = false
        
        btnPostLike.isSelected = ^model.isLikedPost
        lblImagePostTypeDescription.text = L102Language.isRTL ? model.textFeedAr : model.textFeed
        lblImagePostTypeDescription.textAlignment = L102Language.isRTL ? .right : .left
        
        //        // Comment Portion & Like Remain Same
        if let likes = model.likes?.toString , let comment = model.comments?.toString , let commentModel = model.commentList {
            
            if let likeCount = likes.toInt() , let commentCount = comment.toInt() {
                
                if likeCount < 2 {
                    lblLikeCount?.text = likes + " " + "LabelTitle.like".localized
                    
                }else {
                    
                    lblLikeCount?.text = likes + " " + "LabelTitle.likes".localized
                }
                
                if commentCount < 2 {
                    
                    lblCommentCount?.text = comment + " " + "LabelTitle.comment".localized
                    
                }else {
                    
                    lblCommentCount?.text = comment + " " + "LabelTitle.comments".localized
                }
            }
            
            
            if commentModel.count == 0 {
                
                viewCommentSection?.isHidden = true
                
            }else {
                
                viewCommentSection?.isHidden = false
                
                var tag = 0
                for model in  commentModel {
                    
                    if (tag == 0) {
                        imageViewCommentUser1.data = model.userIdObject
                        imageViewCommentUser1?.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                        imageViewCommentUser1.shield = ^model.userIdObject?.shield
                        imageViewCommentUser1.isFemale = ^model.userIdObject?.isFemale
                        lblCommentUserName1?.text = model.userName
                        lblCommentUser1?.text = model.comment
                        let lines = lblCommentUser1?.calculateMaxLines()
                        self.btnReadMore1?.isHidden = ^lines <= 1
                        lcSecondCommentHieght.constant = 24.0
                        viewStackViewSecondComment.isHidden = true
                        
                    }else {
                        lcSecondCommentHieght.constant = 24.0
                        viewStackViewSecondComment.isHidden = false
                        imageViewCommentUser2.data = model.userIdObject
                        imageViewCommentUser2?.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                        imageViewCommentUser2.shield = ^model.userIdObject?.shield
                        imageViewCommentUser2.isFemale = ^model.userIdObject?.isFemale
                        lblCommentUserName2?.text = model.userName
                        lblCommentUser2?.text = model.comment
                        
                        
                        let lines = lblCommentUser2?.calculateMaxLines()
                        self.btnReadMore2?.isHidden = ^lines <= 1
                    }
                    tag += 1
                }
            }
        }
    }
    
    func likeCountUpdate(selected: Bool) {
        let count = ^modelFeeds?.likes
        if count < 2 {
            lblLikeCount?.text = "\(count)" + " " + "LabelTitle.like".localized
        } else {
            lblLikeCount?.text = "\(count)" + " " + "LabelTitle.likes".localized
        } 
    }
    
    func addTapGesturesOnImages() {
        imgGK.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .gk)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgCB1.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .cb)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgCB2.addTapGesture(action: { [weak self] (gesture) in
            if let players = self?.playersFor(position: .cb), players.count >= 2, let player = players.last {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgLB.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .lb)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgRB.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .rb)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgCDM.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .cdm)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgLW.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .lw)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgRAM.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .cam)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgRW.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .rw)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgST1.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .st)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgST2.addTapGesture(action: { [weak self] (gesture) in
            if let players = self?.playersFor(position: .st), players.count >= 2, let player = players.last {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
    }
    
    
    @IBAction func btnActionFilter(_ sender: Any) {
        
        delegate?.actionFilterBtnPressed(senderTag: (sender as AnyObject).tag)
        //        let topRatingsFilterVC: TopRatingsFilterVC = StoryboardScene.SideMenu.topRatingsFilterVC.instantiate()
        //        pushVC(topRatingsFilterVC)
        
        //        let vc = self.storyboard.instantiateViewController(withIdentifier: "TopRatingsFilterVC") as! TopRatingsFilterVC
        //        vc.selectedAgeGroup = self.selectedAgeGroup
        //        vc.selectedCityId = self.selectedCityId
        //        vc.arrCityListing = self.arrCityListing
        //        vc.delegate = self
        //        self.navigationController?.pushViewController(vc, animated: true)
        
        
        
        //        UtilityFunctions.showActionSheetWithStringButtons(buttons: Arrays.playerGroups.get()) { [weak self](buttonTitle) in
        //
        //            let arr  = Arrays.playerGroups.get()
        //            switch buttonTitle{
        //            case arr[0]:
        //                //Under  13
        //                self?.selectedAgeGroup = 13
        //
        //                print(0)
        //            case arr[1]:
        //                //Under 14
        //                self?.selectedAgeGroup = 14
        //                print()
        //            case arr[2]:
        //                //Under 15
        //                self?.selectedAgeGroup = 15
        //                print()
        //            case arr[3]:
        //                //Under 16
        //                self?.selectedAgeGroup = 16
        //                print()
        //            case arr[4]:
        //                //Under 17
        //                self?.selectedAgeGroup = 17
        //                print()
        //            case arr[5]:
        //                //Under 18
        //                self?.selectedAgeGroup = 18
        //                print()
        //            case arr[6]:
        //                //Under 19
        //                self?.selectedAgeGroup = 19
        //                print()
        //            case arr[7]:
        //                self?.selectedAgeGroup = 20
        //            case arr[8]:
        //                //Under 20 - 25
        //                self?.selectedAgeGroup = 25
        //                print()
        //            case arr[9]:
        //                // Under 25 - Senior
        //                self?.selectedAgeGroup = 26
        //                print()
        //            case arr[10]:
        //                // Show all
        //                self?.selectedAgeGroup = 0
        //                print(0)
        //            default:
        //                break
        //            }
        //           self?.setUpPlayers()
        //        }
    }
    
    func checkGroup(player:JoinedPosition,imgView:UIImageView){
        let playerAge = player.dob?.stringToFullDateFormat()
        let year = playerAge?.yearDifference
        let month = playerAge?.monthDifference
        guard let months = month,let years = year else {return}
        
        let fraction:Double = (Double(^months)/Double(^years))/12.0
        //print("Present Age",years,months)
        for ageGroup in selectedAgeGroup{
            if ageGroup == 13{
                if years <= ageGroup {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        return
                    }else if years < ageGroup{
                        imgView.isHidden = false
                        return
                    }
                }else{
                    imgView.isHidden = true
                }
            }else if ageGroup == 0{
                imgView.isHidden = false
            }else if ageGroup == 2024{
                if ^years <= ageGroup && ^years >= 20 {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        return
                    }else if years < ageGroup{
                        imgView.isHidden = false
                        return
                    }else{
                        imgView.isHidden = true
                    }
                }else{
                    imgView.isHidden = true
                }
            }else if ageGroup == 24{
                if years >= 24{
                    imgView.isHidden = false
                    return
                }else{
                    imgView.isHidden = true
                }
            }else{
                if ^years <= ageGroup && ^years >= ageGroup - 1 {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        return
                    }else if years < ageGroup{
                        imgView.isHidden = false
                        return
                    }else{
                        imgView.isHidden = true
                    }
                }else{
                    imgView.isHidden = true
                }
            }
        }
        
    }
    
    func setUpPlayers() {
        if let player = playersFor(position: .gk)?.first {
            
            imgGK.data = player
            setPlayerImage(imgView: imgGK, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgGK.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgGK)
            self.imgGK?.shield = ^player.shield
            self.imgGK?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0){
                imgGK.isHidden = true
            }else{
                imgGK.isHidden = false
            }
            imgGK.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .cb)?.first {
            
            imgCB1.data = player
            setPlayerImage(imgView: imgCB1, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgCB1.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgCB1)
            self.imgCB1?.shield = ^player.shield
            self.imgCB1?.isFemale = ^player.isFemale

        } else {
            
            if !selectedAgeGroup.contains(0){
                imgCB1.isHidden = true
            }else{
                imgCB1.isHidden = false
            }
            imgCB1.image = R.image.ic_question()
        }
        
        if let players = playersFor(position: .cb), players.count >= 2, let player = players.last {
            
            imgCB2.data = player
            setPlayerImage(imgView: imgCB2, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0){
                imgCB2.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgCB2)
            self.imgCB2?.shield = ^player.shield
            self.imgCB2?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0){
                imgCB2.isHidden = true
            }else{
                imgCB2.isHidden = false
            }
            
            imgCB2.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .lb)?.first {
            
            imgLB.data = player
            setPlayerImage(imgView: imgLB, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgLB.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgLB)
            self.imgLB?.shield = ^player.shield
            self.imgLB?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0){
                imgLB.isHidden = true
            }else{
                imgLB.isHidden = false
            }
            imgLB.image = R.image.ic_question()
            
        }
        
        if let player = playersFor(position: .rb)?.first {
            
            imgRB.data = player
            setPlayerImage(imgView: imgRB, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgRB.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgRB)
            self.imgRB?.shield = ^player.shield
            self.imgRB?.isFemale = ^player.isFemale

            
        } else {
            if !selectedAgeGroup.contains(0) {
                imgRB.isHidden = true
            }else{
                imgRB.isHidden = false
            }
            imgRB.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .cdm)?.first {
            
            imgCDM.data = player
            setPlayerImage(imgView: imgCDM, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgCDM.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgCDM)
            self.imgCDM?.shield = ^player.shield
            self.imgCDM?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0){
                imgCDM.isHidden = true
            }else{
                imgCDM.isHidden = false
            }
            imgCDM.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .lw)?.first {
            
            imgLW.data = player
            setPlayerImage(imgView: imgLW, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0){
                imgLW.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgLW)
            self.imgLW?.shield = ^player.shield
            self.imgLW?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0) {
                imgLW.isHidden = true
            }else{
                imgLW.isHidden = false
            }
            imgLW.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .cam)?.first {
            
            imgRAM.data = player
            setPlayerImage(imgView: imgRAM, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgRAM.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgRAM)
            self.imgRAM?.shield = ^player.shield
            self.imgRAM?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0) {
                imgRAM.isHidden = true
            }else{
                imgRAM.isHidden = false
            }
            imgRAM.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .rw)?.first {
            
            imgRW.data = player
            setPlayerImage(imgView: imgRW, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0) {
                imgRW.isHidden = true
            }
            checkGroup(player: player, imgView: imgRW)
            self.imgRW?.shield = ^player.shield
            self.imgRW?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0){
                imgRW.isHidden = true
            }else{
                imgRW.isHidden = false
            }
            imgRW.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .st)?.first {
            
            imgST1.data = player
            setPlayerImage(imgView: imgST1, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            if !selectedAgeGroup.contains(0){
                imgST1.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgST1)
            self.imgST1?.shield = ^player.shield
            self.imgST1?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0){
                imgST1.isHidden = true
            }else{
                imgST1.isHidden = false
            }
            imgST1.image = R.image.ic_question()
        }
        
        if let players = playersFor(position: .st), players.count >= 2, let player = (players[1] as? JoinedPosition) {
            imgST2.data = player
            setPlayerImage(imgView: imgST2, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            
            if !selectedAgeGroup.contains(0){
                imgST2.isHidden = true
            }
            
            checkGroup(player: player, imgView: imgST2)
            self.imgST2?.shield = ^player.shield
            self.imgST2?.isFemale = ^player.isFemale

        } else {
            if !selectedAgeGroup.contains(0) {
                
                imgST2.isHidden = true
            }else{
                
                imgST2.isHidden = false
            }
            imgST2.image = R.image.ic_question()
        }
    }
    
    func playersFor(position: PositionsEn) -> [JoinedPosition]? {
        return modelFeeds?.team?.filter() { $0.position?.primary?.codeEn == position.rawValue }
    }
    
    func setPlayerImage(imgView: GrintafyPlayerCardImageView?, urlStr: String?,isFemale:Bool?) {
        imgView?.image = ^isFemale ? #imageLiteral(resourceName: "ic_girl_placeholder") : #imageLiteral(resourceName: "ic_place_holder")
        imgView?.imageData = nil
        if let img = urlStr, let imgUrl = URL(string : img) {
            imgView?.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imgView?.loadImageWithUrl(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
        }
    }
    
    // open Other User Profile
    func openOtherUserProfile(userId : String?){
        guard let id = userId else {return}
        
        /*
         let navigationController = UINavigationController.init()
         navigationController.isNavigationBarHidden = true
         
         let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
         vc.otherUserId = id
         vc.modalPresentationStyle = .fullScreen
         navigationController.viewControllers = [vc]
         navigationController.modalPresentationStyle = .fullScreen
         ez.topMostVC?.presentVC(navigationController)

         */
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func getCardImage() -> UIImage{
        buttonFilter.isHidden = true
        let cardImage = viewTeamCard?.captureImage() ?? UIImage()
        //        if isFromElite{
        buttonFilter.isHidden = false
        //        }
        return cardImage
    }
}
