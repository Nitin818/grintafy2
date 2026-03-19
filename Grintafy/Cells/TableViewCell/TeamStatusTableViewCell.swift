//
//  TeamStatusTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol TeamStatusTableDelegate {
    
    func btnAcceptRejectPressed(indexpath : IndexPath?)
    func btnDeclinePressed(indexpath : IndexPath?)
    func btnDeclineElitePressed(indexpath : IndexPath?)
    
}

class TeamStatusTableViewCell: UITableViewCell {
    
    @IBOutlet weak var viewPaymentPending: UIView!
    @IBOutlet weak var viewRemove: UIView!
    @IBOutlet weak var viewAccepted: UIView!
    @IBOutlet weak var imageViewStcPay: UIImageView!
    @IBOutlet weak var lblPlayerPosition: UILabel!
    @IBOutlet weak var imgTeamPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblTeamPlayerName: UILabel!
    @IBOutlet weak var lblTeamPlayerRating: UILabel!
    @IBOutlet weak var lblTeamPlayerPosition: UILabel!
    
    @IBOutlet weak var btnDecline: UIButton!
    @IBOutlet weak var btnRequestStatus: AnimatableButton!
    @IBOutlet weak var ratingView: HCSStarRatingView!
    @IBOutlet weak var lblPhoneNumber: UILabel!
    @IBOutlet var btnChat: UIButton!
    @IBOutlet weak var buttonSelection: UIButton!
    @IBOutlet weak var btnCheckBox: UIButton!
    @IBOutlet weak var btnCheckBoxWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageViewShieldLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblCaptainStatus: UILabel!
    @IBOutlet weak var viewCaptainStatus: UIView!
    @IBOutlet weak var lblRemove: UILabel!
    @IBOutlet weak var lblAccepted: UILabel!
    
    @IBOutlet weak var viewElitePayStatus: UIView!
    @IBOutlet weak var lblElitePayStatus: UILabel!
    
    @IBOutlet weak var btnChatTrailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnChatSuperViewTrailingConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnNewCheckBox: UIButton!
    @IBOutlet weak var viewCheckBox: UIView!
    
    let disposeBag = DisposeBag()

    var delegate : TeamStatusTableDelegate?
    var isJoined : Bool?
    var isStanByTab = false
    var indexpath : IndexPath?
    var isFromSTCJoinedList:Bool = false
    
