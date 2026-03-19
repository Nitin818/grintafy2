//
//  STCPayPopupViewController.swift
//  Grintafy
//
//  Created by Interns on 30/09/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SafariServices
import IBAnimatable

class TransactionData{
    var stcPayNo:String?
    var transactionId:String?
    var resultCode:String?
    var paymentMethod:String?
    var response:String?
    var receiptId:String?
    var promoData:PromoData2?
    
    init(stcPayNo:String?,transactionId:String?,resultCode:String?,paymentMethod:String?,response:String?) {
        self.stcPayNo = stcPayNo
        self.transactionId = transactionId
        self.resultCode = resultCode
        self.paymentMethod = paymentMethod
        self.response = response
    }
}

protocol STCPayPopupViewControllerDelegate:class {
    func didCompleteWithSTCPayPopup(data:Any?)
    func onClickJoinGame()
    func onPromoClose()
    
}

extension STCPayPopupViewControllerDelegate{
    func didCompleteWithSTCPayPopup(data:Any?){}
    func onClickJoinGame(){}
}

class STCPayPopupViewController: CustomPopUpViewController {
    
    @IBOutlet weak var viewCallOrganizer: ViewMainPopupBackground!
    @IBOutlet weak var btnJoinPromo: UIButtonGreenColor!
    @IBOutlet weak var lblTotalAfterDiscount: UILabel!
    @IBOutlet weak var stackViewTotalAfterDiscount: UIStackView!
    @IBOutlet weak var lblExpiresOnTitle: LabelTitle!
    @IBOutlet weak var lblTitleYourMoneyIsSafe: LabelRadioTitle!
    @IBOutlet weak var lblPaymentInfoLineThree: LabelRadioTitle!
    @IBOutlet weak var lblPaymentInfoLineTwo: LabelRadioTitle!
    @IBOutlet weak var lblPaymentInfoLineOne: LabelRadioTitle!
    
    @IBOutlet weak var btnAlertBoxButton: UIButtonGreenColor!
    @IBOutlet weak var lblAlertBoxMessage: LabelRadioTitle!
    @IBOutlet weak var lblAlertBoxTitle: LabelTitle!
    @IBOutlet weak var viewAlertPopup: UIView!
    @IBOutlet weak var viewPromoSectionInPaymentDetail: UIView!
    @IBOutlet weak var trailingConstraintPaymentInfoButtons: NSLayoutConstraint!
    @IBOutlet weak var btnClosePaymentInfo2: UIButton!
    @IBOutlet weak var btnClosePaymentInfo: UIButton!
    @IBOutlet weak var btnClosePopup: UIButton!
    @IBAction func didTapPaymentSafeClose(_ sender: Any) {
        
        self.dismiss(animated: false) { [weak self] in
            
            self?.blockProceedToPayment?(nil)
            
        }

    }
    @IBOutlet var imageViewPatternBackground: [UIImageView]!
    
    @IBOutlet weak var btnCancell: UIButton!
    
    @IBOutlet weak var viewPopupUpSafeInfo: ViewMainPopupBackground!
    @IBOutlet weak var viewPaymentSafeInfo: UIView!
    @IBOutlet weak var lblOffLabel: UILabel!
    @IBOutlet weak var stackViewPromo: UIStackView!
    @IBOutlet weak var lblDiscount: UILabel!
    @IBOutlet weak var textFieldPromo: AnimatableTextField!
    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var lblPromoDescription: UILabel!
    @IBOutlet weak var lblExpiresOn: LabelRadioTitle!
    @IBOutlet weak var lblCouponCode: UILabel!
    @IBOutlet weak var lblOffValue: UILabel!
    @IBOutlet weak var viewPromo: UIView!
    @IBOutlet weak var lblVatTitle: LabelSubTitle!
    @IBOutlet weak var lblVatValue: LabelTitle!
    @IBOutlet weak var lblTitleOnlinePayment: UILabel!
    @IBOutlet weak var lblOnlinePaymentmsg3: UILabel!
    @IBOutlet weak var lblOnlinePaymentMsg2: UILabel!
    @IBOutlet weak var lblOnlinePaymentmsg1: UILabel!
    @IBOutlet weak var viewOnlinePaymentHeader: UIView!
    @IBOutlet weak var viewOnlinePayment: UIView!
    @IBOutlet var lblSTCInfoTitle: [UILabel]!
    @IBOutlet var lblSTCInfoDescriptions: [UILabel]!
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var viewSTCInfo: UIView!
    @IBOutlet weak var viewNumber: UIView!
    @IBOutlet weak var btnCountryCode: UIButton!
    @IBOutlet weak var underLineViewClickHere: UIView!
    @IBOutlet weak var btnClickHere: UIButton!
    @IBOutlet weak var viewEnterSTCNumber: UIView!
    @IBOutlet var btnClose: [UIButton]!
    @IBOutlet var lblTitles: [UILabel]!
    @IBOutlet weak var textFieldSTCNumber: ACFloatingTextfield!
    @IBOutlet weak var lblClickHere: UILabel!
    @IBOutlet weak var btnConfirmSTCNumberOnTextInput: UIButton!
    @IBOutlet weak var btnInfo: UIButton!
    @IBOutlet weak var btnProceedToPayment: UIButton!
    @IBOutlet weak var btnConfirmSTCNumber: UIButton!
    @IBOutlet weak var lblSTCNumber: UILabel!
    @IBOutlet weak var viewPaymentInfo: UIView!
    @IBOutlet weak var viewConfirmSTCNumber: UIView!
    @IBOutlet weak var lblGamePrice: UILabel!
    @IBOutlet weak var lblOnlinePayFees: UILabel!
    @IBOutlet weak var lblTotalAmountToPay: UILabel!
    @IBOutlet weak var lblPhoneNumerReqTxt: UILabel!
    @IBOutlet weak var lblToCreateNewStcTxt: UILabel!
    @IBOutlet weak var lblTotalTxt: LabelTitleGreen!
    @IBOutlet weak var stackViewOnlinePayment: UIStackView!
    
