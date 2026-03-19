//
//  TeamStatusInvitesTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import IBAnimatable
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol TeamStatusInvitesTableViewCellDelegate {
    
    func actionOpenChatVC(userId : String? , name : String? , profilePic : String?)
    
    func deleteInvite(indexPath : IndexPath?,item:PeopleData)
    
  //  func playerSelected(indexPath: IndexPath?,playerId:String)
}

class TeamStatusInvitesTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imageViewStatus: UIImageView!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var imgTeamPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblTeamPlayerName: UILabel!
    @IBOutlet weak var lblTeamPlayerRating: UILabel!
    @IBOutlet weak var btnPlayerInviteStatus: UIButton!
    @IBOutlet weak var ratingView: HCSStarRatingView!
    @IBOutlet weak var lblPhoneNumber: UILabel!
    @IBOutlet weak var btnSelection: UIButton!
    @IBOutlet var btnChat: UIButton!

    //MARK: - --------Property--------------
    var delegate : TeamStatusInvitesTableViewCellDelegate?
    var indexPath : IndexPath?
    var selectedIndices = [Int]()
    var selectedButton:((_ index:Int)->())?
    let disposeBag = DisposeBag()
    
//    func setUpTheme() {
//
//        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//
//        imgTeamPlayer?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        btnChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark") : #imageLiteral(resourceName: "ic_chat_group") , for: .normal)
//        btnChat.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        btnPlayerInviteStatus.setBackgroundColor(AppMode.isDarkMode ? .clear :#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)
//
//        themeService.rx
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTeamPlayerName.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTeamPlayerRating.rx.textColor))
//            //                .bind({ $0.editProfileButtonBackgroundColor }, to: (lblTeamPlayerPosition.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblPhoneNumber.rx.textColor))
//            //
//            .disposed(by: self.disposeBag)
//
//    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgTeamPlayer.image = nil
        self.imgTeamPlayer.imageData = nil

    }

    override func awakeFromNib() {
        super.awakeFromNib()
//        setUpTheme()

//        if L102Language.isRTL {
//            ratingView.transform = CGAffineTransform(scaleX: -1, y: 1)
//            btnSelection.imageEdgeInsets = UIEdgeInsets(top: 0, left: 11, bottom: 0, right: 0)
//        }
    }
    
    
    var item : PeopleData? {
        
        didSet {
            
            imgTeamPlayer.data = item?.playerId
            if let img = item?.playerId?.profilePicURL?.thumbnail {
                imgTeamPlayer?.updateProfileImage(img)
            } else {
                imgTeamPlayer?.image = ^item?.playerId?.isFemale ? #imageLiteral(resourceName: "ic_girl_placeholder") : #imageLiteral(resourceName: "ic_place_holder")
            }
            
            self.imgTeamPlayer?.shield = ^item?.playerId?.shield
            self.imgTeamPlayer?.isFemale = ^item?.playerId?.isFemale

            lblTeamPlayerName?.text = ^item?.playerId?.fullName
            let avgRating = ^item?.playerId?.avgRating?.toFloat()
            lblTeamPlayerRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            lblPosition.text = L102Language.isRTL ? item?.playerId?.position?.primary?.codeAr : item?.playerId?.position?.primary?.codeEn

//            ratingView.value = CGFloat(avgRating)
            
//            lblPhoneNumber.text = ^item?.playerId?.mobileNo
//
//            lblPhoneNumber.addTapGesture { [weak self] (gesture) in
//
//                self?.callToANumber(number: (^self?.item?.playerId?.mobileNo).replacingOccurrences(of: "-", with: ""))
//            }
            
            if (item?.playerId?.status) != nil {
                
//                self.btnPlayerInviteStatus.setTitle(^item?.playerId?.status, for: .normal)
                self.lblStatus.text = ^item?.playerId?.status
                
                switch ^item?.playerId?.status {
                    
                case "Accepted":
                    self.lblStatus.text = L102Language.isRTL ? "قبول الطلب" : "Accepted".localized
                    self.imageViewStatus.image = UIImage(named: "CheckCircle")
                    self.imageViewStatus.isHidden = false
//                     btnPlayerInviteStatus.setTitle(L102Language.isRTL ? "وافق" : "Accepted".localized, for: .normal)
//                    setupButton(txtColor: #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), backgroundColor:  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , borderColor : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
//                    btnSelection.isEnabled = false
//                     btnSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                    
                case "Pending":
                    self.lblStatus.text = "Remove".localized//L102Language.isRTL ? "تحت الاجراء" : "On Hold".localized
                    self.imageViewStatus.image = UIImage(named: "")
                    self.imageViewStatus.isHidden = true
//                    self.imageViewStatus.image = UIImage(named: "Alarm")
//                     btnPlayerInviteStatus.setTitle(L102Language.isRTL ? "تحت الاجراء" : "Pending".localized, for: .normal)
//                    setupButton(txtColor: #colorLiteral(red: 0.55, green: 0.55, blue: 0.55, alpha: 1), backgroundColor: AppMode.isDarkMode ? .clear : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , borderColor : #colorLiteral(red: 0.55, green: 0.55, blue: 0.55, alpha: 1))
//                    btnSelection.isEnabled = true
                    
                case "Rejected":
                    self.lblStatus.text = L102Language.isRTL ? "رفض" : "Rejected".localized
                    self.imageViewStatus.image = UIImage(named: "Alarm")
                    self.imageViewStatus.isHidden = false
//                     btnPlayerInviteStatus.setTitle(L102Language.isRTL ? "رفض" : "Rejected".localized, for: .normal)
//                    setupButton(txtColor: #colorLiteral(red: 0.99, green: 0.2, blue: 0.2, alpha: 1), backgroundColor: AppMode.isDarkMode ? .clear : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , borderColor : #colorLiteral(red: 0.99, green: 0.2, blue: 0.2, alpha: 1))
//                    btnSelection.isEnabled = false
//                     btnSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                    
                default:
                    self.lblStatus.text = L102Language.isRTL ? "قبول الطلب" : "Accepted".localized
                    self.imageViewStatus.image = UIImage(named: "CheckCircle")
                    self.imageViewStatus.isHidden = false

//                    btnSelection.isEnabled = false
//                    btnSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                }
            }
        }
    }
    
    //MARK:- Setup Invite Status button
    
//    func setupButton(txtColor : UIColor , backgroundColor : UIColor , borderColor : UIColor) {
//        btnPlayerInviteStatus?.setBackgroundColor(backgroundColor, forState: .normal)
//        btnPlayerInviteStatus.borderColor = borderColor
//        btnPlayerInviteStatus?.setTitleColor(txtColor, for: .normal)
//    }
    
    
    @IBAction func actnBtnPlayerInviteStatus(_ sender: UIButton) {
        if (lblStatus.text == "Remove".localized) {
            if let topVC = ez.topMostVC  {
                Alerts.shared.showAlertWithActionBlock(title: "AreYouSureToCancelRequset".localized , message: "", actionTitle: "alertTitle.ok".localized, viewController: topVC) { [weak self] in
                    
                    self?.delegate?.deleteInvite(indexPath: self?.indexPath,item:(self?.item!)!)
                }
            }
        }
    }
    
    
    @IBAction func actionBtnSelection(_ sender: Any) {
        selectedButton?(indexPath!.row)
    }
    
    
    // MARK: - ------------- Call A number---------------
    func callToANumber(number : String) {
        
        if let url = URL(string: "tel://\(number)") {
            
            if #available(iOS 10, *) {
                UIApplication.shared.open(url)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
    }
    
    @IBAction func actionMsgToUser(_ sender: Any) {
        self.delegate?.actionOpenChatVC(userId : item?.playerId?._id , name : ^item?.playerId?.userName, profilePic : ^item?.playerId?.profilePicURL?.thumbnail)
    }
    
    @IBAction func actnInviteAction(_ sender: Any) {
        if (lblStatus.text == "Remove".localized) {
            if let topVC = ez.topMostVC  {
                Alerts.shared.showAlertWithActionBlock(title: "AreYouSureToCancelRequset".localized , message: "", actionTitle: "alertTitle.ok".localized, viewController: topVC) { [weak self] in
                    
                    self?.delegate?.deleteInvite(indexPath: self?.indexPath,item:(self?.item!)!)
                }
            }
        }
    }
    
    func removeSelectedIndices(){
        self.selectedIndices.removeAll()
    }
}
