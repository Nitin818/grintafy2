//
//  FeedTableViewCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ActiveLabel
import SDWebImage
import FaveButton

class FeedTableViewCell: BaseFeedTableViewCell {
    
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var btnViewCount: UIButton!
    @IBOutlet weak var stackViewViewCount: UIStackView!
    @IBOutlet weak var lblViewCount: UILabel!
    @IBOutlet weak var imageViewPostOwner: GrintafyPlayerCardImageView?
    @IBOutlet weak var lblUserName: UILabel?
    @IBOutlet weak var lblPostTypeAndLocation: UILabel?
    
    @IBOutlet weak var viewTopPostDes: UIView!
    @IBOutlet weak var lblPostTimeSince: UIButton?
    
    
    @IBOutlet weak var lcCollectionViewHeightConstraints: NSLayoutConstraint?
    @IBOutlet weak var viewCollectionView: UIView?
    @IBOutlet weak var bgView: UIView?
    @IBOutlet weak var collectionViewImagesOrVideo: UICollectionView!
    @IBOutlet weak var pageControlImages: UIPageControl?
    @IBOutlet weak var lblPostTextType: ActiveLabel!
    @IBOutlet weak var viewScoreCard: UIView!
    @IBOutlet weak var lblLeftTeamScore: UILabel!
    @IBOutlet weak var lblRightTeamScore: UILabel!
    @IBOutlet weak var lblGoalCount: UILabel!
    @IBOutlet weak var lblNutmegsCount: UILabel!
    @IBOutlet weak var lblAssistCount: UILabel!
    @IBOutlet weak var btnMore: UIButton!
    @IBOutlet weak var lblMyTeam: UILabel!
    @IBOutlet weak var lblOpponent: UILabel!
    @IBOutlet weak var lblGoals: UILabel!
    @IBOutlet weak var lblNutmegs: UILabel!
    @IBOutlet weak var lblAssists: UILabel!
    
    //MARK: - Property
    var collectionDataSource : CollectionViewDataSource?
    var arrImages = [INSPhotoViewable]()
    var location : String?
    var isVideo = false
    var isFeed = false
    
    var arrayImg = [ActivityImage]()
    
