//
//  collectionCellPhotos.swift
//  TimePaasSwift
//
//  Created by Aseem 3 on 16/06/17.
//  Copyright © 2017 rjt. All rights reserved.
//

import UIKit

class collectionCellPhotos: UICollectionViewCell {
    
    //MARK:-Outlet
    @IBOutlet weak var imgPic: UIImageView!
    
    
    //MARK:-ConfigureCell
    func configureColl(name : String, indexpath : IndexPath) {
        guard let img = UIImage(named: name) else {return}
       imgPic.image = img
    }
        
    func resizeImage(image: UIImage, newWidth: CGFloat) -> UIImage {
        
        let scale = newWidth / image.size.width
        let newHeight = image.size.height * scale
        UIGraphicsBeginImageContext(CGSize(width: newWidth, height: newHeight))
        image.draw(in: CGRect(x: 0, y: 0, w: newWidth, h: newHeight))
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage!
    }

}
