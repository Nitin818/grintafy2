//
//  SummerCampAboutViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class SummerCampAboutViewController: BaseViewController {

    @IBOutlet weak var viewTermsParentArabic: UIView!
    @IBOutlet weak var viewTermsParentEnglish: UIView!
    //MARK:- Outlets
    @IBOutlet weak var lblArabicPrivacy: LabelRadioTitle!
    @IBOutlet weak var lblArabicTerms: LabelTitleGreen!
    @IBOutlet weak var stackViewTerms: UIStackView!
    @IBOutlet weak var btnRegister: UIButtonGreenColor!
    @IBOutlet weak var lblTerms: LabelRadioTitle!
    @IBOutlet weak var lblOrganizerName: LabelRadioTitle!
    @IBOutlet weak var btnCheckBoxTermsAndPolicy: UIButton!
    @IBOutlet weak var btnCheckBoxVisa: UIButton!
    @IBOutlet weak var btnChat: UIbuttonCustomColor!
    @IBOutlet weak var lblAddress: LabelRadioTitle!
    @IBOutlet weak var btnDirections: UIbuttonCustomColor!
    @IBOutlet weak var btnCity: UIbuttonCustomColor!
    @IBOutlet weak var imageViewMap: UIImageView!
    @IBOutlet weak var imageViewOrganizer: GrintafyPlayerCardImageView2!
    @IBOutlet weak var viewSampleVideo: UIView!
    @IBOutlet weak var imageViewSampleVideo: UIImageView!
    @IBOutlet weak var lblSampleText: UILabel!
    @IBOutlet weak var imageSampleArrow: UIImageView!
    @IBOutlet weak var stackViewShowHideSample: UIStackView!
    @IBOutlet weak var rangeSeekSlider: RangeSeekSlider!
    @IBOutlet weak var lblRangeBarTotalSeats: UILabel!
    @IBOutlet weak var lblSeatsLeftValue: LabelTitleGreen!
    @IBOutlet weak var lblParticipantsValue: LabelRadioTitle!
    @IBOutlet weak var scrollView: UIScrollView!
    var gradientLayer: CAGradientLayer?

    var campDetailData:CampDetailData?
    var parentVC:SummerCampParentDetailViewController?
    var isTermsAccepted:Bool = false{
        didSet{
            checkAvailabilityOfRegisterButton()
        }
    }
    var isVisaAccepted:Bool = false{
        didSet{
            checkAvailabilityOfRegisterButton()
        }
    }
    var isJoiningDateEnded = false
    var isComingSoon = false
    var isWithdraw = false
    //MARK:- View controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        addGradient()
        initialSetup()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        var frame = self.imageViewMap?.frame ?? .zero
        frame.origin = .zero
        frame.size.width = Screen.WIDTH
        
        if ^gradientLayer?.frame.size.height != frame.size.height || ^gradientLayer?.frame.size.width != frame.size.width {
            gradientLayer?.frame = frame
        }
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        
        var frame = self.imageViewMap?.frame ?? .zero
        frame.origin = .zero
        frame.size.width = Screen.WIDTH
        
        if ^gradientLayer?.frame.size.height != frame.size.height || ^gradientLayer?.frame.size.width != frame.size.width {
            gradientLayer?.frame = frame
        }
    }
  
    func initialSetup(){
        
        stackViewShowHideSample.addTapGesture(target: self, action: #selector(self.didTapToggleSampleVideo))
        setSampleVideoUI()
        setRangeSliderUI()
        setUpTermsAndConditions()
        setData()
        checkAvailabilityOfRegisterButton()

    }
    
    func setRangeSliderUI(){
                
        if let playerView = rangeSeekSlider {
            
            if L102Language.isRTL {
                playerView.transform = CGAffineTransform(scaleX: -1, y: 1)
                playerView.changeMaxLabelRotation()
            }
            playerView.tintColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
            
            if (playerView.handleImage != nil){
                
                if (^playerView.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                    
                    playerView.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                    
                }
                
            }
        }
    }
    
    func setSampleVideoUI(){
        
        self.lblSampleText.text = viewSampleVideo.isHidden == false ? "Hide Sample".localized : "Show Sample".localized
        self.imageSampleArrow.image = viewSampleVideo.isHidden == false ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_up") : #imageLiteral(resourceName: "ic_up")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_drop_down") : #imageLiteral(resourceName: "ic_drop_down_white"))
        
    }
    
    
    //MARK:- Setting server data
    
    func setData(){
        
        let userData = UserSingleton.shared.loggedInUser?.data

        
        let totalSeats =  ^campDetailData?.seats?.total
        let joined =  ^campDetailData?.seats?.joined
        let seatsLeft =  totalSeats - joined
        
        lblParticipantsValue.text = ^joined.toString()
        lblSeatsLeftValue.text = ^seatsLeft.toString()
        lblRangeBarTotalSeats.text = ^totalSeats.toString()
        
        rangeSeekSlider.maxValue = totalSeats.toCGFloat
        rangeSeekSlider.selectedMaxValue = joined.toCGFloat
        imageViewSampleVideo.setImage(^campDetailData?.images?.sample?.image,placeHolderImage: nil)
        
        
        imageViewOrganizer?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: ^self?.campDetailData?.clubId?._id)
        }
        
        if let img = campDetailData?.clubId?.profilePicURL?.thumbnail{
            
            let imgUrl = URL(string : img)
            
            imageViewOrganizer.sd_setImage(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder") , options: .highPriority, completed: nil)
           
            
        }

        lblOrganizerName.text = ^campDetailData?.clubId?.clubName
        
        plotMapsScreenshot(latitude: ^campDetailData?.location?.latitude, longitude: ^campDetailData?.location?.longitude)

        btnCity.setTitle(^campDetailData?.location?.city, for: .normal)
        btnCity.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        
        btnDirections.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        
        lblAddress.text = ^campDetailData?.location?.address
        
        //Register button Handling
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
        
        let joinText = Utility.shared.guestLogin() ? "Register".localized : isAvailableForMyCountry == false ? "Coming Soon".localized : isOngoing ? "On Going".localized : isICompleted ? "Completed".localized : isWithdraw ? "Withdraw".localized : isIJoinEnded ? "Joining Ended".localized :  "Register".localized
        self.isComingSoon = isAvailableForMyCountry == false
        
        btnRegister.setTitle(joinText, for: .normal)
        
        self.isJoiningDateEnded = isJoiningDateEnded
        
        if (isWithdraw){
            didTapCheckBoxTerms(btnCheckBoxTermsAndPolicy)
            btnCheckBoxTermsAndPolicy.isUserInteractionEnabled = false
        }
        
        stackViewTerms.isHidden = (isOngoing || isComingSoon || isIJoinEnded || isCompleted || UserSingleton.canJoinCamp(isCreator: ^campDetailData?.isCreator) == false)
        btnRegister.superview?.isHidden = (isCompleted && ^campDetailData?.joined == false) || (UserSingleton.canJoinCamp(isCreator: ^campDetailData?.isCreator) == false)
        
    }
    
    @objc func didTapToggleSampleVideo(){
        
        viewSampleVideo.isHidden = !viewSampleVideo.isHidden
        setSampleVideoUI()
    }
    

    
    //MARK:- Button Actions
    @IBAction func didTapPlaySampleVideo(_ sender: Any) {
        
        play(identifier: ^self.campDetailData?.images?.sample?.video)

    }
    
    @IBAction func didTapChat(_ sender: Any) {
        
        self.initiateChat(^self.campDetailData?.clubId?._id, ^self.campDetailData?.clubId?.clubName, ^self.campDetailData?.clubId?.profilePicURL?.original)
        
    }
    
    @IBAction func didTapDirections(_ sender: Any) {
        
        self.openGoogleMapApp(latitude: ^self.campDetailData?.location?.latitude , longitude: ^self.campDetailData?.location?.longitude)
    }
    
    @IBAction func didTapCheckBoxTerms(_ sender: UIButton) {
        
        btnCheckBoxTermsAndPolicy.isSelected = !btnCheckBoxTermsAndPolicy.isSelected
        isTermsAccepted = btnCheckBoxTermsAndPolicy.isSelected

    }
    
    @IBAction func didTapCheckBoxVisa(_ sender: Any) {
        
         btnCheckBoxVisa.isSelected = !btnCheckBoxVisa.isSelected
         isVisaAccepted = btnCheckBoxVisa.isSelected

    }
    
    func checkAvailabilityOfRegisterButton(){
        
        if (Utility.shared.guestLogin()){
         return
        }
        
        disableButton(isDisable: !(isTermsAccepted && (isJoiningDateEnded == false || isWithdraw) && isComingSoon == false), button: btnRegister)
        
        
    }
    
    @IBAction func didTapRegister(_ sender: Any) {
    
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }
        
        
        if (isWithdraw){
            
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


extension SummerCampAboutViewController{
    
    func addGradient() {
        
        gradientLayer = CAGradientLayer()
        var frame = self.imageViewMap?.frame ?? .zero
        frame.origin = .zero
        frame.size.width = Screen.WIDTH
        gradientLayer?.frame = frame
        gradientLayer?.colors = [AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:1).cgColor, AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:0.9).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:0.9).cgColor, AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:0).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:0).cgColor, AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:0.8).cgColor : #colorLiteral(red:1, green:1, blue:1, alpha:0.8).cgColor]
        gradientLayer?.locations = [0, 0.28, 0.5, 1]
        gradientLayer?.zPosition = 564
        imageViewMap?.layer.masksToBounds = true
        if let gradLayer = gradientLayer {
            self.imageViewMap?.layer.addSublayer(gradLayer)
        }
    }
    
    //MARK: - ----------------------- Map ScreenShot--------------------------------
    func plotMapsScreenshot(latitude : Double , longitude : Double) {
        
        do {
            let staticMapUrl: String =  "https://maps.google.com/maps/api/staticmap?markers=icon:https://s3-us-west-2.amazonaws.com/grintafybucket/profilePic_1550754872552.png|\(latitude),\(longitude)&sensor=true&maptype=roadmap&zoom=16&key=AIzaSyAJOPZwX4i6qZLpX-Wod7xjlr0wtaIrdOI"
            let mapUrl = staticMapUrl.mapURL//staticMapUrl.darkThemeURL
            
            imageViewMap.loadImageWithUrl(with: mapUrl, completed: { (image, error, cacheType, url) in
                if let error = error {
                    debugPrint("ERROR: game map image- \(error.localizedDescription)")
                }
            })
        }
            
        catch let error {
            print("\(error.localizedDescription)")
        }
    }
    
}

