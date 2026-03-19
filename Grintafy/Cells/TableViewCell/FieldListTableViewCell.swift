//
//  FieldListTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

protocol FieldCellDelegate {
    
    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?)
}

class FieldListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var wConstraintPromoted: NSLayoutConstraint!
    @IBOutlet weak var imageViewPromoted: UIImageView!
    @IBOutlet weak var btnPlayVideo: UIButton!
    @IBOutlet weak var imgFieldList: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblNameField: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblFeaturesField: UILabel!
    @IBOutlet weak var lblMoreAmenties: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var btnLikeField: UIButton!
    
    @IBOutlet weak var ratingViewField: HCSStarRatingView!
    @IBOutlet var btnCollectionAmenities: [UIButton]!
    
    @IBOutlet weak var lblStartFrom: UILabel!
    @IBOutlet weak var btnGLive: UIButton!
    @IBOutlet var vwCellBg: UIView?
    @IBOutlet var vwCurrencyBg: AnimatableView?

    // Property
    var selectedIndexPath : IndexPath?
    var delegate : FieldCellDelegate?
    var modelFeeds: FieldData?
    let disposeBag = DisposeBag()

    
        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
            
            vwCellBg?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (lblNameField.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblDistance.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblRating.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblFeaturesField.rx.textColor))
                .bind({ $0.discoverFieldLblPriceColor }, to: (lblPrice.rx.textColor))
                .bind({ $0.discoverFieldLblCurrencyColor }, to: (lblStartFrom.rx.textColor))
                .bind({ $0.chatSliderColor }, to: (vwCurrencyBg!.rx.backgroundColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerAssists.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerGoals.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblNutmegs.rx.textColor))

                  .disposed(by: self.disposeBag)

            }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

        if L102Language.isRTL {
            lblDistance.textAlignment = .left
            ratingViewField.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblStartFrom.textAlignment = .right
            lblNameField.textAlignment = .right
        } else {
            lblDistance.textAlignment = .right
            lblStartFrom.textAlignment = .left
            lblNameField.textAlignment = .left
        }
    }
    
    func configureCell (model : FieldsData? , indexPath : IndexPath) {
        
        imageViewPromoted?.isHidden = !(^model?.isPromoted)
        wConstraintPromoted?.constant = ^model?.isPromoted ? 55 : 8
        imageViewPromoted?.image = L102Language.isRTL ? #imageLiteral(resourceName: "ic_promoted-arabic") : UIImage(named: "ic_promoted".localized)
        
        selectedIndexPath = indexPath
        btnGLive.isHidden = !(^model?.gLiveExists) || !(GLiveConstants.isGliveEnabled)
        if let img = model?.mainImage?.original {
            
            let imgUrl = URL(string : img)
            imgFieldList.sd_setImage(with: imgUrl)
        }
        
        btnPlayVideo.isHidden = model?.mainImage?.original?.contains(".mp4") == true ? false : true
        
        btnLikeField.isSelected = ^model?.isLiked
        
        lblNameField.text = model?.name
        let avgRating = ^model?.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.1f", (avgRating))) (\(^model?.reviewedBy?.toString))"
        
        if L102Language.isRTL {
        
            lblFeaturesField.text = "・" + ^model?.size?.replacingOccurrences(of:"x", with: "*") + "・" + ^model?.groundType?.ar?.capitalized
        } else {
        
            lblFeaturesField.text = "・" + ^model?.size?.replacingOccurrences(of:"x", with: "*") + "・" + ^model?.groundType?.en?.capitalized
        }
        
        
        debugPrint(Locale.current.regionCode) 
        
        let currency = (^UserSingleton.currentCountryCode == "EG" && ^model?.isManual) ? "EGP".localized : "string.SAR".localized
        
        lblPrice.text = currency + " \((model?.price) ?? Int(0.0))"
        
        ratingViewField.value = CGFloat(avgRating)
        
        if let count = model?.amenities?.count  {
            
            for index in 0...btnCollectionAmenities.count - 1 {
                if btnCollectionAmenities.count > index {
                    btnCollectionAmenities[index].setImage(nil, for: .normal)
                    btnCollectionAmenities[index].isHidden = true
                }
            }
            for index in 0 ... count - 1 {
                // Remove Xclamation
                if btnCollectionAmenities.count > index {
                    let amenitie = model?.amenities?[index]
                    btnCollectionAmenities[index].sd_setImage(with: URL(string: ((AppMode.isDarkMode ? amenitie?.darkModeImage : amenitie?.whiteImage) ?? "")), for: .normal)
                    btnCollectionAmenities[index].isHidden = false
                }
            }
        }
        
        if let distance = model?.distance {
            let disStr = String(format:"%.1f",distance/1000)
            lblDistance.text = disStr + " " + "string.km".localized
        }
    }
    
    @IBAction func actionLikeAndShareField(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        delegate?.actionLikeAndShare(indexpath :  selectedIndexPath , tag : sender.tag)
    }
    
    
    func likeCountUpdate(selected: Bool) {
//        let count = /modelFeeds?.likes
//        if count < 2 {
//            lblLikeCount?.text = "\(count)" + " " + "LabelTitle.like".localized
//
//        } else {
//            lblLikeCount?.text = "\(count)" + " " + "LabelTitle.likes".localized
//        }
    }
}
