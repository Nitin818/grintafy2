//
//  CampRegisterView.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class CampRegisterView: UIView {
    
    // MARK: - Outlets
    @IBOutlet var viewContent: UIView!
    @IBOutlet weak var buttonRegister: UIButton!
    @IBOutlet weak var labelTermCondition: LabelRadioTitle!
    @IBOutlet weak var buttonCheck: UIButton!
    
    // MARK: - Properties
    var isJoiningDateEnded = false
    var isComingSoon = false
    var isWithdraw = false
    var campDetailData: CampDetailData? {
        didSet {
            registerButtonHandle()
        }
    }
    
    var isTermsAccepted:Bool = false{
        didSet{
            checkAvailabilityOfRegisterButton()
        }
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib () {
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commitInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commitInit()
    }
}

// MARK: - Custom Methods
extension CampRegisterView {
    
    func commitInit() {
        Bundle.main.loadNibNamed("CampRegisterView", owner: self, options: nil)
        addSubview(viewContent)
        viewContent.frame = self.bounds
        viewContent.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        viewSetup()
        
    }
    
    func viewSetup() {
        labelTermCondition.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["I agree with the".localized,"Terms & Conditions".localized,"and".localized,"Privacy Policy".localized], arrColor: [AppMode.isDarkMode ? UIColor.white : UIColor.black,AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1),AppMode.isDarkMode ? UIColor.white : UIColor.black,AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)], arrFont: ["CircularStd-Book","CircularStd-Book","CircularStd-Book","CircularStd-Book"], arrSize: [13,13,13,13], arrNextLineCheck: [false,false,false,false])
        
        labelTermCondition.addTapGesture(target: self, action: #selector(tapGesture(gesture:)))
        buttonRegister.setTitle("Register".localized, for: .normal)
    }
    
    func openTerms(){
        
        let vc = StoryboardScene.MarketPlace.campTermsAndPolicyViewController.instantiate()
        vc.titlePopup = "Terms & Conditions"
        vc.body = ^self.campDetailData?.terms?.detail
        vc.lastUpdatedAt = ^self.campDetailData?.terms?.updated
        ez.topMostVC?.present(vc, animated: false, completion: nil)
    }
    
    func openPrivacy(){
        
        let vc = StoryboardScene.MarketPlace.campTermsAndPolicyViewController.instantiate()
        vc.titlePopup = "Privacy Policy"
        vc.body = ^self.campDetailData?.privacy?.detail
        vc.lastUpdatedAt = ^self.campDetailData?.privacy?.updated
        ez.topMostVC?.present(vc, animated: false, completion: nil)
    }
    
    func registerButtonHandle() {
        //Register button Handling
        let userData = UserSingleton.shared.loggedInUser?.data
        let startDateSeconds = ^campDetailData?.date?.start?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let endDateSeconds = ^campDetailData?.date?.end?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let joinDateSeconds = ^campDetailData?.date?.join?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let currentDate = Date().millisecondsSince1970 / 1000
        
        let isJoiningDateEnded = (joinDateSeconds - currentDate) <= 0
        let isCompleted = ((endDateSeconds - currentDate) <= 0)
        let isOngoing = (startDateSeconds - currentDate) <= 0 && isCompleted == false

        self.isWithdraw = ^campDetailData?.joined && isOngoing == false && isCompleted == false
        let isIJoinEnded = ^campDetailData?.joined == false && isJoiningDateEnded
        let isICompleted = ^campDetailData?.joined && isCompleted
        let isAvailableForMyCountry = (campDetailData?.hyperpayCountries?.contains(^userData?.nationality?._id))
        
        let joinText = Utility.shared.guestLogin() ? "Register".localized : isAvailableForMyCountry == false ? "Coming Soon".localized.uppercased() : isOngoing ? "On Going".localized : isICompleted ? "Completed".localized : isWithdraw ? "Withdraw".localized : isIJoinEnded ? "Joining Ended".localized :  "Register".localized
        self.isComingSoon = isAvailableForMyCountry == false
        
        buttonRegister.setTitle(joinText, for: .normal)
        
        self.isJoiningDateEnded = isJoiningDateEnded
        labelTermCondition.isUserInteractionEnabled = true
        if (isWithdraw) {
            actionCheck(buttonCheck)
            labelTermCondition.isUserInteractionEnabled = false
            buttonCheck.isUserInteractionEnabled = false
        }
        self.labelTermCondition.isHidden = isComingSoon
        self.buttonCheck.isHidden = isComingSoon
        self.buttonRegister.isEnabled = !isComingSoon
        if (isWithdraw) {
            self.labelTermCondition.isHidden = true
            self.buttonCheck.isHidden = true
            self.buttonRegister.alpha = 1
            self.buttonRegister.isUserInteractionEnabled = true
        }
        if joinText == "Register".localized{
            buttonCheck.isUserInteractionEnabled = true
        }
        
        self.isHidden = (isOngoing || isIJoinEnded || isCompleted || UserSingleton.canJoinCamp(isCreator: ^campDetailData?.isCreator) == false)
        buttonRegister.superview?.isHidden = (isCompleted && ^campDetailData?.joined == false) || (UserSingleton.canJoinCamp(isCreator: ^campDetailData?.isCreator) == false)
    }
    
    func checkAvailabilityOfRegisterButton(){
        
        if (Utility.shared.guestLogin()){
         return
        }
        
        disableButton(isDisable: !(isTermsAccepted && (isJoiningDateEnded == false || isWithdraw) && isComingSoon == false), button: buttonRegister)
    }
    
    func disableButton(isDisable:Bool,button:UIButton){
        
        button.alpha = isDisable ? 0.5 : 1
        button.isUserInteractionEnabled = isDisable == false
        
    }
    
    
    func validateCamp() -> Bool{
        
        let userData = UserSingleton.shared.loggedInUser?.data
        
        if (^campDetailData?.seats?.joined >= ^campDetailData?.seats?.total) {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "No seats left".localized, type: .info)
            
            return false
        }
        
        if (^campDetailData?.filters?.gender == "female" && ^userData?.gender == "male"){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Only female allow to join".localized, type: .info)
            return false
        }
        
        if (^campDetailData?.filters?.gender == "male" && ^userData?.gender == "female"){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Only male allow to join".localized, type: .info)
            return false
        }
        
 
        
        if (campDetailData?.filters?.ageGroups ?? []).contains(^userData?.myAgeGroup) == false{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don't meet the Age restriction".localized, type: .info)
            
            return false
        }
        
      
        return true
    }
    
}