//MARK:- Common
extension SummerCampAboutViewController{
    
    func play(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        let videoURL = URL(string: identifier)
        let player = AVPlayer(url: videoURL!)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
        
    }
    
    func setUpTermsAndConditions(){
        
        if L102Language.isRTL{
            viewTermsParentArabic.isHidden = false
            viewTermsParentEnglish.isHidden = true
            
            lblArabicTerms.addTapGesture { _ in
                self.openTerms()
            }
            lblArabicPrivacy.addTapGesture { _ in
                self.openPrivacy()
            }
            
        }else{
            
            viewTermsParentArabic.isHidden = true
            viewTermsParentEnglish.isHidden = false
            
        }
        
        
        lblTerms.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["I agree with the".localized,"Terms & Conditions".localized,"and".localized,"Privacy Policy".localized], arrColor: [AppMode.isDarkMode ? UIColor.white : UIColor.black,AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1),AppMode.isDarkMode ? UIColor.white : UIColor.black,AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)], arrFont: ["CircularStd-Book","CircularStd-Book","CircularStd-Book","CircularStd-Book"], arrSize: [13,13,13,13], arrNextLineCheck: [false,false,false,false])
        
        lblTerms.addTapGesture(target: self, action: #selector(tapGesture(gesture:)))
        
    }
    
    @objc func tapGesture(gesture:UITapGestureRecognizer){
        
        let termsRange = (^lblTerms.text as NSString).range(of: "Terms & Conditions".localized)


        if gesture.didTapAttributedTextInLabel(label: lblTerms, inRange: termsRange){
            debugPrint("yehhhh Terms & Conditions")

            openTerms()
        }
                
        let privacyRange = (^lblTerms.text as NSString).range(of: "Privacy Policy".localized)
        if gesture.didTapAttributedTextInLabel(label: lblTerms, inRange: privacyRange){
            debugPrint("yehhhh Privacy Policy")
            
            openPrivacy()
        }
        
    }
    
    func openTerms(){
        
        let vc = StoryboardScene.MarketPlace.campTermsAndPolicyViewController.instantiate()
        vc.titlePopup = "Terms & Conditions"
        vc.body = ^self.campDetailData?.terms?.detail
        vc.lastUpdatedAt = ^self.campDetailData?.terms?.updated
        self.present(vc, animated: false, completion: nil)
    }
    
    func openPrivacy(){
        
        let vc = StoryboardScene.MarketPlace.campTermsAndPolicyViewController.instantiate()
        vc.titlePopup = "Privacy Policy"
        vc.body = ^self.campDetailData?.privacy?.detail
        vc.lastUpdatedAt = ^self.campDetailData?.privacy?.updated
        self.present(vc, animated: false, completion: nil)
    }
    
    func disableButton(isDisable:Bool,button:UIButton){
        
        button.alpha = isDisable ? 0.5 : 1
        button.isUserInteractionEnabled = isDisable == false
        
    }
}

