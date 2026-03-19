//
//  GliveOptionViewController.swift
//  Grintafy
//
//  Created by Apple on 27/04/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxSwift
import RxCocoa
import RxTheme

class GliveOptionViewController: BaseViewController {
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet var lblTitles: [UILabel]!
    @IBOutlet weak var viewContainerBackground: UIView!
    @IBOutlet weak var btnConfirm: UIButton!
    @IBOutlet weak var btnSkip: UIButton!
    @IBOutlet weak var viewBackground: UIView!
    @IBOutlet weak var lblEnjoyAllFeaturesCompletely: UILabel!
    
    //MARK: - Variables
    var isFromNewGameDesign:Bool = false
    var fieldId:String?
    var invitePeople:Bool = false
    var isFromMyGamePlaceHolder:Bool = false
    var isFromMyBooking:Bool = false
    var pickupGameModel:CreatePickupGamesModal? {
        didSet {
            if pickupGameModel != nil { self.gameId = pickupGameModel?.data?._id }
        }
    }
    var gameId:String? //{ get { return pickupGameModel?.data?._id } }
    
    var fromMyBookingFlow:(()->())?
    
    private var isOpenPaymentGateway:Bool = false
    private var transactionId:String?
    private var gLivePrice:GLiveFieldPrice?{
        didSet{
            self.lblEnjoyAllFeaturesCompletely.isHidden = ^gLivePrice?.gLiveFieldCost != 0
            self.btnConfirm.setTitle(R.string.localizable.confirmAndAddGrintaLiveSAR(String(format: "%.2f", ^gLivePrice?.gLiveFieldCost)), for: .normal)
        }
    }
    private var paymentAckComplete:Bool = false
    var checkoutProvider: OPPCheckoutProvider?
    var transaction: OPPTransaction?
    let disposeBag = DisposeBag()
    
    var fromNewGameDesign:(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        getGLiveFieldPrice(fieldId: fieldId)
        btnConfirm.titleLabel?.textAlignment = .center
        
        setupTheme()
    }
    
