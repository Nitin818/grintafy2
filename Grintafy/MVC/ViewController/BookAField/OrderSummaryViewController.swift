//
//  OrderSummaryViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 03/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

extension Notification.Name {
    
    public static let bookAFieldNotificationKey = Notification.Name(rawValue: NotificationNames.fieldIsBooked.get())
    public static let refreshMyBookingScreen    = Notification.Name(rawValue: NotificationNames.refreshMyBookingScreen.get())
}

enum ENUM_PAYMENT_FULL_TYPE:Int{
    case fullPayment = 0
    case downPayment = 1
    case cash = 2
}

enum ENUM_PAYMENT_TYPE:String{
      case online = "online"
      case cash = "cash"
}

enum ENUM_ONLINE_PAYMENT_TYPE:Int{
      case credit = 0
      case mada = 1
      case stcpay = 2
      case applePay = 3
      case cashPayment = 4
      case grintafyCoin = 5
    
    func getBrandType()-> [String]{
        switch self{
        case .credit : return ["VISA", "MASTER"]
        case .mada : return ["MADA"]
        case .stcpay : return ["STC_PAY"]
        case .applePay : return ["APPLE_PAY"]
            
        default:   return ["VISA", "MASTER"]
            
        }
    }
    
    var paymentKey:String?{
        switch self{
        case .credit: return  "visa_master"
        case .mada: return "mada"
        case .stcpay: return "stc_pay"
        case .applePay: return "apple_pay"
        default:
            return nil
        }
    }
    
    var image:UIImage?{
        
        switch self {
            
        case .credit:
            return AppMode.isDarkMode ? UIImage(named: "ic_debitcard") : UIImage(named: "")
            
        case .mada:
            return UIImage(named: "ic_mada-1")
            
        case .stcpay:
            return AppMode.isDarkMode ? UIImage(named: "ic_stc_logo_dark_text") : UIImage(named: "ic_stc_logo_light_text1")
            
        case .applePay:
            return AppMode.isDarkMode ? UIImage(named: "ic_applepay") : UIImage(named: "ic_applepay-light")
            
        case .cashPayment:
            return AppMode.isDarkMode ? UIImage(named: "ic_Cash") : UIImage(named:"ic_cash-light")
            
        default:
            return UIImage(named: "ic_applepay")
            break
        }
        
        
    }
  }
  
class OrderSummaryViewController: BaseViewController {
    
    @IBOutlet weak var bottomConstraintContainer: NSLayoutConstraint!
    @IBOutlet weak var paymentContainerView: UIView!
    @IBOutlet weak var lblVATNumberTitle: UILabel!
    @IBOutlet weak var lblVATNumber: UILabel!
    @IBOutlet weak var stackViewVatNumber: UIStackView!
    @IBOutlet weak var stackViewVat: UIStackView!
    @IBOutlet weak var lblVatValue: UILabel!
    @IBOutlet weak var lblVatTitle: UILabel!
    @IBOutlet weak var stackViewTotalAmount: UIStackView!
    @IBOutlet weak var stackViewOnlineHandlingFee: UIStackView!
    @IBOutlet weak var stackViewGliveContainer: UIStackView!
    @IBOutlet weak var viewPromo: UIView!
    @IBOutlet weak var stackViewTotalAmountToPay: UIStackView!
    @IBOutlet var outletCollectionCardImages: [UIImageView]!
    @IBOutlet var outletCollectionViewSeparator: [UIView]!
    @IBOutlet weak var lblPromoAppliedText: UILabel!
    @IBOutlet var lblOutletTitles: [UILabel]!
    @IBOutlet var lblsTotalAmountToPay: [UILabel]!
    @IBOutlet weak var lblOnlineHandlingFee: UILabel!
    @IBOutlet weak var stackViewTotalDiscount: UIStackView!
    @IBOutlet weak var lblTotalDiscount: UILabel!
    @IBOutlet weak var stackViewDownPayment: UIStackView!
    @IBOutlet weak var stackViewMainPaymentMethod: UIStackView!
    @IBOutlet weak var stackViewMainPaymentSummaryy: UIStackView!
    @IBOutlet weak var viewSlider: UIView!
    
    //MARK: - IBOutlets
    @IBOutlet var btnsSegment: [UIButton]!
    @IBOutlet weak var stackViewOnlinePayment: UIStackView!
    @IBOutlet weak var stackViewGliveEnable: UIStackView!
    @IBOutlet weak var lblGlivePrice: UILabel!
    @IBOutlet weak var lblStadiumName : UILabel!
    @IBOutlet weak var lblBookingDate : UILabel!
    @IBOutlet weak var lblBookingTime : UILabel!
    @IBOutlet weak var lblBookingDuration : UILabel!
    @IBOutlet weak var lblDownPayment : UILabel!
    @IBOutlet weak var lblTotalPayment: UILabel!
    @IBOutlet weak var lblTxtPaymentMethod: UILabel!
    @IBOutlet weak var TextFieldPromoCode: AnimatableTextField!
    @IBOutlet var btnPaymentTypeCollection: [UIButton]! // type mean - Full , downPayment , Zero Payment
    @IBOutlet var btnPaymentMethodCollection: [UIButton]! // online ,Cash
    @IBOutlet var lblPaymentMethodCollection: [UILabel]! // online ,Cash
    @IBOutlet weak var viewPaymentMethod: UIView!
    @IBOutlet weak var lcHeightViewPaymentMethod: NSLayoutConstraint!
    @IBOutlet weak var btnPayBottom: UIButton!
    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var lcHieghtPromoCodeView: NSLayoutConstraint!
    //    @IBOutlet weak var lcConstraintsLblHeight: NSLayoutConstraint!
    @IBOutlet weak var heightGLiveView: NSLayoutConstraint!
    @IBOutlet weak var lblCashPaymentBefore24Hrs: UILabel!
    @IBOutlet weak var lblPromoApplied: UILabel!
    @IBOutlet weak var stackViewCashPayment: UIStackView!
    @IBOutlet weak var stackViewCreditPayment: UIStackView!
    //Payment Check dynamic
    @IBOutlet weak var stackViewFullPayment: UIStackView!
    @IBOutlet weak var stackViewDownpayment: UIStackView!
    @IBOutlet weak var stackViewPayOnSite: UIStackView!
    @IBOutlet weak var btnGliveEnable: UIButton!
    @IBOutlet weak var vwHeader: UIView!
    
    //MARK: - Property
    var amountToPayText = ""{
        didSet{
            paymentController.amountToPay = ^amountToPayText.toDouble()
        }
    }
    var selectedSegmentIndex:Int = 0{
        didSet{
            btnPayBottom.setTitle(selectedSegmentIndex == 0 ? L102Language.isRTL ? "اكمل اجرائات الدفع" : "Proceed to payment".localized : L102Language.isRTL ? "التالي" : "Continue".localized, for: .normal)
        }
    }
    var bookingDetail    : BookingDetail?
    var fieldDetailModel : DescriptionData?
    
    var dateArrayString : Any?
    