    var blockDataUpdate:((Any?)->())?
    
    var provider: OPPPaymentProvider?
    var transaction:OPPTransaction?
    var safariVC: SFSafariViewController?
    
    var countryCode = "+966"
    
    var alertBoxTitle = "Alert"
    var alertBoxMessage = "Message"
    var alertBoxOkButtonText = "Done"
    var removeText = ""
    var totalAmount:Double{
        return (^(popupData as? GameData)?.stcFee + ^(popupData as? GameData)?.price + ^(popupData as? GameData)?.vat)
    }
    var isFromCreateGame:Bool = false
    
    var canEditNumber:Bool = false{
        didSet{
            btnEdit.isHidden = !(isFromCreateGame && canEditNumber)
        }
    }
    var receiptId:String?
    var delegateSTC:STCPayPopupViewControllerDelegate?
    var blockProceedToPayment:((Any?)->())?
    var organizerNumber:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imageViewPatternBackground?.forEach { img in
            img.alpha = AppMode.isDarkMode ? 0.4 : 0.6
        }
        
        lblVatTitle?.text = "vat".localizeWithFormat(arguments: ^UserSingleton.shared.menuModal?.vatPercent?.removeZerosFromEnd()).withPercentage
        
        lblVatValue?.textAlignment = L102Language.isRTL ? .left : .right
        lblVatTitle?.textAlignment = L102Language.isRTL ? .right : .left
        lblTotalAfterDiscount?.textAlignment = L102Language.isRTL ? .left : .right
        textFieldSTCNumber?.textAlignment = L102Language.isRTL ? .right : .left
        textFieldSTCNumber?.placeholder = "ENTER PHONE NUMBER".localized
        btnEdit.isHidden = true
        
        viewNumber.semanticContentAttribute = .forceLeftToRight
       // textFieldSTCNumber.textAlignment = .left
        
