//
//  PayLaterPopUpVC.swift
//  Grintafy
//
//  Created by admin on 08/08/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PayLaterPopUpVC: UIViewController {

    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var lblTotalPrice: LabelTitleGreen!
    @IBOutlet weak var imgViewCross: UIImageView!
    @IBOutlet weak var lblJoining: UILabel!
    
    @IBOutlet weak var lblPaymentDetailTxt: UILabel!
    
    @IBOutlet var lblTitles: [UILabel]!

    @IBOutlet weak var lblGamePrice: UILabel!
    @IBOutlet weak var lblOnlinePayFees: UILabel!
    @IBOutlet weak var lblVatTitle: LabelRadioTitle!
    @IBOutlet weak var lblVatValue: LabelTitle!
    @IBOutlet weak var stackViewProcessingFee: UIStackView!
    @IBOutlet weak var viewMainHeightConstraint: NSLayoutConstraint! //550
    
    var popupData:Any?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if L102Language.isRTL{
            lblPaymentDetailTxt?.textAlignment = .right
        }
        
        lblGamePrice.textAlignment = L102Language.isRTL ? .left : .right
        lblOnlinePayFees.textAlignment = L102Language.isRTL ? .left : .right
        lblVatTitle?.text = "vat".localizeWithFormat(arguments: ^UserSingleton.shared.menuModal?.vatPercent?.removeZerosFromEnd()).withPercentage
        
        lblVatValue?.textAlignment = L102Language.isRTL ? .left : .right
        lblVatTitle?.textAlignment = L102Language.isRTL ? .right : .left
        
        imgViewCross?.addTapGesture { [weak self] (gesture) in
            self?.viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
            self?.dismiss(animated: true)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {[self] in
            viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        }
        
        lblJoining.numberOfLines = 0
        lblJoining.isUserInteractionEnabled = true
        
        let fullText = "By joining Game, you agree to our Pay Later Terms and Conditions and Privacy Policy".localized
        let termsText = "Pay Later Terms and Conditions".localized
        let privacyText = "Privacy_Policy".localized
        
        let attributedString = NSMutableAttributedString(string: fullText)
        
        // Default style
        attributedString.addAttribute(.foregroundColor, value: UIColor.white, range: NSRange(location: 0, length: fullText.count))
        
        // Make clickable parts green + underlined
        if let termsRange = fullText.range(of: termsText) {
            let nsRange = NSRange(termsRange, in: fullText)
            attributedString.addAttribute(.foregroundColor, value: UIColor.systemGreen, range: nsRange)
         //   attributedString.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: nsRange)
        }
        
        if let privacyRange = fullText.range(of: privacyText) {
            let nsRange = NSRange(privacyRange, in: fullText)
            attributedString.addAttribute(.foregroundColor, value: UIColor.systemGreen, range: nsRange)
           // attributedString.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: nsRange)
        }
        
        lblJoining.attributedText = attributedString
        
        // Tap gesture
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(labelTapped(_:)))
        lblJoining.addGestureRecognizer(tapGesture)
        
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
        
        lblTitles.first(where: {$0.tag == 1})?.text =  "Game price".localized//"Game Price + Platform Fees".localized
        let percentage = data.onlineFeePercent == nil ? "" : "\(^data.onlineFeePercent)"+"%"
        lblTitles.first(where: {$0.tag == 2})?.text = "\("Online Payment Fees".localized) \(percentage)"
        
        lblTotalPrice?.attributedText = NSAttributedString.withTextAndIcon(
          text: (total).toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: UIColor(hexString: "42C55A"),
          textLast: ""
        )
        
        lblGamePrice?.attributedText = NSAttributedString.withTextAndIcon(
          text: finalPricee.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .white,
          textLast: ""
        )
        
        if stcFee == 0{
            stackViewProcessingFee?.isHidden = true
            viewMainHeightConstraint?.constant = 526
        }else{
            stackViewProcessingFee?.isHidden = false
            viewMainHeightConstraint?.constant = 550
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
        
    }
    
    @objc func labelTapped(_ gesture: UITapGestureRecognizer) {
           guard let text = lblJoining.attributedText?.string else { return }
           
        let termsText = "Pay Later Terms and Conditions".localized
        let privacyText = "Privacy_Policy".localized
           
           if gesture.didTap(label: lblJoining, on: termsText) {
               print("Tapped Terms and Conditions")
               // Navigate or open URL for terms
           }
           else if gesture.didTap(label: lblJoining, on: privacyText) {
               print("Tapped Privacy Policy")
               // Navigate or open URL for privacy policy
           }
       }

    @IBAction func payLaterInfoClicked(_ sender: UIButton) {
        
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
    
    @IBAction func crossClicked(_ sender: UIButton) {
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.dismiss(animated: true)
    }
}

extension UITapGestureRecognizer {
    func didTap(label: UILabel, on text: String) -> Bool {
           guard let attributedText = label.attributedText else { return false }
           
           let nsString = NSString(string: attributedText.string)
           let range = nsString.range(of: text)
           if range.location == NSNotFound { return false }
           
           let layoutManager = NSLayoutManager()
           let textContainer = NSTextContainer(size: label.bounds.size)
           let textStorage = NSTextStorage(attributedString: attributedText)
           
           layoutManager.addTextContainer(textContainer)
           textStorage.addLayoutManager(layoutManager)
           
           textContainer.lineFragmentPadding = 0
           textContainer.lineBreakMode = label.lineBreakMode
           textContainer.maximumNumberOfLines = label.numberOfLines
           
           let locationOfTouch = location(in: label)
           let textBoundingBox = layoutManager.usedRect(for: textContainer)
           let alignmentOffset = (label.bounds.size.height - textBoundingBox.size.height) / 2
           let textContainerOffset = CGPoint(
               x: (label.bounds.size.width - textBoundingBox.size.width) * 0.0,
               y: alignmentOffset
           )
           let locationInTextContainer = CGPoint(
               x: locationOfTouch.x - textContainerOffset.x,
               y: locationOfTouch.y - textContainerOffset.y
           )
           
           let indexOfCharacter = layoutManager.characterIndex(for: locationInTextContainer, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
           return NSLocationInRange(indexOfCharacter, range)
       }
}
