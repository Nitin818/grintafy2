//
//  SearchToFollowTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 04/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol DelegateIsInvitedInSearch {
    
    func btnIsInvitePressed(indexPath: IndexPath?)
}

class SearchToFollowTableViewCell: UITableViewCell {
    
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var imgFollowUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var btnInviteUser: UIButton!
    @IBOutlet weak var lblUserName: UILabel!
    let disposeBag = DisposeBag()

    var indexPath : IndexPath?
    var delegate : DelegateIsInvitedInSearch?
    var item : SearchToInviteData? {

        didSet{
            
            grintafyPlusIcon.isHidden = ^item?.grintafyPlus == false
            imgFollowUser.image = nil
            imgFollowUser.data = item
            if let img = item?.profilePicURL?.thumbnail {
                
                let imgUrl = URL(string : img)
                imgFollowUser.loadImageWithUrl(with: imgUrl)
                self.imgFollowUser?.shield = ^item?.shield
                self.imgFollowUser?.isFemale = ^item?.isFemale
                
            } else {
                
                imgFollowUser.image = ^item?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                self.imgFollowUser?.shield = ^item?.shield
                self.imgFollowUser?.isFemale = ^item?.isFemale
                
            }
            

            lblName.text = ^item?.fullName
            lblUserName.text = "@" + ^item?.username
            btnInviteUser.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            if let isInvited = item?.isInvited {
                if(isInvited)
                {
                    btnInviteUser.setTitle( "string.invited".localized , for: .normal)
                    btnInviteUser.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    btnInviteUser.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
                }
                else {
                    btnInviteUser.setTitle("buttonTitle.invite".localized , for: .normal)
                    btnInviteUser.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                    btnInviteUser.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
                }
            }
        }
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgFollowUser?.image = nil
        self.imgFollowUser?.imageData = nil

    }
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imgFollowUser.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnInviteUser.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (lblName.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblUserName.rx.textColor))
                .disposed(by: self.disposeBag)
        }


    override func awakeFromNib() {
         super.awakeFromNib()
        
        setUpTheme()

    }

    
    @IBAction func actnbtnInvite(_ sender: UIButton) {
        
        if(sender.titleLabel?.text == "buttonTitle.invite".localized) {
            sender.setTitle("string.invited".localized , for: .normal)
            btnInviteUser.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            btnInviteUser.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
            delegate?.btnIsInvitePressed(indexPath: indexPath)

        }
        
        
        
    }
}
