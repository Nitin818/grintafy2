//
//  OnlinePaymentViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 01/01/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions
import FirebaseRemoteConfig

protocol OnlinePaymentViewControllerDelegate:AnyObject {
    func didCompleteOnlinePayment(data:Any?,notificationModel:NotificationListModel?,notificationListIndexPath:IndexPath?,tranaction:TransactionData?,paymentType:ENUM_ONLINE_PAYMENT_TYPE?)
}

class OnlinePaymentViewController: BaseViewController {
    
    enum Section: CaseIterable {
        case all
        
    }
    
      
    //MARK: - Outlets
    @IBOutlet weak var lblCuttedWithoutDiscountAmount: LabelRadioTitle!
    @IBOutlet weak var lblTotalPayment: LabelRadioTitle!
    @IBOutlet weak var lblPaymentFor: LabelRadioTitle!
    @IBOutlet weak var lblPaymentForSubtitle: LabelSubTitle!
    @IBOutlet weak var stackViewMain: UIStackView!
    @IBOutlet weak var heightConstraintHeadingView: NSLayoutConstraint!
    @IBOutlet weak var headingView: UIView!
    @IBOutlet var separatorViews: [UIView]!
    @IBOutlet weak var heightConstraintMADAContainer: NSLayoutConstraint!
    @IBOutlet weak var tableViewMadaCard: UITableView!
    @IBOutlet weak var lblSubtitleMadaCard: LabelSubTitle!
    @IBOutlet weak var lblSubtitleCreditCard: LabelSubTitle!
    @IBOutlet weak var tableViewCreditCards: UITableView!
    @IBOutlet weak var heightConstraintCreditTableContainer: NSLayoutConstraint!
    @IBOutlet var outletCollectionCardTitles: [UILabel]!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var lblMainTitle: UILabel!
    @IBOutlet var outletCollectionMethodIcons: [UIImageView]!
    @IBOutlet var outletCollectionMethodButtons: [UIButton]!
    @IBOutlet weak var btnPay: UIButton!
    
    @IBOutlet weak var labelWalletCoinBalance: UILabel!
    @IBOutlet weak var labelPayGrintafyCoin: LabelRadioTitle!
    @IBOutlet weak var viewGrintafyCoin: ViewPaymentCardBackground!
    @IBOutlet weak var btnCancell: UIButton!
    
    @IBOutlet weak var viewPaymentCoinss: UIView!
    @IBOutlet weak var lblCoinsValuee: UILabel!
    
    //MARK: - Properties
    private var checkoutProvider: OPPCheckoutProvider?
    private var transaction: OPPTransaction?
    private var selectedOnlinePaymentType = 0{
        didSet {
            
            outletCollectionMethodButtons?.forEach { (button) in
                button.isSelected = button.tag == selectedOnlinePaymentType
            }
            
            outletCollectionMethodIcons?.forEach { (imageview) in
                if (imageview.tag == selectedOnlinePaymentType){
                    imageview.image = UIImage(named: "card_selected_bg")
                  //  imageview.image = UIImage(named: "Pay_with_Grintafy_Selectedd")
                    
                }else{
                   // imageview.image = UIImage(named: "Pay_with_Grintafy_UnSelectedd")

                    imageview.image = UIImage(named: "card_not_selected_bg")
                }
            }
        }
    }
    
    private var receiptId:String?
    private let cellReuseIdentifier = "PaymentCardTableViewCell"
    private lazy var dataSourceCreditCard = makeDataSourceCreditCard()
    private lazy var dataSourceMadaCard = makeDataSourceMadaCard()
    
    //Public properties
    var delegate:OnlinePaymentViewControllerDelegate?
    var originalAmount:Double = 0.0
    var amountToPay:Double = 0.0{
        didSet {
            updateUI()
        }
    }
    var coins: String?=nil
    var checkoutType:ENUM_CHECKOUT = .game
    var notificationModel:NotificationListModel?
    var notificationListIndexPath:IndexPath?
    var blockDataUpdate:((Any?)->())?
    var popupData:Any?
    let disposeBag = DisposeBag()
    var arrayMadaCards:[PaymentCardData] = []
    var arrayVisaCards:[PaymentCardData] = []
    var amountWithCoin:Double=0.0
    var apiWithCoinsCallBack: (()->Void)?
  //  var remoteConfig: RemoteConfig!
    