    var selectedPaymentMode : String? // online , Cash
    var selectedPaymentModeIndex = 0
    var selectedOnlinePaymentType = 0
    var selectedPaymentType : String? // type mean - Full , downPayment , Zero Payment
    var selectedPayementTypeIndex = 0 //0 - Full payment/1 - downpayment/2 - payon site
    
    var downPayment : String?
    var amountPaid  : String?
    var glivePrice:Float?
    
    var PromoCode : String?
    var promoId : String?
    
    var paymentModel : PaymentModel?
    
    var isFromPickUpGame = false
    var isCouponApplied = false
    var isOpenPaymentGateway = false
    
    var popUpMsg : String?
    
    var transactionId : String?
    
    var CashPaymentBefore24Hrs = false
    
    var originalPrice : Float?
    var downPaymentPrice : Float?
    var originalPriceWithoutVat : Float?
    var onlineFeeVat : Float?
    var downpaymentVat : Float?
    var priceVat : Float?
    
    let disposeBag = DisposeBag()
    
    var checkoutProvider: OPPCheckoutProvider?
    var transaction: OPPTransaction?
    
    var isOnlineFeesEnable:Bool = false{
        
        didSet{
            
            stackViewOnlineHandlingFee.isHidden = selectedPayementTypeIndex == 2 || !(^paymentModel?.onlinePayment)
            stackViewVat.isHidden = stackViewOnlineHandlingFee.isHidden
            stackViewVatNumber.isHidden = stackViewOnlineHandlingFee.isHidden
            
        }
        
    }
    
    let paymentController = StoryboardScene.BookAField.onlinePaymentViewController.instantiate()

    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            //            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
            //            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            //            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
            //            .bind({ $0.headerProfilePicBorderColor }, to: (imageViewProfilePic.rx.borderColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnPayBottom.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (btnApply.rx.backgroundColor))
            .bind({ $0.cellBackgroundColor }, to: (TextFieldPromoCode.rx.backgroundColor))
            
            .disposed(by: self.disposeBag)
        
        TextFieldPromoCode.textAlignment = L102Language.isRTL ? .right : .left
        TextFieldPromoCode.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        lblOutletTitles.forEach { (lbl) in
            lbl.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        }
        
        lblsTotalAmountToPay.forEach { (lbl) in
            
            lbl.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
            
            lbl.textAlignment = lbl.tag == 1 ? (L102Language.isRTL ? .right : .left) : (L102Language.isRTL ? .left : .right)

        }
        
        TextFieldPromoCode.paddingRight = 16.0
        TextFieldPromoCode.paddingLeft = 16.0
        
        lblDownPayment.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        lblTotalPayment.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        lblOnlineHandlingFee.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        
        outletCollectionViewSeparator.forEach { (view) in
            view.backgroundColor = AppMode.isDarkMode ? UIColor.darkGray : UIColor.lightGray.withAlphaComponent(0.5)
        }
        
        btnApply.borderColor = AppMode.isDarkMode ? UIColor(hexString: "222222") : UIColor(hexString: "E6E6E6")
        
        TextFieldPromoCode.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "222222") : UIColor(hexString: "E6E6E6")
        
        outletCollectionCardImages.forEach { (imageview) in
            
            imageview.image = ENUM_ONLINE_PAYMENT_TYPE.init(rawValue: imageview.tag)?.image ?? UIImage(named: "ic_applepay")
            
        }
        
        lblDownPayment.textAlignment = L102Language.isRTL ? .left : .right
        lblTotalPayment.textAlignment = L102Language.isRTL ? .left : .right
        lblTotalDiscount.textAlignment = L102Language.isRTL ? .left : .right
        lblOnlineHandlingFee.textAlignment = L102Language.isRTL ? .left : .right
      
    }
    
    //MARK: - ViewController LifeCycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        ez.runThisAfterDelay(seconds: 0.2) {
            self.embedPaymentController()
