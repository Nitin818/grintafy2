//
//  ManOfMatchCollectionViewCell.swift
//  Grintafy
//
//  Created by OSX on 14/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import EZSwiftExtensions
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class ManOfMatchCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewBackground: UIImageView!
    @IBOutlet weak var imageViewToggle: UIImageView!
    @IBOutlet weak var imageViewProfile: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgCombinedRatingStar: UIImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblPlayerPosition: UILabel!
    @IBOutlet weak var lblPlayerRating: UILabel!
    @IBOutlet weak var viewSelectionIndicator: UIView?
    @IBOutlet weak var lblVotePercantage: UILabel?
    @IBOutlet weak var btnViewAll: UIButton?
    @IBOutlet weak var rangeBarVoting: RangeSeekSlider?
    @IBOutlet weak var profileBubbleCollection: UICollectionView?
    @IBOutlet weak var bubbleStack: UIStackView?
    @IBOutlet weak var viewContainer: AnimatableView!
    
    
    //MARK: - Property
    var selectedIndexPath : IndexPath?
    var selectedModel : ManOfMatchListingData2? {
        didSet {
//            collectionViewConfiguration()
        }
    }
    let disposeBag = DisposeBag()

    
    //While doing the rating
    var playerData: ManOfMatchListingData? {
        didSet {
            updateCardData()
        }
    }
    var collectionDataSource: CollectionViewDataSource?
    
     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imageViewProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblVotePercantage?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        themeService.rx
            
            .bind({ $0.editProfileButtonTitleColor }, to: (lblUserName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerRating.rx.textColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (lblPlayerPosition.rx.textColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: ((viewSelectionIndicator?.rx.backgroundColor)!))
            .bind({ $0.vwDetails }, to: ((viewContainer?.rx.backgroundColor)!))

            .disposed(by: self.disposeBag)

        viewSelectionIndicator?.backgroundColor = UIColor.colorRed
        lblPlayerPosition?.textColor = UIColor.colorRed

        
    }
    
    

    override func awakeFromNib() {
        super.awakeFromNib()
//        setUpTheme()

        imageViewProfile?.addTapGesture(action: { [weak self] (gesture) in
            self?.selectedModel?.playerId?.openOtherUserProfile()
        })
        
        
    }
    
    /*
    func collectionViewConfiguration() {
        let users = selectedModel?.votedBy ?? []
        if users.count == 0 { // No collection view will appear for no voters case.
            profileBubbleCollection?.isHidden = true
            btnViewAll?.setTitle("noVoters".localized, for: .normal)
            btnViewAll?.setTitleColor(.gray, for: .normal)
            btnViewAll?.isEnabled = false
            return
        }
        else {
            btnViewAll?.isEnabled = true
            profileBubbleCollection?.isHidden = false
            btnViewAll?.setTitle("View".localized, for: .normal)
            btnViewAll?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        }
        var items = users
        if users.count > 3 {
            items = Array(users.prefix(3))
        }
        collectionDataSource = CollectionViewDataSource.init(items: items ,
                                                             collectionView: profileBubbleCollection,
                                                             cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue,
                                                             headerIdentifier: nil,
                                                             cellHeight: 28, cellWidth: 16,
                                                             configureCellBlock: { [weak self] (cell, item, indexPath) in
                                                                
                                                                guard let cell = cell as? profileBubbleCollectionCell else { return }
                                                                
                                                                if let modal = item as? Voter {
                                                                    
                                                                    cell.imageViewPlayerPic.data = modal
                                                                    cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                                                                    cell.imageViewPlayerPic?.shield = ^modal.shield
                                                                    cell.imageViewPlayerPic?.isFemale = ^modal.isFemale

                                                                    cell.lblCount.text = users.count > 3 ? "+\((users.count - 3))" : nil
                                                                    let isNeedToHide = ((indexPath?.row != 2) || (users.count < 4))
                                                                    cell.lblCount.isHidden = isNeedToHide
                                                                    if !isNeedToHide {
                                                                        ez.runThisAfterDelay(seconds: 0.2, after: {
                                                                            cell.addOpaqueLayer()
                                                                        })
                                                                    }
                                                                }
                                                                self?.profileBubbleCollection?.bringSubviewToFront(cell)
                                                                
            }, aRowSelectedListener: { (indexPath, item) in
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            
            if let cell1 = self?.profileBubbleCollection?.cellForItem(at: indexPath) {
                self?.profileBubbleCollection?.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        profileBubbleCollection?.dataSource = collectionDataSource
        profileBubbleCollection?.delegate   = collectionDataSource
    }
    */
    
    //
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewProfile?.image = #imageLiteral(resourceName: "ic_place_holder")
        lblUserName.text = nil
        lblPlayerRating.text = nil
        lblPlayerPosition.text = nil
        viewSelectionIndicator?.isHidden = true
        lblVotePercantage?.text = nil
        rangeBarVoting?.selectedMaxValue = 0.0
        self.imageViewProfile?.imageData = nil

//        if let playerView = rangeBarVoting {
//
//            playerView.selectedMaxValue = CGFloat(0)
//          
//        }
    }
    
    //MARK: - Configure Cell
    func configureManOfMatchCell (model : ManOfMatchListingData2? , indexPath : IndexPath? , totalCount : Int? , status : Bool?, isOwner: Bool) {
        bubbleStack?.isHidden = !isOwner
        
        selectedModel = model
        imageViewProfile.data = model?.playerId
        
        if let thumbnailURl = model?.playerId?.profilePicURL?.thumbnail {
            imageViewProfile.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewProfile.image = ^model?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        self.imageViewProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        self.imageViewProfile?.shield = ^model?.playerId?.shield
        self.imageViewProfile?.isFemale = ^model?.playerId?.isFemale

        imageViewBackground?.image = ^model?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^model?.isSelect ? #imageLiteral(resourceName: "radio_button_select") : #imageLiteral(resourceName: "radio_not_selected")
        lblUserName?.text = ^model?.playerId?.userName?.usernameFormat
        let avgRating = model?.playerId?.avgRating?.toFloat()
        lblPlayerRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPlayerPosition.text = L102Language.isRTL ? model?.playerId?.position?.primary?.codeAr : model?.playerId?.position?.primary?.codeEn

    }
    
    /*
    //MARK: - Configure Cell
    func configureManOfMatchCell (model : ManOfMatchListingData2? , indexPath : IndexPath? , totalCount : Int? , status : Bool?, isOwner: Bool) {
        bubbleStack?.isHidden = !isOwner
        
        selectedModel = model
//        let shouldGliveStartVisible = (^model?.liveAvgRating?.toDouble() != 0) && GLiveConstants.isGliveEnabled
//        imgCombinedRatingStar.image = shouldGliveStartVisible ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small_12px")
//
        imageViewProfile.data = model?.playerId
        if let thumbnailURl = model?.playerId?.profilePicURL?.thumbnail {
            imageViewProfile.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewProfile.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewProfile?.shield = ^model?.playerId?.shield
        self.imageViewProfile?.isFemale = ^model?.playerId?.isFemale

        /*
        if let voteCount = model?.totalVotesReceived , let totalUserVoted = totalCount {
            
            var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)
            
            //            var percentage =  String(format:"%.1f", (Float(2)/Float(2)) * 100)
            
            if totalUserVoted == 0 {
                percentage = "0"
            }
            
            lblVotePercantage?.text = ^percentage.toInt()?.toString + " %" + "(" + voteCount.toString + ")"
            rangeBarVoting?.selectedMaxValue = CGFloat(percentage.toDouble() ?? 0.0)
            rangeBarVoting?.colorBetweenHandles = model?.voteStatus == true ? #colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1) : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.2980392157, green: 0.4078431373, blue: 0.2078431373, alpha: 1)
            
            if (rangeBarVoting?.handleImage != nil){
                
                if (^rangeBarVoting?.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    rangeBarVoting?.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
            rangeBarVoting?.refresh()
        }
        */
       
        viewSelectionIndicator?.isHidden = model?.isSelect != true
        imageViewBackground?.image = ^model?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^model?.isSelect ? #imageLiteral(resourceName: "radio_button_select") : #imageLiteral(resourceName: "radio_not_selected")
        lblUserName?.text = model?.fullName
        let avgRating = model?.avgRating?.toFloat()
        lblPlayerRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        if model?.position?._id != nil{
            lblPlayerPosition?.text = L102Language.isRTL ? model?.position?.codeAr : model?.position?.codeEn
        }
        else{
            lblPlayerPosition?.text = L102Language.isRTL ? model?.positionType?.primary?.codeAr : model?.positionType?.primary?.codeEn
        }
        
        if model?.myProfile == true { //status == false &&
            viewContainer.alpha = 0.5
        } else {
            viewContainer.alpha = 1.0
        }
    }
    */
    
    func updateCardData() {

        /*
        imageViewProfile.data = playerData?.playerId
        imageViewProfile.updateProfileImage(playerData?.playerId?.profilePicURL?.thumbnail)
        imageViewProfile.shield = ^playerData?.playerId?.shield
        imageViewProfile.isFemale = ^playerData?.playerId?.isFemale

        imageViewBackground.image = ^playerData?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^playerData?.isSelect ? #imageLiteral(resourceName: "radio_button_select") : #imageLiteral(resourceName: "radio_not_selected")
        lblUserName.text = ^playerData?.playerId?.userName?.usernameFormat

        let avgRating = playerData?.playerId?.avgRating?.toFloat()
        lblPlayerRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPlayerPosition.text = L102Language.isRTL ? playerData?.playerId?.position?.primary?.codeAr : playerData?.playerId?.position?.primary?.codeEn

        */
    }
    
    /*
    func updateCardData() {
        let shouldGliveStartVisible = (^playerData?.liveAvgRating?.toDouble() != 0) && GLiveConstants.isGliveEnabled
        imgCombinedRatingStar.image = shouldGliveStartVisible ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small_12px")
        imageViewProfile.data = playerData
        imageViewProfile.updateProfileImage(playerData?.profilePic?.thumbnail)
        imageViewProfile.shield = ^playerData?.shield
        imageViewProfile.isFemale = ^playerData?.isFemale
        if let voteCount = playerData?.totalVotesReceived , let totalUserVoted = playerData?.totalVotesReceived {
            
            var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)
            if totalUserVoted == 0 {
                percentage = "0"
            }
            lblVotePercantage?.text = ^percentage.toInt()?.toString + " %" + "(" + voteCount.toString + ")"
            
            rangeBarVoting?.selectedMaxValue = CGFloat(percentage.toDouble() ?? 0.0)
            rangeBarVoting?.colorBetweenHandles = playerData?.voteStatus == true ? #colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1) : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.2980392157, green: 0.4078431373, blue: 0.2078431373, alpha: 1)
            rangeBarVoting?.refresh()
        }
        
        viewSelectionIndicator?.isHidden = playerData?.isSelect != true
        
        imageViewBackground.image = ^playerData?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^playerData?.isSelect ? #imageLiteral(resourceName: "radio_button_select") : #imageLiteral(resourceName: "radio_not_selected")
        lblUserName.text = playerData?.fullName

        let avgRating = playerData?.avgRating?.toFloat()
        lblPlayerRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        
        if playerData?.position?._id != nil{
            lblPlayerPosition.text = L102Language.isRTL ? playerData?.position?.codeAr : playerData?.position?.codeEn
        }
        else{
            lblPlayerPosition.text = L102Language.isRTL ? playerData?.positionType?.primary?.codeAr : playerData?.positionType?.primary?.codeEn
        }
        
        //        lblPlayerPosition.text = L102Language.isRTL ? playerData?.position?.codeAr : playerData?.position?.codeEn
        
        if  ^playerData?._id?.isMe { //status == false &&
            viewContainer.alpha = 0.5
        } else {
            viewContainer.alpha = 1.0
        }
//        layer.opacity = (playerData?._id?.isMe == true) ? 0.6 : 1.0
    }
    */
    
    @IBAction func btnViewAllAction() {
        /*
        guard let vc = R.storyboard.myGames.votingListViewController(),
            let voters = selectedModel?.votedBy else { fatalError()}
        vc.isNavViewHides = false
        vc.voters = voters
        ez.topMostVC?.pushVC(vc)
        */
    }
}