    var selectedButton:((_ index:Int)->())?
    
//    func setUpTheme() {
//
//        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//
//        lblPlayerPosition.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
//        lblPlayerPosition.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//
//        imgTeamPlayer?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        btnChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark") : #imageLiteral(resourceName: "ic_chat_group") , for: .normal)
//        btnChat.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        btnRequestStatus.setBackgroundColor(isFromSTCJoinedList ? .clear : (AppMode.isDarkMode ? .clear :#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)), forState: .normal)
//        btnDecline.setBackgroundColor(AppMode.isDarkMode ? .clear :#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)
//
//        themeService.rx
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTeamPlayerName.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTeamPlayerRating.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblPhoneNumber.rx.textColor))
//            //
//            .disposed(by: self.disposeBag)
//
////        btnRequestStatus.setImage(nil, for: .normal)
//        if let playerPosition = lblTeamPlayerPosition{
//            themeService.rx
//
//                .bind({ $0.editProfileButtonBackgroundColor }, to: (playerPosition.rx.textColor))
//
//                .disposed(by: self.disposeBag)
//        }
//
//    }

    override func awakeFromNib() {
        super.awakeFromNib()
//        setUpTheme()
//        if L102Language.isRTL {
//            ratingView.transform = CGAffineTransform(scaleX: -1, y: 1)
//            buttonSelection.imageEdgeInsets = UIEdgeInsets(top: 0, left: 11, bottom: 0, right: 0)
//        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgTeamPlayer?.image = R.image.ic_place_holder()
        self.imgTeamPlayer?.imageData = nil

    }
    
    var tryOutValue = false
    
    var item : PeopleData? {
        didSet {
            if tryOutValue == false{
                if item?.playerId?.label != ""{
                    viewCaptainStatus?.isHidden = false
                    switch item?.playerId?.label {
                    case "captainA":
                        lblCaptainStatus?.text = "Captain A".localized
                    case "captainB":
                        lblCaptainStatus?.text = "Captain B".localized
                    case "teamA":
                        lblCaptainStatus?.text = "Team A".localized
                    case "teamB":
                        lblCaptainStatus?.text = "Team B".localized
                    default:
                        viewCaptainStatus?.isHidden = true
                    }
                    // lblCaptainStatus?.text = item2?.label
                }else{
                    viewCaptainStatus?.isHidden = true
                }
            }else{
                viewCaptainStatus?.isHidden = true
            }
            
            imgTeamPlayer.data = item?.playerId
            if let img = item?.playerId?.profilePicURL?.thumbnail {
                let imgUrl = URL(string : img)
                imgTeamPlayer?.loadImageWithUrl(with: imgUrl)
            } else {
                imgTeamPlayer?.image = ^item?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            self.imgTeamPlayer?.shield = ^item?.playerId?.shield
            self.imgTeamPlayer?.isFemale = ^item?.playerId?.isFemale
            self.lblAccepted?.text = L102Language.isRTL ? "قبول الطلب" : "Accepted".localized
            lblPlayerPosition.text = L102Language.isRTL ? item?.playerId?.position?.primary?.codeAr : item?.playerId?.position?.primary?.codeEn
//            
            lblTeamPlayerName?.text = ^item?.playerId?.fullName
            let avgRating = ^item?.playerId?.avgRating?.toFloat()
            lblTeamPlayerRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            
            lblPhoneNumber.text = ^item?.playerId?.mobileNo
            lblTeamPlayerPosition?.text  =   L102Language.isRTL ?  ^item?.playerId?.position?.primary?.codeAr :  ^item?.playerId?.position?.primary?.codeEn
            
            lblPhoneNumber.addTapGesture { [weak self] (gesture) in
                self?.callToANumber(number: (^self?.item?.playerId?.mobileNo).replacingOccurrences(of: "-", with: ""))
            }
            
            lblRemove?.text = "Remove".localized
            
            ratingView.value = CGFloat(avgRating)
            
            if (item?.playerId?.status) != nil {
//                self.btnRequestStatus.setTitle(^item?.playerId?.status, for: .normal)
                
                
            } else { }
            
          
            if(isJoined == true){
                
                viewRemove?.isHidden = false
                viewAccepted?.isHidden = true
                viewPaymentPending?.isHidden = true
                btnDecline?.isHidden = true
                btnRequestStatus?.isHidden = true
//                configureCell(HideLabel: false, hideButton: true)
//                setupButton(button: btnRequestStatus, txtColor: #colorLiteral(red: 0.9647058824, green: 0.1960784314, blue: 0.2, alpha: 1), backgroundColor: AppMode.isDarkMode ? .clear :#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), borderColor: #colorLiteral(red: 0.9647058824, green: 0.1960784314, blue: 0.2, alpha: 1), title: "Remove".localized)
                
            } else {
                
                viewRemove?.isHidden = true
                viewAccepted?.isHidden = true
                viewPaymentPending?.isHidden = true
                btnDecline?.isHidden = false
                btnRequestStatus?.isHidden = false

//                configureCell(HideLabel: true, hideButton: false)
//                setupButton(button: btnRequestStatus, txtColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3712034225, green: 0.4764848948, blue: 0.2736793458, alpha: 1), backgroundColor: AppMode.isDarkMode ? .clear :#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), borderColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3712034225, green: 0.4764848948, blue: 0.2736793458, alpha: 1), title: "Accept".localized)
                
            }
            
            
            imageViewStcPay?.isHidden = true
            
            if (item?.playerId?.status) == "PaymentPending" {
                
//                btnRequestStatus.setBackgroundColor(.clear, forState: .normal)
//                btnRequestStatus.setBackgroundImage(nil, for: .normal)

//                configureCell(HideLabel: false, hideButton: true)
//                setupButton(button: btnRequestStatus, txtColor:  #colorLiteral(red: 0.55, green: 0.55, blue: 0.55, alpha: 1), backgroundColor: AppMode.isDarkMode ? .clear : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), borderColor: #colorLiteral(red: 0.55, green: 0.55, blue: 0.55, alpha: 1), title: L102Language.isRTL ? "تحت الاجراء" : "Pending".localized)
                viewPaymentPending?.isHidden = true
                viewAccepted?.isHidden = true
                viewRemove?.isHidden = false
                
                btnDecline?.isHidden = true
                btnRequestStatus?.isHidden = true
                btnChat?.isHidden = true
                
            }else if (item?.playerId?.status) == "Accepted" && isFromSTCJoinedList {
                
//                imageViewStcPay.isHidden = false
//                imageViewStcPay.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card") : #imageLiteral(resourceName: "ic_online_card_black")
                
//                btnRequestStatus.setBackgroundImage(nil, for: .normal)
//                btnRequestStatus.setBackgroundColor(.clear, forState: .normal)

//                configureCell(HideLabel: false, hideButton: true)
                viewPaymentPending?.isHidden = true
                viewAccepted?.isHidden = false
                viewRemove?.isHidden = true
                
                btnDecline?.isHidden = true
                btnRequestStatus?.isHidden = true
                
//                setupButton(button: btnRequestStatus, txtColor: AppMode.isDarkMode ? UIColor.black : UIColor.white, backgroundColor:  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), borderColor: UIColor.clear, title: L102Language.isRTL ? "تم الدفع" : "Paid".localized)
//                btnRequestStatus.isEnabled = false

            }
            
            
            if item?.playerId?.paymentStatus != nil{
                viewElitePayStatus?.isHidden = false
                viewPaymentPending?.isHidden = true
                viewRemove?.isHidden = true
                viewAccepted?.isHidden = true
                btnChatTrailingConstraint?.isActive = false
                btnChatSuperViewTrailingConstraint?.isActive = true
                switch item?.playerId?.paymentStatus {
                case .notPaid:
                    viewElitePayStatus?.backgroundColor = UIColor(hexString: "8D3200")
                    lblElitePayStatus?.text = "Not Paid".localized
                    btnDecline?.isHidden = false
                    btnChatTrailingConstraint?.isActive = true
                    btnChatSuperViewTrailingConstraint?.isActive = false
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
                btnChatTrailingConstraint?.isActive = true
                btnChatSuperViewTrailingConstraint?.isActive = false
            }
            
        }
    }
    //MARK:- Setup Invite Status button
//    func setupButton( button : UIButton , txtColor : UIColor , backgroundColor : UIColor , borderColor : UIColor , title : String) {
//
//        button.borderColor = borderColor
//        button.backgroundColor = backgroundColor
//        button.setTitleColor(txtColor, for: .normal)
//        button.setTitle(title, for: .normal)
//
//    }
    
    func configureCell(HideLabel : Bool , hideButton : Bool) {
        lblTeamPlayerPosition?.isHidden = HideLabel
        btnDecline.isHidden = hideButton
    }
    
    @IBAction func actnBtnRequestStatus(_ sender: UIButton) {
        delegate?.btnAcceptRejectPressed(indexpath: indexpath)
    }

    @IBAction func actnBtnDecline(_ sender: UIButton) {
        
        if item?.playerId?.paymentStatus != nil{
            switch item?.playerId?.paymentStatus {
            case .notPaid:
                delegate?.btnDeclineElitePressed(indexpath: indexpath)
               return
            case .paid:
               break
            case .cashPaid:
               break
            case nil:
                break
            }
        }
        
        delegate?.btnDeclinePressed(indexpath: indexpath)
    }
    
    @IBAction func openChat(_ sender: Any) {
        guard let player = item else {
            return
        }
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        
        vc.recieverData = (id : player.playerId?._id , name : ^player.playerId?.fullName, profilePicURL : ^player.playerId?.profilePicURL?.original)
//        vc.shield = /player.playerId?.shield
        vc.isFemale = ^player.playerId?.isFemale
        ez.topMostVC?.pushVC(vc)
    }
    
    // MARK: -  Call A number
    
    func callToANumber(number : String) {
        
        if let url = URL(string: "tel://\(number)") {
            
            if #available(iOS 10, *) {
                UIApplication.shared.open(url)
                
            } else {
                UIApplication.shared.openURL(url)
            }
        }
    }
    
    
    @IBAction func buttonActionSelection(_ sender: Any) {
        selectedButton?(indexpath!.row)
    }
    
}