    //MARK: - View Controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
//        coinData = nil
       // setupRemoteConfig()
        handleLocalization()
        setup()
        updateUI()
    }
    
    
    private func parseCoinData(_ jsonString: String) {
        guard let jsonData = jsonString.data(using: .utf8) else {
            print("Failed to convert JSON string to Data")
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let coinData1 = try decoder.decode(CoinData.self, from: jsonData)
            print("Parsed Coin Data: \(coinData1)")
            coinData = coinData1
            DispatchQueue.main.async {
                self.handleLocalization()
            }
            print("Parsed Coin model Data: \(coinData)")

        } catch {
            print("JSON decoding failed: \(error.localizedDescription)")
        }
    }
    
  /*  private func setupRemoteConfig() {
        remoteConfig = RemoteConfig.remoteConfig()
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0//0//3600 // Change for production
        remoteConfig.configSettings = settings
        
        fetchRemoteConfig()
    }
    
    private func fetchRemoteConfig() {
        remoteConfig.fetch { status, error in
            if status == .success {
                self.remoteConfig.activate { changed, error in
                let jsonString = self.remoteConfig["coin_data"].stringValue 
                        print("Fetched JSON: \(jsonString)")
                        self.parseCoinData(jsonString)
//                    } else {
//                        print("Failed to fetch coin_data as string")
//                    }
                }
            } else {
                print("Remote Config fetch failed: \(error?.localizedDescription ?? "No error")")
            }
        }
    }*/
    
    func updateUI() {
                
        if checkoutType != .field {
            let textFont = UIFont(name: "CircularStd-Book", size: 17) ?? UIFont.systemFont(ofSize: 17)

            btnPay?.setAttributedTitle(NSAttributedString.withTextAndIcon(
                text: String(format: "%.2f", amountToPay),
                icon: "\u{e900}",
                textFont: textFont,
                iconSize: 17,
                textColor: .white,
                textLast: ""
              ), for: .normal)
            
            //btnPay?.setTitle("string.SAR".localized + " " + String(format: "%.2f", amountToPay), for: .normal)
            
        }else{
            
            btnPay?.setTitle(L102Language.isRTL ? "التالي" : "Continue".localized, for: .normal)
            
        }
        
        btnCancell?.setTitle("Cancel".localized, for: .normal)
        
        lblTotalPayment?.text = "string.SAR".localized + " " + String(format: "%.2f", amountToPay)
        lblCuttedWithoutDiscountAmount?.isHidden = true
        
        switch checkoutType {
            
        case .field:
            
            lblPaymentFor?.text = (popupData as? DescriptionData)?.name
            lblPaymentForSubtitle?.isHidden = true
            
        case .game,.autoJoin:
            
            lblPaymentFor?.text = (popupData as? GameData)?.title
            
            let weekday = (popupData as? GameData)?.date?.miliSecondToDateStringWithLocale(format: "dd MMMM EEEE"
                , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            if L102Language.isRTL {
                lblPaymentForSubtitle?.text =  ^weekday + " · " + "\u{200E}" + /((popupData as? GameData)?.time)?.lowercased()
            }
            else {
                lblPaymentForSubtitle?.text =  ^weekday + " · " + /((popupData as? GameData)?.time)?.lowercased()
            }
            
            let discount = ^(popupData as? GameData)?.promoData?.discount
            if discount > 0{
                
                lblCuttedWithoutDiscountAmount?.isHidden = false
                let attributeString: NSMutableAttributedString = NSMutableAttributedString(string: "string.SAR".localized + " " + String(format: "%.2f", originalAmount))
                    attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: 1, range: NSRange(location: 0, length: attributeString.length))
                
                attributeString.addAttribute(NSAttributedString.Key.font, value: UIFont(name: "CircularStd-Bold", size: 14)!, range: NSRange(location: 0, length: attributeString.length))
                attributeString.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.darkGray, range: NSRange(location: 0, length: attributeString.length))
                
                lblCuttedWithoutDiscountAmount?.attributedText = attributeString
                
            }
            
           
            
        case .academy,.academyRenew:
            
            lblPaymentFor?.text = (popupData as? Academy)?.name
            
            if let millsec = (popupData as? Academy)?.date as? Double {
                
                let dateString = String(millsec).miliSecondToDateStringWithLocale(format: "dd MMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

                lblPaymentForSubtitle?.text = dateString
            }
            
            break
        
        case .camp:
            
            lblPaymentFor?.text = (popupData as? CampDetailData)?.title
            
            let fullDate = (popupData as? CampDetailData)?.date?.start?.stringToFullDateFormatForChat()
            let date = fullDate?.toString(format: "dd MMMM",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            let time = fullDate?.toString(format: "hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            let day = fullDate?.toString(format: "EEEE",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

            if L102Language.isRTL {
                
                lblPaymentForSubtitle?.text =  ^date + " · " + "\u{200E}" + ^time + " · " + "\u{200E}" + ^day
                
            }
            else {
                
                lblPaymentForSubtitle?.text =  ^date + " · " + ^time + " · " + ^day
                
            }
            
        case .coinBuy: break
            
        case .blank:
            break
        }
        
        
    }
    
    func hide(isHideOnline:Bool,isHideCash:Bool){
        
        btnPay?.isHidden = true
        outletCollectionMethodButtons?.forEach { btn in
            btn.isSelected = false
        }
        
        
        
        stackViewMain?.arrangedSubviews.forEachEnumerated { offset, element in
            if element.tag == 4 { //cash
                element.isHidden = isHideCash
            }else{
                element.isHidden = isHideOnline
            }
        }
        
    }
    
    func setup(){
        
        getCards()
        configureTableViews()
        setUpTheme()
        
        switch checkoutType {
            
        case .field:

            heightConstraintHeadingView.constant = 0
            headingView.isHidden = true
            btnPay.isHidden = true
            
        case .game,.autoJoin,.camp:
            
            //cash method
            stackViewMain.arrangedSubviews.last?.isHidden = true
            heightConstraintHeadingView.constant = 64
            headingView.isHidden = false
            btnPay.isHidden = true

            
        case .academy,.academyRenew:
            
            //cash method
            stackViewMain.arrangedSubviews.last?.isHidden = true
            heightConstraintHeadingView.constant = 0
            headingView.isHidden = true
            btnPay.isHidden = true
            break
     
        case .coinBuy:
            btnPay.isHidden = true
            
        case .blank:
            break
        }
        
    }
    
    func configureTableViews(){
        
        tableViewCreditCards.registerCell(cellReuseIdentifier)
        tableViewCreditCards.dataSource = dataSourceCreditCard
        tableViewCreditCards.delegate = self
        
        tableViewMadaCard.registerCell(cellReuseIdentifier)
        tableViewMadaCard.dataSource = dataSourceMadaCard
        tableViewMadaCard.delegate = self
        
        tableViewMadaCard.allowsSelection = true
        tableViewCreditCards.allowsSelection = true

    }
    
    func handleLocalization() {
        labelPayGrintafyCoin.text = "payment.payGrintafyCoin".localized
       // labelWalletCoinBalance.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0") \("G Coins".localized)" //"\("payment.wallet".localized): \(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0") \("coin.coins".localized)"
        
        if checkoutType == .game{
            amountWithCoin =  amountToPay * Double(coinData?.valueForGame ?? 0)
        }else{
            amountWithCoin =  amountToPay * Double(coinData?.valueForTryout ?? 0)
        }
        
//        amountWithCoin =  amountToPay * 1000
        
        labelWalletCoinBalance.text = String(format: "%.0f %@" ,amountWithCoin,"G Coins".localized)
        
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let numberValue = formatPoints(num: coinsValue ?? 0)

      //  let coinsValue1 = coinsValue?.roundedWithAbbreviations
      //  labelCoinCount.text = numberValue
        
        let sepearteValue = coinsValue?.delimiter
        lblCoinsValuee.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")" //"\(sepearteValue ?? "0")"
        
        //viewGrintafyCoin.isHidden = false
        viewPaymentCoinss.isHidden = false
        if checkoutType == .game {
            if coinData?.gameEnabled == true{
                viewGrintafyCoin.isHidden = false
            }else{
                viewGrintafyCoin.isHidden = true
            }
           // viewGrintafyCoin.isHidden = false
            viewPaymentCoinss.isHidden = false
        }else{
            if coinData?.tryoutEnabled == true{
                viewGrintafyCoin.isHidden = false
            }else{
                viewGrintafyCoin.isHidden = true
            }
        }
    }
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        
        themeService.rx
            .bind({ $0.headerViewBackgroundColor }, to: (headerView.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnPay.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        
        outletCollectionCardTitles?.forEach { (lbl) in
            lbl.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        }
        
        
        lblMainTitle.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
        
        stackViewMain.arrangedSubviews.forEachEnumerated { offset, element in
            element.layer.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.1).cgColor : UIColor.lightGray.withAlphaComponent(1).cgColor
        }
        
        separatorViews.forEachEnumerated { offset, element in
            element.backgroundColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.1) : UIColor.lightGray.withAlphaComponent(1)
        }
    }
    
    //MARK: - Button Actions
    @IBAction func didTapCancel(_ sender: Any) {
        
        (self.popupData as? GameData)?.promoData = nil
        self.dismiss(animated: true, completion: nil)
    }
    
    
    @IBAction func didTapAddNewCreditCard(_ sender: UIButton) {
        
        let vc = StoryboardScene.BookAField.addCardViewController.instantiate()
        vc.delegate = self
        vc.amountToPay = self.amountToPay
        ez.topMostVC?.present(vc, animated: true, completion: nil)
        
    }
    
 
    @IBAction func didTapBack(_ sender: UIButton) {
        
        (self.popupData as? GameData)?.promoData = nil
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func didTapSelectPaymentMethod(_ sender: UIButton) {
        
        if checkoutType != .field {
            
            btnPay?.setTitle("string.SAR".localized + " " + String(format: "%.2f", amountToPay), for: .normal)
            
        }else{
            
            btnPay?.setTitle(L102Language.isRTL ? "التالي" : "Continue".localized, for: .normal)
            
        }
        
        switch checkoutType {
            
        case .field:
            
            (self.parent as? OrderSummaryViewController)?.actionPaymentMethod(sender)
            
            break
            
        case .game,.autoJoin,.camp:
            break
        case .academy,.academyRenew:
            
            (self.parent as? AcademyPaymentViewController)?.actionPaymentMethod(sender)

            break
      
        case .coinBuy: break
            
        case .blank:
            break
            
        }
        
       let method = ENUM_ONLINE_PAYMENT_TYPE(rawValue: sender.tag) ?? .credit

       selectedOnlinePaymentType = method.rawValue
       
        switch method {
            
        case .credit:
            
            tableViewCreditCards.superview?.isHidden = false
            tableViewMadaCard.superview?.isHidden = true
            btnPay.isHidden = true
            
        case .mada:
            
            tableViewMadaCard.superview?.isHidden = false
            tableViewCreditCards.superview?.isHidden = true
            btnPay.isHidden = true
        case .grintafyCoin:
            
            tableViewMadaCard.superview?.isHidden = true
            tableViewCreditCards.superview?.isHidden = true
            btnPay.isHidden = false
//            btnPay?.setTitle("string.SAR".localized + " " + String(format: "%.2f (%.0f %@)", amountToPay,amountWithCoin,"coins.Pts".localized), for: .normal)
            
            btnPay?.setTitle(String(format: "%.0f %@" ,amountWithCoin,"G Coins".localized), for: .normal)
            
            let totalCoins = Double("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")") ?? 0.0
            if totalCoins > 0 {
                if totalCoins < amountWithCoin{
                    Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Insufficient balance to pay with G-Coins".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: self)
                }
            } else {
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, type: .info)
            }

            
            
            
        default:
            
            tableViewMadaCard.superview?.isHidden = true
            tableViewCreditCards.superview?.isHidden = true
            btnPay.isHidden = false
            
            break
        }
        
        
        separatorViews.forEachEnumerated { offset, element in
            
            if (element.tag == 0){
                
                element.isHidden = ^self.tableViewCreditCards.superview?.isHidden
                
            }else{
                
                element.isHidden = ^self.tableViewMadaCard.superview?.isHidden
                
            }
            
        }
        
        
    }
    
    @IBAction func clickCoins(_ sender: UIButton) {
     /*   if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
//        vc.paymentCallBack = { [weak self] in
//            self?.handleGcoins()
//        }
        self.presentVC(vc)*/
    }
    
    
    @objc func didTapDeleteMadaCard(sender:UIButton){
        
        UtilityFunctions.showAlertWithYesNo(alert: "Confirmation".localized, message: "Are you sure you want to delete card?".localized, buttonText: "Delete".localized, cancelText:  "Cancel".localized) { [weak self] in
            
            if let cell = sender.superview?.superview?.superview?.superview as? PaymentCardTableViewCell{
                
                if let indexPath = self?.tableViewMadaCard.indexPath(for: cell){
                    
                    let itemToDelete = self?.dataSourceMadaCard.itemIdentifier(for: indexPath)
                    
                    self?.apiDelete(paymentCardData: itemToDelete, isMada: true)
                }
                
            }
        }
        
    }
    
    @objc func didTapDeleteCreditCard(sender:UIButton){
        
        UtilityFunctions.showAlertWithYesNo(alert: "Confirmation".localized, message: "Are you sure you want to delete card?".localized, buttonText: "Delete".localized, cancelText:  "Cancel".localized) { [weak self] in
            
            if let cell = sender.superview?.superview?.superview?.superview as? PaymentCardTableViewCell{
                
                if let indexPath = self?.tableViewCreditCards.indexPath(for: cell){
                    
                    let itemToDelete = self?.dataSourceCreditCard.itemIdentifier(for: indexPath)
                    
                    self?.apiDelete(paymentCardData: itemToDelete, isMada: false)
                }
                
            }
            
        }
        
    }
    
    @IBAction func didTapPay(_ sender: UIButton) {
        
        
        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit

        switch selectedType {
        
        case .stcpay,.applePay:
            
            self.proceedToPaymentProcess(totalAmount: amountToPay, savedPaymentData: nil, addingCardData: nil)
            
        case .cashPayment: //cash only available in field
            self.delegate?.didCompleteOnlinePayment(data: nil, notificationModel: nil, notificationListIndexPath: nil, tranaction: nil, paymentType: .cashPayment)
        case .credit,.mada:
            //For credit and mada we are allowing own ui payment
            break
        case .grintafyCoin:
            let totalCoins = Double("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")") ?? 0.0
            if totalCoins > 0 {
                
                if totalCoins < amountWithCoin{
                    Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Insufficient balance to pay with G-Coins".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: self)
                }else{
                    apiWithCoins()
                }
            } else {
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, type: .info)
            }
            break
        }
        
        
        
    }
  
    
    func updateCredit(items:[PaymentCardData], animate: Bool = true) {
        
        heightConstraintCreditTableContainer.constant = CGFloat((80 * ^items.count) + 56)
        
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, PaymentCardData>()
        snapshot.appendSections([.all])
        
        snapshot.appendItems(items, toSection: .all)
        
        dataSourceCreditCard.apply(snapshot, animatingDifferences: animate)
        
        if (arrayVisaCards.count > 1){
            
            self.lblSubtitleCreditCard.text = "\(arrayVisaCards.count) \("Saved Cards".localized)"
            
        }else{
            
            self.lblSubtitleCreditCard.text = "xxxx xxxx xxxx " + ^arrayVisaCards.first?.last4Digits
        }
        
        self.lblSubtitleCreditCard.isHidden = arrayVisaCards.count == 0
    }
    
    func makeDataSourceCreditCard() -> UITableViewDiffableDataSource<Section, PaymentCardData> {
        
        let reuseIdentifier = cellReuseIdentifier
        
        return UITableViewDiffableDataSource(
            tableView: tableViewCreditCards,
            cellProvider: {  tableView, indexPath, card in
                
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? PaymentCardTableViewCell
                
                cell?.configureCell(data: card)
                cell?.btnDelete.tag = indexPath.row
                cell?.btnDelete.addTarget(self, action: #selector(self.didTapDeleteCreditCard(sender:)), for: .touchUpInside)
                cell?.selectionStyle = .none
                
                return cell
            }
        )
    }
    
    func updateMada(items:[PaymentCardData], animate: Bool = true) {
        
        heightConstraintMADAContainer.constant = CGFloat((80 * ^items.count) + 56)
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, PaymentCardData>()
        snapshot.appendSections([.all])
        
        snapshot.appendItems(items, toSection: .all)
        
        dataSourceMadaCard.apply(snapshot, animatingDifferences: animate)
        
        if (arrayVisaCards.count > 1){
            
            self.lblSubtitleMadaCard.text = "\(arrayMadaCards.count) \("Saved Cards".localized)"
            
        }else{
            
            self.lblSubtitleMadaCard.text = "xxxx xxxx xxxx " + ^arrayMadaCards.first?.last4Digits
        }
        
       
        self.lblSubtitleMadaCard.isHidden = arrayMadaCards.count == 0
    }
    
    func makeDataSourceMadaCard() -> UITableViewDiffableDataSource<Section, PaymentCardData> {
        
        let reuseIdentifier = cellReuseIdentifier
        
        return UITableViewDiffableDataSource(
            tableView: tableViewMadaCard,
            cellProvider: {  tableView, indexPath, card in
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? PaymentCardTableViewCell
                
                cell?.configureCell(data: card)
                cell?.btnDelete.tag = indexPath.row
                cell?.btnDelete.addTarget(self, action: #selector(self.didTapDeleteMadaCard(sender:)), for: .touchUpInside)
                cell?.selectionStyle = .none
                
                return cell
            }
        )
    }
}

//MARK: - OPPCheckoutProviderDelegate Functions

extension OnlinePaymentViewController:OPPCheckoutProviderDelegate {
    
    
    func proceedToPaymentProcess(totalAmount:Double,savedPaymentData:PaymentCardData?,addingCardData:AddingCardData?){
        
        GIFLoader.shared.showGIFLoaderXib()
        
        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit
        
        var autoJoinEndPoint:GameEndPoint?
        var bookAFieldEndPoint:BookAFieldEndPoint?
        var academyEndPoint:BookAFieldEndPoint?
        var fieldId:String?
        
        switch (checkoutType){
            
        case .autoJoin:
            
            let isAppliedPromo = ^(popupData as? GameData)?.promoData?.code != ""
            let discount = (popupData as? GameData)?.promoData?.discount
            let totalAmountPaidToGatewayWithoutPromo = (^(popupData as? GameData)?.price + ^(popupData as? GameData)?.stcFee + ^(popupData as? GameData)?.vat) - ^discount
            
            let totalAmountPaidToGatewayWithPromo = (^(popupData as? GameData)?.price + ^(popupData as? GameData)?.promoData?.stcFee + ^(popupData as? GameData)?.promoData?.vat) - (^discount)
            
            autoJoinEndPoint = GameEndPoint.autoJoin(gameId: (popupData as? GameData)?._id, amountPaid: ^(popupData as? GameData)?.price, totalAmountPaid: isAppliedPromo ? totalAmountPaidToGatewayWithPromo : totalAmountPaidToGatewayWithoutPromo, transactionId: nil, paymentMethod: nil,promoId: (popupData as? GameData)?.promoData?._id,discount: (popupData as? GameData)?.promoData?.discount,receiptId: nil)
           
        case .field:
            
            bookAFieldEndPoint = (self.parent as? OrderSummaryViewController)?.getMakeBookingParmaters()
            fieldId = (self.parent as? OrderSummaryViewController)?.fieldDetailModel?._id
            
        case .academyRenew:
            
            academyEndPoint = (self.parent as? AcademyPaymentViewController)?.getAcademyRenewParam()
            
        case .academy:
            
            academyEndPoint = (self.parent as? AcademyPaymentViewController)?.getAcademyRegisterParam()
            
        default:
            
            fieldId = nil
            bookAFieldEndPoint = nil
            academyEndPoint = nil
            autoJoinEndPoint = nil
        }
                        
        let madaToken = selectedType == .mada ? savedPaymentData?.token : nil
        let visaToken = selectedType == .credit ? savedPaymentData?.token : nil
        let gameId = (popupData as? GameData)?._id
        let campId = (popupData as? CampDetailData)?._id
        
                        
        Request.requestCheckoutID(promoData:(popupData as? GameData)?.promoData, madaToken:madaToken,visaToken:visaToken,checkoutType: checkoutType, autoJoinEndPoint:autoJoinEndPoint,academyEndPoint: academyEndPoint, bookAField: bookAFieldEndPoint,gameId:gameId, fieldId: fieldId, type:selectedType,amount: totalAmount, currency: Config.currency,campId: campId,coins: coins) { [weak self] (checkoutID,receiptId) in
            
            self?.handleCheckOut(checkoutID: checkoutID, receiptId: receiptId, selectedType: selectedType, savedPaymentData: savedPaymentData,addingCardData:addingCardData)
            
        }
        
    }
    
    func handleCheckOut(checkoutID:String?,receiptId:String?,selectedType:ENUM_ONLINE_PAYMENT_TYPE,savedPaymentData:PaymentCardData?,addingCardData:AddingCardData?){
        
        
        DispatchQueue.main.async {
            
            guard let checkoutID = checkoutID else {
                GIFLoader.shared.hideGIFLoaderXib()
                Utils.showResult(presenter: self, success: false, message: "Checkout ID is empty".localized)
                return
            }
            
            self.receiptId = receiptId
            
            switch selectedType {
                
            case .credit,.mada:
                
                
                do {
                    
                    let transaction:OPPTransaction?
                    
                    if savedPaymentData != nil{
                        
                        
                        let params = try OPPTokenPaymentParams(checkoutID: checkoutID, tokenID: ^savedPaymentData?.token, cardPaymentBrand: ^savedPaymentData?.paymentBrand, cvv: ^savedPaymentData?.cvv)//OPPTokenPaymentParams(checkoutID: checkoutID, tokenID: /savedPaymentData?.token, paymentBrand: /savedPaymentData?.paymentBrand)

                        params.shopperResultURL = Config.urlScheme + "://payment"
                        transaction = OPPTransaction(paymentParams: params)
                        
                    }else{
                        
                        
                        let params = try OPPCardPaymentParams(checkoutID: checkoutID,paymentBrand:selectedType == .mada ? "MADA" : "", holder: ^addingCardData?.holderName, number: ^addingCardData?.cardNo, expiryMonth: ^addingCardData?.expMonth, expiryYear: ^addingCardData?.expYear, cvv: ^addingCardData?.cvv)

                        params.shopperResultURL = Config.urlScheme + "://payment"
                        params.isTokenizationEnabled = ^addingCardData?.isSavedCard
                        transaction = OPPTransaction(paymentParams: params)
                    }
                    
                    
                    
                    let provider = OPPPaymentProvider.init(mode: Config.isLiveServer ? .live : .test)
                    provider.submitTransaction(transaction!) { (trans, error) in
                        
                        self.handleTransactionSubmission(transaction: trans, error: error,ownUI: true)
                        
                    }
   
                   
                } catch _ as NSError {
                    
                    GIFLoader.shared.hideGIFLoaderXib()

                }
                
            default:
                
                self.checkoutProvider = self.configureCheckoutProvider(checkoutID: checkoutID)
                self.checkoutProvider?.delegate = self
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                self.checkoutProvider?.presentCheckout(forSubmittingTransactionCompletionHandler: { (transaction, error) in
                    DispatchQueue.main.async {
                        
                        self.handleTransactionSubmission(transaction: transaction, error: error,ownUI: false)
                        
                    }
                }, cancelHandler: nil)
                
            }
            
        }
        
    }
    
    // MARK: - Payment Helpers
    
    func handleTransactionSubmission(transaction: OPPTransaction?, error: Error?,ownUI:Bool = false) {
        
        guard let transaction = transaction else {
            
            GIFLoader.shared.hideGIFLoaderXib()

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
            
            if ownUI {
                
                guard let url = transaction.redirectURL else {return}
                Utility.shared.openLinkInBrowser(url: url)
                
            }
            
        } else {
            
            GIFLoader.shared.hideGIFLoaderXib()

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
        
        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit
        
        if selectedType == .applePay {
            
            let checkoutSettings = Utils.configureCheckoutSettings(type: selectedType)
            let paymentRequest = OPPPaymentProvider.paymentRequest(withMerchantIdentifier: "merchant.grintafy.com", countryCode: "SA")
            
            //Todo before live
            // Set the payee name in the payment summary items
            let payeeName = "Grintafy Technologies".localized
            let payeeSummaryItem = PKPaymentSummaryItem(label: payeeName, amount: NSDecimalNumber(value: amountToPay))
            paymentRequest.paymentSummaryItems = [payeeSummaryItem]
            
            
            if #available(iOS 12.1.1, *) {
                paymentRequest.supportedNetworks = [PKPaymentNetwork.visa, PKPaymentNetwork.masterCard,PKPaymentNetwork.mada]
            } else {
                // Fallback on earlier versions
            }
            
            checkoutSettings.shopperResultURL = Config.urlScheme + "://payment"
            checkoutSettings.applePayPaymentRequest = paymentRequest
            checkoutSettings.paymentBrands = ["APPLEPAY"]
            
            
            let provider = OPPPaymentProvider.init(mode: Config.isLiveServer ? .live : .test)
            
            return OPPCheckoutProvider.init(paymentProvider: provider, checkoutID: checkoutID, settings: checkoutSettings)
            
        }else{
            
            let provider = OPPPaymentProvider.init(mode: Config.isLiveServer ? .live : .test)
            let checkoutSettings = Utils.configureCheckoutSettings(type: selectedType)
            checkoutSettings.storePaymentDetails = .prompt

            
            return OPPCheckoutProvider.init(paymentProvider: provider, checkoutID: checkoutID, settings: checkoutSettings)
        }
        
    }
    
    //On getting the payment callback success from hyper pay
    @objc func didReceiveAsynchronousPaymentCallback() {
        NotificationCenter.default.removeObserver(self, name: Notification.Name(rawValue: Config.asyncPaymentCompletedNotificationKey), object: nil)
        
        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit

        switch selectedType {
        case .credit,.mada:
        
            self.requestPaymentStatus()
            
        default:
            self.checkoutProvider?.dismissCheckout(animated: true) {
                DispatchQueue.main.async {
                    self.requestPaymentStatus()
                }
            }
        }
        
       
    }
    
    //MARK:- API to get payment status
    func requestPaymentStatus() {
        
        guard let checkoutID = self.transaction?.paymentParams.checkoutID else {
            Utils.showResult(presenter: self, success: false, message: "Checkout ID is invalid".localized)
            self.dismissVC(completion: nil)
            return
        }
        
        GIFLoader.shared.showGIFLoaderXib()
        
        let selectedType = ENUM_ONLINE_PAYMENT_TYPE(rawValue: selectedOnlinePaymentType) ?? .credit

        let checkoutType = (self.checkoutType == .autoJoin || self.checkoutType == .game) ? ENUM_CHECKOUT.game : self.checkoutType
        let gameId = (popupData as? GameData)?._id
        let fieldId = checkoutType == .field ? (self.parent as? OrderSummaryViewController)?.fieldDetailModel?._id : nil
        let academyId = (popupData as? Academy)?._id
        let promo = (popupData as? GameData)?.promoData
        let campId = (popupData as? CampDetailData)?._id
        
        Request.requestPaymentStatus(checkoutType: checkoutType,academyId: academyId, gameId:gameId,fieldId: fieldId,type: selectedType, checkoutId: checkoutID,campId: campId) { [weak self] (success) in
            
            DispatchQueue.main.async {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                guard let transaction = success else {return}
                
                let (valid,msg) = Validation.sharedInstance.validateSTCPayment(resultCode: ^transaction.resultCode)
                
                switch valid {
                    
                case .success:
                    
                    transaction.receiptId = self?.receiptId
                    transaction.promoData = promo
                    
                    self?.dismiss(animated: true, completion: nil)
                    self?.blockDataUpdate?(transaction)
                    
                    self?.delegate?.didCompleteOnlinePayment(data: transaction, notificationModel: self?.notificationModel, notificationListIndexPath: self?.notificationListIndexPath, tranaction: transaction, paymentType: selectedType)
              
                    
                    break

                case .failure(_):
                    
                    GIFLoader.shared.hideGIFLoaderXib()

                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        
                        Utils.showResult(presenter: self!, success: false, message: msg)
                    }
                }

                
                
            }
        }
        
    }
    
    //MARK:- API To get cards
    func getCards() {
        
        
        APIManager.shared.request(with: LoginEndpoint.getCards, completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PaymentCardRoot else {return}
                
                self?.arrayMadaCards = responses.madaCards ?? []
                self?.arrayVisaCards = responses.visaCards ?? []
                
                self?.updateMada(items: responses.madaCards ?? [])
                self?.updateCredit(items: responses.visaCards ?? [])
                
                
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
    }
    
    //MARK:- API To delete cards
    func apiDelete(paymentCardData:PaymentCardData?,isMada:Bool?) {
        
        
        APIManager.shared.request(with: LoginEndpoint.removeCard(madaToken: ^isMada ? ^paymentCardData?.token : nil, visaToken: ^isMada == false ? ^paymentCardData?.token : nil), completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                if (^isMada){
                    
                    if let card = paymentCardData{
                        
                        self?.arrayMadaCards.removeFirst(card)
                        
                        self?.updateMada(items: self?.arrayMadaCards ?? [])
                    }
                    
                }else{
                    
                    if let card = paymentCardData {
                        self?.arrayVisaCards.removeFirst(card)
                        self?.updateCredit(items: self?.arrayVisaCards ?? [])
                    }
                    
                }
                
             break
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
       
    }
    
    
    func apiWithCoins() {
        
        APIManager.shared.request(with: GameEndPoint.joinGameWithCoins(gameId: (popupData as? GameData)?._id, amountPaid: nil, totalAmountPaid: amountToPay, coins: amountWithCoin,promoId: (popupData as? GameData)?.promoData?._id ?? nil,discount:(popupData as? GameData)?.promoData?.discount ?? nil), completion:  { [weak self] (response) in
            guard let weakself = self else {return}
            switch response {
                
            case .success(_): 
                weakself.apiWithCoinsCallBack?()
                weakself.dismissVC(completion: {
                    let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                    vc.popUpType = .coinGamePayment
                    vc.popupData = weakself.popupData
                    vc.amountWithCoin = weakself.amountWithCoin
                    ez.topMostVC?.presentVC(vc)
                })
                weakself.getCoinDetail()
              
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    func getCoinDetail(isLoader:Bool=false) {
        APIManager.shared.request(with: ClubEndPoint.getUserCoins, completion: { [weak self] (response) in
            guard let _ = self else {return}
          
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsHistoryDataModel {
                    if let user = UserSingleton.shared.loggedInUser {
                        user.data?.coins = data.data?.coinsSingle
                        UserSingleton.shared.loggedInUser = user
                    }
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }

    
}

//MARK:- AddCardViewControllerDelegate Functions

extension OnlinePaymentViewController:AddCardViewControllerDelegate{
    
    func didProceedToPayment(cardData: AddingCardData?, savedPaymentCardData: PaymentCardData?) {
        
        proceedToPaymentProcess(totalAmount: amountToPay, savedPaymentData: savedPaymentCardData,addingCardData: cardData)
        
    }
    
}

//MARK:- Table view delegate Functions

extension OnlinePaymentViewController:UITableViewDelegate{
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == tableViewCreditCards{
            
            let vc = StoryboardScene.BookAField.addCardViewController.instantiate()
            vc.delegate = self
            vc.amountToPay = self.amountToPay
            vc.savedPaymentCardData = self.dataSourceCreditCard.itemIdentifier(for: indexPath)
            ez.topMostVC?.present(vc, animated: true, completion: nil)
            
        }else{
            
            let vc = StoryboardScene.BookAField.addCardViewController.instantiate()
            vc.delegate = self
            vc.amountToPay = self.amountToPay
            vc.savedPaymentCardData = self.dataSourceMadaCard.itemIdentifier(for: indexPath)
            ez.topMostVC?.present(vc, animated: true, completion: nil)
            
        }
        
       
        
    }
    
}