//        }
        
        
        lblVatTitle.text = "vat".localizeWithFormat(arguments: ^UserSingleton.shared.vatPercent?.removeZerosFromEnd()).withPercentage
        lblVATNumber.text = "310557202200003 no".localized
        
        setUpTheme()
        initialSetUp()
        self.addBottomView()
        
        if L102Language.isRTL {
            
            lblStadiumName.textAlignment = .right
            lblCashPaymentBefore24Hrs.textAlignment = .right
            lblTxtPaymentMethod.textAlignment = .right
            
            lblVatTitle.textAlignment = .right

            lblVATNumber.textAlignment = .left
            lblVatValue.textAlignment = .left
            
            lblVATNumberTitle.textAlignment = .right
            
        } else {
            
            lblStadiumName.textAlignment = .left
            lblCashPaymentBefore24Hrs.textAlignment = .left
            lblTxtPaymentMethod.textAlignment = .left
            
            lblVatTitle.textAlignment = .left

            lblVATNumber.textAlignment = .right
            lblVatValue.textAlignment = .right
            
            lblVATNumberTitle.textAlignment = .left
        }
        
        isFromPickUpGame = UserDefaults.standard.bool(forKey: "isPickUpGame")
        self.UISetupInRecurrent()
        
        // Do any additional setup after loading the view.
        
        let dateArray = (bookingDetail?.dateArray as? [String]) ?? [(Date().millisecondsSince1970).toString]
        dateArrayString = convertArrayIntoJson(array: dateArray)
        
        TextFieldPromoCode.text = ^PromoCode
        
        apiOrderSummary()
        
        
    }
    
    func embedPaymentController(){
        bottomConstraintContainer.constant = 0
        paymentController.delegate = self
        paymentController.checkoutType = .field
        paymentController.popupData = fieldDetailModel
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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
//        if isOpenPaymentGateway {
//
//            guard  let  responseCode = UserDefaults.standard.object(forKey: "pt_response_code") as? String else { return }
//
//            if responseCode == "100" {
//                if let id = UserDefaults.standard.object(forKey: "pt_transaction_id") as? String {
//
//                    self.transactionId = id
//                    self.apiBookField(router : self.getMakeBookingParmaters())
//                }
//            }
//        }
    }
    
    //TO switch one summary page to payment method page
    @IBAction func didTapSegementButton(_ sender: UIButton) {
        
        if sender.tag == 0{
            
            stackViewMainPaymentSummaryy.isHidden = false
            stackViewMainPaymentMethod.isHidden = true
            paymentContainerView.isHidden = true
            
        }else{
            
            stackViewMainPaymentSummaryy.isHidden = true
//            stackViewMainPaymentMethod.isHidden = false
            paymentContainerView.isHidden = false
            
        }
        
        selectSegment(btn: sender)
        
        setAmountToPay()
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
    
    
    //MARK: - Api's
    func apiApplyCoupon () {
        
        self.TextFieldPromoCode.resignFirstResponder()
        
        APIManager.shared.request(with: BookAFieldEndPoint.applyPromoCode(date:  dateArrayString ?? "", frequency: bookingDetail?.frequency, time : lblBookingTime.text?.lowercased(), period: bookingDetail?.period?.uppercased(), promoCode: self.TextFieldPromoCode.text, fieldId: self.fieldDetailModel?._id) , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let respons = responseValue as? PromoCodeModel else { return }
                
                if let priceAfterDisc = respons.data?.price , let id = respons.data?.promoId , let downPaymentAfterDiscount =  respons.data?.downpayment{
                    
                    self?.saveOriginalPrice()

                    self?.promoId = id
//                    self?.TextFieldPromoCode.text = ""
                    
                    self?.downPayment = String(format : "%.2f", downPaymentAfterDiscount) //downpayment after discount
                    
                    self?.paymentModel?.price = priceAfterDisc
                    self?.paymentModel?.downpayment = downPaymentAfterDiscount
                    self?.paymentModel?.onlineFeeVat = respons.data?.onlineFeeVat
                    self?.paymentModel?.downpaymentVat = respons.data?.downpaymentVat
                    self?.paymentModel?.priceVat = respons.data?.priceVat
//                    self?.paymentModel?.priceWithoutVat = priceWithoutVatAfterDisc
                    
                    self?.handlePaymentButtonTitle()
                    
                    self?.setSummaryOnApplyPromo()
                    
                    self?.setPaymentMethodBtnProperty(index: self?.selectedOnlinePaymentType ?? 0)
                    
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message:"alert.PromoApplied".localized, type: .info)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func saveOriginalPrice(){
        
        self.originalPrice = self.paymentModel?.price //Field price
        self.downPaymentPrice = self.paymentModel?.downpayment //Downpayment
        self.onlineFeeVat = self.paymentModel?.onlineFeeVat
        self.priceVat = self.paymentModel?.priceVat
        self.downpaymentVat = self.paymentModel?.downpaymentVat
        
    }
    
    func setSummaryOnApplyPromo(){
        
        var selectedType = ENUM_PAYMENT_FULL_TYPE.init(rawValue: ^self.selectedPayementTypeIndex) ?? .fullPayment
        
        switch selectedType {
        
        case .fullPayment:
            
            self.lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldFullPayment ?? 0.0)
            self.lblDownPayment.text = "string.SAR".localized + " " + String(format: "%.2f" , ^self.paymentModel?.getTotalFieldDownpayment)
            self.lblOnlineHandlingFee.text = "string.SAR".localized + " " + String(format: "%.2f" , ^self.paymentModel?.getOnlineFee)
            self.lblPromoApplied.text = !L102Language.isRTL ? "Promo Code Applied.".localized : "تم تطبيق الرمز الترويجي."
            self.lblTotalDiscount.text = "- " + "string.SAR".localized + " " + String(format: "%.2f" , (self.originalPrice ?? 0) - (^self.paymentModel?.price))
            self.lblVatValue.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getFullPaymentVat)
            self.stackViewTotalDiscount.isHidden = false
            
//            let totalAmountWithFee = /priceWithouVatAfterDisc + (self.paymentModel?.onlineFee ?? 0.0) + Float(/self.paymentModel?.vat)
            
            self.lblsTotalAmountToPay.forEach { (lbl) in
                
                lbl.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.TotalAmountDownPayment)
              
            }
            
            amountToPayText = String(format: "%.2f" ,^self.paymentModel?.TotalAmountDownPayment)
            
           
            
        case .downPayment: //this is not exist now in app and not properly handled
            
            self.lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldDownpayment ?? 0.0)
            self.lblDownPayment.text = "string.SAR".localized + " " + String(format: "%.2f" , ^self.paymentModel?.getTotalFieldDownpayment)
            self.lblOnlineHandlingFee.text = "string.SAR".localized + " " + String(format: "%.2f" , ^self.paymentModel?.getOnlineFee)
            self.lblPromoApplied.text = !L102Language.isRTL ? "Promo Code Applied.".localized : "تم تطبيق الرمز الترويجي."
            self.lblTotalDiscount.text = "- " + "string.SAR".localized + " " + String(format: "%.2f" , (self.downPaymentPrice ?? 0) - (^self.paymentModel?.downpayment))
            self.lblVatValue.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getDownPaymentVat)
            self.stackViewTotalDiscount.isHidden = false
            
