//
//  LikedFieldsTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 20/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class LikedFieldsTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imgFieldList: UIImageView!
    @IBOutlet weak var lblFeaturesField: UILabel!
    
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    
    @IBOutlet weak var viewRatingStars: UIView!
    @IBOutlet weak var lblMoreAmenties: UILabel!
    
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblNameField: UILabel!
    
    @IBOutlet var btnCollectionAmenities: [UIButton]!
    
//    var items : LikedfieldData? {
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
//                lblDistance.text = String(format: "%.1f", distance/1000) + " km"
//                
//                let count = /items?.amenities?.count
//                
//                for index in 0..<count {
//                    
//                    if let imgAmenties = items?.amenities?[index].whiteImage {
//                        
//                        btnCollectionAmenities[index].loadImageWithUrl(with: URL(string : imgAmenties), for: .normal)
//                    }
//                }
//                lblMoreAmenties.isHidden = true
//                
//            }
//        }
//    }
    
}
