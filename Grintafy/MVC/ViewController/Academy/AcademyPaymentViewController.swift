//
//  AcademyPaymentViewController.swift
//  Grintafy
//
//  Created by admin on 21/07/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class AcademyPaymentViewController: BaseViewController {

    @IBOutlet weak var bottomConstraintContainerView: NSLayoutConstraint!
    //MARK:- Outlets
    @IBOutlet weak var paymentContainerView: UIView!
    @IBOutlet weak var btnPayment: UIButtonGreenColor!
    @IBOutlet weak var lblTotalAmountToPay: UILabel!
    @IBOutlet weak var lblVatNumber: LabelRadioTitle!
    @IBOutlet weak var lblTotalPayable: LabelRadioTitle!
    @IBOutlet weak var lblVatTitle: LabelTitle!
    @IBOutlet weak var lblVat: LabelRadioTitle!
    @IBOutlet weak var lblTotalAmount: LabelRadioTitle!
    @IBOutlet weak var stackViewMainPaymentMethod: UIStackView!
    @IBOutlet weak var stackViewMainPaymentSummaryy: UIStackView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet var btnsSegment: [UIButton]!
    @IBOutlet var outletCollectionCardImages: [UIImageView]!
    @IBOutlet var btnPaymentMethodCollection: [UIButton]! // online ,Cash

    //MARK:- Properties
    var selectedSegmentIndex:Int = 0{
        didSet{
            btnPayment.setTitle(selectedSegmentIndex == 0 ? L102Language.isRTL ? "اكمل اجرائات الدفع" : "Proceed to payment".localized : L102Language.isRTL ? "التالي" : "Continue".localized, for: .normal)
        }
    }
    var selectedOnlinePaymentType = 0
    
    var academy:Academy?
    var academyFormData:AcademyOnlineFormData?
    var checkoutProvider: OPPCheckoutProvider?
    var transaction: OPPTransaction?
    var selectedSubscriptionOnline:SubscriptionPricing?
    var transactionId:String?
    {
        didSet{
            self.academyFormData?.transactionId = transactionId
        }
    }
    var isFromRenewOrExtend:Bool = false
    let paymentController = StoryboardScene.BookAField.onlinePaymentViewController.instantiate()


    //MARK:- View controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        initialSetup()
        setSummaryData()
        // Do any additional setup after loading the view.
    }
    
    func initialSetup(){
        
        bottomConstraintContainerView.constant = 0
        
        ez.runThisAfterDelay(seconds: 0.0) {
            
            self.embedPaymentController()
        }
        
        
        outletCollectionCardImages.forEach { (imageview) in
            
            imageview.image = ENUM_ONLINE_PAYMENT_TYPE.init(rawValue: imageview.tag)?.image ?? UIImage(named: "ic_applepay")
            
        }
        didTapSegementButton(btnsSegment[0])
        self.setPaymentMethodBtnProperty(index: 0)
        
        lblVatNumber.textAlignment = L102Language.isRTL ? .left : .right
        lblTotalAmount.textAlignment = L102Language.isRTL ? .left : .right
        lblVat.textAlignment = L102Language.isRTL ? .left : .right
        lblTotalPayable.textAlignment = L102Language.isRTL ? .left : .right
    }
    
    func embedPaymentController(){
        
        let subcriptionSelected = self.academyFormData?.selectedSubscription ?? self.selectedSubscriptionOnline
        
        paymentController.delegate = self
        paymentController.checkoutType = isFromRenewOrExtend ? .academyRenew : .academy
        paymentController.popupData = academy
        paymentController.amountToPay = subcriptionSelected?.totalPrice ?? 0.0
        
        addChild(paymentController)
        paymentController.view.translatesAutoresizingMaskIntoConstraints = false
        paymentContainerView.addSubview(paymentController.view)
        
        NSLayoutConstraint.activate([
            paymentController.view.leadingAnchor.constraint(equalTo: paymentContainerView.leadingAnchor),
            paymentController.view.trailingAnchor.constraint(equalTo: paymentContainerView.trailingAnchor),
            paymentController.view.topAnchor.constraint(equalTo: paymentContainerView.topAnchor),
            paymentController.view.bottomAnchor.constraint(equalTo: paymentContainerView.bottomAnchor)
        ])
        
        paymentController.didMove(toParent: self)
    }
    
    func setSummaryData(){
        
        lblVatTitle.text = "vat".localizeWithFormat(arguments: ^UserSingleton.shared.vatPercent?.removeZerosFromEnd()).withPercentage
        lblVatNumber.text = "310557202200003 no".localized
        
        let subcriptionSelected = self.academyFormData?.selectedSubscription ?? self.selectedSubscriptionOnline
        let currency = L102Language.isRTL ? ^academy?.currencyId?.nameAr : ^academy?.currencyId?.nameEn

        self.lblTotalAmount.text = currency + " " + String(format: "%.2f" ,subcriptionSelected?.price ?? 0.0)
        self.lblVat.text = currency + " " + String(format: "%.2f" ,subcriptionSelected?.vat ?? 0.0)
        self.lblTotalPayable.text = currency + " " + String(format: "%.2f" ,subcriptionSelected?.totalPrice ?? 0.0)
        self.lblTotalAmountToPay.text = currency + " " + String(format: "%.2f" ,subcriptionSelected?.totalPrice ?? 0.0)

    }
    
    //MARK:- Button Actions
    @IBAction func didTapProceedToPay(_ sender: UIButton) {
        
        if selectedSegmentIndex == 0 {
            
            didTapSegementButton(btnsSegment[1])
                
            return
        }
//        let subcriptionSelected = self.academyFormData?.selectedSubscription ?? self.selectedSubscriptionOnline
//        proceedToPaymentProcess(totalAmount: subcriptionSelected?.totalPrice ?? 0.0)
        
    }
    
    @IBAction func actionPaymentMethod(_ sender: UIButton) {
        
        self.setPaymentMethodBtnProperty(index: sender.tag)
        
    }
    
    @IBAction func didTapSegementButton(_ sender: UIButton) {
        
        if sender.tag == 0{
            
            stackViewMainPaymentSummaryy.isHidden = false
            stackViewMainPaymentMethod.isHidden = true
            paymentContainerView.isHidden = true
            
        }else{
            
            stackViewMainPaymentSummaryy.isHidden = true
            stackViewMainPaymentMethod.isHidden = true
            paymentContainerView.isHidden = false
        }
        
        selectSegment(btn: sender)
    }
    
    func selectSegment(btn:UIButton){
        
        selectedSegmentIndex = btn.tag
        
        btnsSegment.forEach { (btnSegment) in
            
            if btnSegment == btn{ //set selected state
                
                viewSlider.center.x = btnSegment.center.x + 8
                btnSegment.setTitleColor(UIColor.white, for: .normal)
                
                
            }else{
                
                btnSegment.setTitleColor(UIColor.darkGray, for: .normal)
            }
        }
        
    }
    
    func setPaymentMethodBtnProperty (index : Int) {
                
        for btn in self.btnPaymentMethodCollection {
            
            btn.isSelected =  btn.tag == index
            
            if (btn.isSelected){
                selectedOnlinePaymentType = btn.tag
            }
        }
        
    }
}