    func setupTheme(){
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (viewContainerBackground.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (scrollView.rx.backgroundColor))
            .bind({ $0.vwDetails }, to: (viewBackground.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        btnConfirm.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        lblTitles.forEach { (lbl) in
            lbl.textColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor(hexString: "000000")
        }
        
//        let attributedWithTextColor: NSAttributedString = "Enjoy all these feaetures completely FREE".localized.attributedStringWithColor(["Enjoy all these feaetures completely FREE".localized], color: UIColor.white)
////        lblEnjoyAllFeaturesCompletely.isHidden = false
//        lblEnjoyAllFeaturesCompletely.text = //attributedWithTextColor
//        lblEnjoyAllFeaturesCompletely.isHidden = false
        lblEnjoyAllFeaturesCompletely.textColor = AppMode.isDarkMode ? UIColor.white : UIColor(hexString: "000000")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
//        if isOpenPaymentGateway && !paymentAckComplete {
//
//            guard  let  responseCode = UserDefaults.standard.object(forKey: "pt_response_code") as? String else { return }
//
//            if responseCode == "100" {
//
//                if let id = UserDefaults.standard.object(forKey: "pt_transaction_id") as? String {
//
//                    self.transactionId = id
//                    self.apiPurchaseGLive(transactionId: id)
//
//                }
//            }
//        }
        
        
    }
    
    //MARK: - Get GLive Field Price
    func getGLiveFieldPrice(fieldId: String?) {
        
        APIManager.shared.request(with: GLiveEndPoint.fetchGLiveFieldPrice(fieldId: fieldId), completion: { (response) in
            
            switch response {
            case .success(let response):
                
                guard let safeResponse = response as? ResponseData<GLiveFieldPrice> else { return }
                self.handleFieldResponse(response: safeResponse)
                
            case .failure(let message, _):
                Alerts.shared.show(alert: Alert.error.getLocalised(), message: ^message, type: .error)
            }
            
        }, loader: true)
//
//        APIManager.shared.request(with: GLiveEndPoint.fetchGLiveFieldPrice(fieldId: fieldId), completion: { [weak self] (response) in
//            switch response {
//            case .success(let response):
//
//                guard let safeResponse = response as? ResponseData<GLiveFieldPrice> else { return }
//                self?.handleFieldResponse(response: safeResponse)
//
//            case .failure(let message, _):
//                Alerts.shared.show(alert: Alert.error.getLocalised(), message: /message, type: .error)
//            }
//        }, loader: true)
    }
    
    func handleFieldResponse(response:ResponseData<GLiveFieldPrice>){
        
        DispatchQueue.main.async {
            GIFLoader.shared.hideGIFLoaderXib()
        }
        
        guard let safeData = response.object else { return }
        
        self.gLivePrice = safeData
       
        
    }
    
    //MARK: - Skip Action
    @IBAction func skipBtnAction(_ sender: Any) {
        invitePeopleFlow(fieldData: pickupGameModel, invitePeople: invitePeople, isFromMyGamePlaceHolder: isFromMyGamePlaceHolder, isFromMyBooking: isFromMyBooking)
    }
    
    //MARK: - Confirm Action
    @IBAction func confirmBtnAction(_ sender: Any) {
        
        if paymentAckComplete {
            //Payment Processed
            self.invitePeopleFlow(fieldData: pickupGameModel, invitePeople: self.invitePeople, isFromMyGamePlaceHolder: self.isFromMyGamePlaceHolder, isFromMyBooking: self.isFromMyBooking)
            
        }
        else if ^gLivePrice?.gLiveFieldCost == 0 { //Hit direct API in case of 0 payment
            apiPurchaseGLive(transactionId: nil)
        }
        else {
            //Make payment
            guard let safeValue = gLivePrice else { return }
            #if !(targetEnvironment(simulator))
            openPaymentGateWay(orderId: ^safeValue._id, price: ^safeValue.gLiveFieldCost)
            #endif
        }
        
    }
    
    //MARK: - Invite People Flow
    func invitePeopleFlow(fieldData response: CreatePickupGamesModal?, invitePeople:Bool, isFromMyGamePlaceHolder:Bool, isFromMyBooking:Bool) {
        
        if (isFromNewGameDesign){
            
            self.dismiss(animated: true, completion: nil)
            fromNewGameDesign?()
            
            return
        }
        
        
        if invitePeople {
            
            guard let response = response, let model = response.data else { return }
            
            let vc = StoryboardScene.PickupGame.invitePlayerViewController.instantiate()
            vc.gameData = ((gameId : model._id , thumbnailURL : model.coverPic?.thumbnail))
            vc.createPickupModal = response.data
            vc.inviteData = (title :  model.title , date : model.date , time : model.time)
            vc.isFromGamePickUp = true
            
            self.pushVC(vc)
            
        } else if isFromMyBooking {
            
            self.popVC()
            
            ez.runThisAfterDelay(seconds: 0.3) { [weak self] in
                self?.fromMyBookingFlow?()
            }
            
        } else {
            
            if isFromMyGamePlaceHolder == false {
                
                let viewControllers: [UIViewController] = (self.navigationController!.viewControllers) as [UIViewController];
                
                _ = self.navigationController!.popToViewController(viewControllers[viewControllers.count - (isFromMyBooking ? 4 : 3)], animated: true);
                
            } else {
                
                if self.navigationController?.isModal == true {
                    self.navigationController?.dismiss(animated: false, completion: nil)
                }
                self.popVC(to: LMRootViewController.self)
            }
            
            ez.runThisAfterDelay(seconds: 1.5 , after: {
                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                vc.popUpType = .CreateGamePopUp
                ez.topMostVC?.presentVC(vc)
            })
        }
    }
    
    //MARK: - Open Paytab
    func openPaymentGateWay(orderId: String, price: Double) {
        
        #if targetEnvironment(simulator)
        return
        #endif
        
        //-------------------Order summary view controller----------------
//        self.isOpenPaymentGateway = true

        let price = String(format: "%.2f", price)

        guard let model = UserSingleton.shared.loggedInUser?.data else {return}

        proceedToPaymentProcess(totalAmount: price.toDouble() ?? 0.0)
        
        /*
        let payTabView = PayTabCardReaderViewController.init(nibName: "PayTabCardReaderViewController_iPhone", bundle: nil)
        payTabView.view.frame = CGRect(x: 0, y:44, w: Screen.WIDTH, h: Screen.HEIGHT)

        payTabView.tag_amount = price; // hamari gin@
        payTabView.tag_title = "GLive Booking"; // hotel i anun@
        payTabView.tag_currency = "SAR"; // currency - n
        payTabView.tag_tax = "0.0";
        payTabView.sdklanguage = L102Language.isRTL ? "ar" : "en"

        payTabView.shipping_address = "2985 Thibian Bin Omarah Jeddah KSA";
        payTabView.shipping_city = "Jeddah";
        payTabView.shiping_country = "SAU";
        payTabView.shipping_state = "Western";
        payTabView.shipping_zip_code = "21422";

        payTabView.billing_address = "2985 Thibian Bin Omarah Jeddah KSA";
        payTabView.billing_city = "Jeddah";
        payTabView.billing_country = "SAU";
        payTabView.billing_state = "Western";
        payTabView.billing_zip_code = "21422";

        payTabView.order_id = orderId;
        payTabView.customer_email = model.email;
        payTabView.phonenum = model.mobileNo;


        payTabView.tag_merchant_email = PayTabConstants.merchantEmail;

        payTabView.timerFlag = 20100;//seconds

        payTabView.secretKey = PayTabConstants.secretKey;
        payTabView.tag_original_assignee_code = "SDK"; // booking id - n

        self.presentVC(payTabView)
 */
    }
    
    //MARK: - Purchase GLive (API)
    func apiPurchaseGLive(transactionId: String?) {
        
        //Save Payment Status
        let amountPaid = ^self.gLivePrice?.gLiveFieldCost
        guard let gameId = self.gameId else { return }
        APIManager.shared.request(with: GLiveEndPoint.paymentOfGLiveGame(gameId: gameId, amountPaid: amountPaid, transactionId: transactionId), completion: { [weak self] (response) in
            
            switch response {
            case .success(_):
                guard let self = self else { return }
                self.paymentAckComplete = true
                //self.isOpenPaymentGateway = false
                self.invitePeopleFlow(fieldData: self.pickupGameModel, invitePeople: self.invitePeople, isFromMyGamePlaceHolder: self.isFromMyGamePlaceHolder, isFromMyBooking: self.isFromMyBooking)
                
            case .failure(let error, _):
                Alerts.shared.show(alert: Alert.error.getLocalised(), message: ^error, type: .error)
            }
            
            }, loader: true)
    }
}
extension String {
    func attributedStringWithColor(_ strings: [String], color: UIColor, characterSpacing: UInt? = nil) -> NSAttributedString {
        let attributedString = NSMutableAttributedString(string: self)
        for string in strings {
            let range = (self as NSString).range(of: string)
            attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: color, range: range)
        }

        guard let characterSpacing = characterSpacing else {return attributedString}

        attributedString.addAttribute(NSAttributedString.Key.kern, value: characterSpacing, range: NSRange(location: 0, length: attributedString.length))

        return attributedString
    }
}

extension GliveOptionViewController:OPPCheckoutProviderDelegate{
    
    
    func proceedToPaymentProcess(totalAmount:Double){
        
        GIFLoader.shared.showGIFLoaderXib()
        
        Request.requestCheckoutID(checkoutType: .field, gameId:nil,fieldId: fieldId,amount: totalAmount, currency: Config.currency) { (checkoutID,receiptId) in
            DispatchQueue.main.async {
                
                guard let checkoutID = checkoutID else {
                    GIFLoader.shared.hideGIFLoaderXib()
                    Utils.showResult(presenter: self, success: false, message: "Checkout ID is empty")
                    return
                }
                
                self.checkoutProvider = self.configureCheckoutProvider(checkoutID: checkoutID)
                self.checkoutProvider?.delegate = self
                
                GIFLoader.shared.hideGIFLoaderXib()

                self.checkoutProvider?.presentCheckout(forSubmittingTransactionCompletionHandler: { (transaction, error) in
                    DispatchQueue.main.async {
                        self.handleTransactionSubmission(transaction: transaction, error: error)
                    }
                }, cancelHandler: nil)
                
            }
        }
        
    }
    