extension SummerCampAboutViewController:CustomPopUpViewControllerDelegate,OnlinePaymentViewControllerDelegate{
    
    func didConfirmedDetails() {
        
        debugPrint("Details Confirmed")
        
        showSTCPayPopup(data: self.campDetailData, completion: nil)
        
    }
    
    func stcPopUpDidClickProceedToPayment(popupData: Any?) {
        
        
        
    }
    

    
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        
//        guard let lmrootVC = self.parentVC?.navigationController?.viewControllers.first(where: {$0.isKind(of: LMRootViewController.self)}) else {return}
        
        func showReciept(){
            
            let vc = StoryboardScene.Games.recieptViewController.instantiate()
            self.campDetailData?.receiptId = tranaction?.receiptId
            vc.campData = self.campDetailData
            vc.recieptType = .camp
            
            vc.modalPresentationStyle = .overCurrentContext
            ez.topMostVC?.presentVC(vc)
            
        }
        
        
        if (^self.parentVC?.isBeingPresented){
            
            self.dismissVC {
                
                showReciept()
            }
            
        }else{
            
//            if let _ = (self.parentVC?.navigationController?.viewControllers.first(where: {$0.isKind(of: MarketPlaceLandingViewController.self)})){
//
//                self.parentVC?.popVC(to: MarketPlaceLandingViewController.self)
//
//            }else{
//
                self.parentVC?.popVC()
                
//            }
            
            ez.runThisAfterDelay(seconds: 1) {
                showReciept()
            }
            
        }
        
        
        debugPrint("****** Payment done *******")
      
        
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

//MARK:- API
extension SummerCampAboutViewController{
 
    func apiWithdraw(reason:String?) {
        
        let endPoint = DiscoverPlayerEndPoint.withdrawFromCamp(campId: campDetailData?._id, reason: reason)
    
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                if (^self?.parentVC?.isBeingPresented){
                    
                    self?.dismissVC(completion: nil)
                    
                }else{
                    
//                    if let _ = (self?.parentVC?.navigationController?.viewControllers.first(where: {$0.isKind(of: MarketPlaceLandingViewController.self)})){
//
//                        self?.parentVC?.popVC(to: MarketPlaceLandingViewController.self)
//
//                    }else{
                        
                        self?.parentVC?.popVC()
                        
//                    }
                    
                    
               
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
}


//observe offset change according to collection view
extension SummerCampAboutViewController:SJSegmentedViewControllerViewSource {
    
    func viewForSegmentControllerToObserveContentOffsetChange() -> UIView {
        return self.scrollView
    }
    
}