        btnConfirmSTCNumber.setTitle("Confirm".localized, for: .normal)
        btnConfirmSTCNumberOnTextInput.setTitle("Confirm".localized, for: .normal)
        btnConfirmSTCNumber.addTarget(self, action: #selector(self.actionConfirmSTCNumber(sender:)), for: .touchUpInside)
        btnEdit.setTitle("Edit".localized, for: .normal)
        btnEdit.addTarget(self, action: #selector(self.actionEditSTCNumber(sender:)), for: .touchUpInside)
        
        lblPhoneNumerReqTxt?.text = "Your phone number is required, please enter your phone number.".localized
        lblToCreateNewStcTxt?.text = "To create new STC Pay account".localized
        btnClickHere?.setTitle("Click Here".localized, for: .normal)
        if ^(popupData as? GameData)?.elite == true{
            lblTotalTxt?.text = "Total".localized
        }else{
            lblTotalTxt?.text = "Total".localized + "\n" + "VAT Inclusive".localized
        }
        btnProceedToPayment.backgroundColor = UIColor(hexString: "42C55A")
        btnProceedToPayment?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 16)
        btnProceedToPayment.setTitle("proceed payment".localized, for: .normal)
        btnCancell.setTitle("cancelpay".localized, for: .normal)
        btnProceedToPayment.addTarget(self, action: #selector(self.actionProceedToPayment(sender:)), for: .touchUpInside)
        btnConfirmSTCNumberOnTextInput.addTarget(self, action: #selector(self.actionConfirmSTCNumberOnInputText(sender:)), for: .touchUpInside)
        btnInfo.addTarget(self, action: #selector(self.actionDidTapInfo(sender:)), for: .touchUpInside)

        textFieldSTCNumber.delegate = self
        
//        initializeSTCPayment()
        
        
        // Do any additional setup after loading the view.
    }
    
    @IBAction func didTapCancelPaymentInfo(_ sender: Any) {
        
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
        
    }
    
    @IBAction func didTapClose(_ sender: UIButton) {
        
        self.btnClosePaymentInfo?.isHidden = true
        self.btnClosePaymentInfo2?.isHidden = true
        
        self.dismissPopUp(view: self.popUpTypeView(type: popUpType))
    }
    
    
    override func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
//        btnProceedToPayment.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
//        btnProceedToPayment.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white , for: .normal)
        
        btnConfirmSTCNumber.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        btnConfirmSTCNumber.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
        
//        btnEdit.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
//        btnEdit.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
        
        btnConfirmSTCNumberOnTextInput.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        btnConfirmSTCNumberOnTextInput.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
        
        btnCountryCode.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        btnClickHere.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        
        textFieldSTCNumber.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        textFieldSTCNumber.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        lblGamePrice.textAlignment = L102Language.isRTL ? .left : .right
        lblOnlinePayFees.textAlignment = L102Language.isRTL ? .left : .right
        lblTotalAmountToPay.textAlignment = L102Language.isRTL ? .left : .right
        underLineViewClickHere.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        themeService.rx
     
            .bind({ $0.popUpBackgroundColor }, to: (viewEnterSTCNumber.rx.backgroundColor))
            .bind({ $0.popUpBackgroundColor }, to: (viewConfirmSTCNumber.rx.backgroundColor))
            .bind({ $0.popUpBackgroundColor }, to: (viewPaymentInfo.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGamePrice.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblSTCNumber.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblOnlinePayFees.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTotalAmountToPay.rx.textColor))
            .disposed(by: self.disposeBag)
        
        lblTitles.forEach { (labelTitle) in
            labelTitle.textAlignment = L102Language.isRTL ? .right : .left

            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (labelTitle.rx.textColor))
                .disposed(by: self.disposeBag)
            
        }
        
        viewSTCInfo.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : UIColor.white
        viewHeader.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        
        viewOnlinePayment.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : UIColor.white
        viewOnlinePaymentHeader.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        
        lblSTCInfoTitle.forEach { (labelTitle) in
            
            labelTitle.textAlignment = L102Language.isRTL ? .right : .left
            
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (labelTitle.rx.textColor))
                .disposed(by: self.disposeBag)
            
        }
        
        lblOnlinePaymentmsg3.textAlignment = L102Language.isRTL ? .right : .left
        lblOnlinePaymentmsg1.textAlignment = L102Language.isRTL ? .right : .left
        lblOnlinePaymentMsg2.textAlignment = L102Language.isRTL ? .right : .left
        lblOnlinePaymentmsg3.textColor = AppMode.isDarkMode ? UIColor.white.withAlphaComponent(0.5) : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        lblOnlinePaymentmsg1.textColor = AppMode.isDarkMode ? UIColor.white.withAlphaComponent(0.5) : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        lblOnlinePaymentMsg2.textColor = AppMode.isDarkMode ? UIColor.white.withAlphaComponent(0.5) : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)

        
        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitleOnlinePayment.rx.textColor))
            
            .disposed(by: self.disposeBag)
        

        
        lblSTCInfoDescriptions.forEach { (labelTitle) in
            
            labelTitle.textAlignment = L102Language.isRTL ? .right : .left
            
            labelTitle.textColor = AppMode.isDarkMode ? UIColor.white.withAlphaComponent(0.5) : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
//
//            themeService.rx
//                .bind({ $0.editProfileButtonTitleColor }, to: (labelTitle.rx.textColor))
//                .disposed(by: self.disposeBag)
            
        }
        
        btnClose.forEach { (btn) in
            
            btn.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            
        }
        
        
        
        btnInfo.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        lblPromoDescription?.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    @IBAction func actionDidTapInfo2(sender:UIButton){

        switch (popUpType){
        case .campPaymentDetails:
            
            let spMessage = """
    -Si se retira dentro de las 4 semanas o más antes de las estrellas del campamento, se le reembolsará el monto total.
    -Si se retira dentro de los 15 días anteriores a las estrellas del campamento, obtendrá la mitad del 50% del monto reembolsado.
    -Si retiras dentro de los 7 o menos días antes de las estrellas del campamento, obtendrás un reembolso de 0 cantidades.
    """
    
            let enMessage = """
    • If you withdraw within 4 weeks or more before the camp stars you will get full amount refunded.
    • If you withdraw within 15 days before the camp stars you will get half 50% amount refunded.
    • If you withdraw within 7or less  days before the camp stars you will get 0 amount refunded.
    """
    
    
            let arMessage = """
    • في حال قمت بالانسحاب خلال 4 أسابيع أو أكثر من تاريخ بداية المعسكر سوف تسترد كامل المبلغ100% المدفوع
     • في حال قمت بالانسحاب خلال 15 يوم من تاريخ بداية المعسكر سوف تسترد نصف  50% المبلغ المدفوع
     • في حال قمت بالانسحاب خلال 7 أيام من تاريخ بداية المعسكر لا يمكنك استرداد المبلغ المدفوع
"""
    
           
           
            UtilityFunctions.showWithOkWithAlignement(alignement: L102Language.isRTL ? .right : .left, alert: "", message:L102Language.isRTL ? arMessage : L102Language.isSpanish ? spMessage : enMessage, buttonTitle: "Ok".localized) {
    
            }
            
        default:
            
            if ^(popupData as? GameData)?.tryOut{
                
                let spMessage = """
    -Si se retira de la prueba antes de que comience la prueba, su dinero se le devolverá en un máximo de 5 días.
    -Si el club cancela la prueba, su dinero le será devuelto en un máximo de 5 días.
    """
                
                let enMessage = """
    • If you withdraw from the tryout before the tryout starts, your money will get back to you in 5 days maximum.
    • If the club cancel the tryout, your money will get back to you in 5 days maximum.
    """
                
                
                let arMessage = """
     • في حال الانسحاب قبل بداية تجربة الأداء سيتم استرجاع المبلغ المدفوع إلى حسابك خلال 5 أيام عمل كحد أقصى
    • في حال قام النادي بإلغاء تجربة الأداء سيتم استرداد المبلغ المدفوع خلال 5 أيام عمل كحد أقصى
"""
                
                UtilityFunctions.showWithOkWithAlignement(alignement: L102Language.isRTL ? .right : .left, alert: "", message:L102Language.isRTL ? arMessage : L102Language.isSpanish ? spMessage : enMessage, buttonTitle: "Ok".localized) {
                    
                }
                
            }else{
                
                let spMessage = """
    • Al unirse al juego del PAGO EN LÍNEA se cobrará una comisión de pago en línea (3,5 SAR).
    
    • En caso del retiro del juego, los honorarios de pago en línea serán deducidos y la cantidad del juego le será devuelta a su cuenta dentro de un máximo de 5 días hábiles.
    
    • En caso que el organizador cancele el juego, el importe total (junto con las tarifas de pago en línea) se transferirá a su cuenta en un plazo como máximo de 5 días laborables.
    
    • En caso de retiro de los juegos en línea, el monto se devolverá como G-Coins a la billetera.
    
    • En caso de cancelación de los juegos en línea, el monto se devolverá como G-Coins a la billetera.
    """
                
                let enMessage = """
    • When joining the online game, the processing fees will be charged.
    
    • In case of withdraw from the game, the processing fees will be deducted, and the game amount will be return to your account within a maximum of 5 working days.
    
    • In case of games cancellation by the organizer, the entire amount (along with processing fees) will be return to your account within a maximum of 5 working days.
    
    • In case of withdrawal from the online games, the amount will be returned as G-Coins into the wallet.
    
    • In case of cancellation of the online games, the amount will be returned as G-Coins to the wallet.
    """
                
                
                let arMessage = """
    • عند الانضمام الى تمرين طريقة الدفع الالكتروني سيتم احتساب رسوم الدفع الالكتروني.
    
    • في حال الانسحاب من التمرين سيتم خصم رسوم الدفع الالكتروني وارجاع المبلغ الى حسابك خلال 5 ايام عمل كحد اقصى.
    
    • في حال الغاء التمرين عن طريق المنظم سيتم تحويل كامل المبلغ ( مع رسوم الدفع الالكتروني ) الى حسابك خلال 5 ايام عمل كحد اقصى.
    
    • في حال الانسحاب من التمرين سيتم استرداد قيمة الجي كوينز إلى المحفظة.
    
    • في حال تم الغاء التمرين من قبل المنظم يتم استرداد قيمة الجي كوينز إلى المحفظة.
    """
                
                
                
                UtilityFunctions.showWithOkWithAlignement(alignement: L102Language.isRTL ? .right : .left, alert: "", message:L102Language.isRTL ? arMessage : L102Language.isSpanish ? spMessage : enMessage, buttonTitle: "Ok".localized) {
                    
                }
                
            }
            
        }
        
      
        
    }
   
    @objc func actionDidTapInfo(sender:UIButton){
        
        
        btnInfo.setImage(self.viewPaymentSafeInfo.isHidden ? UIImage(named: "ic_arrow_down-1") : UIImage(named: "ic_arrow_up"), for: .normal)
        
        UIView.animate(withDuration: 0.2) {
            
            self.viewPaymentSafeInfo.isHidden = !self.viewPaymentSafeInfo.isHidden
            self.view.layoutIfNeeded()
        }
        
        btnClosePaymentInfo.isHidden = self.viewPaymentSafeInfo.isHidden == false
        btnClosePaymentInfo2.isHidden = self.viewPaymentSafeInfo.isHidden
        trailingConstraintPaymentInfoButtons.constant = self.viewPaymentSafeInfo.isHidden ? 32 : 16
    }
    
    @IBAction func didTapClickHere(_ sender: UIButton) {
        
        func openSTCPayAppUrl () {
            
            if let url = URL(string: "itms-apps://apple.com/app/stc-pay/id1364197140") {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
        
       openSTCPayAppUrl()
    }
    
    
    override func dismissVc(tapGestureRecognizer: UITapGestureRecognizer) {
        
        switch popUpType{
            
        case .paymentSafe:
            break;
            
        case .alertBox:
            break;
            
        default:
            
            super.dismissVc(tapGestureRecognizer: tapGestureRecognizer)
            
            switch popUpType{
                
            case .promo:
                
                self.apiPromoStats(type: "skip")
           
            case .stc_payment_detail,.campPaymentDetails:
                
                (self.popupData as? GameData)?.promoData = nil
                
            default:
                break
            }
        }
        
        
    }
    
    override func selectPopType(type: PopType) {
        
        textFieldSTCNumber.text = ^textFieldSTCNumber.text?.isEmpty ? ^UserSingleton.shared.loggedInUser?.data?.stcPayNo?.replacingOccurrences(of: "+966", with: "") : ^textFieldSTCNumber.text
        
        viewPaymentInfo.isHidden = true
        viewConfirmSTCNumber.isHidden = true
        viewEnterSTCNumber.isHidden = true
        viewSTCInfo.isHidden = true
        viewOnlinePayment.isHidden = true
        viewPromo.isHidden = true
        viewPopupUpSafeInfo.isHidden = true
        btnClosePopup.isHidden = true
        btnClosePaymentInfo.isHidden = true
        btnClosePaymentInfo2.isHidden = true
        viewAlertPopup.isHidden = true
        viewCallOrganizer.isHidden = true
        
        if isFromCreateGame{
            apiNumberStatus()
        }
        
        switch type{
            
        case .alertBox:
            
            viewAlertPopup.isHidden = false
            lblAlertBoxTitle.text = alertBoxTitle
            lblAlertBoxMessage.text = alertBoxMessage
            btnAlertBoxButton.setTitle(alertBoxOkButtonText, for: .normal)
            btnAlertBoxButton.addTarget(self, action: #selector(didTapAlertBox(sender:)), for: .touchUpInside)
            
            break
            
        case .promo:
            
            
            viewPromo.isHidden = false

            guard let data = popupData as? PromoData2 else { return }
            btnJoinPromo.setTitle(^data.tryOut ? "Join Tryout".localized : "Join Game".localized, for: .normal)
            lblCouponCode.text = ^data.code
            
            if L102Language.isRTL{
                
                lblOffValue.text = ^data.type == "percent" ? "\(^data.amount)%" : "\(^data.amount) \("SAR".localized)"
                
                lblOffLabel.removeFromSuperview()
                (lblOffValue.superview as? UIStackView)?.insertArrangedSubview(lblOffLabel, at: 0)
                
            }else{
                
                lblOffValue.text = ^data.type == "percent" ? "\(^data.amount)%" : "\("SAR".localized) \(^data.amount)"
                
            }

            
            if (data.endDate == nil){
                
                lblExpiresOn?.text = "For Limited Time".localized
                lblExpiresOnTitle.isHidden = true
                
            }else{
               
                lblExpiresOnTitle.isHidden = false
                if let dateString = data.endDate?.stringToFullDateFormatForChat().toString(format: "EEE, MMM dd, yyyy",locale:L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue) {
                    
                    lblExpiresOn?.text = "\(^dateString)"
                    
                }
                
            }
            
           
                        
            break
            
        case .stc_confirm_no:
            //lblTitles.first(where: {$0.tag == 0})?.text = "Please confirm your STC pay number".localized
            
            lblTitles.forEach { label in
                label.text = "Please confirm your STC pay number".localized
            }
            
            lblSTCNumber.text = countryCode + (^textFieldSTCNumber.text?.trimmed())
            viewConfirmSTCNumber.isHidden = false
            
            break
        case .stc_payment_detail:
            
            let data = (popupData as? GameData)
            if ^data?.tryOut{
                lblTitleYourMoneyIsSafe.text = "Your_money_is_safe_tryout".localized
                
                lblPaymentInfoLineOne.text = "If the club canceled his tryout, your money will be get back to you.".localized
                lblPaymentInfoLineTwo.text = "If you withdraw from the tryout before it stars, your money will be get back to you.".localized
                lblPaymentInfoLineThree.text = "If you faced any problem during the tryout, money can be refunded ONLY if you reported it during the first half of the tryout".localized
                lblTitles.first(where: {$0.tag == 1})?.text = "Tryout Price + Platform Fees".localized
            }
            lblTitles.first(where: {$0.tag == 1})?.text = "Game price".localized//"Game Price + Platform Fees".localized
            let percentage = data?.onlineFeePercent == nil ? "" : "\(^data?.onlineFeePercent)"+"%"
            lblTitles.first(where: {$0.tag == 2})?.text = "\("Online Payment Fees".localized) \(percentage)"
            
            //textFieldPromo.delegate = self
            textFieldPromo.isEnabled = false
            textFieldPromo.isUserInteractionEnabled = false
            viewPaymentInfo.isHidden = false
//            btnApply.borderColor = AppMode.isDarkMode ? UIColor(hexString: "222222") : UIColor(hexString: "E6E6E6")
//            btnApply.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : UIColor.white
            textFieldPromo.textColor = UIColor(hexString: "42C55A")//AppMode.isDarkMode ? UIColor.white : UIColor.black
            textFieldPromo.textAlignment = L102Language.isRTL ? .right : .left
            lblDiscount.textAlignment = L102Language.isRTL ? .left : .right
       //     textFieldPromo.addTarget(self, action: #selector(handleTextFieldDidChange), for: .editingChanged)
            btnInfo.setImage(UIImage(named: "ic_arrow_up"), for: .normal)
            setPromoCode()
            
            
            btnClosePaymentInfo.isHidden = false
            btnClosePaymentInfo2.isHidden = true
//            actionDidTapInfo(sender: btnInfo)
            
            
            
            break
        case .campPaymentDetails:
            
            lblTitleYourMoneyIsSafe.text = "Your_money_is_safe_camp".localized
            
            lblPaymentInfoLineOne.text = "If the club canceled his camp, your money will get back to you".localized
            lblPaymentInfoLineTwo.text = "If you withdraw from the camp before it starts, your money will get back to you.".localized
            lblPaymentInfoLineThree.text = "If you faced any problem during the camp , money can be refunded ONLY if you reported  it during the first half of the camp".localized
            
            lblTitles.first(where: {$0.tag == 1})?.text = "Camp Price".localized
            
            viewPaymentInfo.isHidden = false
            viewPromoSectionInPaymentDetail.isHidden = true
//            btnApply.borderColor = AppMode.isDarkMode ? UIColor(hexString: "222222") : UIColor(hexString: "E6E6E6")
//            btnApply.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : UIColor.white
//            textFieldPromo.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//            textFieldPromo.textAlignment = L102Language.isRTL ? .right : .left
            lblDiscount.textAlignment = L102Language.isRTL ? .left : .right
//            textFieldPromo.addTarget(self, action: #selector(handleTextFieldDidChange), for: .editingChanged)
            btnInfo.setImage(UIImage(named: "ic_arrow_up"), for: .normal)
            setCampPaymentData()
            
            lblOnlinePayFees.superview?.isHidden = true
            lblDiscount.superview?.isHidden = true
            btnClosePaymentInfo.isHidden = false
            btnClosePaymentInfo2.isHidden = true
            actionDidTapInfo(sender: btnInfo)
            break
            
        case .stc_enter_no:
            
            viewEnterSTCNumber.isHidden = false
            
        case .stcPopupInfo:
            
            viewSTCInfo.isHidden = false
                        
        case .onlinePaymentInfo:
            
            viewOnlinePayment.isHidden = false
           
            lblTitleOnlinePayment.text = L102Language.isRTL ? "الدفع الالكتروني" :  "Online Payment".localized
            
            lblOnlinePaymentmsg1.text = L102Language.isRTL ? "• عند الانضمام إلى تمرين الدفع الاكتروني سيتم احتساب رسوم الدفع الالكتروني." : "• When joining the ONLINE PAYMENT game an online payment fee 3.5 SAR will be charged.".localized
            lblOnlinePaymentMsg2.text = L102Language.isRTL ? "• في حال الانسحاب من التمرين سيتم خصم رسوم الدفع الالكتروني و إرجاع المبلغ إلى حسابك خلال 5 أيام عمل كحد أقصى" : "• In case of withdrawal from the game, the online payment fees will be deducted and the game amount will be returned to your account within a maximum of 5 working day.".localized
            lblOnlinePaymentmsg3.text = L102Language.isRTL ? "• في حال إلغاء التمرين عن طريق المنظم سيتم تحويل كامل المبلغ (مع رسوم الدفع الالكتروني) إلى حسابك خلال 5 أيام عمل كحد أقصى" : "• In case of game cancellation by the organizer, the entire amount ( along with online payment fees ) will be transferred to your account within a maximum of 5 working days.".localized
            
        case .paymentSafe:
            
            viewPopupUpSafeInfo.isHidden = false
            
        case .callOrganizer:
            viewCallOrganizer.isHidden = false
     
        default:
            break
        }
        
    }
    
    @objc func handleTextFieldDidChange(_ textField: UITextField) {
        // handle event
        print(textField.text)   // this prints the text of textField after typing
        
//        btnApply.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
//        btnApply.setTitle("Apply".localized, for: .normal)
        if ((lblPromoDescription.text?.isEmpty ?? true) == false && (textFieldPromo.text?.isEmpty ?? true)){

            lblPromoDescription.text = ""
        }
        
        btnApply.isUserInteractionEnabled = textField.text != ""
    }
    
    func setPromoCode(){
        
        
      //  btnApply.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        
        guard let data = popupData as? GameData else { return }
        
//        viewPromoSectionInPaymentDetail.isHidden = ^data.tryOut

        let errorInPromo = ^data.promoData?.error
        var promoCode = ^data.promoData?.code
        var isApplied = promoCode != "" && errorInPromo == ""
        
        //removing promo here because user now is not grintafy plus but when he sent request he was grintafy plus user
        if (UserSingleton.shared.isGrintafyPlus == false && ^data.promoData?.premium && UserSingleton.shared.isGrintafyPlusAvail){
            promoCode = ""
            isApplied = false
        }
        
        let discount = ^data.promoData?.discount?.rounded(toPlaces: 2)
        let price = ^data.price?.rounded(toPlaces: 2)
        let stcFee = isApplied ? ^data.promoData?.stcFee?.rounded(toPlaces: 2) : ^data.stcFee?.rounded(toPlaces: 2)
        let vat = isApplied ? ^data.promoData?.vat?.rounded(toPlaces: 2) : ^data.vat?.rounded(toPlaces: 2)
        let totalAfterDiscountWithoutFees = data.promoData?.discountedAmount?.rounded(toPlaces: 2)
        
        let finalPricee = price //+ stcFee
        
        let total = ((stcFee + price + vat) - (isApplied ? discount : 0)).rounded(toPlaces: 2)
        
        let textFont = UIFont(name: "CircularStd-Bold", size: 14) ?? UIFont.systemFont(ofSize: 12)
        lblGamePrice?.attributedText = NSAttributedString.withTextAndIcon(
          text: finalPricee.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )
        
        if stcFee == 0 {
            stackViewOnlinePayment?.isHidden = true
        }else{
            stackViewOnlinePayment?.isHidden = false
        }
        
       lblOnlinePayFees?.attributedText = NSAttributedString.withTextAndIcon(
          text: stcFee.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )
        
        
        lblVatValue?.attributedText = NSAttributedString.withTextAndIcon(
          text: vat.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )
        
        lblTotalAmountToPay?.attributedText = NSAttributedString.withTextAndIcon(
          text: (total).toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: UIColor(hexString: "42C55A"),
          textLast: ""
        )
        
        lblTotalAfterDiscount?.attributedText = NSAttributedString.withTextAndIcon(
          text: ^totalAfterDiscountWithoutFees?.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )

//        lblTotalAfterDiscount.text = ^totalAfterDiscountWithoutFees?.toString + " " + "SAR".localized
//        lblGamePrice.text = price.toString + " " + "SAR".localized
//        lblOnlinePayFees.text = stcFee.toString  + " " + "SAR".localized
//        lblVatValue.text = vat.toString  + " " + "SAR".localized
//        lblTotalAmountToPay.text = (total).toString + " " + "SAR".localized
        
        textFieldPromo.placeholder = "Vouchers applicable".localized
        textFieldPromo.text = promoCode
       // btnApply.setTitle(promoCode != "" && errorInPromo == "" ? "Applied".localized : "Apply".localized, for: .normal)
        
        if (isApplied){
            //            btnApply.setTitleColor(AppMode.isDarkMode ? UIColor(hexString: "#FFFFFF").withAlphaComponent(0.6) : UIColor.discoverTitleGrayColor, for: .normal)
            
            textFieldPromo.isUserInteractionEnabled = false
          //  btnApply.setTitle("Remove".localized, for: .normal)
            removeText = "Remove"
            btnApply.setImage(UIImage(named: "ic_link_promo_code_remove"), for: .normal)
            stackViewTotalAfterDiscount.isHidden = false
            
        }else{
            btnApply.setImage(UIImage(named: "ic_link_promo_code"), for: .normal)
            //textFieldPromo.isUserInteractionEnabled = true
            removeText = ""
        //    btnApply.setTitle("Apply".localized, for: .normal)
            stackViewTotalAfterDiscount.isHidden = true
            //            btnApply.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)

        }
        
        lblDiscount.superview?.isHidden = isApplied == false
       // lblDiscount.text = "-"+discount.toString + " " + "SAR".localized
        
        lblDiscount?.attributedText = NSAttributedString.withTextAndIcon(
          text: "-"+discount.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .red,
          textLast: ""
        )
        
        
        lblPromoDescription.text = errorInPromo
        lblPromoDescription.textColor = UIColor.colorRed
        
        if (isApplied == false){
            data.promoData = nil
        }
    }
    
    func setCampPaymentData(){
        
        
       // btnApply.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        
        guard let data = popupData as? CampDetailData else { return }
        
        viewPromoSectionInPaymentDetail.isHidden = true//data.tryOut

        let discount = 0.0//data.promoData?.discount?.rounded(toPlaces: 2)
        let price = ^data.price?.rounded(toPlaces: 2)
        let stcFee = 0.0//data.stcFee?.rounded(toPlaces: 2)
        let vat = ^data.vat?.rounded(toPlaces: 2)
        
//        let errorInPromo = /data.promoData?.error
//        let promoCode = /data.promoData?.code
//        let isApplied = promoCode != "" && errorInPromo == ""
        let total = (price + vat).rounded(toPlaces: 2) //((stcFee + price + vat) - (isApplied ? discount : 0)).rounded(toPlaces: 2)
        
        let textFont = UIFont(name: "CircularStd-Bold", size: 14) ?? UIFont.systemFont(ofSize: 12)
        lblGamePrice?.attributedText = NSAttributedString.withTextAndIcon(
          text: price.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )

        lblGamePrice.text = price.toString + " " + "SAR".localized
        
        lblOnlinePayFees?.attributedText = NSAttributedString.withTextAndIcon(
          text: stcFee.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )
        
        lblVatValue?.attributedText = NSAttributedString.withTextAndIcon(
          text: vat.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )
        
        lblTotalAmountToPay?.attributedText = NSAttributedString.withTextAndIcon(
          text: (total).toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: UIColor(hexString: "42C55A"),
          textLast: ""
        )
        
        
       // lblOnlinePayFees.text = stcFee.toString  + " " + "SAR".localized
      //  lblVatValue.text = vat.toString  + " " + "SAR".localized
      //  lblTotalAmountToPay.text = (total).toString + " " + "SAR".localized
        
//        textFieldPromo.placeholder = "Enter Promo Code".localized
//        textFieldPromo.text = promoCode
//        btnApply.setTitle(promoCode != "" && errorInPromo == "" ? "Applied".localized : "Apply".localized, for: .normal)
        
        
//        if (isApplied){
//            //            btnApply.setTitleColor(AppMode.isDarkMode ? UIColor(hexString: "#FFFFFF").withAlphaComponent(0.6) : UIColor.discoverTitleGrayColor, for: .normal)
//
//            textFieldPromo.isUserInteractionEnabled = false
//            btnApply.setTitle("Remove".localized, for: .normal)
//
//
//        }else{
//
//            textFieldPromo.isUserInteractionEnabled = true
//            btnApply.setTitle("Apply".localized, for: .normal)
//
//            //            btnApply.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
//
//        }
        
//        lblDiscount.superview?.isHidden = isApplied == false
//        lblDiscount.text = "-"+discount.toString + " " + "SAR".localized
        
//        lblPromoDescription.text = errorInPromo
//        lblPromoDescription.textColor = UIColor.colorRed
        
//        if (isApplied == false){
//            data.promoData = nil
//        }
    }
    
    override func popUpTypeView(type: PopType) -> UIView {
        
        switch type{
            
        case .alertBox:
            return viewAlertPopup
            
        case .stc_confirm_no:
            
            return viewConfirmSTCNumber
            
        case .stc_payment_detail,.campPaymentDetails:
            
            return viewPaymentInfo
            
        case .stc_enter_no:
            
            return viewEnterSTCNumber
            
        case .stcPopupInfo:
            
            return viewSTCInfo
            
        case .onlinePaymentInfo:
            
            return viewOnlinePayment
        
        case .promo:
            
            return viewPromo
        case .paymentSafe:
            
            return viewPopupUpSafeInfo
            
        default:
            break
        }
        return UIView()
    }
    
    
    
    //MARK:- BUTTON ACTIONS
    
    @objc func didTapAlertBox(sender:UIButton){
        
        self.blockDataUpdate?(nil)
    }
    
    @objc func actionConfirmSTCNumber(sender:UIButton){
        
        if isFromCreateGame{
            
            apiSaveNumber()
            
        }else{
//
//            self.view.endEditing(true)
//            self.proceedToPaymentProcess()
//
//            self.popUpType = PopType.any
//            self.selectPopType(type: self.popUpType)
            
        }
        
    }
    
    @objc func actionEditSTCNumber(sender:UIButton){
        
        self.textFieldSTCNumber.text = lblSTCNumber.text?.replacingOccurrences(of: "+966", with: "")
        self.popUpType = PopType.stc_enter_no
        self.selectPopType(type: self.popUpType)
    }
    
    @objc func actionConfirmSTCNumberOnInputText(sender:UIButton){
        
        let value:Valid = Validation.sharedInstance.validateSTCCreateGame(registerPhone: ^textFieldSTCNumber.text?.trimmed(), btnCountryCode: countryCode)
        
        switch value {
            
        case .success:
            
            self.view.endEditing(true)
            
            self.popUpType = PopType.stc_confirm_no
            self.selectPopType(type: self.popUpType)
            
        case .failure(let err):
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: err, type: .info)
            
        default:
            break
        }
        
    }
    
    @objc func actionProceedToPayment(sender:UIButton){
        
        
//        if (/UserSingleton.shared.isPaymentSafetyPopupDisplayed == false){
//
//            UserSingleton.shared.isPaymentSafetyPopupDisplayed = true
//            popUpType = .paymentSafe
//            viewPopupUpSafeInfo.isHidden = false
//            viewPaymentInfo.isHidden = true
//            btnClosePopup.isHidden = false
//            btnClosePaymentInfo.isHidden = true
//            btnClosePaymentInfo2.isHidden = true
//
//        }else{
            
            self.dismiss(animated: false) { [weak self] in
                
                self?.blockProceedToPayment?(nil)
                
            }
            
//        }
        
    }
    
    
    @IBAction func voucherClicked(_ sender: UIButton) {
        
//        if (removeText == "Remove"){
//            (self.popupData as? GameData)?.promoData = nil
//            self.setPromoCode()
//            
//            return
//        }
        
      //  if (textFieldPromo.text == ""){
            //       Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please enter promo code".localized, type: .info)
            let vc = StoryboardScene.New.promotionsNewViewController.instantiate()
            vc.isFromDeepLink = true
            vc.comeFromPayment = true
            vc.applyCodeClouser = {[self] code in
                textFieldPromo?.text = code
                APIManager.shared.request(with: DiscoverPlayerEndPoint.validatePromo(code: textFieldPromo.text, gameId: (popupData as? GameData)?._id) , completion: { [weak self] (response) in
                    switch response {
                        
                    case .success(let responseData):
                        
                        if let response = (responseData as? GameCriteriaData)?.promoData{
                            
                            if (^response.premium && (^UserSingleton.shared.isGrintafyPlus == false) && UserSingleton.shared.isGrintafyPlusAvail){
                                
                                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.promo
                                ez.topMostVC?.present(vc, animated: false)
                                return
                            }
                            
                            (self?.popupData as? GameData)?.promoData = response
                            (self?.popupData as? GameData)?.promoData?.error = (responseData as? GameCriteriaData)?.error
                            self?.setPromoCode()
                            //valid code
                            
                        }else{
                            
                            let data = PromoData2()
                            data.code = self?.textFieldPromo.text
                            data.error = (responseData as? GameCriteriaData)?.error
                            
                            (self?.popupData as? GameData)?.promoData = data
                            
                            self?.setPromoCode()
                            //not valid code
                        }
                        
                        break
                        
                    case.failure(let str, let msg):
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                        
                    }
                    
                }, loader: false)
            }
            ez.topMostVC?.presentVC(vc)
            return
       // }
    }
    
    @IBAction func didTapApply(_ sender: UIButton) {
        
        if (removeText == "Remove"){
            (self.popupData as? GameData)?.promoData = nil
            self.setPromoCode()
            
            return
        }
        
      //  if (textFieldPromo.text == ""){
            //       Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please enter promo code".localized, type: .info)
            let vc = StoryboardScene.New.promotionsNewViewController.instantiate()
            vc.isFromDeepLink = true
            vc.comeFromPayment = true
            vc.applyCodeClouser = {[self] code in
                textFieldPromo?.text = code
                APIManager.shared.request(with: DiscoverPlayerEndPoint.validatePromo(code: textFieldPromo.text, gameId: (popupData as? GameData)?._id) , completion: { [weak self] (response) in
                    switch response {
                        
                    case .success(let responseData):
                        
                        if let response = (responseData as? GameCriteriaData)?.promoData{
                            
                            if (^response.premium && (^UserSingleton.shared.isGrintafyPlus == false) && UserSingleton.shared.isGrintafyPlusAvail){
                                
                                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.promo
                                ez.topMostVC?.present(vc, animated: false)
                                return
                            }
                            
                            (self?.popupData as? GameData)?.promoData = response
                            (self?.popupData as? GameData)?.promoData?.error = (responseData as? GameCriteriaData)?.error
                            self?.setPromoCode()
                            //valid code
                            
                        }else{
                            
                            let data = PromoData2()
                            data.code = self?.textFieldPromo.text
                            data.error = (responseData as? GameCriteriaData)?.error
                            
                            (self?.popupData as? GameData)?.promoData = data
                            
                            self?.setPromoCode()
                            //not valid code
                        }
                        
                        break
                        
                    case.failure(let str, let msg):
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                        
                    }
                    
                }, loader: false)
            }
            ez.topMostVC?.presentVC(vc)
            return
       // }
    }
}


extension STCPayPopupViewController:SFSafariViewControllerDelegate{
 
}


//MARK:- STC number Save API
extension STCPayPopupViewController{
    
    
    
    //MARK: - Api Edit profile
    func apiSaveNumber() {
        
        
        let router = LoginEndpoint.updateProfile(email: nil,
                                                 fullname: nil,
                                                 city: nil,
                                                 state: nil,
                                                 nationality: nil,
                                                 profilePicURL: nil ,
                                                 coverPic: nil,
                                                 description: nil,
                                                 language: nil,
                                                 primary: nil,
                                                 secondary: nil,
                                                 dob: nil,
                                                 nationalityName: nil,
                                                 nationalityCode: nil,
                                                 nationalityCountryCode: nil,
                                                 foot: nil, height: nil, weight: nil, jersey: nil, favClub: nil, favBrand:nil, userName:nil, tryOut:nil, clubChampions: nil, clubEstablishYear: nil, stcPayNo: "+966" + ^textFieldSTCNumber.text?.trimmed(), gender: nil, skip: false, verifyProfilePopup: nil)
        
        
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? PlayerLoginModal else {return}
                let model = response.data
                UserSingleton.shared.loggedInUser?.data = model
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
                
//                self?.didTapClose(UIButton())
                
                self?.dismissPopUp(view: (self?.popUpTypeView(type: (self?.popUpType)!))!,completion: {
                    self?.blockDataUpdate?(nil)
                })
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
}


extension STCPayPopupViewController{
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        
        if textField == textFieldSTCNumber{
            
            let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
            let compSepByCharInSet = string.components(separatedBy: aSet)
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if string == numberFiltered{
                
                if text == "" && string == "0" {
                    return false
                }
                
                let newLength = text.count + string.count - range.length
                
                if textField == textFieldSTCNumber{
                    
                    return newLength <= 9
                    
                }
                
            }else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
                return false
            }
            
        }else if textField == textFieldPromo{
            
//            btnApply.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
//            btnApply.setTitle("Apply".localized, for: .normal)
//            if ((lblPromoDescription.text?.isEmpty ?? true) == false && (textFieldPromo.text?.isEmpty ?? true)){
//
//                lblPromoDescription.text = ""
//            }

        }
        
        
        
        let newLength = text.count + string.count - range.length
        
        return true
        
    }
   

    func apiNumberStatus() {
           
        APIManager.shared.request(with: BookAFieldEndPoint.getNumberStatus , completion: { [weak self] (response) in
               switch response {
                   
               case .success(let responseData):
               
                   guard let data = responseData as? AcademyListModel else {return}
                   self?.canEditNumber = ^data.data?.editNumber
                   
               case.failure(let str, let msg):
                   Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                   
               }
               
           }, loader: false)
       }
    
}

