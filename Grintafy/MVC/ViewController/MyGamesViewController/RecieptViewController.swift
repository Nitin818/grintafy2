//
//  RecieptViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 10/05/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

enum ENUM_RECEIPT_TYPE{
    case game
    case camp
}


class RecieptViewController: BaseViewController {


    @IBOutlet weak var lblTotalAfterDiscount: UILabel!
    @IBOutlet weak var stackViewAmountAfterDiscount: UIStackView!
    @IBOutlet weak var lblProcessingFeeTitle: UILabel!
    @IBOutlet weak var lblDiscount: UILabel!
    @IBOutlet weak var stackViewDiscount: UIStackView!
    @IBOutlet weak var btnDownload: UIButton!
    @IBOutlet weak var lblVATNumber: UILabel!
    @IBOutlet weak var lblVatTitle: UILabel!
    @IBOutlet weak var lblVatValue: UILabel!
    @IBOutlet weak var lblGamePriceTitle: UILabel!
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var imageViewDown: UIImageView!
    @IBOutlet weak var viewTopHeader: UIView!
    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageViewReceieptTop: UIImageView!
    @IBOutlet weak var containerView: ViewMainBackground!
    @IBOutlet weak var borderPaymentId: CustomDashedView!
    @IBOutlet weak var viewPaymentId: UIView!
    @IBOutlet weak var lblTotalValue: LabelTitleGreen!
    @IBOutlet weak var lblOnlineFees: UILabel!
    @IBOutlet weak var lblGamePrice: UILabel!
    @IBOutlet weak var lblOrganizerName: UILabel!
    @IBOutlet weak var lblPaymentIdValue: LabelTitleGreen!
    @IBOutlet weak var lblPaymentId: UILabel!
    @IBOutlet weak var lblTiming: UILabel!
    @IBOutlet weak var lblGameName: UILabel!
    @IBOutlet weak var lblTitleTxtt: UILabel!
    @IBOutlet weak var btnBckk: UIButton!
    @IBOutlet weak var btnDownloadInvoicee: UIButton!
    @IBOutlet weak var lblTotalTxt: LabelTitleGreen!
    @IBOutlet weak var stackViewProcessingFees: UIStackView!
    
