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

class FlagPlayerCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var stackViewManOfMatchVotedPlayer: UIStackView!
    @IBOutlet weak var stackViewRatedPlayer: UIStackView!
    @IBOutlet weak var stackViewAlreadyVoted: UIStackView!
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
    @IBOutlet weak var viewDisableBG: UIView!
    
    //MARK: - Property
    var selectedIndexPath : IndexPath?
    var selectedModel : PlayerNoShowInfo?

    
    //While doing the rating
    var playerData: PlayerNoShowInfo? {
        didSet {
            updateCardData()
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()

        imageViewProfile?.addTapGesture(action: { [weak self] (gesture) in
            self?.selectedModel?.openOtherUserProfile()
        })
        
        
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewProfile?.image = #imageLiteral(resourceName: "ic_place_holder")
        lblUserName.text = nil
        lblPlayerRating.text = nil
        lblPlayerPosition.text = nil
        self.imageViewProfile?.imageData = nil
        
    }
    
    //MARK: - Configure Cell
    func configureCell(model : PlayerNoShowInfo? , indexPath : IndexPath?) {
        
        selectedModel = model
        imageViewProfile.data = model?.playerId
        
        if let thumbnailURl = model?.playerId?.profilePicURL?.thumbnail {
            imageViewProfile.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewProfile.image = ^model?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewProfile?.shield = ^model?.playerId?.shield
        self.imageViewProfile?.isFemale = ^model?.playerId?.isFemale

        imageViewBackground?.image = ^model?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^model?.isSelect ? #imageLiteral(resourceName: "checkbox_selected") : #imageLiteral(resourceName: "checkbox_not_selected")
        lblUserName?.text = model?.playerId?.fullName
        let avgRating = model?.playerId?.avgRating?.toFloat()
        lblPlayerRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPlayerPosition?.text = L102Language.isRTL ? model?.playerId?.position?.primary?.codeAr : model?.playerId?.position?.primary?.codeEn
        imageViewToggle.isHidden = ^model?.voted || ^model?.noShow || ^model?.rated
        stackViewAlreadyVoted.isHidden = !(^model?.voted || ^model?.noShow || ^model?.rated)
        stackViewRatedPlayer.isHidden = !(^model?.rated)
        stackViewManOfMatchVotedPlayer.isHidden = !(^model?.voted)
    }
    
    func configureCellSelectCaptain(model : PlayerIdData? , indexPath : IndexPath?,count : Int?) {
        
        //selectedModel = model
        imageViewProfile.data = model
        
        if let thumbnailURl = model?.profilePicURL?.thumbnail {
            imageViewProfile.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewProfile.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewProfile?.shield = ^model?.shield
        self.imageViewProfile?.isFemale = ^model?.isFemale

       // imageViewBackground?.image = ^model?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^model?.isSelect ? #imageLiteral(resourceName: "checkbox_selected") : #imageLiteral(resourceName: "checkbox_not_selected")
        lblUserName?.text = model?.fullName
        let avgRating = model?.avgRating?.toFloat()
        lblPlayerRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPlayerPosition?.text = L102Language.isRTL ? model?.position?.primary?.codeAr : model?.position?.primary?.codeEn
      //  imageViewToggle.isHidden = ^model?.voted || ^model?.noShow || ^model?.rated
      //  stackViewAlreadyVoted.isHidden = !(^model?.voted || ^model?.noShow || ^model?.rated)
       // stackViewRatedPlayer.isHidden = !(^model?.rated)
        //stackViewManOfMatchVotedPlayer.isHidden = !(^model?.voted)
        
       /* if count == 2{
            if ^model?.isSelect == false{
                viewDisableBG.isHidden = false
            }else{
                viewDisableBG.isHidden = true
            }
        }else {
            viewDisableBG.isHidden = true
        }*/
    }
    
    func updateCardData() {
        
        imageViewProfile.data = playerData?.playerId
        imageViewProfile.updateProfileImage(playerData?.playerId?.profilePicURL?.thumbnail)
        imageViewProfile.shield = ^playerData?.playerId?.shield
        imageViewProfile.isFemale = ^playerData?.playerId?.isFemale
        
        imageViewBackground.image = ^playerData?.isSelect ? #imageLiteral(resourceName: "manofmatch_bg_selected") : #imageLiteral(resourceName: "manOfmatch_bg")
        imageViewToggle?.image = ^playerData?.isSelect ? #imageLiteral(resourceName: "radio_button_select") : #imageLiteral(resourceName: "radio_not_selected")
        lblUserName.text = playerData?.playerId?.fullName

        let avgRating = playerData?.playerId?.avgRating?.toFloat()
        lblPlayerRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        lblPlayerPosition?.text = L102Language.isRTL ? playerData?.playerId?.position?.primary?.codeAr : playerData?.playerId?.position?.primary?.codeEn
        imageViewToggle.isHidden = ^playerData?.voted || ^playerData?.noShow || ^playerData?.rated
        stackViewAlreadyVoted.isHidden = !(^playerData?.voted || ^playerData?.noShow || ^playerData?.rated)
        stackViewRatedPlayer.isHidden = !(^playerData?.rated)
        stackViewManOfMatchVotedPlayer.isHidden = !(^playerData?.voted)
    }

}