// MARK: - Action
extension CampRegisterView {
    @objc func tapGesture(gesture:UITapGestureRecognizer){
        
        let termsRange = (^labelTermCondition.text as NSString).range(of: "Terms & Conditions".localized)

        if gesture.didTapAttributedTextInLabel(label: labelTermCondition, inRange: termsRange){
            openTerms()
        }
                
        let privacyRange = (^labelTermCondition.text as NSString).range(of: "Privacy Policy".localized)
        if gesture.didTapAttributedTextInLabel(label: labelTermCondition, inRange: privacyRange){
            openPrivacy()
        }
        
    }
    
    @IBAction func actionCheck(_ sender: UIButton) {
        buttonCheck.isSelected = !buttonCheck.isSelected
        isTermsAccepted = buttonCheck.isSelected
    }
    
    @IBAction func buttonResgiter(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        
        if (isWithdraw) {
            
            let startDate = ^campDetailData?.date?.start?.stringToFullDateFormatForChat()
            let diffInDays = Calendar.current.dateComponents([.day], from: Date(), to: startDate).day

            let isWithing7Days = ^diffInDays <= 7
            let message = isWithing7Days ? "Are you sure you want to withdraw?\nNote: if you withdraw within 7 or less days before the camp starts you will get 0 amount refunded.".localized : "Are you sure you want to withdraw?".localized
            
            
            UtilityFunctions.show(alert: Alert.alert.getLocalised() , message: message , buttonText: "Yes".localized) { [weak self] in
                
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = PopType.selectReason
                vc.cancelReasonType = .camps
                vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                    let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                    self?.apiWithdraw(reason: reason)
                }
                
                ez.topMostVC?.presentVC(vc)
            }
            
        } else{
            
            if (validateCamp() == false){
                return
            }
            
            let vc = StoryboardScene.MarketPlace.campRegisterConfirmDetailViewController.instantiate()
            vc.popUpType = .campRegisterConfirmDetails
            vc.campData = self.campDetailData
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
            
        }
    }
}

// MARK: - Service Implementation
extension CampRegisterView {
    
    func apiWithdraw(reason:String?) {
        
        let endPoint = DiscoverPlayerEndPoint.withdrawFromCamp(campId: campDetailData?._id, reason: reason)
    
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response{
                
            case .success(_):
                weakSelf.campDetailData?.joined = false
                weakSelf.isTermsAccepted = true
                weakSelf.registerButtonHandle()
                ez.topMostVC?.dismissVC(completion: nil)
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
}



extension CampRegisterView:CustomPopUpViewControllerDelegate,OnlinePaymentViewControllerDelegate{
    
    func didConfirmedDetails() {
        showSTCPayPopup(data: self.campDetailData, completion: nil)
    }


    
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        
        func showReciept() {
            
            let vc = StoryboardScene.Games.recieptViewController.instantiate()
            self.campDetailData?.receiptId = tranaction?.receiptId
            vc.campData = self.campDetailData
            vc.recieptType = .camp
            
            vc.modalPresentationStyle = .overCurrentContext
            ez.topMostVC?.presentVC(vc)
            
        }
        
        campDetailData?.joined = true
        registerButtonHandle()
        
        ez.topMostVC?.dismissVC {
            showReciept()
        }
        
    }
    
    func showSTCPayPopup(data:Any?,completion: ((Any?)->())?){
        
        if ez.topMostVC is STCPayPopupViewController {
            return
        }
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = PopType.campPaymentDetails
        vc.delegate = self
        vc.popupData = data
        vc.blockDataUpdate = completion
        vc.blockProceedToPayment = { (blockData)  in
            
            var totalAmount:Double{
                return (^(data as? CampDetailData)?.price + ^(data as? CampDetailData)?.vat)
            }
            
            let vc = StoryboardScene.BookAField.onlinePaymentViewController.instantiate()
            vc.amountToPay = totalAmount
            vc.blockDataUpdate = completion
            vc.popupData = data
            vc.checkoutType = .camp
            vc.delegate = self
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.present(vc, animated: true, completion: nil)
                
        }
        ez.topMostVC?.presentVC(vc)
        
    }
    
}
