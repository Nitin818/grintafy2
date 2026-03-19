//
//  PromotionsTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 08/11/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class PromotionsTableViewCell: UITableViewCell {

    
    @IBOutlet weak var btnSubscribe: UIButton!
    @IBOutlet weak var imageViewRedTicket: UIImageView!
    @IBOutlet weak var imageViewBackground: UIImageView!
    @IBOutlet weak var imageViewIcon: UIImageViewCustom!
    @IBOutlet weak var imageViewCopy: UIImageViewCustom!
    @IBOutlet weak var lblOff: UILabel!
    @IBOutlet weak var lblBottom: LabelTitle!
    @IBOutlet weak var lblCode: LabelTitleGreen!
    @IBOutlet weak var lblCodeSubtitle: LabelTitle!
    @IBOutlet weak var lblCodeUsage: LabelTitle!
    
    private var data:PromoCodeDataNew?
    var comeFromPayment = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
//        btnSubscribe.setGrintafyPlusGradient()
        imageViewRedTicket.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        imageViewBackground.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        lblCode.textColor = .white
        lblCodeUsage.textColor = .white
        lblCodeSubtitle.textColor = .white
        lblBottom.textColor = .white
        if comeFromPayment == false {
            imageViewCopy.addTapGesture { [weak self] _ in
                
                guard let self = self else {return}
                
                UIPasteboard.general.string = ^self.data?.code
                
                if comeFromPayment == false{
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Copied to clipboard".localized, type: .info)
                    self.apiCopyPromo(promoId: self.data?._id, type: self.data?.forType)
                }
                
            }
        }else{
            imageViewCopy.isUserInteractionEnabled = false
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCell(data:PromoCodeDataNew?){
        
        lblCodeUsage?.isHidden = data?.usage == nil
        lblCodeUsage?.text = "Time of used".localized + " \(^data?.usage?.used)/\(^data?.usage?.limit)"
        
        if (^data?.premium){
            
            btnSubscribe.isHidden = ^UserSingleton.shared.menuModal?.gplus?.grintafyPlus
            imageViewCopy.isHidden = btnSubscribe.isHidden == false
            imageViewCopy.image = UIImage(named: "ic_no_data_foundPreminumPromotionNew")
            imageViewRedTicket.image = UIImage(named: "promotionYelloImgNew")
            lblOff.textColor = UIColor.black
        }else{
            
            btnSubscribe.isHidden = true
            imageViewCopy.isHidden = false
            if comeFromPayment == true{
                imageViewCopy.isUserInteractionEnabled = false
            }
            imageViewCopy.image = UIImage(named: "ic_no_data_foundPromotionNew")
            imageViewRedTicket.image = UIImage(named: "promotionGreenImgNew")
            lblOff.textColor = UIColor.white
        }
        
        self.data = data
        lblCode.text = ^data?.code
        lblBottom.text = ^data?.subtitle
        
        if (^data?.forType == "game"){
            
            imageViewIcon.image = AppMode.isDarkMode ? UIImage(named: "ic_game_red") : UIImage(named: "ic_game_red")
//            imageViewBackground.image = AppMode.isDarkMode ? UIImage(named: "ic_bg_game_dark_arabic_new_hdpi") : UIImage(named: "ic_bg_game_dark_arabic_new_hdpi")
            imageViewBackground.image = AppMode.isDarkMode ? UIImage(named: "ic_bg_field_dark_new") : UIImage(named: "ic_bg_field_dark_new")
            
        }else{
            
            imageViewIcon.image = AppMode.isDarkMode ? UIImage(named: "ic_field_red") : UIImage(named: "ic_field_red")
            imageViewBackground.image = AppMode.isDarkMode ? UIImage(named: "ic_bg_field_dark_new") : UIImage(named: "ic_bg_field_dark_new")
        }
        
        let amount = ^data?.amount?.removeZerosFromEnd()
        
        if (^data?.type == "fixed"){
            
            lblOff.text = "\("SAR".localized) \(amount) \("off".localized)"

        }else{
            
            lblOff.text = "\(amount)% \("off".localized)"
            
        }
        
        let dateAndTime = data?.end?.stringToFullDateFormatForChat().toString(format: "E, MMM dd, yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if (data?.end == nil){
            lblCodeSubtitle.text = "For Limited Time".localized
        }else{
            lblCodeSubtitle.text = "Expires on:".localized + ^dateAndTime
        }
        
        lblOff.transform = CGAffineTransform(rotationAngle: -CGFloat.pi / 2)
    }
    
    @IBAction func didTapSubscribe(_ sender: Any) {
        
        if Utility.shared.guestLogin(){
            
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
        vc.popUpType = .grintafyPlusOrPremiumAccountAlert
        vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.common
        ez.topMostVC?.present(vc, animated: false)
        
//        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
//        vc.modalPresentationStyle = .overFullScreen
//        ez.topMostVC?.presentVC(vc)
        
    }
    
    func apiCopyPromo(promoId:String?,type:String?){
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.copyPromo(promoId: promoId, forType: type), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                break
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
        
    }
}