    var isDarkThemeEnabled: Bool = false {
        didSet {
            backgroundColor = .clear
            contentView.backgroundColor = .clear
            bgView?.backgroundColor = isDarkThemeEnabled ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9)
            lblUserName?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblPostTypeAndLocation?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblPostTextType?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblPostTextType.updateColorForTheme(isDarkThemeEnabled)
            lblCommentUser1?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblCommentUser1?.updateColorForTheme(isDarkThemeEnabled)
            lblCommentUser2?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblCommentUser2?.updateColorForTheme(isDarkThemeEnabled)
            lblCommentUserName1?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblCommentUserName2?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            lblLikeCount?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.66)
            lblCommentCount?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.66)
            lblImagePostTypeDescription?.textColor = isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            btnLoadPrevious.setTitleColor((isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)), for: .normal)
            btnMore.setImage((isDarkThemeEnabled ? #imageLiteral(resourceName: "ic_more_wt") : #imageLiteral(resourceName: "ic_more1")), for: .normal)
            btnReadMore1?.setTitleColor((isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)), for: .normal)
            btnReadMore2?.setTitleColor((isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) : #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)), for: .normal)
            btnPostLike.setImage((isDarkThemeEnabled ? #imageLiteral(resourceName: "Path") : #imageLiteral(resourceName: "ic_like_unselected")), for: .normal)
            btnPostLike.setImage((isDarkThemeEnabled ? #imageLiteral(resourceName: "ic_like_selected") : #imageLiteral(resourceName: "ic_like_selected")), for: .selected)
            btnPostComment.setImage((isDarkThemeEnabled ? #imageLiteral(resourceName: "Group") : #imageLiteral(resourceName: "ic_messages_feed")), for: .normal)
            btnPostShare.setImage((isDarkThemeEnabled ? #imageLiteral(resourceName: "ic_share-1") : #imageLiteral(resourceName: "ic_share")), for: .normal)
            imageViewPostOwner?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        }
    }
    
    override func awakeFromNib() {
        
        super.awakeFromNib()
        
        if L102Language.isRTL {
            
            lblOpponent.text = "الخصم";
            lblGoals.text = "اهداف";
            lblMyTeam.text = "فريقي"
            lblAssists.text = "صناعه";
            lblNutmegs.text = "كبري";
        }
        
        
        lblImagePostTypeDescription.enabledTypes = [.mention, .url,.hashtag]
        lblPostTextType.enabledTypes = [.mention, .url,.hashtag]
        
        //Check language Semantics
        lblUserName?.textAlignment = L102Language.isRTL ? .right : .left
        lblPostTypeAndLocation?.textAlignment = L102Language.isRTL ? .right : .left
        btnMore.contentHorizontalAlignment =  L102Language.isRTL ? .left : .right
        
        lblLeftTeamScore.layer.cornerRadius = 28.0
        lblLeftTeamScore.clipsToBounds = true
        
        lblRightTeamScore.layer.cornerRadius = 28.0
        lblRightTeamScore.clipsToBounds = true
        
        
        // Initialization code
        lcCollectionViewHeightConstraints?.constant = 0
        
        self.collectionViewImagesOrVideo?.register(UINib(nibName: "FeedCollectionImagesCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.FeedCollectionImagesCell.rawValue)
        
        // tap Gesture on URL & userName
        self.lblImagePostTypeDescription.handleURLTap { [weak self] (url) in
            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),url.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open: url, options: [:])
             
            }else{
                
                self?.openLinkInBrowser(url: url.absoluteString)
                
            }
        }
        
        // Attach a block to be called when the user taps a URL
        self.lblPostTextType.handleURLTap { [weak self] (url) in
            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),url.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open: url, options: [:])
                
            }else{
                
                self?.openLinkInBrowser(url: url.absoluteString)
                
            }
        }
        
        
        // Attach a block to be called when the user taps a user handle
        lblPostTextType.handleMentionTap { [weak self] (handle) in
            NSLog("User handle \(handle) tapped")
            
            guard let arrTaggUser = self?.modelFeeds?.tagList else {return}
            print(arrTaggUser)
            
            let str = handle.replacingOccurrences(of: "@", with: "")
            
            for model in arrTaggUser {
                
                if str == model.tagedUserName {
                    self?.delegate?.actionViewProfile(id : model.tagedId)
                    break
                }
            }
        }
        
        lblPostTextType.handleHashtagTap { [weak self] (handle) in
          
            
            debugPrint("tapped on #tag -",handle)
            
         /*   let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        lblImagePostTypeDescription.handleHashtagTap { [weak self] (handle) in
          
            
            debugPrint("tapped on #tag -",handle)
            
        /*    let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        lblImagePostTypeDescription.handleMentionTap { [weak self] (handle) in
            NSLog("User handle \(handle) tapped")
            
            guard let arrTaggUser = self?.modelFeeds?.tagList else {return}
            print(arrTaggUser)
            
            let str = handle.replacingOccurrences(of: "@", with: "")
            
            for model in arrTaggUser {
                if str == model.tagedUserName {
                    self?.delegate?.actionViewProfile(id : model.tagedId)
                    break
                }
            }
        }
        
        if L102Language.isRTL {
            lblPostTextType.textAlignment =  .right
            lblImagePostTypeDescription.textAlignment = .right
            
        } else {
            
            lblPostTextType.textAlignment =  .left
            lblImagePostTypeDescription.textAlignment = .left
        }
        
        // Show Image of Score Card
        
        viewScoreCard.addTapGesture { [weak self] (gesture) in
            
            guard let refernceView = self?.viewScoreCard else {return}
            self?.showImageViewer(indexPath: IndexPath.init(row: 0, section: 0) , refernceView: refernceView, thumbnailImg: nil)
        }
        
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    override func layoutSubviews() {
        
        super.layoutSubviews()
        
        if let count = modelFeeds?.activityImage?.count {
            
            if (count != 0) {
                
            }
        }
        
        let lines = lblSizePlaceholder1?.calculateMaxLines()
        self.btnReadMore1?.isHidden = ^lines <= 1
        let lines2 = lblSizePlaceholder2?.calculateMaxLines()
        self.btnReadMore2?.isHidden = ^lines2 <= 1
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        viewTopPostDes.isHidden = true
        viewScoreCard.isHidden = true
        viewCollectionView?.isHidden = true
        btnReadMore1?.isHidden = true
        btnReadMore2?.isHidden = true
        
        self.setNeedsLayout()
    }
    
    // MARK: - Configure Cell
    
    func ConfigureFeedCell (model : Feeds , indexpath : IndexPath, isBlackTheme: Bool = false) {
        
        grintafyPlusIcon?.isHidden = ^model.grintafyPlus == false
        isDarkThemeEnabled = isBlackTheme
        modelFeeds = model
        location = model.location
        viewTopPostDes.isHidden = true
        viewBottomPostDes.isHidden = true
        btnLoadPrevious.isHidden = ^model.comments < 3
        
        
        stackViewViewCount?.isHidden = ^model.activityImage?.first?.mediaType?.lowercased() != "video"
        btnViewCount?.setImage( #imageLiteral(resourceName: "ic_posts_view-1"), for: .normal)

        imageViewPostOwner?.data = model
        if model.feedType == "Media" {
            
            var original = ""
            
            if let mOriginal = model.createdByimage?.original{
                original = mOriginal
            }
            
            if !(original.contains(".mp4")) {
                
                
                lblViewCount.text = model.viewsNo?.roundedWithAbbreviations
                lblViewCount.textColor = UIColor.white
                
                if let ownerImage = model.createdByimage?.thumbnail {
                    imageViewPostOwner?.loadImageWithUrl(with: URL(string: ownerImage))
                    
                } else {
                    imageViewPostOwner?.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                    
                }
                imageViewPostOwner?.shield = ^model.shield
                imageViewPostOwner?.isFemale = ^model.isFemale
            }else {
                
                if let ownerImage = model.createdByimage?.original {
                    imageViewPostOwner?.loadImageWithUrl(with: URL(string: ownerImage))
                    
                } else {
                    imageViewPostOwner?.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                }
                imageViewPostOwner?.shield = ^model.shield
                imageViewPostOwner?.isFemale = ^model.isFemale
            }
        }else {
            if let ownerImage = model.createdByimage?.original {
                imageViewPostOwner?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewPostOwner?.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            imageViewPostOwner?.shield = ^model.shield
            imageViewPostOwner?.isFemale = ^model.isFemale
        }
        
        
        lblUserName?.text = model.createdByUserName
        
        lblPostTextType?.text = ""
        lblImagePostTypeDescription.text = ""
        
        btnPostLike.isSelected = ^model.isLikedPost
        
        // Comment Portion & Like Remain Same
        if let likes = model.likes?.toString , let comment = model.comments?.toString , let commentModel = model.commentList {
            
            if let likeCount = likes.toInt() , let commentCount = comment.toInt() {
                
                lblLikeCount?.text = likeCount < 2 ? likes + " " + "LabelTitle.like".localized : likes + " " + "LabelTitle.likes".localized
             
                lblCommentCount?.text = commentCount < 2 ? comment + " " + "LabelTitle.comment".localized : comment + " " + "LabelTitle.comments".localized
                
            }
            
            
            if commentModel.count == 0 {
                
                viewCommentSection?.isHidden = true
                
            }else {
                
                viewCommentSection?.isHidden = false
                
                var tag = 0
                for model in  commentModel {
                    
                    if (tag == 0) {
                        
                        DispatchQueue.main.async {
                            self.imageViewCommentUser1?.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                            self.imageViewCommentUser1.shield = model.userIdObject?.shield
                            self.imageViewCommentUser1.isFemale = ^model.userIdObject?.isFemale
                        }
                        
                        lblCommentUserName1?.text = model.userName
                        lblCommentUser1?.text = model.comment
                        lblSizePlaceholder1?.text = model.comment
                        let lines = lblSizePlaceholder1?.calculateMaxLines()
                        self.btnReadMore1?.isHidden = ^lines <= 1
                        lcSecondCommentHieght.constant = 0.0
                        viewStackViewSecondComment.isHidden = true
                        
                    } else {
                        lcSecondCommentHieght.constant = 24.0
                        viewStackViewSecondComment.isHidden = false
                        
                        //                        imgCommentSecondUser.image = R.image.ic_place_holder()
                        
                        DispatchQueue.main.async {
                            self.imageViewCommentUser2.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                            
                            self.imageViewCommentUser2.setUp()
                            self.imageViewCommentUser2.shield = model.userIdObject?.shield
                            self.imageViewCommentUser2.isFemale = ^model.userIdObject?.isFemale
                            
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            self.imageViewCommentUser2.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                            
                            self.imageViewCommentUser2.setUp()
                            self.imageViewCommentUser2.shield = model.userIdObject?.shield
                            self.imageViewCommentUser2.isFemale = ^model.userIdObject?.isFemale

                        }
                        
                        
                        lblCommentUserName2?.text = model.userName
                        lblCommentUser2?.text = model.comment
                        lblSizePlaceholder2?.text = model.comment
                        let lines = lblSizePlaceholder2?.calculateMaxLines()
                        self.btnReadMore2?.isHidden = ^lines <= 1
                    }
                    tag += 1
                }
            }
        }
        
        viewScoreCard.isHidden = true
        self.isVideo = false
        
        switch (model.feedType) {
            
        case "Text"?  :
            viewTopPostDes.isHidden = ^model.textFeed == ""
            lblPostTextType?.text =   model.textFeed
            viewCollectionView?.isHidden = true
            self.configureTextPost(model: model)
            
            
        case "Media"? :
            
            viewBottomPostDes.isHidden = ^model.textFeed == ""
            lblImagePostTypeDescription.text = model.textFeed
            viewCollectionView?.isHidden = false
            
            
            
            guard let arrImg = model.activityImage else {return}
            
            self.arrayImg = []
            
            for items in arrImg {
                
                guard let original = items.original else {return}
                
                if !(original.contains(".mp4")) {
                    self.arrayImg.append(items)
                }
            }
            
            
            self.configureImagePost (model : model)
            
        case "ScoreCard"?:
            viewBottomPostDes.isHidden = ^model.textFeed == ""
            lblImagePostTypeDescription.text = model.textFeed
            viewCollectionView?.isHidden = false
            viewScoreCard.isHidden = false
            
            guard let arrImg = model.activityImage else {return}
            self.arrayImg = []
            for items in arrImg {
                
                guard let original = items.original else {return}
                
                if !(original.contains(".mp4")) {
                    self.arrayImg.append(items)
                }
            }
            
            self.configureScoreCardPost(model : model)
            
        case "Location"?:
            viewTopPostDes.isHidden = ^model.textFeed == ""
            lblPostTextType?.text = model.textFeed
            viewCollectionView?.isHidden = true
            self.configureLocation(model : model)
            
        default :
            break
            
        }
        
        self.getTimeDifference(model : model) // Get Post Time Since
        
        //self.collectionViewImagesOrVideo.layoutSubviews()
        
    }
    
    func ConfigureLikedVideoCell (model : Feeds , indexpath : IndexPath, isBlackTheme: Bool = false) {
        
        grintafyPlusIcon.isHidden = ^model.grintafyPlus == false
        isDarkThemeEnabled = isBlackTheme
        modelFeeds = model
        location = model.location
        viewTopPostDes.isHidden = true
        viewBottomPostDes.isHidden = true
        btnLoadPrevious.isHidden = ^model.comments < 3
        btnPostShare?.isHidden = true
        lblLikeCount?.isHidden = true
        lblCommentCount?.isHidden = true
        viewCommentSection?.isHidden = true
        btnMore.isHidden = true
        stackViewViewCount?.isHidden = true//model.activityImage?.first?.mediaType?.lowercased() != "video"
//        btnViewCount?.setImage( #imageLiteral(resourceName: "ic_posts_view-1"), for: .normal)
        btnViewCount?.isHidden = true
        
        imageViewPostOwner?.data = model
        if model.feedType == "Media" {
            
            var original = ""
            
            if let mOriginal = model.createdByimage?.original{
                original = mOriginal
            }
            
            if !(original.contains(".mp4")) {
                
                
                lblViewCount?.text = model.viewsNo?.roundedWithAbbreviations
                lblViewCount?.textColor = UIColor.white
                
                if let ownerImage = model.createdByimage?.thumbnail {
                    imageViewPostOwner?.loadImageWithUrl(with: URL(string: ownerImage))
                    
                } else {
                    imageViewPostOwner?.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                    
                }
                imageViewPostOwner?.shield = ^model.shield
                imageViewPostOwner?.isFemale = ^model.isFemale
            }else {
                
                if let ownerImage = model.createdByimage?.original {
                    imageViewPostOwner?.loadImageWithUrl(with: URL(string: ownerImage))
                    
                } else {
                    imageViewPostOwner?.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                }
                imageViewPostOwner?.shield = ^model.shield
                imageViewPostOwner?.isFemale = ^model.isFemale
            }
        }else {
            if let ownerImage = model.createdByimage?.original {
                imageViewPostOwner?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewPostOwner?.image = ^model.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            imageViewPostOwner?.shield = ^model.shield
            imageViewPostOwner?.isFemale = ^model.isFemale
        }
        
        
        lblUserName?.text = model.createdByUserName
        
        lblPostTextType?.text = ""
        lblImagePostTypeDescription.text = ""
        
        btnPostLike.isSelected = ^model.isLikedPost
        
        // Comment Portion & Like Remain Same
        if let likes = model.likes?.toString , let comment = model.comments?.toString , let commentModel = model.commentList {
            
            if let likeCount = likes.toInt() , let commentCount = comment.toInt() {
                
                lblLikeCount?.text = likeCount < 2 ? likes + " " + "LabelTitle.like".localized : likes + " " + "LabelTitle.likes".localized
             
                lblCommentCount?.text = commentCount < 2 ? comment + " " + "LabelTitle.comment".localized : comment + " " + "LabelTitle.comments".localized
                
            }
            
            
            if commentModel.count == 0 {
                
//                viewCommentSection?.isHidden = true
                
            }else {
                
//                viewCommentSection?.isHidden = false
                
                var tag = 0
                for model in  commentModel {
                    
                    if (tag == 0) {
                        
                        DispatchQueue.main.async {
                            self.imageViewCommentUser1?.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                            self.imageViewCommentUser1.shield = model.userIdObject?.shield
                            self.imageViewCommentUser1.isFemale = ^model.userIdObject?.isFemale
                        }
                        
                        lblCommentUserName1?.text = model.userName
                        lblCommentUser1?.text = model.comment
                        lblSizePlaceholder1?.text = model.comment
                        let lines = lblSizePlaceholder1?.calculateMaxLines()
                        self.btnReadMore1?.isHidden = ^lines <= 1
                        lcSecondCommentHieght.constant = 0.0
                        viewStackViewSecondComment.isHidden = true
                        
                    } else {
                        lcSecondCommentHieght.constant = 24.0
                        viewStackViewSecondComment.isHidden = false
                        
                        //                        imgCommentSecondUser.image = R.image.ic_place_holder()
                        
                        DispatchQueue.main.async {
                            self.imageViewCommentUser2.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                            
                            self.imageViewCommentUser2.setUp()
                            self.imageViewCommentUser2.shield = model.userIdObject?.shield
                            self.imageViewCommentUser2.isFemale = ^model.userIdObject?.isFemale
                            
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            self.imageViewCommentUser2.updateProfileImage(model.userIdObject?.profilePicURL?.thumbnail)
                            
                            self.imageViewCommentUser2.setUp()
                            self.imageViewCommentUser2.shield = model.userIdObject?.shield
                            self.imageViewCommentUser2.isFemale = ^model.userIdObject?.isFemale

                        }
                        
                        
                        lblCommentUserName2?.text = model.userName
                        lblCommentUser2?.text = model.comment
                        lblSizePlaceholder2?.text = model.comment
                        let lines = lblSizePlaceholder2?.calculateMaxLines()
                        self.btnReadMore2?.isHidden = ^lines <= 1
                    }
                    tag += 1
                }
            }
        }
        
        viewScoreCard.isHidden = true
        self.isVideo = false
        
        switch (model.feedType) {
            
        case "Text"?  :
            viewTopPostDes.isHidden = ^model.textFeed == ""
            lblPostTextType?.text =   model.textFeed
            viewCollectionView?.isHidden = true
            self.configureTextPost(model: model)
            
        case "Media"? :
            
            viewBottomPostDes.isHidden = ^model.textFeed == ""
            lblImagePostTypeDescription.text = model.textFeed
            viewCollectionView?.isHidden = false
            
            
            guard let arrImg = model.activityImage else {return}
            
            self.arrayImg = []
            
            for items in arrImg {
                
                guard let original = items.original else {return}
                
                if !(original.contains(".mp4")) {
                    self.arrayImg.append(items)
                }
            }
            
            
            self.configureImagePost (model : model)
            
        case "ScoreCard"?:
            viewBottomPostDes.isHidden = ^model.textFeed == ""
            lblImagePostTypeDescription.text = model.textFeed
            viewCollectionView?.isHidden = false
            viewScoreCard.isHidden = false
            
            guard let arrImg = model.activityImage else {return}
            self.arrayImg = []
            for items in arrImg {
                
                guard let original = items.original else {return}
                
                if !(original.contains(".mp4")) {
                    self.arrayImg.append(items)
                }
            }
            
            self.configureScoreCardPost(model : model)
            
        case "Location"?:
            viewTopPostDes.isHidden = ^model.textFeed == ""
            lblPostTextType?.text = model.textFeed
            viewCollectionView?.isHidden = true
            self.configureLocation(model : model)
            
        default :
            break
            
        }
        
        self.getTimeDifference(model : model) // Get Post Time Since
        
        //self.collectionViewImagesOrVideo.layoutSubviews()
        
    }

    func updateLike(model:Feeds){
                
        // Comment Portion & Like Remain Same
        if let likes = model.likes?.toString {
            
            if let likeCount = likes.toInt() {
                
                lblLikeCount?.text = likeCount < 2 ? likes + " " + "LabelTitle.like".localized : likes + " " + "LabelTitle.likes".localized
                                
            }
        }
    }
    
    func likeCountUpdate(selected: Bool) {
        let count = ^modelFeeds?.likes
        lblLikeCount?.text =  count < 2 ? "\(count)" + " " + "LabelTitle.like".localized : "\(count)" + " " + "LabelTitle.likes".localized
  
    }
    
    // MARK: - getTimeDifference
    
    func getTimeDifference(model : Feeds?) {
        
        let date = model?.createdOn?.stringToFullDateFormat()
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
        
        lblPostTimeSince?.setTitle(time, for: .normal)
        lblPostTimeSince?.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        lblPostTimeSince?.contentVerticalAlignment = .top
    }
    
    
    // MARK: - Configure collectionViewImagesOrVideo
    func configureCollectionView (arr : [ActivityImage]?) {
        
       
        collectionDataSource = CollectionViewDataSource(items: arr , collectionView: collectionViewImagesOrVideo, cellIdentifier: CellIdentifiers.FeedCollectionImagesCell.rawValue, headerIdentifier: "", cellHeight:(lcCollectionViewHeightConstraints?.constant) ?? 192.0, cellWidth: collectionViewImagesOrVideo.frame.width, configureCellBlock: { (cell, item, indexPath) in
            
            
            print ("width:\(self.collectionViewImagesOrVideo.frame.width)")
            if let cell = cell as? FeedCollectionImagesCell , let item = item as?  ActivityImage {
                cell.configureCell(model: item , isVideo : item.mediaType == "Video")
            }
            
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
  
            self.delegate?.actionFilterBtnPressed(senderTag: self.selectedIndexPath?.row)

//            if (self.modelFeeds?.activityImage?[indexPath.row].original?.contains(".mp4") == true) {
//
//                if let url = self.modelFeeds?.activityImage?[indexPath.row].original {
//
//                    self.delegate?.actionVideo(url : URL(string : url))
//                }
//
//            } else {
//
//                guard let cell = self.collectionViewImagesOrVideo.cellForItem(at: indexPath) as? FeedCollectionImagesCell else {return}
//
//                self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imageViewPostPhotos?.image)
//            }
            
            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
                
                let pageWidth: CGFloat = scrollView.frame.width
                if pageWidth > 0 {
                    self?.pageControlImages?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
                }
        })
        
        collectionViewImagesOrVideo.delegate   = collectionDataSource
        collectionViewImagesOrVideo.dataSource = collectionDataSource
    }
    
    
    func showImageViewer(indexPath : IndexPath , refernceView : UIView, thumbnailImg: UIImage?) {
        
        if (^self.modelFeeds?.activityImage?.count <= 0) {
            return
        }
        
        guard let modal = self.modelFeeds?.activityImage else { return }
        
        //MARK:- Enlarge Image
        self.arrImages = []
        
        
        for index in 0..<self.arrayImg.count {
            //imageActivities in self.arrayImg {
            
            if let img =  self.arrayImg[index].original {
                
                let imgUrl = URL(string : img)
                let thmbUrl = URL(string: ^self.arrayImg[index].thumbnail)
                
                let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
                var thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
                img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
                self.arrImages.append(img)
            }
        }
        
        let index = self.getIndex(^modal[indexPath.row]._id)
        let currentPhoto = self.arrImages[(index as NSIndexPath).row]
        
        let galleryPreview = INSPhotosViewController(photos: self.arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
        
        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }
        
    }
    
    //MARK:- get index
    
    func getIndex(_ id : String) -> IndexPath{
        
        var indexPath = IndexPath.init(row: 0, section: 0)
        
        for i in 0..<arrayImg.count {
            
            if(id == arrayImg[i]._id) {
                
                indexPath =  IndexPath.init(row: i, section: 0)
                break
                
            }else {
                indexPath = IndexPath.init(row: 0, section: 0)
            }
        }
        return indexPath
    }
    
    
    func showReportOrDeleteAlert(str: String , type: String) {
        UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: str , buttonText: "buttonTitle.done".localized) { (value) in
            
            if value {
                self.delegate?.deletePost(indexPath: self.selectedIndexPath, type : type)
            }
        }
    }
    
    
    //MARK: - Configure Post with Different Type
    func configureTextPost (model : Feeds) {
        lcCollectionViewHeightConstraints?.constant = 0
        setLblPostTypeAndLocation(locationPrefix : "posted".localized , model : model)
    }
    
    func configureImagePost (model : Feeds) {
        
        lcCollectionViewHeightConstraints?.constant = 192.0
        pageControlImages?.numberOfPages = model.activityImage?.count ?? 0
        pageControlImages?.currentPage = 0
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.configureCollectionView(arr : model.activityImage)
        }
        
        collectionViewImagesOrVideo.collectionViewLayout.invalidateLayout()
        collectionViewImagesOrVideo.layoutIfNeeded()
        self.layoutIfNeeded()
        
        if model.activityImage?.count == 1 {
            setLblPostTypeAndLocation(locationPrefix : "posted_a_media".localized , model : model)
            
        }else if model.activityImage?.first?.mediaType?.lowercased() == "video" {
            
            let locationPrefix = "posted".localized + " " + "\(^model.activityImage?.count)" + " " + "videos".localized
            setLblPostTypeAndLocation(locationPrefix : locationPrefix , model : model)
            
        }else {
            let locationPrefix = "posted".localized + " " + "\(^model.activityImage?.count)" + " " + "images".localized
            setLblPostTypeAndLocation(locationPrefix : locationPrefix , model : model)
        }
    }
    
    func configureVideoPost (model : Feeds) {
        lcCollectionViewHeightConstraints?.constant = 192.0
        pageControlImages?.numberOfPages = 0
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let model = model.activityVideo {
                self.configureCollectionView(arr : [model])
            }
        }
        collectionViewImagesOrVideo.collectionViewLayout.invalidateLayout()
        
        lblPostTypeAndLocation?.text = "posted_a_media".localized
    }
    
    
    func configureScoreCardPost (model : Feeds) {
        
        lcCollectionViewHeightConstraints?.constant = 192.0
        
        pageControlImages?.numberOfPages = model.activityImage?.count ?? 0
        pageControlImages?.currentPage = 0
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.configureCollectionView(arr : model.activityImage)
        }
        
        collectionViewImagesOrVideo.collectionViewLayout.invalidateLayout()
        
        lblLeftTeamScore.text  = model.scoreCard?.myTeam?.toString
        lblRightTeamScore.text = model.scoreCard?.opponent?.toString
        
        lblGoalCount.text    = model.scoreCard?.goals?.toString
        lblAssistCount.text  = model.scoreCard?.assists?.toString
        lblNutmegsCount.text = model.scoreCard?.nutmegs?.toString
        
        lblPostTypeAndLocation?.text = "posted_score_card".localized
    }
    
    func configureLocation (model : Feeds) {
        
        lcCollectionViewHeightConstraints?.constant = 0
        setLblPostTypeAndLocation(locationPrefix : "posted".localized , model : model)
    }
    
    //MARK: - View Profile
    @IBAction func actionViewProfile(_ sender: UIButton) {
        
        delegate?.actionViewProfile(id : ^modelFeeds?.createdById)
    }
    
    
    //MARK: - SetUp LabelType&Location
    func setLblPostTypeAndLocation ( locationPrefix : String , model : Feeds ) {
        lblPostTypeAndLocation?.textAlignment = L102Language.isRTL ? .right : .left
        if model.location != "" {
            
            if  var location = model.location  {
                
                location = "@" + location
                
                var arrColors:[UIColor]
                
                if isDarkThemeEnabled{
                    arrColors = [#colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9) , #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.9)]
                }
                else{
                    arrColors =  [#colorLiteral(red: 0, green: 0, blue: 0, alpha: 1) , #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)]
                }
                
                lblPostTypeAndLocation?.attributedText = UtilityFunctions.GetAttributedString(arrStrings: [locationPrefix , location ], arrColor: arrColors, arrFont: [AppFontName.normal.get() , AppFontName.meduim.get()] , arrSize: [12.0 ,12.0], arrNextLineCheck: [false , false])
                
                lblPostTypeAndLocation?.addTapGesture(action: {[weak self] (gesture) in
                    guard let lat = self?.modelFeeds?.lat else {return}
                    guard let long = self?.modelFeeds?.long else {return}
                    
                    self?.openGoogleMap(lat : lat  , long : long)
                })
            }
            
        } else {
            let color = isFeed ? #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1) : isDarkThemeEnabled ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1) 
            lblPostTypeAndLocation?.attributedText = UtilityFunctions.GetAttributedString(arrStrings: [locationPrefix  ], arrColor: [color], arrFont: [AppFontName.normal.get()] , arrSize: [12.0], arrNextLineCheck: [false])
        }
    }
    
    
    //MARK: - More Button
    @IBAction func actionMoreButton(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: UserSingleton.shared.loggedInUser?.data?._id == modelFeeds?.createdById ? ["DeletePost"] : ["Report"]) {[weak self] (str) in
            
            if str == "DeletePost" {
                
                self?.showReportOrDeleteAlert(str: L102Language.isRTL ? "متاكد تبغى تحذف المشاركه؟" : "Are you sure you want to delete this post?".localized , type: "0")
                
            } else {
                
                self?.showReportOrDeleteAlert(str: L102Language.isRTL ? "هل أنت متأكد من الابلاغ عن هذه المشاركة؟" : "Are you sure you want to report this post?".localized , type: "1")
            }
        }
    }
    
    //MARK: - Open Google Maps
    func openGoogleMap(lat : Double , long : Double) {
        let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as! String
        
        guard let url = URL(string:"http://maps.google.com/maps?q=loc:\(lat),\(long)%20(\(appName))") else {return}
        
        if (UIApplication.shared.canOpenURL(url)) {
         //   UIApplication.shared.openURL(url)
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
            
        } else {
            let msg = L102Language.isRTL ? "لا يحتوي جهازك على خدمة خرائط Google" : "Your device doesn't have Google Maps Service".localized
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: msg, type: .info)
        }
    }
    
}

extension ActiveLabel {
    func updateColorForTheme(_ isDarkTheme: Bool) {
        if isDarkTheme {
            mentionColor = #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1)
            mentionSelectedColor = #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1)
            hashtagColor = #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1)
            hashtagSelectedColor = #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1)
        }
    }
}
