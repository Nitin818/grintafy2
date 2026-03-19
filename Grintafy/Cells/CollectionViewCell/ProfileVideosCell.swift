//
//  ProfileVideosCell.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 10/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

protocol ProfileVideosCellDelegate: class {
    func btnMorePressed(tag: Int)
}

class ProfileVideosCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewComment: UIImageView!
    @IBOutlet weak var imageViewHeartIcon: UIImageView!
    @IBOutlet weak var imageViewViewCount: UIImageView!
    @IBOutlet weak var stackViewViewsCount: UIStackView!
    @IBOutlet weak var lblViewsCount: UILabel!
    @IBOutlet var imgVwProfilePic: UIImageView!
    @IBOutlet weak var lblLikes: UILabel!
    @IBOutlet weak var lblComments: UILabel!
    @IBOutlet weak var btnMore: UIButton!
    var delegate:ProfileVideosCellDelegate!
    
    func configureCell (imgVwProfilePic : String , lblLikes : Int, lblComments:Int, indexPath: IndexPath) {
     
        imageViewViewCount.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_video_views_light_green") : #imageLiteral(resourceName: "ic_video_views_light_green")
        imageViewHeartIcon.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_video_heart_new") : #imageLiteral(resourceName: "ic_video_heart_white_new")
        imageViewComment.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_video_comments_new") : #imageLiteral(resourceName: "ic_video_comments_white_new")
        
        if L102Language.isRTL {
            btnMore.transform = CGAffineTransform(scaleX: -1, y: 1)
        }

        self.imgVwProfilePic.loadImageWithUrl(with: URL(string: imgVwProfilePic))
        self.lblLikes.text = lblLikes.roundedWithAbbreviations
        self.lblComments.text = lblComments.toString
        btnMore.tag = indexPath.row
        stackViewViewsCount?.isHidden = false
    }

    //MARK: - More Button
    @IBAction func actionMoreButton(_ sender: Any) {
        delegate.btnMorePressed(tag: (sender as AnyObject).tag)
    }

}
