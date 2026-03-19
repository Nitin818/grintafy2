//
//  PopularFieldCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/23/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class PopularFieldCell: UICollectionViewCell {
    
    @IBOutlet weak var btnPlayVideo: UIButton!
    @IBOutlet weak var imgFieldList: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblNameField: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblFeaturesField: UILabel!
    //@IBOutlet weak var lblMoreAmenties: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var btnLikeField: UIButton!
    @IBOutlet weak var ratingViewField: HCSStarRatingView!
    @IBOutlet var btnCollectionAmenities: [UIButton]!
    @IBOutlet weak var lblStartFrom: UILabel!
    @IBOutlet weak var btnGlive: UIButton!
    
    // Property
    var selectedIndexPath : IndexPath?
    var delegate : FieldCellDelegate?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if L102Language.isRTL {
            ratingViewField.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblStartFrom.textAlignment = .right
        } else {
            lblStartFrom.textAlignment = .left
        }
    }
    
    
    //    var items : FieldsData? {
    //
    //        didSet {
    //
    //            if let img = items?.mainImage?.thumbnail {
    //
    //                let imgUrl = URL(string : img)
    //
    //                imgFieldList.loadImageWithUrl(with: imgUrl)
    //            }
    //
    //            lblNameField.text = items?.name
    //            lblRating.text = "\(String(describing:  /items?.avgRating)) (\(String(describing: (/items?.reviewedBy))))"
    //
    //            lblFeaturesField.text = "・" + /items?.size?.replacingOccurrences(of:"x", with: "*") + "・" + /items?.groundType?.uppercased()
    //
    //            lblPrice.text = "SAR"+" \((items?.price) ?? Int(0.0))"
    //            if let distance = items?.distance {
    //            lblDistance.text = String(format: "%.1f", distance/1000) + " km"
    //                //"\(String(describing: Int(distance/1000)))"
    //            }
    //        }
    //    }
    
    
    func configureCell (model : FieldsData? , indexPath : IndexPath) {
        
        selectedIndexPath = indexPath
        imgFieldList.image = UIImage(named: "gameBg")
        btnGlive?.isHidden = !(^model?.gLiveExists) || !(GLiveConstants.isGliveEnabled)
        if let img = model?.mainImage?.original, let imgUrl = URL(string : img) {
            imgFieldList.loadImageWithUrl(with: imgUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { (image, error, cache, url) in

            })
        }
        
        btnPlayVideo.isHidden = model?.mainImage?.original?.contains(".mp4") == true ? false : true
        
        btnLikeField.isSelected = ^model?.isLiked
        
        lblNameField.text = model?.name
        let avgRating = ^model?.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.1f", (avgRating))) (\(String(describing: (^model?.reviewedBy))))"
        
        if L102Language.isRTL {
            
            lblFeaturesField.text = "・" + ^model?.size?.replacingOccurrences(of:"x", with: "*") + "・" + ^model?.groundType?.ar?.capitalized
        } else {
            
            lblFeaturesField.text = "・" + ^model?.size?.replacingOccurrences(of:"x", with: "*") + "・" + ^model?.groundType?.en?.capitalized
        }
        
        
        lblPrice.text = "string.SAR".localized + " \((model?.price) ?? Int(0.0))"
        
        ratingViewField.value = CGFloat(avgRating)
       
        if let count = model?.amenities?.count  {
            
            for index in 0...btnCollectionAmenities.count - 1 {
                if btnCollectionAmenities.count > index {
                    btnCollectionAmenities[index].setImage(nil, for: .normal)
                }
            }
            
            for index in 0 ... count - 1 {
                
                // Removre Xclamation
                
                if btnCollectionAmenities.count > index {
                    let amenitie = model?.amenities?[index]
                    btnCollectionAmenities[index].sd_setImage(with: URL(string: (amenitie?.whiteImage ?? "")), for: .normal)
                }
            }
            
        }
        
        //        // Arabic syntax
        //
        //        if L102Language.isRTL {
        //
        //            lblRating.text = "(\(String(describing: (/model?.reviewedBy)))) \(String(describing:  /model?.avgRating?.toDouble()?.toString))"
        //
        //            if let distance = model?.distance {
        //
        //                lblDistance.text = "كم " + String(format: "%.1f", distance/1000)
        //            }
        //
        //        } else {
        
        if let distance = model?.distance {
            
            let disStr = String(format:"%.1f",distance/1000)
            lblDistance.text = disStr + " " + "string.km".localized
        }
        //        }
    }
    
    
    @IBAction func actionLikeAndShareField(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        delegate?.actionLikeAndShare(indexpath :  selectedIndexPath , tag : sender.tag)
    }
    
}