//MARK:- Payment methods
extension AcademyPaymentViewController:OPPCheckoutProviderDelegate{
    
//
//    func proceedToPaymentProcess(totalAmount:Double){
//
//        GIFLoader.shared.showGIFLoaderXib()
//
//        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit
//
//
//        Request.requestCheckoutID(checkoutType: isFromRenewOrExtend ? .academyRenew : .academy,academyEndPoint: isFromRenewOrExtend ? getAcademyRenewParam() : getAcademyRegisterParam(),bookAField:nil,gameId:nil,fieldId: nil,type:selectedType,amount: totalAmount, currency: Config.currency) { (checkoutID,receiptId) in
//
//            DispatchQueue.main.async {
//
//                guard let checkoutID = checkoutID else {
//
//                    GIFLoader.shared.hideGIFLoaderXib()
//                    Utils.showResult(presenter: self, success: false, message: "Checkout ID is empty")
//
//                    return
//                }
//
//                self.checkoutProvider = self.configureCheckoutProvider(checkoutID: checkoutID)
//                self.checkoutProvider?.delegate = self
//
//                GIFLoader.shared.hideGIFLoaderXib()
//
//                self.checkoutProvider?.presentCheckout(forSubmittingTransactionCompletionHandler: { (transaction, error) in
//                    DispatchQueue.main.async {
//                        self.handleTransactionSubmission(transaction: transaction, error: error)
//                    }
//                }, cancelHandler: nil)
//
//            }
//
//        }
//
//    }
//
//    // MARK: - Payment helpers
//
//    func handleTransactionSubmission(transaction: OPPTransaction?, error: Error?) {
//        guard let transaction = transaction else {
//            Utils.showResult(presenter: self, success: false, message: error?.localizedDescription)
//            return
//        }
//
//        self.transaction = transaction
//        if transaction.type == .synchronous {
//            // If a transaction is synchronous, just request the payment status
//            self.requestPaymentStatus()
//        } else if transaction.type == .asynchronous {
//            // If a transaction is asynchronous, SDK opens transaction.redirectUrl in a browser
//            // Subscribe to notifications to request the payment status when a shopper comes back to the app
//            NotificationCenter.default.addObserver(self, selector: #selector(self.didReceiveAsynchronousPaymentCallback), name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey), object: nil)
//        } else {
//            Utils.showResult(presenter: self, success: false, message: "Invalid transaction".localized)
//        }
//    }
//
//    // MARK: - OPPCheckoutProviderDelegate methods
//
//    // This method is called right before submitting a transaction to the Server.
//    func checkoutProvider(_ checkoutProvider: OPPCheckoutProvider, continueSubmitting transaction: OPPTransaction, completion: @escaping (String?, Bool) -> Void) {
//        // To continue submitting you should call completion block which expects 2 parameters:
//        // checkoutID - you can create new checkoutID here or pass current one
//        // abort - you can abort transaction here by passing 'true'
//        completion(transaction.paymentParams.checkoutID, false)
//    }
//
//    func configureCheckoutProvider(checkoutID: String) -> OPPCheckoutProvider? {
//
//        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit
//
//        if selectedType == .applePay{
//
//            let checkoutSettings = Utils.configureCheckoutSettings(type: .applePay)
//            let paymentRequest = OPPPaymentProvider.paymentRequest(withMerchantIdentifier: "merchant.grintafy.com", countryCode: "SA")
//
//            if #available(iOS 12.1.1, *) {
//                paymentRequest.supportedNetworks = [PKPaymentNetwork.visa, PKPaymentNetwork.masterCard,PKPaymentNetwork.mada]
//            } else {
//                // Fallback on earlier versions
//            }
//            paymentRequest.currencyCode = "SAR"
//            checkoutSettings.shopperResultURL = Config.urlScheme + "://payment"
//            checkoutSettings.applePayPaymentRequest = paymentRequest
//            checkoutSettings.paymentBrands = ["APPLEPAY"]
//
//            let provider = OPPPaymentProvider.init(mode: Config.isLiveServer ? .live : .test)
//
//            return OPPCheckoutProvider.init(paymentProvider: provider, checkoutID: checkoutID, settings: checkoutSettings)
//
//        }else{
//
//            let provider = OPPPaymentProvider.init(mode: Config.isLiveServer ? .live : .test)
//            let checkoutSettings = Utils.configureCheckoutSettings(type: selectedType)
//            checkoutSettings.storePaymentDetails = .prompt
//
////            if selectedType == .credit{
////                checkoutSettings.isInstallmentEnabled = true
////            }
//
//            return OPPCheckoutProvider.init(paymentProvider: provider, checkoutID: checkoutID, settings: checkoutSettings)
//        }
//
//    }
//
//    @objc func didReceiveAsynchronousPaymentCallback() {
//        NotificationCenter.default.removeObserver(self, name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey), object: nil)
//        self.checkoutProvider?.dismissCheckout(animated: true) {
//            DispatchQueue.main.async {
//                self.requestPaymentStatus()
//            }
//        }
//    }
//
//    func requestPaymentStatus() {
//
//        guard let checkoutID = self.transaction?.paymentParams.checkoutID else {
//            Utils.showResult(presenter: self, success: false, message: "Checkout ID is invalid")
//            self.dismissVC(completion: nil)
//            return
//        }
//
//        GIFLoader.shared.showGIFLoaderXib()
//
//        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit
//
//        Request.requestPaymentStatus(checkoutType: isFromRenewOrExtend ? .academyRenew : .academy,academyId: academy?._id,gameId:nil,fieldId: nil,type: selectedType, checkoutId: checkoutID) { [weak self] (success) in
//
//            DispatchQueue.main.async {
//
//                GIFLoader.shared.hideGIFLoaderXib()
//
//
//                guard let transaction = success else {return}
//
//
//                let (valid,msg) = Validation.sharedInstance.validateSTCPayment(resultCode: /transaction.resultCode)
//
//                switch valid{
//
//                case .success:
//
//                    self?.transactionId = /success?.transactionId
////                    self?.academyFormData?.transactionId = /success?.transactionId
//                    self?.apiAcademyRegister(router : /self?.isFromRenewOrExtend ? (self?.getAcademyRenewParam())! : (self?.getAcademyRegisterParam())!)
//
//
//                case .failure(_):
//
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//
//                        Utils.showResult(presenter: self!, success: false, message: msg)
//
//                    }
//
//                }
//
//            }
//        }
//
//    }
    
