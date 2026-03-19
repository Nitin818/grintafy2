//
//  AttendencePlayerTVCell.swift
//  Grintafy
//
//  Created by admin on 19/08/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import IBAnimatable

class AttendencePlayerTVCell: UITableViewCell {
    
    @IBOutlet weak var imgTeamPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblTeamPlayerName: UILabel!
    @IBOutlet weak var lblTeamPlayerRating: UILabel!
    @IBOutlet weak var lblTeamPlayerPosition: UILabel!
    @IBOutlet weak var btnNoShow: AnimatableButton!
    @IBOutlet weak var viewElitePayStatus: UIView!
    @IBOutlet weak var lblElitePayStatus: UILabel!
    @IBOutlet var btnChat: UIButton!
    @IBOutlet weak var btnCheckBox: AnimatableButton!
    
    var onSelectTapped: (() -> Void)?
    var type = "NoShow"

    var joinData :PlayerIdData?{
        didSet{
            imgTeamPlayer.data = joinData
            if let img = joinData?.profilePicURL?.thumbnail {
                let imgUrl = URL(string : img)
                imgTeamPlayer?.loadImageWithUrl(with: imgUrl)
            } else {
                imgTeamPlayer?.image = ^joinData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            self.imgTeamPlayer?.shield = ^joinData?.shield
            self.imgTeamPlayer?.isFemale = ^joinData?.isFemale
            
            lblTeamPlayerName?.text = ^joinData?.fullName
            let avgRating = ^joinData?.avgRating?.toFloat()
            lblTeamPlayerRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            
            lblTeamPlayerPosition?.text  =   L102Language.isRTL ?  ^joinData?.position?.primary?.codeAr :  ^joinData?.position?.primary?.codeEn
            
            
            if joinData?.paymentStatus != nil{
                viewElitePayStatus?.isHidden = false
                switch joinData?.paymentStatus {
                case .notPaid:
                    viewElitePayStatus?.backgroundColor = UIColor(hexString: "8D3200")
                    lblElitePayStatus?.text = "Not Paid".localized
                case .paid:
                    viewElitePayStatus?.backgroundColor = UIColor(hexString: "1A4F24")
                    lblElitePayStatus?.text = "Paid Online".localized
                case .cashPaid:
                    viewElitePayStatus?.backgroundColor = UIColor(hexString: "1A4F24")
                    lblElitePayStatus?.text = "Paid Cash".localized
                case nil:
                    break
                }
                
            }else{
                viewElitePayStatus?.isHidden = true
            }
            
          
            
            if changeNoShowLocal == true{
                updateButtonState(isSelected: ^joinData?.isSelectedNoShow)
            }else{
                if type == "NoShow"{
                    updateButtonState(isSelected: ^joinData?.noShow)
                }else{
                    updateButtonState(isSelected: ^joinData?.isSelected)
                }
            }
            
            if ^joinData?.noShow{
                btnNoShow.isHidden = false
            }else{
                btnNoShow.isHidden = true
            }
            
         
        }
    }
    
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgTeamPlayer?.image = R.image.ic_place_holder()
        self.imgTeamPlayer?.imageData = nil
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        btnCheckBox.addTarget(self, action: #selector(handleSelect), for: .touchUpInside)
    }
    
    @objc private func handleSelect() {
        onSelectTapped?()
    }
    
    private func updateButtonState(isSelected: Bool) {
        let imageName = isSelected ? "checkbox_selected" : "CheckboxAttendence"
        btnCheckBox.setImage(UIImage(named: imageName), for: .normal)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    @IBAction func openChat(_ sender: Any) {
        //        guard let player = item else {
        //            return
        //        }
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        
        vc.recieverData = (id : joinData?._id , name : joinData?.fullName, profilePicURL : joinData?.profilePicURL?.original)
        //        vc.shield = /player.playerId?.shield
        vc.isFemale = ^joinData?.isFemale
        ez.topMostVC?.pushVC(vc)
    }
    
}
