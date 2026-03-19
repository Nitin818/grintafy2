//
//  InviteToGroupCell.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol AddToGroupDelegate: class {
    func addToGroup(indexPath: IndexPath?)
}

class InviteToGroupCell: UITableViewCell {

    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblUserRating: UILabel!
    @IBOutlet weak var btnAdd: UIButton?
    @IBOutlet weak var ratingViewPlayer :HCSStarRatingView?
    @IBOutlet weak var lblKeyPosition: UILabel!

    let disposeBag = DisposeBag()
    var indexPath : IndexPath?
    weak var delegate : AddToGroupDelegate?
    var item : GroupMember? {
        
        didSet {
            
            
            lblKeyPosition?.isHidden = ^item?.isDeleted
            lblKeyPosition?.text = L102Language.isRTL ? item?.position?.primary?.codeAr : item?.position?.primary?.codeEn
            
            imgUser.data = item
            imgUser?.image = ^item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            if let imageUrl = item?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
                imgUser?.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            }
            self.imgUser?.shield = ^item?.shield
            self.imgUser?.isFemale = ^item?.isFemale

            btnAdd?.isHidden = (item?._id == UserSingleton.shared.loggedInUser?.data?._id || ^item?.isCurrentMember)
            lblUserName?.text = item?.fullName
            let avgRating = ^item?.avgRating?.toFloat()
            lblUserRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
            
            ratingViewPlayer?.value = CGFloat(avgRating)
            
            if (^item?.isAdded) {
                
                btnAdd?.setTitle( "Added".localized, for: .normal)
                btnAdd?.backgroundColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                btnAdd?.setTitleColor(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
                btnAdd?.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                
            } else {
                btnAdd?.setTitle("Add".localized , for: .normal)
                btnAdd?.backgroundColor = AppMode.isDarkMode ? .clear : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                btnAdd?.setTitleColor( AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
                btnAdd?.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            }
        }
        
    }
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imgUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (lblUserName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblUserRating.rx.textColor))
            .disposed(by: self.disposeBag)

        }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

        if L102Language.isRTL {
            ratingViewPlayer?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgUser?.image = nil
        imgUser?.imageData = nil
        
    }
    
    //MARK:- Action Invite
    @IBAction func actionBtnAdd(_ sender: UIButton) {
        
        if(sender.titleLabel?.text == "Add".localized) {
            sender.isUserInteractionEnabled = false
            delegate?.addToGroup(indexPath: self.indexPath)
            sender.setTitle("Added".localized , for: .normal)
            btnAdd?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnAdd?.setTitleColor(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
            sender.isUserInteractionEnabled = true
        }
    }
}