    func getAcademyRegisterParam () -> BookAFieldEndPoint{
        
      
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        let paymentMethodKey = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType)?.paymentKey
                
        return BookAFieldEndPoint.academyRegister(academyId: academy?._id, joinDate: nil, subscriptionPeriod: nil, name: academyFormData?.playerName, dob: academyFormData?.dob, yob: academyFormData?.yob, nationalNo: academyFormData?.nationalNo, address: academyFormData?.address, schoolName: academyFormData?.schoolName, educationLevel: academyFormData?.educationLevel, countryCode: academyFormData?.countryCode, mobileNo: academyFormData?.mobileNo, parentCountryCode: academyFormData?.parentCountryCode, parentMobileNo: academyFormData?.parentMobileNo, relativeRelation: academyFormData?.relativeRelation, chronicDisease: ^academyFormData?.chronicDisease ? "true" : "false", chronicDiseaseDesc: ^academyFormData?.chronicDiseaseDesc?.isEmpty || ^academyFormData?.chronicDisease == false ? nil : academyFormData?.chronicDiseaseDesc, transactionId: academyFormData?.transactionId, price: academyFormData?.price, duration: academyFormData?.duration?.toString(), paymentType: academyFormData?.paymentType, paymentMethod: paymentMethodKey)
        
    }
    
    func getAcademyRenewParam () -> BookAFieldEndPoint{
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        let paymentMethodKey = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType)?.paymentKey
                
        return BookAFieldEndPoint.academyManage(registrationId: ^academy?.registration?.first?._id, transactionId: ^transactionId, price: ^selectedSubscriptionOnline?.price, duration: selectedSubscriptionOnline?.days?.toDouble, paymentMethod: paymentMethodKey)
        
    }
    
    func apiAcademyRegister (router : Router) {
        
        APIManager.shared.request(with: router, completion: {
            [weak self] (response) in
            
            switch response {
            
            case .success(_):
                
                self?.navigationController?.viewControllers.forEach({ (vc) in
                    
                    if (vc.isKind(of: AcademyDetailVC.self)){
                        self?.navigationController?.popToViewController(vc, animated: true)
                    }
                    
                })
                
                ez.runThisAfterDelay(seconds: 0.2) {
                    
                    NotificationCenter.default.post(name: NSNotification.Name.init(rawValue: "ACADEMY_REGISTERED"), object: nil, userInfo: ["type": ^(self?.academy?.registration ?? []).isEmpty ? ENUM_ACADEMY_PAYMENT_POPUP.register.rawValue : ^self?.academy?.registration?.first?.renew ? ENUM_ACADEMY_PAYMENT_POPUP.renew : ENUM_ACADEMY_PAYMENT_POPUP.extend])
                    
                }
                
                break
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
}

extension AcademyPaymentViewController:OnlinePaymentViewControllerDelegate{
    
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        
        self.transactionId = ^tranaction?.transactionId
        self.apiAcademyRegister(router : ^self.isFromRenewOrExtend ? (self.getAcademyRenewParam()) : (self.getAcademyRegisterParam()))
        
    }
    
}