//            let totalAmountWithFee = /downPaymentAfterDiscount + (self.paymentModel?.onlineFee ?? 0.0) + Float(/self.paymentModel?.vat)
            
            self.lblsTotalAmountToPay.forEach { (lbl) in
                
//                let totalDownpaymentAmountWithFee = /downPaymentAfterDiscount + (/self.paymentModel?.onlinePayment ? (self.paymentModel?.onlineFee ?? 0.0) : 0.0) + Float(/self.paymentModel?.downpaymentVat)
                
                lbl.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.TotalAmountDownPayment)
                    
            }
            
            amountToPayText = String(format: "%.2f" ,^self.paymentModel?.TotalAmountDownPayment)

            
            break
        case .cash:
            break
       
        }
        
        
        
        
    }
    
    func apiBookField (router : Router) {
        
        APIManager.shared.request(with: router, completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                // Post Notification to refresh MyBooking
                NotificationCenter.default.post(name: .refreshMyBookingScreen , object: nil , userInfo: nil)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    
                    let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                    vc.popUpType = .ConfirmedBookingPopUp
                    vc.bookingConfirmedText =  self?.popUpMsg
                    ez.topMostVC?.presentVC(vc)
                    
                }
                
                if (self?.isFromPickUpGame)! {
                    
                    if  let arrayDate = self?.bookingDetail?.dateArray as? [String] {
                        
                        //Post Notification To Create Pickup Game
                        NotificationCenter.default.post(name: .bookAFieldNotificationKey, object: nil, userInfo: ["fieldDetailModel" : self?.fieldDetailModel , "bookingTime" :self?.lblBookingTime.text ?? "" , "bookingDate" : arrayDate[0] ?? "" ,"paymentModel" : self?.paymentModel])
                        
                    }
                    let viewControllers: [UIViewController] = (self?.navigationController!.viewControllers)! as [UIViewController];
                    _ = self?.navigationController!.popToViewController(viewControllers[viewControllers.count - 5], animated: true);
                }else {
                    
                    self?.popVC(to: LMRootViewController.self)
                }
                
               
                break
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    //MARK: - Open GLive Payment View
    func payForGLive(invitePeople:Bool, isFromMyGamePlaceHolder:Bool, isFromMyBooking: Bool) {
        guard let vc = R.storyboard.gLive.gliveOptionViewController() else { return }
        vc.fieldId = fieldDetailModel?._id
        vc.invitePeople = invitePeople
        vc.isFromMyGamePlaceHolder = isFromMyGamePlaceHolder
        vc.isFromMyBooking = isFromMyBooking
        self.pushVC(vc)
    }
    
    func apiOrderSummary () {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: BookAFieldEndPoint.getOrderSummary(groundId : self.fieldDetailModel?._id ,
                                                                           date : dateArrayString  ?? "" ,
                                                                           bookingType : bookingDetail?.type?.uppercased()  ,
                                                                           frequency : bookingDetail?.frequency ,
                                                                           period : bookingDetail?.period?.uppercased() ,
                                                                           time : lblBookingTime.text?.lowercased() ,
                                                                           offset : dateOffset.toString) , completion: { [weak self] (response) in
                                                                            
                                                                            switch response {
                                                                                
                                                                            case .success(let responseValue):
                                                                                guard let responses = responseValue as? OrderSummaryModel else { return }
                                                                                self?.handleResponse(data: responses.data)

                                                                                
                                                                            case.failure(let str, let msg):
                                                                                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                                                                            }
            }, loader: true)
    }
    
    
    func handleResponse(data:PaymentModel?){
        
        if let orderSummaryData = data  {
            
            self.stackViewFullPayment.isHidden = orderSummaryData.isFullPayment != true
            self.stackViewDownpayment.isHidden = orderSummaryData.isDownPayment != true
            self.stackViewPayOnSite.isHidden = orderSummaryData.isNoPayment != true
            
            // Do any additional setup after loading the view.
            if let dateJson = self.convertArrayIntoJson(array: orderSummaryData.date) {
                self.dateArrayString = dateJson
            }
            
            if self.bookingDetail?.type == Arrays.bookingType.get()[1] {
                self.lblBookingDate.text = "RECURRENT".localized + " (\(orderSummaryData.date?.count ?? 2))"
                self.lblBookingDate.textColor = #colorLiteral(red: 0.9921568627, green: 0.2, blue: 0.2, alpha: 1)
            }
            
            self.glivePrice = ^orderSummaryData.gLiveFieldCost
            
            if ^orderSummaryData.gLiveExists{
                
                self.actionBtnGLive((self.btnGliveEnable)!)
                self.stackViewGliveContainer.isHidden = false
                //                        self.heightGLiveView.constant = 32
                self.lblGlivePrice.text = "*GLive is free for limited period.".localized
                
            }else{
                
                self.stackViewGliveContainer.isHidden = true
                //                        self.heightGLiveView.constant = 0
                self.lblGlivePrice.text = ""
                
            }
            
            let date1 =  orderSummaryData.date?[0].miliSecondToDateString(format: "yyyy-MM-dd")
            let date2 = orderSummaryData.time?.uppercased()
            let date3 = ^date1 + " " +  ^date2
            
            let formattedDate = date3.stringToDateWithFormat(format: "yyyy-MM-dd h:mm a")
            
            let diff = Calendar.current.dateComponents([.hour] , from: Date().toString(format: "yyyy-MM-dd H:mm a").stringToDateWithFormat(format: "yyyy-MM-dd h:mm a"), to: formattedDate).hour
            
            let isLessThan24Hour = ^diff < 24 && Date().day == formattedDate.day && Date().year == formattedDate.year && Date().month == formattedDate.month
            
            if isLessThan24Hour{
                
                self.CashPaymentBefore24Hrs = true
                self.stackViewCashPayment.isHidden = true
                //                                                                                        self.btnPaymentMethodCollection[1].isHidden = true
                //                                                                                        self.lblPaymentMethodCollection[1].isHidden = true
                self.lblCashPaymentBefore24Hrs.text = L102Language.isRTL ? "لا يمكن الدفع كاش في حاله حجز فتره اقرب من ٢٤ ساعه" : "Cash payment option not allowed for bookings made 24 hours before booking time.".localized;
                self.lblCashPaymentBefore24Hrs.isHidden = false
                
            } else {
                
                self.stackViewCashPayment.isHidden = false
                self.btnPaymentMethodCollection[1].isHidden = false
                self.lblPaymentMethodCollection[1].isHidden = false
            }
            //}
            
            self.stackViewOnlinePayment.isHidden = orderSummaryData.onlinePayment != true
            self.paymentController.hide(isHideOnline: self.stackViewOnlinePayment.isHidden, isHideCash: stackViewCashPayment.isHidden)
            
            self.paymentModel = orderSummaryData
            self.lblBookingTime.text = orderSummaryData.time
            self.lblBookingDuration.text = ^orderSummaryData.slotDuration + " " + "string.hrs".localized
            self.originalPrice = self.paymentModel?.price
            self.downPaymentPrice = self.paymentModel?.downpayment
            self.priceVat = self.paymentModel?.priceVat
            self.onlineFeeVat = self.paymentModel?.onlineFeeVat
            self.downpaymentVat = self.paymentModel?.downpaymentVat
//            self.originalPriceWithoutVat = self.paymentModel?.priceWithoutVat
            
            self.setPaymentData()
            
            
            if orderSummaryData.onlinePayment == false && self.CashPaymentBefore24Hrs == true && orderSummaryData.isNoPayment == true{
                
                self.stackViewFullPayment.isHidden = true
                self.stackViewDownpayment.isHidden = true
                self.stackViewCashPayment.isHidden = false
                self.paymentController.hide(isHideOnline: self.stackViewOnlinePayment.isHidden, isHideCash: stackViewCashPayment.isHidden)

                
                self.setPaymentTypeBtnProperty(index: 2) // run only payOnsite in this case
                
            } else if orderSummaryData.onlinePayment == false && self.CashPaymentBefore24Hrs == true && orderSummaryData.isNoPayment == false {
                
                self.stackViewFullPayment.isHidden = true
                self.stackViewDownpayment.isHidden = true
                self.stackViewPayOnSite.isHidden = true
                self.setPaymentTypeBtnProperty(index: 2) // run only payOnsite in this case
                self.lblTxtPaymentMethod.text = L102Language.isRTL ? "الرجاء الاتصال بسؤول الحجز في الملعب. حجز هذه الفتره عن طريق التطبيق غير ممكنه." : "Please contact field Owner for booking, you can’t book this time slot through the app.".localized
                self.btnPayBottom.isHidden = true
                
            } else if orderSummaryData.isFullPayment  == false && orderSummaryData.isDownPayment == false && orderSummaryData.isNoPayment == true {
                
                self.setPaymentTypeBtnProperty(index: 2)
                
            }
            
            
            
            if !self.CashPaymentBefore24Hrs{
                
                self.stackViewCashPayment.isHidden = (^orderSummaryData.onlinePayment && !(^orderSummaryData.isNoPayment))
                self.paymentController.hide(isHideOnline: self.stackViewOnlinePayment.isHidden, isHideCash: stackViewCashPayment.isHidden)

            }else{
                
                if ^orderSummaryData.onlinePayment && ^orderSummaryData.isNoPayment{
                    
                    self.stackViewPayOnSite.isHidden = true
                    
                }
                
                
            }
           
            
            self.setPaymentMethodBtnProperty(index: 4) // by default cash payment selected
            
            if orderSummaryData.onlinePayment == true{
                
                self.setPaymentMethodBtnProperty(index: 0)
                
            }
            
            if (!stackViewFullPayment.isHidden){
                
                self.setPaymentTypeBtnProperty(index: 0)
                if !(PromoCode ?? "").isBlank{
                    
                    TextFieldPromoCode.text = PromoCode
                    
                    self.apiApplyCoupon()
                    
                }
                
                
            }else if (!stackViewDownpayment.isHidden){
                
                self.setPaymentTypeBtnProperty(index: 1)
//                if !(PromoCode ?? "").isBlank{
//                    TextFieldPromoCode.text = PromoCode
//                    self.apiApplyCoupon()
//                }
                
            }else if (!stackViewFullPayment.isHidden){
                self.setPaymentTypeBtnProperty(index: 2)
            }
        }
        
    }
    
    //MARK: - Cutom Method's
    
    // initialSetUp
    func initialSetUp () {
        
        self.setPaymentTypeBtnProperty   (index : 0) //Full Payment/Down payment/Pay on site selection
        self.setPaymentMethodBtnProperty (index : 0) //Credit/Cash/Apple pay buttons
        
        if let totalPayment = self.fieldDetailModel?.price?.toString , let arrayDate = self.bookingDetail?.dateArray as? [String]{
            
            guard let downPaymentFloat = self.fieldDetailModel?.downpayment else {return}
            
            setPaymentData()
            lblBookingDate.text  = arrayDate[0].miliSecondToDateStringWithLocale(format: "dd MMM YYYY" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        }
        
        lblStadiumName.text = fieldDetailModel?.name
        lblBookingTime.text  = self.bookingDetail?.timeSlot?.lowercased()
        
        // Default Value
        selectedPaymentType = Arrays.paymentType.get()[0]
        selectedPaymentMode = Arrays.paymentMode.get()[0]
        TextFieldPromoCode.delegate = self
        
        //Summary page and method page switch
        didTapSegementButton(btnsSegment[0])
    }
    
    
    func setPaymentData() {
        
        let selectedType = ENUM_PAYMENT_FULL_TYPE.init(rawValue: ^self.selectedPayementTypeIndex) ?? .fullPayment
        
        switch selectedType{
        
        case .cash:
            
            self.downPayment = String(format: "%.2f" ,^self.paymentModel?.downpayment)
            
//            lblOnlineHandlingFee.text  = "string.SAR".localized + " " + onlineFee
//            lblDownPayment.text  = "string.SAR".localized + " " + downPayment
            lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldCashPrice)
//            lblVatValue.text  = "string.SAR".localized + " " +

        case .downPayment:
            
            self.downPayment = String(format: "%.2f" ,^self.paymentModel?.downpayment)
            
            
            
            lblOnlineHandlingFee.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getOnlineFee)
            lblDownPayment.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldDownpayment)
            lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldFullPayment)
            lblVatValue.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getDownPaymentVat)
            
        case .fullPayment:
            
            self.downPayment = String(format: "%.2f" ,^self.paymentModel?.downpayment)
            
            debugPrint(^self.paymentModel?.getTotalFieldDownpayment)
            
            lblOnlineHandlingFee.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getOnlineFee)
            lblDownPayment.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldDownpayment)
            lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getTotalFieldFullPayment)
            lblVatValue.text  = "string.SAR".localized + " " + String(format: "%.2f" ,^self.paymentModel?.getFullPaymentVat)
        
        }
        
        
