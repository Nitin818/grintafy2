//
//  LocationReceiverCell.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class LocationReceiverCell: BaseMessageCell {

    @IBOutlet weak var imgView: UIImageView?
    
    var thumbUrlStr: String?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imgView?.addTapGesture(action: { [weak self] (gesture) in
            guard let lat = self?.item?.lat , let long = self?.item?.lng else {return}
            self?.delegate?.openGoogleMapApp(latitude: lat , longitude: long)
        })
    }
    
    override func configureCellUI() {
        super.configureCellUI()
        
        if let img = item?.locationUrl {
            thumbUrlStr = img
            let imgUrl = URL(string : ^img.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed))
            
            imgView?.loadImageWithUrl(with: imgUrl, placeholderImage: nil, options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                if self?.thumbUrlStr != url?.absoluteString {
                    self?.imgView?.loadImageWithUrl(with: URL(string : ^self?.thumbUrlStr), placeholderImage: image, options: .highPriority, completed: nil)
                }
            })
        }
    }
}