    var recieptType:ENUM_RECEIPT_TYPE = .game
    var gameData : GameDetailData?
    var campData:CampDetailData?
    var isOnline:Bool = false
    var isFromDetail:Bool = false
    var isFromGameBooking:Bool = false
    var promo:PromoData2?
    var comeFrom = ""
    var notificationRecieptUrl = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        GIFLoader.shared.hideGIFLoaderXib()
        stackViewAmountAfterDiscount.isHidden = true
        initialSetup()
    }
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        let touch: UITouch? = touches.first
        if touch?.view == self.view {
            closePopup()
        }
    }
    

    func closePopup(){
        
        self.view.endEditing(true)

        UIView.animate(withDuration: 0.2, animations: { [weak self] in
            
            self?.view.backgroundColor = UIColor.clear

        }) { (value) in
            
            self.dismiss(animated: true) { [weak self] in
                
                if ^self?.isFromGameBooking {
                    self?.openGameDetail()
                }
                
            }
            
//            self.dismiss(animated: true, completion: nil)
        }
    }
    
    func openGameDetail(){
        
        self.apiGetGameDetails(gameId: gameData?._id, gameType: nil, isCreator: "false")
                
    }
    
    override func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String? , viewController : MyGamesResultsViewController? = nil) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):

                guard let response = responseValue  as? GameDetailModel else {return}
                
             //   let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
               // let vc =  R.storyboard.play.gameDetailPlayerViewController()!
              //  vc.gameId = response.data?._id
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                vc.gameDetailModel = response
                vc.gameId = response.data?._id
                ez.topMostVC?.pushVC(vc)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func initialSetup(){
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        btnDownload.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_download_dark") : #imageLiteral(resourceName: "ic_download"), for: .normal)
        lblVatTitle.text = "vat".localizeWithFormat(arguments: ^UserSingleton.shared.menuModal?.vatPercent?.removeZerosFromEnd()).withPercentage
        lblVATNumber.text = "310557202200003 no".localized
        if L102Language.isRTL{
            btnBckk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        
        if gameData?.elite == true{
            lblTotalTxt?.text = "Total".localized
        }else{
            lblTotalTxt?.text = "Total".localized + "\n" + "VAT Inclusive".localized
        }
        
       // lblTotalTxt?.text = "Total".localized + "\n" + "VAT Inclusive".localized
        lblTitleTxtt?.text = "Payment Summary".localized
        btnDownloadInvoicee?.setTitle("Download Invoice".localized, for: .normal)
        imageViewLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imageViewDown.tintColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        imageViewReceieptTop.tintColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        
        containerView?.alpha = 0.0
        containerView.isHidden = false
//        viewTopHeader.isHidden = isFromDetail
        
        topConstraint.constant = isFromDetail ? 40 : 0
        lblDiscount.textAlignment = L102Language.isRTL ? .left : .right
        lblTotalAfterDiscount.textAlignment = L102Language.isRTL ? .left : .right
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            
            UIView.animate(withDuration: 0.1) {
                
                self.containerView?.clipsToBounds = true
                self.view.backgroundColor = UIColor.black.withAlphaComponent(0.8)
                self.containerView?.alpha = 1
                
            }
            
        }
        
       // lblPaymentId.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        borderPaymentId.dashColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
             
        
        switch recieptType {
            
        case .game:
            
            lblGamePriceTitle.text = ^gameData?.tryOut ? "Tryout price".localized : "Game price".localized
            
            let percentage = gameData?.onlineFeePercent == nil ? "" : "\(^gameData?.onlineFeePercent)"+"%"
            lblProcessingFeeTitle.text = "\("Online Payment Fees".localized) \(percentage)"
            setDataForGame()
            
        case .camp:
            
            lblGamePriceTitle.text = "Camp Price".localized
            setDataForCamp()
            
        }
        
        
        
        viewPaymentId.addLongPressGesture { (_) in
            
            let pasteboard = UIPasteboard.general
            pasteboard.string = self.lblPaymentIdValue.text
            
            Alerts.shared.show(alert: "Copied".localized, message: "Copied to clipboard".localized, type: .info)

        }
    }
    
    func setDataForCamp(){
        
        lblOnlineFees.superview?.isHidden = true
        stackViewDiscount.isHidden = true

        
        let currency =   L102Language.isRTL ? (^campData?.currencyId?.nameAr) : (^campData?.currencyId?.nameEn)
        let discount = 0.0//campData?.discount ?? /campData?.discount
//        let isDiscount = /discount > 0
        let stcFee = 0//gameData?.stcFee
        
        
        let amountTxt = currency + " " + ^campData?.price?.rounded(toPlaces: 2).toString

        let total = currency + " " + (^campData?.price + ^campData?.vat).rounded(toPlaces: 2).toString
                
        let fullDate = campData?.date?.start?.stringToFullDateFormatForChat()
        let date = fullDate?.toString(format: "dd MMMM",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        let time = fullDate?.toString(format: "hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        let day = fullDate?.toString(format: "EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

        if L102Language.isRTL {
            
            lblTiming?.text =  ^date + " · " + "\u{200E}" + ^time + " · " + "\u{200E}" + ^day
            
        }
        else {
            
            lblTiming?.text =  ^date + " · " + ^time + " · " + ^day
            
        }
        
        lblOrganizerName.text = ^campData?.clubId?.clubName
       // lblGamePrice.text = amountTxt
        
        let textFont = UIFont(name: "CircularStd-Book", size: 14) ?? UIFont.systemFont(ofSize: 14)
        
        if currency == "SAR"{
            lblGamePrice?.attributedText = NSAttributedString.withTextAndIcon(
                text: ^campData?.price?.rounded(toPlaces: 2).toString,
                icon: "\u{e900}",
                textFont: textFont,
                iconSize: 14,
                textColor: .black,
                textLast: ""
            )
            
            lblTotalValue?.attributedText = NSAttributedString.withTextAndIcon(
              text: (^campData?.price + ^campData?.vat).rounded(toPlaces: 2).toString,
              icon: "\u{e900}",
              textFont: textFont,
              iconSize: 14,
              textColor: UIColor(hexString: "42C55A"),
              textLast: ""
            )
            
        }else{
            lblGamePrice.text = amountTxt
            lblTotalValue.text = total
        }

//        lblOnlineFees.text = "SAR".localized + " " + /campData?.stcFee?.toString
        
      //  lblTotalValue.text = total
        
        lblGameName.text = ^campData?.title
        
        lblPaymentIdValue.text = "#" + ^campData?.receiptId
        
        if currency == "SAR"{
            lblVatValue?.attributedText = NSAttributedString.withTextAndIcon(
                text: ^campData?.vat?.toString,
                icon: "\u{e900}",
                textFont: textFont,
                iconSize: 14,
                textColor: .black,
                textLast: ""
            )
        }else{
            lblVatValue.text = currency + " " + ^campData?.vat?.toString
        }
        
      //  lblVatValue.text = currency + " " + ^campData?.vat?.toString
        
    }
    
    func setDataForGame(){
    
        
        let currency =   L102Language.isRTL ? (^gameData?.currencyId?.nameAr) : (^gameData?.currencyId?.nameEn)
        let discount = promo?.discount ?? ^gameData?.discount
        let isDiscount = ^discount > 0
        let price = ^gameData?.price?.rounded(toPlaces: 2)
        let vat = promo == nil ? ^gameData?.vat?.rounded(toPlaces: 2) : ^promo?.vat?.rounded(toPlaces: 2)
        let stcFee = promo == nil ? ^gameData?.stcFee?.rounded(toPlaces: 2) : ^promo?.stcFee?.rounded(toPlaces: 2)
        let totalPrice = ((price + vat + stcFee) - discount).rounded(toPlaces: 2)
        let amountAfterDiscountWithoutFees = ((promo?.discountedAmount) ?? ^gameData?.discountedAmount).rounded(toPlaces: 2)
        
        stackViewDiscount.isHidden = isDiscount == false
        stackViewAmountAfterDiscount.isHidden = isDiscount == false
        
        let amountTxt = "SAR".localized + " " + price.toString

        let total = "SAR".localized + " " + totalPrice.toString
        
        let durationTxt = " " + ^gameData?.duration + " " + "string.hrs".localized
        
        let date = gameData?.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = gameData?.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
                        
            let textAr = ^dayName + ", " + ^date  +  " · "   + "\u{200E}" + ^gameData?.time
            
            lblTiming.text = textAr + " · " + ^durationTxt
            
        } else {
            
            let textEn = ^dayName + ", " + ^date  +  " · "   + ^gameData?.time
            
            lblTiming.text = textEn + " · " + ^durationTxt
        }
        
        if isFromDetail {
            lblOrganizerName.text = ^gameData?.createdBy?.fullName
        }else{
            lblOrganizerName.text = ^gameData?.creatorName
        }
        
        
        print(^gameData?.creatorName)
        
        lblGameName.text = ^gameData?.title
        
        lblPaymentIdValue.text = "#" + ^gameData?.receiptId
       // lblGamePrice.text = amountTxt
        
        
        
        let textFont = UIFont(name: "CircularStd-Book", size: 14) ?? UIFont.systemFont(ofSize: 14)
        lblGamePrice?.attributedText = NSAttributedString.withTextAndIcon(
          text: price.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .black,
          textLast: ""
        )
        
        
        lblTotalAfterDiscount?.attributedText = NSAttributedString.withTextAndIcon(
          text: amountAfterDiscountWithoutFees.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .black,
          textLast: ""
        )
        
        if stcFee == 0{
            stackViewProcessingFees?.isHidden = true
        }
        
        lblOnlineFees?.attributedText = NSAttributedString.withTextAndIcon(
          text: stcFee.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .black,
          textLast: ""
        )
        
        lblVatValue?.attributedText = NSAttributedString.withTextAndIcon(
          text: vat.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .black,
          textLast: ""
        )
        
        lblDiscount?.attributedText = NSAttributedString.withTextAndIcon(
          text: "-",
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: .black,
          textLast: ^discount.rounded(toPlaces: 2).toString
        )
        
        lblTotalValue?.attributedText = NSAttributedString.withTextAndIcon(
          text: totalPrice.toString,
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 14,
          textColor: UIColor(hexString: "42C55A"),
          textLast: ""
        )
        
        
       // lblDiscount.text = "-" + "SAR".localized + " " + ^discount.rounded(toPlaces: 2).toString
      //  lblTotalAfterDiscount.text = "SAR".localized + " " + amountAfterDiscountWithoutFees.toString
      //  lblOnlineFees.text = "SAR".localized + " " + stcFee.toString
     //   lblVatValue.text = "SAR".localized + " " + vat.toString
       // lblTotalValue.text = total
    }
    
    
    @IBAction func didTapDownload(_ sender: Any) {
        
        var link = ""

        switch recieptType {
            
        case .game:
            
            
            if gamePlayData?.odooReceipt.status == true && (Int64(^gameData?.receiptId) ?? 0 > gamePlayData?.odooReceipt.time ?? 0) {
                
                
                //                guard let url1 = URL(string: "https://www.google.com") else {
                //                    return // invalid URL
                //                }
                
                //                if APIConstants.basePath == .dev{
                //                    receiptStr = gamePlayData?.odooReceipt.testUrl ?? ""
                //                }else{
                //                    receiptStr = gamePlayData?.odooReceipt.liveUrl ?? ""
                //                }
                
                //                if comeFrom == "NotificationScreen"{
                //                    receiptStr = notificationRecieptUrl
                //                }else{
               // receiptStr = gameData?.receiptUrl ?? ""
                //   }
                
                if let receiptStr = gameData?.receiptUrl{
                    
                    guard let url1 = URL(string: receiptStr) else {
                        return // invalid URL
                    }
                    
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url1, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url1)
                    }
                    return
                }
            }
            
            link = APIConstants.basePath == BasePath.dev ? "https://cdn-assets.grintafy.com/receipts/test/\(^gameData?.receiptId).pdf" : "https://cdn-assets.grintafy.com/receipts/live/\(^gameData?.receiptId).pdf"
            
        case .camp:
            
            link = APIConstants.basePath == BasePath.dev ? "https://cdn-assets.grintafy.com/receipts/test/\(^campData?.receiptId).pdf" : "https://cdn-assets.grintafy.com/receipts/live/\(^campData?.receiptId).pdf"
            
        }
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        
        Utility.shared.openLinkInBrowser(url: url)
        
        
    }
    
}