//        let totalAmountWithFee = /priceWithoutVat.toDouble() + /onlineFee.toDouble() + /vat.toDouble()
        
        lblsTotalAmountToPay.forEach { (lbl) in
            
            switch selectedType{
            
            case .cash:
                
                lbl.text = "string.SAR".localized + " " + String(format: "%.2f" , ^paymentModel?.TotalAmountCash)
                
                amountToPayText = String(format: "%.2f" , ^paymentModel?.TotalAmountCash)

                
            case .downPayment:
//                let totalDownpaymentAmountWithFee = /downPayment.toDouble() + (Double(self.paymentModel?.onlineFee ?? 0.0)) + /vatDownpayment.toDouble()
                lbl.text = "string.SAR".localized + " " + String(format: "%.2f" ,^paymentModel?.TotalAmountDownPayment)
                
                amountToPayText = String(format: "%.2f" ,^paymentModel?.TotalAmountDownPayment)

                                
            case .fullPayment:
                lbl.text = "string.SAR".localized + " " + String(format: "%.2f" ,^paymentModel?.TotalAmountFullPayment)
                
                amountToPayText = String(format: "%.2f" ,^paymentModel?.TotalAmountFullPayment)

                        
            }
      
        }
                
        
//        btnPayBottom.setTitle("string.paySAR".localized + " " + totalPayment , for: .normal)
    }
    
    
    func UISetupInRecurrent () {
        
        if bookingDetail?.type == Arrays.bookingType.get()[1] {
            
            lblBookingDate.text = "RECURRENT".localized
            let tapGestureRecognizer1 = UITapGestureRecognizer(target: self, action: #selector(self.showRecurrentDates(tapGestureRecognizer:)))
            self.lblBookingDate?.addGestureRecognizer(tapGestureRecognizer1)
        }
    }
    
    func handlePaymentButtonTitle () {
        
        
        let totalPayment = String(format: "%.2f" ,paymentModel?.price ?? 0.0)
        let downPayment  = String(format: "%.2f" ,paymentModel?.downpayment ?? 0.0)
        
        if CashPaymentBefore24Hrs {
            self.lblCashPaymentBefore24Hrs.isHidden = false
        }
        
        let alertEn = "You have 24 hours to pay the required amount to booking coordinator \(^paymentModel?.guardContactNo). If not paid on time your booking will be canceled automatically."
        let alertAr = "عندك 24 ساعه لدفع المبلغ لمسؤول الحجوزات للتواصل : " + "\(^paymentModel?.guardContactNo). " + "في حال لم يتم تسليم المبلغ في الوقت المحدد الحجز يلتغي تلقائيا."
        let alertCashPayment = L102Language.isRTL ? alertAr : alertEn
        
        
        switch ENUM_PAYMENT_FULL_TYPE(rawValue: selectedPayementTypeIndex) ?? .fullPayment {
            
        case .fullPayment:
            
//            self.popUpMsg = "Payment successful, your booking has been confirmed.".localized
            
            self.stackViewTotalAmount.isHidden = false
//            self.viewPaymentMethod.isHidden = false
            self.stackViewOnlinePayment.isHidden = ^paymentModel?.onlinePayment != true
            self.paymentController.hide(isHideOnline: self.stackViewOnlinePayment.isHidden, isHideCash: stackViewCashPayment.isHidden)

//            btnPayBottom.setTitle( selectedPaymentModeIndex == 0 ? "string.paySAR".localized + " " + totalPayment : "ConfirmCashBooking".localized , for: .normal)
            
            if selectedPaymentModeIndex == 0 {
                
                self.lblTxtPaymentMethod.text = selectedPaymentModeIndex == 0 ? "alert.payFullAmount".localized : alertCashPayment
                self.lblCashPaymentBefore24Hrs.isHidden =  true
                
            } else {
                
                self.lblCashPaymentBefore24Hrs.isHidden =  false
                self.lblTxtPaymentMethod.text = ""
                self.lblCashPaymentBefore24Hrs.text = alertCashPayment
                
            }
            
            lcHieghtPromoCodeView?.constant =  60
            viewPromo.isHidden = false
            stackViewDownPayment.isHidden = true
            
        case .downPayment:
//            self.viewPaymentMethod.isHidden = false
            self.stackViewTotalAmount.isHidden = true
            self.stackViewOnlinePayment.isHidden = ^paymentModel?.onlinePayment != true
            self.paymentController.hide(isHideOnline: self.stackViewOnlinePayment.isHidden, isHideCash: stackViewCashPayment.isHidden)

//            btnPayBottom.setTitle(selectedPaymentModeIndex == 0 ? "string.paySAR".localized + " " + downPayment  : "ConfirmCashBooking".localized, for: .normal)
            
            if selectedPaymentModeIndex == 0 {
                self.lblTxtPaymentMethod.text = selectedPaymentModeIndex == 0 ? "alert.downPaymentAmount".localized : alertCashPayment
                self.lblCashPaymentBefore24Hrs.isHidden =  true
                self.lblCashPaymentBefore24Hrs.text = ""
                
            } else {
                
                self.lblCashPaymentBefore24Hrs.isHidden =  false
                self.lblTxtPaymentMethod.text = ""
                self.lblCashPaymentBefore24Hrs.text = alertCashPayment
            }
            lcHieghtPromoCodeView?.constant =  60
            viewPromo.isHidden = true
            stackViewDownPayment.isHidden = false
            
            
        case .cash:
//            btnPayBottom.setTitle(L102Language.isRTL ? "الدفع في الملعب" : "Pay on site" , for: .normal)
            self.stackViewTotalAmount.isHidden = false
            self.lblTxtPaymentMethod.text = "alert.payOnSite".localized
            self.popUpMsg = "alert.payOnSite".localized
            self.lblCashPaymentBefore24Hrs.isHidden =  true
            lcHieghtPromoCodeView?.constant = 0
//            self.viewPaymentMethod.isHidden = true
            self.stackViewOnlinePayment.isHidden = true
            self.paymentController.hide(isHideOnline: self.stackViewOnlinePayment.isHidden, isHideCash: stackViewCashPayment.isHidden)

            viewPromo.isHidden = true
            stackViewDownPayment.isHidden = true
            
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
//
//                self?.setPaymentMethodBtnProperty(index: 4) //pay on site by default cash
//
//            }
            
//            setPaymentMethodBtnProperty(index: 4) //pay on site by default cash
             
            
        default: break
            
        }
        
        if CashPaymentBefore24Hrs && selectedPayementTypeIndex != 2  {
            
            self.lblCashPaymentBefore24Hrs.text = L102Language.isRTL ? "لا يمكن الدفع كاش في حاله حجز فتره اقرب من ٢٤ ساعه" : "Cash payment option not allowed for bookings made 24 hours before booking time.".localized;
            lblCashPaymentBefore24Hrs.isHidden = false
        }
        
        lblsTotalAmountToPay.forEach { (lbl) in
            
            switch ENUM_PAYMENT_FULL_TYPE(rawValue: selectedPayementTypeIndex) ?? .fullPayment {
            
            case .fullPayment:
                
                if lbl.tag == 0{
                    
                    if ^self.paymentModel?.onlinePayment{
                        
//                        let vat = Float(/self.paymentModel?.vat)
                        
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (^self.paymentModel?.TotalAmountFullPayment))
                        
                        amountToPayText = String(format: "%.2f", (^self.paymentModel?.TotalAmountFullPayment))

                                                
                    }else{
                        
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (self.paymentModel?.price ?? 0.0))
                        
                        amountToPayText = String(format: "%.2f", (self.paymentModel?.price ?? 0.0))
                        
                        
                    }
                    
                }else if selectedOnlinePaymentType != 4{
                    
                    if ^self.paymentModel?.onlinePayment{
                        
//                        let vat = Float(/self.paymentModel?.vat)
                        
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (^self.paymentModel?.TotalAmountFullPayment))
                        
                        amountToPayText = String(format: "%.2f", (^self.paymentModel?.TotalAmountFullPayment))
                        
                        
                    }else{
                        
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (self.paymentModel?.price ?? 0.0))
                        
                        amountToPayText = String(format: "%.2f", (self.paymentModel?.price ?? 0.0))
                    }
                    
                }else{
                    
                    lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (self.paymentModel?.price ?? 0.0))
                    
                    
                    amountToPayText = String(format: "%.2f", (self.paymentModel?.price ?? 0.0))

                    
                }
                
                if lbl.tag == 1{
                    
                    lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (selectedPaymentMode == "CASH") ? ^originalPrice : (^self.paymentModel?.TotalAmountFullPayment))
                    
                    amountToPayText = String(format: "%.2f", (selectedPaymentMode == "CASH") ? ^originalPrice : (^self.paymentModel?.TotalAmountFullPayment))
                }
                
            case .downPayment:
                
                if lbl.tag == 0{
                    
                    if ^self.paymentModel?.onlinePayment{
                        
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (^self.paymentModel?.TotalAmountDownPayment))
                        
                        amountToPayText = String(format: "%.2f", (^self.paymentModel?.TotalAmountDownPayment))

                    }else{
                        
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (downPaymentPrice ?? 0.0))
                        
                        amountToPayText = String(format: "%.2f", (downPaymentPrice ?? 0.0))

                    }
                    
                }else if selectedOnlinePaymentType != 4{
                    
                    if ^self.paymentModel?.onlinePayment{
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (^self.paymentModel?.TotalAmountDownPayment))
                        
                        amountToPayText = String(format: "%.2f", (^self.paymentModel?.TotalAmountDownPayment))

                    }else{
                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (downPaymentPrice ?? 0.0))
                        
                        amountToPayText = String(format: "%.2f", (downPaymentPrice ?? 0.0))
                    }
                    
                }else{
                    
                    lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (downPaymentPrice ?? 0.0))
                    
                    amountToPayText = String(format: "%.2f", (downPaymentPrice ?? 0.0))

                    
                }
                
                if lbl.tag == 1{
                    
                    lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (selectedPaymentMode == "CASH") ? ^downPaymentPrice : (^self.paymentModel?.TotalAmountDownPayment))
                    
                    amountToPayText = String(format: "%.2f", (selectedPaymentMode == "CASH") ? ^downPaymentPrice : (^self.paymentModel?.TotalAmountDownPayment))

                }
                
            case .cash:
                
                lbl.text = "string.SAR".localized + " " + String(format: "%.2f" ,self.paymentModel?.price ?? 0.0)
                
                amountToPayText = String(format: "%.2f" ,self.paymentModel?.price ?? 0.0)

                
                if lbl.tag == 1{
                    
                    lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (selectedPaymentMode == "CASH") ? ^originalPrice : (^self.paymentModel?.TotalAmountCash))
                    
                    amountToPayText = String(format: "%.2f", (selectedPaymentMode == "CASH") ? ^originalPrice : (^self.paymentModel?.TotalAmountCash))

                }
                
            }
          
        }
    }
    
    func resetOrderSummary() {
        
        
        lblPromoApplied.text = ""
        TextFieldPromoCode.text = ""
        
        self.paymentModel?.price = originalPrice
        self.paymentModel?.downpayment = downPaymentPrice
        self.paymentModel?.priceVat = priceVat
        self.paymentModel?.downpaymentVat = downpaymentVat
        self.paymentModel?.onlineFeeVat = onlineFeeVat
        
        if let downpayment = self.paymentModel?.downpayment {
            self.downPayment = String(format : "%.2f",downpayment)
        }
        
        self.setPaymentData()
        
//        if let originalpr = originalPrice {
//
//            var selectedType = ENUM_PAYMENT_FULL_TYPE.init(rawValue: /self.selectedPayementTypeIndex) ?? .fullPayment
//
//            switch selectedType{
//
//            case .cash:
//            case .downPayment:
//            case .fullPayment:
//
//                lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f", self.paymentModel?.priceWithoutVat)
//            }
//
//
//            lblTotalPayment.text = "string.SAR".localized + " " + String(format: "%.2f", originalpr)
//
//            lblsTotalAmountToPay.forEach { (lbl) in
//
//                if (/self.selectedPayementTypeIndex == 1){
//
//                    if /paymentModel?.onlinePayment{
//
//                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (downPaymentPrice ?? 0.0) + (self.paymentModel?.onlineFee ?? 0.0) + Float(/self.paymentModel?.vat))
//
//                    }else{
//
//                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (downPaymentPrice ?? 0.0))
//
//                    }
//
//                }else if (/self.selectedPayementTypeIndex == 2){
//
//                    lbl.text = "string.SAR".localized + " " + String(format: "%.2f" ,originalpr)
//
//                }else{
//
//                    if /paymentModel?.onlinePayment{
//                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (originalpr) + (self.paymentModel?.onlineFee ?? 0.0) + Float(/self.paymentModel?.vat))
//                    }else{
//                        lbl.text = "string.SAR".localized + " " + String(format: "%.2f", (originalpr))
//
//                    }
//                }
//            }
//        }
        
//        if let downPayment = downPaymentPrice {
//            lblDownPayment.text = "string.SAR".localized + " " + String(format: "%.2f", downPayment)
//        }
        
        self.lblTotalDiscount.text = "- " + "string.SAR".localized + " " + String(format: "%.2f" , 0.0)
        
        stackViewTotalDiscount.isHidden = true
    }
    
    //Full Payment/Down payment/Pay on site selection
    func setPaymentTypeBtnProperty (index : Int) {
        
        for btn in self.btnPaymentTypeCollection {
            
            btn.isSelected =  btn.tag == index
            
            if (btn.isSelected) {
                
                selectedPaymentType = Arrays.paymentType.get()[btn.tag]
                selectedPayementTypeIndex = btn.tag
                handlePaymentButtonTitle()
                
                isOnlineFeesEnable = !(selectedOnlinePaymentType == 4 || selectedPayementTypeIndex == 2)
             
            }
        }
        
        self.resetOrderSummary()
        handlePaymentButtonTitle()
    }
    
    func setPaymentMethodBtnProperty (index : Int) {
        
//        self.resetOrderSummary()
        
        for btn in self.btnPaymentMethodCollection {
            
            btn.isSelected =  btn.tag == index
            
            if (btn.tag == 4 && btn.isSelected){ //cash payment
                
                if let arrayDate = self.bookingDetail?.dateArray as? [String] {
                    
                    let date = Date()
                    let timeString = date.dateToString(format: "h:mm a")
                    let dateTommorrow = date.tomorrow
                    let popupEn = "To avoid cancellation please pay the booking agent Date: \(dateTommorrow.dateToString(format: "dd MMMM YYYY, EEEE")) Time: \(timeString)"
                    
                    let popupAr = "لتجنب الغاء الحجز الرجاء دفع المبلغ لمسؤول الحجوزات  تاريخ: " + dateTommorrow.dateToStringArabic(format: "dd MMMM YYYY, EEEE") + ", الساعه: " + dateTommorrow.dateToStringArabic(format: "h:mm a")
                    
                    self.popUpMsg = L102Language.isRTL ? popupAr : popupEn
                }
                
            }else if selectedPayementTypeIndex == 0{
                
                self.popUpMsg = L102Language.isRTL ? "تم الدفع بنجاح, و تم تأكيد حجزك" : "Payment successful, your booking has been confirmed.".localized
                
            }
            
            if (btn.isSelected) {
                
                selectedPaymentMode = Arrays.paymentMode.get()[btn.tag == 4 ? 1 : 0]//[btn.tag]
                selectedPaymentModeIndex = btn.tag == 4 ? 1 : 0//btn.tag
                selectedOnlinePaymentType = btn.tag
                
                isOnlineFeesEnable = !(btn.tag == 4 || selectedPayementTypeIndex == 2)
                handlePaymentButtonTitle()

            }
            
            
        }
    }
    
    func getMakeBookingParmaters () -> BookAFieldEndPoint{
        
        let paymentType = ENUM_PAYMENT_FULL_TYPE(rawValue: selectedPayementTypeIndex) ?? .fullPayment
        var onlineFeeVat1:Double?
        var priceVat1:Double?
        var downpaymentVat1:Double?
        
        switch paymentType {
            
        case .fullPayment:
            downPayment = nil
            amountPaid  = (selectedPaymentMode == "CASH") ? String(format: "%.2f" , ^originalPrice) : String(format: "%.2f" , self.paymentModel?.price ?? 0.0)
            
            onlineFeeVat1 = (selectedPaymentMode == "CASH") ? nil : Double(^self.paymentModel?.onlineFeeVat)
            priceVat1 = (selectedPaymentMode == "CASH") ? nil : Double(^self.paymentModel?.priceVat)
            downpaymentVat1 = nil
            
        case .downPayment:
            
            amountPaid = nil
            onlineFeeVat1 = (selectedPaymentMode == "CASH") ? nil : Double(^self.paymentModel?.onlineFeeVat)
            downpaymentVat1 = (selectedPaymentMode == "CASH") ? nil : Double(^self.paymentModel?.downpaymentVat)
            priceVat1 = nil
            
        case .cash:
            
            self.promoId = nil
            
            downPayment = nil
            amountPaid  = nil
            
        default:
            break
        }
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        let paymentMethodKey = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType)?.paymentKey
        
        self.paymentModel?.gliveSelected = btnGliveEnable.isSelected
        
        return BookAFieldEndPoint.makeBooking(fieldId: fieldDetailModel?._id, date: dateArrayString ?? "", time: lblBookingTime.text, duartion: lblBookingDuration.text?.split(" ")[0] , bookingType: bookingDetail?.type?.uppercased(), frequency: bookingDetail?.frequency, period: bookingDetail?.period?.uppercased(), paymentType: selectedPaymentType, paymentMode: selectedPayementTypeIndex == 2 ? Arrays.paymentMode.get()[1] :  selectedPaymentMode, downpaymentAmount: downPayment?.toDouble() , amountPaid: amountPaid?.toDouble(), promoCode: self.promoId, OriginalAmount: (selectedPaymentMode == "CASH") ? Double(^originalPrice) : Double(paymentModel?.price ?? 0.0) , transactionId: self.transactionId , bookingId: self.paymentModel?.orderId, offset: ^dateOffset.toString,enableGlive: btnGliveEnable.isSelected ? "true" : "false",onlineFee:paymentMethodKey == nil ? nil : Double(self.paymentModel?.onlineFee ?? 0.0),paymentMethod: paymentMethodKey,onlineFeeVat: onlineFeeVat1,priceVat: priceVat1,downpaymentVat: downpaymentVat1)
        
    }
    
    //MARK: - UItextField Delegate
    func textFieldShouldReturn(textField: UITextField) -> Bool {
        
        textField.resignFirstResponder()
        return true
    }
    
    
    //MARK: - Tap Gesture Show Recuurent Dates
    
    @objc func showRecurrentDates (tapGestureRecognizer: UITapGestureRecognizer) {
        
        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
        vc.popUpType = .ReviewPopUp  // reuse
        vc.popUpCellType = .RecurrentDateCell
        vc.isRecurrentPopUp = true
        vc.arrDataSourceString = paymentModel?.date
        presentVC(vc)
    }
    
    
    //MARK: - Button Action
    @IBAction func actionPaymentType(_ sender: UIButton) {
        
        //        lcHeightViewPaymentMethod.constant = sender.tag == 2 ? 0 : 144
        view.layoutIfNeeded()
        self.setPaymentTypeBtnProperty(index: sender.tag)
    }
    
    @IBAction func actionBtnGLive(_ sender: Any) {
        btnGliveEnable.isSelected = !btnGliveEnable.isSelected
    }
    
    //Credit,MADA,Stc,Apple pay, cash
    @IBAction func actionPaymentMethod(_ sender: UIButton) {
        self.setPaymentMethodBtnProperty(index: sender.tag)
    }
    
    @IBAction func actionApplyCoupon(_ sender: Any) {
        
        if TextFieldPromoCode.text?.trim().length == 0 {
            
        } else {
            
            self.apiApplyCoupon()
        }
    }
    
    @IBAction func actionBookField(_ sender: Any) {
        
        if UserSingleton.shared.loggedInUser?.data?.mobileNo == nil || UserSingleton.shared.loggedInUser?.data?.mobileNo?.isEmpty ?? true {
            
            showPhonePopup()
            return
        }
        
        if selectedSegmentIndex == 0{ //going to payment controller
            
            didTapSegementButton(btnsSegment[1])
            
            return
        }
        
        //Action in payment controller
        
        if selectedPaymentModeIndex >= 0 && selectedOnlinePaymentType <= 3 && selectedPayementTypeIndex != ENUM_PAYMENT_FULL_TYPE.cash.rawValue {
            
            setAmountToPay()
            
        } else {
            
            self.apiBookField(router : self.getMakeBookingParmaters())
            
        }
        
    }
    
    func showPhonePopup(){
        let vc = StoryboardScene.LoginAndSignup.phoneVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    func showOTPPopup(countryCode:String,phoneNum:String,isSaudi:Bool){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        vc.countryCode = countryCode
        vc.phoneNumber = phoneNum
        vc.isSaudiNumber = isSaudi
        self.present(vc, animated: false, completion: nil)
    }
}