    // MARK: - Payment helpers
    
    func handleTransactionSubmission(transaction: OPPTransaction?, error: Error?) {
        guard let transaction = transaction else {
            Utils.showResult(presenter: self, success: false, message: error?.localizedDescription)
            return
        }
        
        self.transaction = transaction
        if transaction.type == .synchronous {
            // If a transaction is synchronous, just request the payment status
            self.requestPaymentStatus()
        } else if transaction.type == .asynchronous {
            // If a transaction is asynchronous, SDK opens transaction.redirectUrl in a browser
            // Subscribe to notifications to request the payment status when a shopper comes back to the app
            NotificationCenter.default.addObserver(self, selector: #selector(self.didReceiveAsynchronousPaymentCallback), name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey), object: nil)
        } else {
            Utils.showResult(presenter: self, success: false, message: "Invalid transaction".localized)
        }
    }
    
    // MARK: - OPPCheckoutProviderDelegate methods
    
    // This method is called right before submitting a transaction to the Server.
    func checkoutProvider(_ checkoutProvider: OPPCheckoutProvider, continueSubmitting transaction: OPPTransaction, completion: @escaping (String?, Bool) -> Void) {
        // To continue submitting you should call completion block which expects 2 parameters:
        // checkoutID - you can create new checkoutID here or pass current one
        // abort - you can abort transaction here by passing 'true'
        completion(transaction.paymentParams.checkoutID, false)
    }
    
    func configureCheckoutProvider(checkoutID: String) -> OPPCheckoutProvider? {

        
        let provider = OPPPaymentProvider.init(mode: .test)
        let checkoutSettings = Utils.configureCheckoutSettings(type: .credit)
        checkoutSettings.storePaymentDetails = .prompt
        return OPPCheckoutProvider.init(paymentProvider: provider, checkoutID: checkoutID, settings: checkoutSettings)
    }
    
    @objc func didReceiveAsynchronousPaymentCallback() {
        NotificationCenter.default.removeObserver(self, name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey), object: nil)
        self.checkoutProvider?.dismissCheckout(animated: true) {
            DispatchQueue.main.async {
                self.requestPaymentStatus()
            }
        }
    }
    
