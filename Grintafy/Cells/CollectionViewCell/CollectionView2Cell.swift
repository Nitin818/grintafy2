//
//  CollectionView2Cell.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 04/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class CollectionView2Cell: UICollectionViewCell {
    
    @IBOutlet weak var imgVw: UIImageView!
    @IBOutlet weak var imgVwUpperPattern: UIImageView!
    @IBOutlet weak var imgVwBottomPattern: UIImageView!
    @IBOutlet weak var lblTowTom: UILabel!
    
  
    
   
    
   var gradient:CAGradientLayer?
     
     
     override func awakeFromNib() {
         super.awakeFromNib()
         
         
         addGradient()

     }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        gradient?.frame = UIScreen.main.bounds
        
    }
    
    func addGradient(){
        
        gradient = CAGradientLayer()
        imgVw?.frame = imgVw.bounds
        gradient?.colors = [UIColor.clear.cgColor, UIColor.black.cgColor, UIColor.black.cgColor, UIColor.clear.cgColor]
        gradient?.locations = [0, 0.2, 0.6, 1]
        imgVw.layer.mask = gradient
       
    }
    
     func configureCell (model : Feeds , indexpath : IndexPath , isForMonth: Bool) {
        
            let imgArr = ["ic_week_bg_new","ic_week_bg_new"]
            let imgArrUpperPattern = ["ic_pattern2_1.0_feeds_new","ic_pattern2_1.0_feeds_new"]
            let imgArrBottomPattern = ["ic_pattern2_2.0_feeds_new","ic_pattern2_2.0_feeds_new"]

    //        imgVw.contentMode = model.activityImage?[indexpath.row].type == "vertical" ? .scaleAspectFill : .scaleAspectFit

            imgVw.image = UIImage(named: isForMonth ? imgArr[0] : imgArr[1])
            imgVwUpperPattern.image = UIImage(named: isForMonth ? imgArrUpperPattern[0] : imgArrUpperPattern[1])
            imgVwBottomPattern.image = UIImage(named: isForMonth ? imgArrBottomPattern[0] : imgArrBottomPattern[1])
            lblTowTom.text = isForMonth ? "month_newtext".localized : "week_newtext".localized
            lblTowTom.textColor = isForMonth ? #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1) : #colorLiteral(red: 0.2588235294, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            lblTowTom.textAlignment = L102Language.isRTL ? .right : .left
            
            imgVwUpperPattern.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
            imgVwBottomPattern.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
        }
    
    
//    func configureCell (str: String?, upperPattern: String?, bottomPattern: String?, lblTitle: String?, lblColor: UIColor?) {
//
//        imgVw.image = UIImage(named: str ?? "messi")
//        imgVwUpperPattern.image = UIImage(named: upperPattern ?? "messi")
//        imgVwBottomPattern.image = UIImage(named: bottomPattern ?? "messi")
//        lblTowTom.text = lblTitle
//        lblTowTom.textColor = lblColor
//
////        if UIDevice().userInterfaceIdiom == .phone {
////            switch UIScreen.main.nativeBounds.height {
////            case 1136:
////                print("iPhone 5 or 5S or 5C or SE")
////            case 1334:
////                print("iPhone 6/6S/7/8")
////            case 1920, 2208:
////                print("iPhone 6+/6S+/7+/8+")
////            case 2436:
////                print("iPhone X, XS, 11 Pro")
//////                towTomTopMarginConstraint.constant = -210
////            case 2688:
////                print("iPhone XS Max, 11 Pro Max")
//////                towTomTopMarginConstraint.constant = -235
////            case 1792:
////                print("iPhone XR, 11")
////                if UserDefaults.standard.object(forKey: "isGLiveEnabled") != nil {
////                    towTomTopMarginConstraint.constant = UserDefaults.standard.object(forKey: "isGLiveEnabled") as! Bool == true ? 80 : 150
////                }
////            default:
////                print("Unknown")
////            }
////        }
//    }

}
