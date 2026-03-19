//
//  MapCollectionViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 25/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

protocol MapCellDelegate {
    
    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?)
}

class MapCollectionViewCell: UICollectionViewCell {
    
    
    @IBOutlet weak var wConstraintPromoted: NSLayoutConstraint!
    @IBOutlet weak var imageViewPromoted: UIImageView!
    @IBOutlet weak var btnPlayVideo: UIButton!
    @IBOutlet weak var imgFieldList: UIImageView!
    
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblNameField: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    
    @IBOutlet weak var viewRatingStars: UIView!
    @IBOutlet weak var lblFeaturesField: UILabel!
    
    @IBOutlet var btnCollectionAmenities: [UIButton]!
    @IBOutlet weak var lblMoreAmenties: UILabel?
    
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var viewSelectedField: UIView!
    @IBOutlet weak var btnLikeField: UIButton!

    @IBOutlet weak var ratingViewField: HCSStarRatingView!
    @IBOutlet weak var lblStartFrom: UILabel!
    @IBOutlet weak var btnGLive: UIButton!
    @IBOutlet var vwCellBg: UIView?
    @IBOutlet var vwCurrencyBg: AnimatableView?

    
    var delegate : MapCellDelegate?
    let disposeBag = DisposeBag()


    var selectedIndexPath : IndexPath?
    
    func setUpTheme() {
        
        

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        if !AppMode.isDarkMode{
            vwCellBg?.borderWidth = 0.0
        }
        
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
            ratingViewField.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblStartFrom.textAlignment = .right
            
        } else {
            lblStartFrom.textAlignment = .left
        }
//        contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
    }

    
    var modelData : FieldsData? {
        
        didSet {
            

            imageViewPromoted?.isHidden = !(^modelData?.isPromoted)
            wConstraintPromoted?.constant = ^modelData?.isPromoted ? 55 : 0
            imageViewPromoted?.image = L102Language.isRTL ? #imageLiteral(resourceName: "ic_promoted-arabic") : UIImage(named: "ic_promoted".localized)
            
            btnLikeField.isSelected = ^modelData?.isLiked
            btnGLive?.isHidden = !(^modelData?.gLiveExists) || !(GLiveConstants.isGliveEnabled)
            if let img = modelData?.mainImage?.original {
                imgFieldList.loadImageWithUrl(with: URL(string : img))
            }
            
            btnPlayVideo.isHidden = modelData?.mainImage?.original?.contains(".mp4") == true ? false : true
            lblNameField.text = modelData?.name
            
            let avgRating = ^modelData?.avgRating?.toFloat()

            lblRating.text = "\(String(format: "%.0f", (^(avgRating) * 20))) (\(String(describing: (^modelData?.reviewedBy))))"
            
            ratingViewField.value = CGFloat(avgRating)
            
            if L102Language.isRTL {
                
                lblFeaturesField.text = "・" + ^modelData?.size?.replacingOccurrences(of:"x", with: "*") + "・" + ^modelData?.groundType?.ar?.capitalized
            } else {
                
                lblFeaturesField.text = "・" + ^modelData?.size?.replacingOccurrences(of:"x", with: "*") + "・" + ^modelData?.groundType?.en?.capitalized
            }
            
            lblPrice.text = "string.SAR".localized + " " + "\((modelData?.price) ?? Int(0.0))"
            if let distance = modelData?.distance {
                
                let disStr = String(format:"%.1f",distance/1000)
                lblDistance.text = disStr + " " + "string.km".localized
            }
            
            if let count = modelData?.amenities?.count  {
                
                for index in 0...btnCollectionAmenities.count - 1 {
                    
                    if btnCollectionAmenities.count > index {
                            btnCollectionAmenities[index].setImage(nil, for: .normal)
                        btnCollectionAmenities[index].isHidden = true
                    }
                }
                
                for index in 0 ... count - 1 {
                    if btnCollectionAmenities.count > index {

                        let amenitie = modelData?.amenities?[index]
                        btnCollectionAmenities[index].sd_setImage(with: URL(string: ((AppMode.isDarkMode ? amenitie?.darkModeImage : amenitie?.whiteImage) ?? "")), for: .normal)
                        btnCollectionAmenities[index].isHidden = false
                    }
                }
            }
        }
    }
    
    @IBAction func actionLikeAndShareField(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }

        delegate?.actionLikeAndShare(indexpath : selectedIndexPath , tag : sender.tag)

    }
    
    
}

    