//MARK:- PROMO
extension STCPayPopupViewController{
    
    
    
    @IBAction func didTapCopyCoupon(_ sender: Any) {
        
        guard let data = popupData as? PromoData2 else { return }
        
        UIPasteboard.general.string = lblCouponCode.text
        Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Copied to clipboard".localized, type: .info)
        apiCopyPromo(promoId:data._id, type: "game")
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
    
    @IBAction func didTapJoinGame(_ sender: Any) {
        
        guard let data = popupData as? PromoData2 else { return }
        
        
        apiPromoStats(type: "click")

        self.dismissPopUp(view: self.popUpTypeView(type: popUpType)) {
            
            if (^data.premium && (^UserSingleton.shared.isGrintafyPlus == false) && UserSingleton.shared.isGrintafyPlusAvail){
                
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.promo
                ez.topMostVC?.present(vc, animated: false)
                return
            }
            
            self.blockDataUpdate?(true)

        }
        
    }
    
    
    func apiPromoStats(type:String){
        
        guard let data = popupData as? PromoData2 else { return }
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.promoStat(promoId: data._id, type: type), completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseData):
                
                
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
        
    }

}

//Call Organizer
extension STCPayPopupViewController{
    
    
    @IBAction func didTapCallOrganizer(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            
            Utility.shared.showGuestLoginPopUp()
       
            return
        }
        
        self.callToANumber(number : ^organizerNumber)
        
    }
    
    @IBAction func didTapCancelCallOrganizer(_ sender: Any) {
        
        self.dismiss(animated: false)
    }
    
}