//Payment Secenario
//=>Paytab
extension OrderSummaryViewController :PhoneVerificationPopupDelegate, OTPVerificationPopupDelegate{
    
    func otpVerifiedForEmail(email: String) {
        
    }
    
    func otpSent(countryCode: String, phoneNum: String, isSaudi: Bool, isSTC: Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi)
    }
    
    func otpVerified(countryCode:String,phoneNum:String){
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        
    }
    
    func setAmountToPay() {
       
        guard (paymentModel?.price) != nil else {return}
        guard (paymentModel?.downpayment) != nil else {return}
        
        
        var price = "0.0"
        
        let selectedType = ENUM_PAYMENT_FULL_TYPE.init(rawValue: ^self.selectedPayementTypeIndex) ?? .fullPayment
        
        switch selectedType {
        
        case .downPayment:
            
            _ = paymentModel?.downpaymentVat ?? 0.0
            price = String(format: "%.2f", ^self.paymentModel?.TotalAmountDownPayment)
            amountToPayText = String(format: "%.2f", ^self.paymentModel?.TotalAmountDownPayment)


            
        case .fullPayment:
            
            price = String(format: "%.2f", ^self.paymentModel?.TotalAmountFullPayment)
            amountToPayText = String(format: "%.2f", ^self.paymentModel?.TotalAmountFullPayment)
            
        default:
            
            break
        }
        

//        self.proceedToPaymentProcess(totalAmount: price.toDouble() ?? 0.0)

    }
    
}

