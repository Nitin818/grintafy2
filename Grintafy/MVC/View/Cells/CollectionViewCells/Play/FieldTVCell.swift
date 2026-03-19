//
//  FieldTVCell.swift
//  Grintafy
//
//  Created by admin on 29/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class FieldTVCell: UITableViewCell {
    
    @IBOutlet weak var imgArea: UIImageView!
    @IBOutlet weak var lblGround: UILabel!
    @IBOutlet weak var lblPlace: UILabel!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblCoin: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblUsers: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    
    var selectedIndexPath : IndexPath?
    var item : DescriptionData?  {
        didSet {
         
            if let img = item?.mainImage?.original {
                let imgUrl = URL(string : img)
                imgArea?.sd_setImage(with: imgUrl)
            }
            
            if L102Language.isRTL {
                lblUsers?.text = ^item?.size?.replacingOccurrences(of:"x", with: "*")
                lblGround?.text = ^item?.groundType?.ar?.capitalized
            } else {
                lblUsers?.text = ^item?.size?.replacingOccurrences(of:"x", with: "*")
                lblGround?.text = ^item?.groundType?.en?.capitalized
            }
            
            lblPlace?.text = item?.name
            
            lblAddress?.text = item?.address
            lblLocation?.text = item?.address
            let avgRating = ^item?.avgRating?.toFloat()
//            lblRating.text = "\(String(format: "%.1f", (avgRating))) (\(^item?.reviewedBy?.toString))"
            lblRating?.text = "\(String(format: "%.1f", (avgRating)))"
           // lblUsers.text = item?.name
            
            if let distance = item?.distance {
                let disStr = String(format:"%.1f",distance/1000)
                lblDistance?.text = disStr + " " + "string.km".localized
            }
            
            lblCoin?.text = "\(item?.price ?? 0)"
        }
    }
    
    override func prepareForReuse() {
//        imgArea = nil
//        lblGround = nil
//        lblPlace = nil
//        lblLocation = nil
//        lblDistance = nil
//        lblCoin = nil
//        lblRating = nil
//        lblUsers = nil
//        lblAddress = nil
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func configureCell (model : FieldsData? , indexPath : IndexPath) {
        selectedIndexPath = indexPath
        if let img = model?.mainImage?.original {
            
            let imgUrl = URL(string : img)
            imgArea.sd_setImage(with: imgUrl)
        }
        
        //btnPlayVideo.isHidden = model?.mainImage?.original?.contains(".mp4") == true ? false : true
        
       // btnLikeField.isSelected = ^model?.isLiked
        
        lblPlace.text = model?.name
        let avgRating = ^model?.avgRating?.toFloat()
//        lblRating.text = "\(String(format: "%.1f", (avgRating))) (\(^model?.reviewedBy?.toString))"
        
        lblRating.text = "\(String(format: "%.1f", (avgRating)))"
        
        if L102Language.isRTL {
        
            lblUsers.text = ^model?.size?.replacingOccurrences(of:"x", with: "*")
            lblGround.text = ^model?.groundType?.ar?.capitalized
        } else {
        
            lblUsers.text =  ^model?.size?.replacingOccurrences(of:"x", with: "*")
            lblGround.text = ^model?.groundType?.en?.capitalized
        }
        
        lblAddress.text = ^model?.description
        lblLocation.text = ^model?.description
        
        debugPrint(Locale.current.regionCode)
        
        let currency = (^UserSingleton.currentCountryCode == "EG" && ^model?.isManual) ? "EGP".localized : "string.SAR".localized
        
        lblCoin.text = currency + " \((model?.price) ?? Int(0.0))"
        
      //  ratingViewField.value = CGFloat(avgRating)
        
      /*  if let count = model?.amenities?.count  {
            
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
        }*/
        
        if let distance = model?.distance {
            let disStr = String(format:"%.1f",distance/1000)
            lblDistance.text = disStr + " " + "string.km".localized
        }
    }
    
}
