//
//  GroupMemberCell.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions
import SDWebImage

protocol MemberCellDelegate: class {
    func memberCellLongPressed(member: GroupMember?, indexPath: IndexPath?)
}

class GroupMemberCell: UITableViewCell {

    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var imgViewMember: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUsername: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var ratingView: HCSStarRatingView!
    @IBOutlet weak var btnChat: AnimatableButton!
    @IBOutlet weak var lblKeyPosition: UILabel!
    
    weak var delegate: MemberCellDelegate?
    var indexPath: IndexPath?
    var member : GroupMember? {
        
        didSet {
            lblKeyPosition?.isHidden = ^member?.isDeleted
            lblKeyPosition?.text = L102Language.isRTL ? member?.position?.primary?.codeAr : member?.position?.primary?.codeEn
            grintafyPlusIcon.isHidden = ^member?.grintafyPlus == false
            imgViewMember.data = member
            imgViewMember?.image = ^member?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            if let imageUrl = member?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
                imgViewMember?.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            }
            self.imgViewMember?.shield = ^member?.shield
            self.imgViewMember?.isFemale = ^member?.isFemale

            btnChat?.isHidden = member?._id == UserSingleton.shared.loggedInUser?.data?._id || ^member?.isDeleted
            lblUsername?.text = member?.fullName
            let avgRating = ^member?.avgRating?.toFloat()
            lblRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            ratingView?.value = CGFloat(avgRating)
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imgViewMember?.addTapGesture(action: { [weak self] (gesture) in
            guard let weakSelf = self else { return }
            self?.showImageViewer(original: weakSelf.member?.profilePicURL?.thumbnail, thumbnail: weakSelf.member?.profilePicURL?.thumbnail, refernceView: weakSelf, thumbnailImg: weakSelf.imgViewMember.image)
        })
        
        self.addLongPressGesture {[weak self] (gesture) in
            self?.delegate?.memberCellLongPressed(member: self?.member, indexPath: self?.indexPath)
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgViewMember?.image = nil
        imgViewMember?.imageData = nil
        
    }
    
    
    func showImageViewer(original: String?, thumbnail:String?, refernceView : UIView, thumbnailImg: UIImage?) {
        
        let imgUrl = URL(string : ^original)
        let thmbUrl = URL(string: ^thumbnail)
        
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
        let thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
        img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
    
        let galleryPreview = INSPhotosViewController(photos: [img], initialPhoto: img, referenceView: refernceView)
        ez.topMostVC?.present(galleryPreview, animated: true, completion: nil)
    }
    
    @IBAction func chatBtnAction(_ sender: Any) {
        guard let player = member else {
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else { return }
        
        vc.recieverData = (id : player._id , name : ^player.fullName, profilePicURL : ^player.profilePicURL?.original)
//        vc.shield = /player.shield
        vc.isFemale = ^player.isFemale
        ez.topMostVC?.pushVC(vc)
    }
}
