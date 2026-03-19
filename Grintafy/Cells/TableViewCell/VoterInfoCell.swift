//
//  VoterInfoCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/24/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class VoterInfoCell: UITableViewCell {
    @IBOutlet var imgVoter: GrintafyPlayerCardImageView!
    @IBOutlet var lblUsername: UILabel!
    @IBOutlet var lblRating: UILabel!
    @IBOutlet var ratingView: HCSStarRatingView!
    @IBOutlet var lblTimeAndDate: UILabel!
    @IBOutlet var btnChat: UIButton!
    
    var voter: Voter? {
        didSet {
            configureCell()
        }
    }

        let disposeBag = DisposeBag()

            func setUpTheme() {

                AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
                 
                imgVoter.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                btnChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark") : #imageLiteral(resourceName: "ic_chat_group") , for: .normal)
                btnChat.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//                btnChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark") : #imageLiteral(resourceName: "ic_chat_group") , for: .normal)
//                btnPlayerInviteStatus.setBackgroundColor(AppMode.isDarkMode ? .clear :#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)

                themeService.rx
                    .bind({ $0.editProfileButtonTitleColor }, to: (lblUsername.rx.textColor))
                    .bind({ $0.editProfileButtonTitleColor }, to: (lblRating.rx.textColor))
    //                .bind({ $0.editProfileButtonBackgroundColor }, to: (lblTeamPlayerPosition.rx.textColor))
                    .bind({ $0.editProfileButtonTitleColor }, to: (lblTimeAndDate.rx.textColor))
        //
                    .disposed(by: self.disposeBag)

                }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgVoter?.imageData = nil
        imgVoter?.image = nil
        
        //imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")
    }

    func configureCell() {
        guard let voter = voter else {
            return
        }
        lblUsername.text = voter.userName
        
        let avgRating = ^voter.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.0f", ((avgRating) * 20)))"
        
        ratingView.value = CGFloat(avgRating)
        
        imgVoter.data = voter
        imgVoter.image = UIImage.init(named: "ic_placeholder_B")
        if let thumb =  voter.profilePicURL?.thumbnail, let thumbUrl = URL(string : thumb) {
            imgVoter.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage.init(named: "ic_placeholder_B"), options: .highPriority, completed: nil)
        }
        self.imgVoter?.shield = ^voter.shield
        self.imgVoter?.isFemale = ^voter.isFemale

        btnChat.isHidden = Utility.shared.isMe(voter._id)
    }
    
    @IBAction func openChat(_ sender: Any) {
        guard let voter = voter else {
            return
        }
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        
        vc.recieverData = (id : voter._id , name : voter.fullName, profilePicURL : voter.profilePicURL?.original)
//        vc.shield = ^voter.shield
        vc.isFemale = ^voter.isFemale
        ez.topMostVC?.pushVC(vc)
    }
}
