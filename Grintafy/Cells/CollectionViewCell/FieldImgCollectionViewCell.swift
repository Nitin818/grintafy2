//
//  FieldImgCollectionViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 03/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class FieldImgCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgField: UIImageView!
    @IBOutlet weak var btnPlayVideo: UIButton!
    
    
    var item : FieldMedia? {
        didSet {
            
            if (item?.original?.contains(".mp4") == true){
                
                guard let thumb =  item?.thumbnail else {return}
                imgField.loadImageWithUrl(with: URL(string: thumb))
                btnPlayVideo.isHidden = false
                
            }else {
                
                guard let original =  item?.original else {return}
                imgField.loadImageWithUrl(with: URL(string: original))
                btnPlayVideo.isHidden = true
            }
        }
    }
}
