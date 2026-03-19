//
//  ChatSearchTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 10/08/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class ChatSearchTableViewCell: UITableViewCell {
    
    //MARK:- Outlet
    @IBOutlet weak var lblName: UILabel?
    @IBOutlet weak var imgPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUserName: UILabel?
    @IBOutlet weak var vwSeparator: UIView!

    //MARK:- Properties
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgPlayer?.image = nil
        imgPlayer?.imageData = nil

    }
    
    var item : UserDetails? {
        didSet {
            
            lblUserName?.text = ^item?.userName
            lblName?.text = ^item?.fullName
            imgPlayer.data = item

            imgPlayer?.image = R.image.ic_place_holder()
            if let userImg = item?.profilePicURL?.thumbnail {
                imgPlayer?.loadImageWithUrl(with: URL(string: userImg),
                                       placeholderImage: R.image.ic_place_holder(),
                                       options: .highPriority, completed: nil)
                self.imgPlayer?.shield = ^item?.shield
                self.imgPlayer?.isFemale = ^item?.isFemale
            }
        }
    }
}