    func requestPaymentStatus() {
        
        guard let checkoutID = self.transaction?.paymentParams.checkoutID else {
            Utils.showResult(presenter: self, success: false, message: "Checkout ID is invalid")
            self.dismissVC(completion: nil)
            return
        }
        
        GIFLoader.shared.showGIFLoaderXib()
        
        Request.requestPaymentStatus(checkoutType: .field, gameId:nil,fieldId: fieldId,checkoutId: checkoutID) { [weak self] (success) in
            
            DispatchQueue.main.async {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
               
                guard let transaction = success else {return}
                
                let (valid,msg) = Validation.sharedInstance.validateSTCPayment(resultCode: ^transaction.resultCode)
                
                switch valid{
                    
                case .success:
                    
                     self?.transactionId = ^transaction.transactionId
                     self?.apiPurchaseGLive(transactionId: self?.transactionId)
                    
                    
                case .failure(_):
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        
                        Utils.showResult(presenter: self!, success: false, message: msg)
                    }
                }
                
                
                //                let transactionData = TransactionData(stcPayNo: /textFieldSTCNumber.text?.trimmed(), transactionId: <#T##String?#>)
                //                self?.didTapClose(UIButton())
                //                self?.blockDataUpdate?(success)
                //                self?.delegate?.stcPopUpDidClickProceedToPayment(popupData: self?.popupData)
                
                
            }
        }
        
    }
    
}