extension OrderSummaryViewController:OPPCheckoutProviderDelegate{
    
    
//    func proceedToPaymentProcess(totalAmount:Double){
//
//        GIFLoader.shared.showGIFLoaderXib()
//
//        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit
//
//        Request.requestCheckoutID(checkoutType: .field, bookAField:getMakeBookingParmaters(),gameId:nil,fieldId: fieldDetailModel?._id,type:selectedType,amount: totalAmount, currency: Config.currency) { (checkoutID,receiptId) in
//            DispatchQueue.main.async {
//
//                guard let checkoutID = checkoutID else {
//                    GIFLoader.shared.hideGIFLoaderXib()
//                    Utils.showResult(presenter: self, success: false, message: "Checkout ID is empty")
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
//        Request.requestPaymentStatus(checkoutType: .field, gameId:nil,fieldId: fieldDetailModel?._id,type: selectedType, checkoutId: checkoutID) { [weak self] (success) in
//
//            DispatchQueue.main.async {
//
//                GIFLoader.shared.hideGIFLoaderXib()
//
//                guard let transaction = success else {return}
//
//                let (valid,msg) = Validation.sharedInstance.validateSTCPayment(resultCode: /transaction.resultCode)
//
//                switch valid{
//
//                case .success:
//
//                     self?.transactionId = /success?.transactionId
//                     self?.apiBookField(router : (self?.getMakeBookingParmaters())!)
//
//
//                case .failure(_):
//
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//
//                        Utils.showResult(presenter: self!, success: false, message: msg)
//                    }
//                }
//
//
//                //                let transactionData = TransactionData(stcPayNo: /textFieldSTCNumber.text?.trimmed(), transactionId: <#T##String?#>)
//
//
//                //                self?.didTapClose(UIButton())
//                //                self?.blockDataUpdate?(success)
//                //                self?.delegate?.stcPopUpDidClickProceedToPayment(popupData: self?.popupData)
//
//
//            }
//        }
//
//    }
    
}

extension OrderSummaryViewController:OnlinePaymentViewControllerDelegate{
    
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        
        self.transactionId = tranaction?.transactionId
        self.apiBookField(router : (self.getMakeBookingParmaters()))
        
    }
    
}
