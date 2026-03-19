//
//  InviteNearbyVC.swift
//  Grintafy
//
//  Created by Apple on 16/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
//import RangeSeekSlider
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

class InviteNearbyVC: UIViewController {

    @IBOutlet weak var centerConstrainLimitPointer: NSLayoutConstraint!
    @IBOutlet weak var btnInvite: UIButton!
    @IBOutlet weak var viewInviteLimitPointer: UIView!
    @IBOutlet weak var inviteView: UIView?
    @IBOutlet weak var vwRange: UIView!
    @IBOutlet weak var vwPlayersfound: UIView!
    @IBOutlet weak var lblRangeChangeInKm: UILabel?
    @IBOutlet weak var lblNumberOfPlayers: UILabel?
    @IBOutlet weak var lblInvitePlayers: UILabel!
    @IBOutlet weak var lblSelectRange: UILabel!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var rangeSlider: RangeSeekSlider?
    var gameId: String?
    var mPlayer = 0
    var isLockedPopupOpened = false
    var isPremium = UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.menuModal?.packageEnum == .goat
    var clouserNearBtnUpdate:(()->())?
    var rangeValue: CGFloat = 5 {
        didSet {
            lblRangeChangeInKm?.text = [Double(rangeValue).oneDecimalPlace, " " + "Km".localized].joined()
            
        }
    }
    let disposeBag = DisposeBag()

        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.dark)
             
    //        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            btnSubmit.setBackgroundColor((UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.menuModal?.packageEnum == .goat) ? UIColor.colorGrintafyPlusYellow : (AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)), forState: .normal)
            btnSubmit.setTitleColor((UserSingleton.shared.menuModal?.packageEnum == .organizer || UserSingleton.shared.menuModal?.packageEnum == .goat) ? UIColor.black : UIColor.white, for: .normal)
//            vwRange.backgroundColor = AppMode.isDarkMode ?  #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.8666666667, green: 0.8666666667, blue: 0.8666666667, alpha: 1)
            vwPlayersfound.backgroundColor = AppMode.isDarkMode ?  #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)

            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.headerViewBackgroundColor }, to: ((inviteView?.rx.backgroundColor)!))

//                .bind({ $0.editProfileButtonTitleColor }, to: ((lblRangeChangeInKm?.rx.textColor)!))
//                .bind({ $0.editProfileButtonTitleColor }, to: ((lblNumberOfPlayers?.rx.textColor)!))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblInvitePlayers.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblSelectRange.rx.textColor))
                .disposed(by: self.disposeBag)

        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

//        centerConstrainLimitPointer.constant = L102Language.isRTL ? 11 : -11
        centerConstrainLimitPointer.constant = L102Language.isRTL ? 3 : -3
        viewInviteLimitPointer.isHidden = isPremium
        rangeSlider?.handleColor = !isPremium ? UIColor.colorLightGreen : UIColor.colorGrintafyPlusYellow
        rangeSlider?.handleBorderColor = !isPremium ? UIColor.colorLightGreen : UIColor.colorGrintafyPlusYellow
        rangeSlider?.colorBetweenHandles = !isPremium ? UIColor.colorLightGreen : UIColor.colorGrintafyPlusYellow
        rangeSlider?.initialColor = !isPremium ? UIColor.colorLightGreen : UIColor.colorGrintafyPlusYellow
        
        if L102Language.isRTL{
            self.lblNumberOfPlayers?.text = "تم العثور على 0 لاعب"
        }else{
            self.lblNumberOfPlayers?.text = "Found 0 players"
        }

        view.backgroundColor = UIColor.black.withAlphaComponent(0.45)
        rangeSlider?.delegate = self
        rangeValue = 5
        rangeSlider?.selectedMaxValue = 5
        if (rangeSlider?.handleImage != nil){
            
            if (^rangeSlider?.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                
                rangeSlider?.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                
            }
            
        }
        lblInvitePlayers.textColor = .white
        lblSelectRange.textColor = .white
        lblRangeChangeInKm?.textColor = .white
        lblNumberOfPlayers?.textColor = .white
        apiCallToGetListOfInvitee(loaderRequired: true, isSlider:true)
        
        if L102Language.isRTL {
            rangeSlider?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        // Do any additional setup after loading the view.
    }

    //MARK: => Custom Methods
    func dismiss() {
        dismiss(animated: false, completion: nil)
    }
    
    func valueChangedTo(_ slider: RangeSeekSlider) {
        rangeValue = slider.selectedMaxValue
    }
    
    //MARK: => API Calls
    func apiCallToGetListOfInvitee(_ isToSendInvite: Bool = false, loaderRequired: Bool = false, isSlider: Bool = false) {
        let endPoint = GameEndPoint.listInviteNearBy(gameId: gameId, distance: rangeValue, sendInviteToo: isToSendInvite)
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            switch response {
            case .success(let data):
                if isToSendInvite {
                    self?.clouserNearBtnUpdate?()
                    self?.dismiss()
                }
                else {
                    let players = (data as? PlayerCount)?.players
                    self?.mPlayer = ^players
                    if L102Language.isRTL{
                        self?.lblNumberOfPlayers?.text = "تم العثور على \(^players) لاعب" //"\(^players)"
                    }else{
                        self?.lblNumberOfPlayers?.text = "Found \(^players) players"
                    }
                    
                }
                
                if !isSlider {
                   Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "allPlayers.invited".localized, type: .info)
                }
                
            case .failure(let msg, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
        }, loader: (isToSendInvite || loaderRequired))
    }
    
    //MARK: => Action Methods
    @IBAction func btnSubmitAction() {
        //lblNumberOfPlayers?.text != "0"
        if (Double(rangeValue).oneDecimalPlace.toDouble() ?? 0.0 > 5) && (UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail{
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.inviteNearbyToGame
            ez.topMostVC?.present(vc, animated: false)
            
            return
        }
        
        if self.mPlayer != 0{
            apiCallToGetListOfInvitee(true)
        }else{
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "There are 0 players near you".localized, type: .info)
        }
    }
    
    @IBAction func hideTheBackground() {
        dismiss()
    }
}

extension InviteNearbyVC: RangeSeekSliderDelegate,CustomPopUpViewControllerDelegate {
    
    func didEndTouches(in slider: RangeSeekSlider) {
        valueChangedTo(slider)
        apiCallToGetListOfInvitee(isSlider:true)
    }
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        if isLockedPopupOpened{
            rangeValue = 5
            rangeSlider?.selectedMaxValue = 5
        }
        
        if (Double(maxValue).oneDecimalPlace.toDouble() ?? 0.0 >= 5 && (UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail && isLockedPopupOpened == false){
            
            rangeSlider?.endTracking(rangeSlider?.currentTouch, with: nil)
            self.view.isUserInteractionEnabled = false
            rangeValue = 5
            rangeSlider?.selectedMaxValue = 5
            isLockedPopupOpened = true
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.inviteNearbyToGame
            vc.delegate = self
            ez.topMostVC?.present(vc, animated: false)
            
        }else{
            
            valueChangedTo(slider)
            
        }
    }
    
    func didClosePopup(popupType: PopType) {
        self.view.isUserInteractionEnabled = true
        isLockedPopupOpened = false
        
    }
    
    @objc func rangeSeekSliderValueChanged(_ slider: RangeSeekSlider) {
        slider.selectedMaxValue = 5
    }
    
//    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
//        if isLockedPopupOpened {
//            // Cancel the ongoing touch event
//        }
//    }
}
