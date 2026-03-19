//
//  ViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 13/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import SDWebImage
import SwiftyJSON
import IQKeyboardManagerSwift
//import Branch
import BranchSDK
import EZSwiftExtensions
import SocketIO
import EasyTipView
import FBSDKLoginKit
import AuthenticationServices
import GoogleSignIn

//import INPhotoGallery
typealias APISuccessBlock = (_ response : AnyObject?) -> ()

var appDel: AppDelegate? {
    return UIApplication.shared.delegate as? AppDelegate
}

typealias Profile = (socialImageUrl:String?,coverImage:UIImage?,profileImage:UIImage?,userName:String?,fullName:String?,password:String?,gender:String?,dateOfBirth:String?,country:String?,state:String?,city:String?,desc:String?,referralCode:String?,nationalityName:String?,nationalityCountryCode:String?,nationalityCode:String?,countryTextFieldText:String?,cityTextFieldText:String?,nationalityTextFieldText:String?,primaryPositionTextFieldText:String?,secondaryPositionTextFieldText:String?,speed:Double?,shooting:Double?,dribbling:Double?,passing:Double?,stamina:Double?,attitude:Double?,defence:Double?,goalKeeping:Double?,primaryPositionCode:String?,primaryPositionId:String?,secondayPositionCode:String?,secondaryPositionId:String?)

class BaseViewController : UIViewController, UITextFieldDelegate {
    
    //MARK:- Properties
    @IBOutlet weak var bottomConstratinErrorView: NSLayoutConstraint!
    @IBOutlet weak var lblRegistrationErrorMessage: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    var tableDatasource : TableViewDataSource? {
        didSet{
            tableView.dataSource = tableDatasource
            tableView.delegate = tableDatasource
            tableView.reloadData()
        }
    }
    var fbData:Facebook?
    var appleLoginData:AppleLoginData?
    var googleData:GIDGoogleUser?
    let defaults : UserDefaults = UserDefaults.standard
    var checkSemantic = true
    var profile:Profile?
    var errorHideTimer: Timer?
    let hideDelay: TimeInterval = 5.0
    var isShowErrorOnTyping = false

    @IBOutlet weak var imageViewOnBoardingBackground: UIImageView!
    @IBOutlet weak var lblGender: UILabel!
    @IBOutlet weak var lblFemale: UILabel!
    @IBOutlet weak var lblMale: UILabel!
    @IBOutlet weak var btnBack: UIButton!
    
    @IBOutlet weak var segmentControlLanguage: UISegmentedControl!
    
    
    override func viewDidLoad() {
        
        debugPrint("\n\nEntered to VC - \(self.storyboard) -- \(self)\n\n")
        
        super.viewDidLoad()
        
        setAlignment()
        
        if #available(iOS 13, *){
            segmentControlLanguage?.ensureiOS12Style()
        }
        
        if let url = URL(string: ^UserSingleton.shared.getOnBoardings().first){
            imageViewOnBoardingBackground?.loadImageWithUrl(with: url)
        }
    }
    
    func getEmptyProfile() -> Profile?{
        return ("",nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil)
    }
    
    func showError(message:String,isSuccess:Bool = false){
        
        if (isSuccess){
            lblRegistrationErrorMessage?.superview?.backgroundColor =  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        }else{
            lblRegistrationErrorMessage?.superview?.backgroundColor = UIColor(hexString: "#FD3333")
        }
        
        lblRegistrationErrorMessage?.text = message
        UIView.animate(withDuration: 0.2) {
            self.bottomConstratinErrorView?.constant = -32
            self.view.layoutIfNeeded() // Apply the layout changes immediately
        }
        
        startHideTimer()
        
        func startHideTimer() {
            // Invalidate the existing timer if it's already running
            errorHideTimer?.invalidate()
            
            // Schedule a new timer
            errorHideTimer = Timer.scheduledTimer(withTimeInterval: hideDelay, repeats: false) { [weak self] _ in
                UIView.animate(withDuration: 0.2) {
                    self?.bottomConstratinErrorView?.constant = -100
                    self?.view.layoutIfNeeded() // Apply the layout changes immediately
                }
            }
        }
    }
    
    func hideError(){
        
        bottomConstratinErrorView?.constant = -100

    }
    
    func setAlignment(){
        
        if checkSemantic {
            
            if L102Language.currentAppleLanguage() == "ar" {
                
                if let btn = btnBack {
                    btn.transform = CGAffineTransform(scaleX: -1, y: 1)
                }
                
                IQKeyboardManager.shared.toolbarDoneBarButtonItemText = "string.Done".localized
                
            } else {
                IQKeyboardManager.shared.toolbarDoneBarButtonItemText = "string.Done".localized
            }
        }
        
        // language check
        
        if let segemnt = segmentControlLanguage {
            
            segemnt.semanticContentAttribute = .forceLeftToRight
            segemnt.selectedSegmentIndex =  L102Language.isRTL ? 1 : 0
        }
    }
    
    //MARK: - set ALignMent of TextField
    
    func changeTextFieldAlignment(textFields : [UITextField]) {
        
        for textField  in textFields {
            
            textField.textAlignment = L102Language.isRTL ? .right : .left
        }
    }
    
    @IBAction func didTapAppleLogin(_ sender: Any) {
        
        if #available(iOS 13.0, *) {
            appleLogin()
        } else {
            // Fallback on earlier versions
        }
        
    }
    
    @IBAction func didTapGoogleLogin(_ sender: Any) {
        
        googleLogin()
        
    }
    
    @IBAction func didTapFbLogin(_ sender: UIButton) {
        
        facebookLogin()
        
    }
    
    //MARK: - App Language Change
    
    @IBAction func actionLanguageChange(_ sender: UISegmentedControl) {
        
        switch sender.selectedSegmentIndex {
            
        case 0:
            
            if !(L102Language.currentAppleLanguageFull().lowercased().contains("en")) {
                
                L102Language.setAppleLAnguageTo(lang: "en")
                UIView.appearance().semanticContentAttribute = .forceLeftToRight
                UITableViewCell.appearance().semanticContentAttribute = .forceLeftToRight
                UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight
            }
            
        case 1:
            if !L102Language.isRTL {
                
                L102Language.setAppleLAnguageTo(lang: "ar")
                UIView.appearance().semanticContentAttribute = .forceRightToLeft
                UITableViewCell.appearance().semanticContentAttribute = .forceRightToLeft
                UINavigationBar.appearance().semanticContentAttribute = .forceRightToLeft
            }
            
        default:
            break
        }
        
        reloadApp()
    }
    
    func changeLanguage(index:Int){
        switch index {
            
        case 0:
            if !(L102Language.currentAppleLanguageFull().lowercased().contains("en")) {
                
                L102Language.setAppleLAnguageTo(lang: "en")
                UIView.appearance().semanticContentAttribute = .forceLeftToRight
                UITableViewCell.appearance().semanticContentAttribute = .forceLeftToRight
                UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight
            }
            
        case 1:
            
            if !L102Language.isRTL {
                
                L102Language.setAppleLAnguageTo(lang: "ar")
                UIView.appearance().semanticContentAttribute = .forceRightToLeft
                UITableViewCell.appearance().semanticContentAttribute = .forceRightToLeft
                UINavigationBar.appearance().semanticContentAttribute = .forceRightToLeft
            }
            
        case 2:
            
            if !(L102Language.currentAppleLanguageFull().lowercased().contains("es")) {
                
                L102Language.setAppleLAnguageTo(lang: "es")
                UIView.appearance().semanticContentAttribute = .forceLeftToRight
                UITableViewCell.appearance().semanticContentAttribute = .forceLeftToRight
                UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight
            }
        
            
        default:
            break
        }
        
        reloadApp()
    }
    
    
    
    /*func reloadApp () {
            redDotNotif = nil
            redDotFeeds = nil
            self.navigationController?.popViewController(animated: false)
            
            let rootviewcontroller: UIWindow = ((UIApplication.shared.delegate?.window)!)!
            rootviewcontroller.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            rootviewcontroller.rootViewController?.dismiss(animated: false, completion: {
                
            })
            
            let landingVC = StoryboardScene.LoginAndSignup.LandingScreenViewController.instantiate()

            
            if UserDefaults.standard.object(forKey: "firsttimeEntering") != nil {
                
                if UserDefaults.standard.object(forKey: "firsttimeEntering") as! Bool == true {
                    
                    let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
                    let navigationController = UINavigationController(rootViewController: landingVC)
                    
                    navigationController.navigationBar.isTranslucent = false
                    navigationController.navigationBar.isHidden = true
                    
                    rootviewcontroller.rootViewController = navigationController
                    
                }else{
                    
                    let  vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
                    let navigationController = UINavigationController(rootViewController: landingVC)
                    
                    navigationController.navigationBar.isTranslucent = false
                    navigationController.navigationBar.isHidden = true
                    
                    rootviewcontroller.rootViewController = navigationController
                }
                
            }else{
                
                let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
                let navigationController = UINavigationController(rootViewController: landingVC)
                
                navigationController.navigationBar.isTranslucent = false
                navigationController.navigationBar.isHidden = true
                
                rootviewcontroller.rootViewController = navigationController
            }
            
            
            
            let mainwindow = (UIApplication.shared.delegate?.window!)!
            mainwindow.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            
            UIView.transition(with: mainwindow, duration: 0.55001, options: .transitionCrossDissolve, animations: { () -> Void in
            }) { (finished) -> Void in
            }
            
        }*/
    
  
    func reloadApp () {
        redDotNotif = nil
        redDotFeeds = nil
        UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
        UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
        UserDefaults.standard.setValue(true, forKey: "checkChildTab")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.synchronize()
        self.navigationController?.popViewController(animated: false)
        
        let rootviewcontroller: UIWindow = ((UIApplication.shared.delegate?.window)!)!
        rootviewcontroller.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        rootviewcontroller.rootViewController?.dismiss(animated: false, completion: {
            
        })
        

        /* new registration changes
         let landingVC = StoryboardScene.LoginAndSignup.LandingScreenViewController.instantiate()

        if UserDefaults.standard.object(forKey: "firsttimeEntering") != nil {
            
            if UserDefaults.standard.object(forKey: "firsttimeEntering") as! Bool == true {
                
                let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
                let navigationController = UINavigationController(rootViewController: landingVC)
                
                navigationController.navigationBar.isTranslucent = false
                navigationController.navigationBar.isHidden = true
                
                rootviewcontroller.rootViewController = navigationController
                
            }else{
                
                let  vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
                let navigationController = UINavigationController(rootViewController: landingVC)
                
                navigationController.navigationBar.isTranslucent = false
                navigationController.navigationBar.isHidden = true
                
                rootviewcontroller.rootViewController = navigationController
            }
            
        }else{
            
            let  vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
            let navigationController = UINavigationController(rootViewController: landingVC)
            
            navigationController.navigationBar.isTranslucent = false
            navigationController.navigationBar.isHidden = true
            
            rootviewcontroller.rootViewController = navigationController
        }
        */
        
        let vc = StoryboardScene.Registration.registerLandingPageViewController.instantiate()
        let navigationController = UINavigationController(rootViewController: vc)
        
        navigationController.navigationBar.isTranslucent = false
        navigationController.navigationBar.isHidden = true
        
        rootviewcontroller.rootViewController = navigationController
        
        
        let mainwindow = (UIApplication.shared.delegate?.window!)!
        mainwindow.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        
        UIView.transition(with: mainwindow, duration: 0.55001, options: .transitionCrossDissolve, animations: { () -> Void in
        }) { (finished) -> Void in
        }
        
    }
    
    //OPen RatingPLayerVC
    func openRaintgPlayerVC(model : RatingByIndividualData, colorTint: RatingStarColor = .red) {
        
        let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
        vc.playerPreFillData = model
        vc.isFromRatePlayer = true
        vc.starColor = colorTint
        self.pushVC(vc)
        
    }
    
    //open Google Maps
    func openGoogleMapApp(latitude : Double , longitude : Double) {
        let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as! String
        
        guard let url = URL(string:"http://maps.google.com/maps?q=loc:\(latitude),\(longitude)%20(\(appName))") else {return}
        
        if (UIApplication.shared.canOpenURL(url)) {
       //     UIApplication.shared.openURL(url)
         //   UIApplication.shared.open(url, options: [:], completionHandler: nil)
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }

            
        } else {
            let msg = L102Language.isRTL ? "لا يحتوي جهازك على خدمة خرائط Google" : "Your device doesn't have Google Maps Service".localized
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: msg, type: .info)
        }
    }
    
    //MARK: - Button image AlignmentChange
    
    func changeButtonImageAlignment(btns : [UIButton?]) {
        
        for btn  in btns {
            btn?.contentHorizontalAlignment =  L102Language.isRTL ? .left : .right
        }
    }
    
    //listen chat from server and Establish Connection
    func initializeChatListners() {
        SocketIOManager.sharedInstance.createIfNotCreatedAndConnectSocket()
    }
    
    ///MARK:- TO Start Chat with other user
    func initiateChat(_ userId : String ,_  name : String ,_ profilePicURL : String? , _ delegate : DelegateMsgRead? = nil , _ indexPath :  IndexPath? = nil) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.delegate = delegate
        vc.indexPath = indexPath
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        ez.topMostVC?.pushVC(vc)
    }
    
    ///MARK:- TO Start Grop Chat with Player in A game
    func initiateGrpChat(_ gameId : String? , name : String? , img : String? , _ model : GameDetailData? , _ isFromDetails : Bool? = false, chatType: ChatType) {
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.chatType = chatType
        vc.isGameDetailOpen = ^isFromDetails
        vc.recieverData = (id : gameId , name : name, profilePicURL : img)
        ez.topMostVC?.pushVC(vc)
    }
    
    
    func showChatVC() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
     //   guard let vc = R.storyboard.chat.chatLogsViewController() else {return}
        let vc = StoryboardScene.Chat.chatLogsNewViewController.instantiate()
        
        ez.topMostVC?.pushVC(vc)
    }
    
    //MARK: - Back Button Action
    @IBAction func btnBack(_ sender: UIButton) {
        
        if KBPhotos.isInitialzed{
            
            KBPhotos.shared.selectedAssets = []
            
        }
        
        popVC()
    }
    
    @IBAction func btnDismiss(_ sender: UIButton) {
        
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func actionShowLeftMenu(_ sender: UIButton) {
        
        NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)

        self.sideBarController?.showMenuViewController(in: L102Language.currentAppleLanguage() == "en" || L102Language.currentAppleLanguage().lowercased().contains("es") ? .left : .right)
        
    }
    
    //MARK: - Enlarge Images
    func enlargeImage(image : URL? , refernceView : UIView) {
        
        //MARK: - Enlarge Image
        var arrImages = [INSPhotoViewable]()
        guard let imgUrl = image else { return }
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: nil)
        arrImages.append(img)
        
        let currentPhoto = arrImages[0]
        let galleryPreview = INSPhotosViewController(photos:arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
        
        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }
        
    }
    
    
    //MARK: - Set Up table view Background with Empty data Label
    func setTableViewBgView (_title : String? , table : UITableView? , dataSource : TableViewDataSource?) {
        
        guard let tableView = table else {return}
        if (dataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(frame: tableView.frame)
            emptyLabel.font = UIFont.systemFont(ofSize: 14)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = _title ?? "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            tableView.backgroundView = emptyLabel
            dataSource?.items = []
            tableView.reloadData()
            
        }else {
            tableView.backgroundView = nil
        }
    }
    
    //MARK: - Change Window RootViewController
    func changeWindowRootViewController () {
        
        guard let window = (UIApplication.shared.delegate as? AppDelegate)?.window,let user = UserSingleton.shared.loggedInUser?.data,user.userName != "" else { return }
        guard let rootViewController = window.rootViewController else { return }
        
        
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                keyWindow?.addSubview(statusBarView)
                
            }
            
        }else{
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)  //UIColor.black
        }
        
        
        
        let vc = StoryboardScene.Home.customNavigationController.instantiate()
        vc.view.frame = rootViewController.view.frame
        vc.view.layoutIfNeeded()
        window.rootViewController = vc
       /* UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {
            window.rootViewController = vc
        }, completion: { completed in
            // maybe do something here
        })*/
    }
    
    //MARK: - TextFieldDelegate Function
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    //MARK: - Api's Get Rating Of Individual Player
    func apiGetRatingByIndividual (ratingId : String?) {
        
        APIManager.shared.request(with: GameEndPoint.ratingByIndividual(ratingId: ratingId), completion:  { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let model = responseValue  as? RatingByIndividualModel else {return}
                guard let ratingByIndividualData = model.data else {return}
                
                self?.openRaintgPlayerVC(model : ratingByIndividualData, colorTint: .red)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    //MARK: - Api's Get Rating Of Individual Player (GLive)
    func apiGetRatingByIndividualGLive (ratingId : String?,ratingById:String?) {
        
        APIManager.shared.request(with: GLiveEndPoint.ratingByIndividual(ratingId: ratingId,ratedById: ratingById), completion:  { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let model = responseValue  as? RatingByIndividualModel else {return}
                guard let ratingByIndividualData = model.data else {return}
                
                self?.openRaintgPlayerVC(model : ratingByIndividualData, colorTint: .blue)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
    //MARK: - api's Language Change
    func apiLanguageChange (language : String?) {
        
        APIManager.shared.request(with: MyBookingsEndPoint.updateLanguage(language : language) , completion:  { (response) in
            switch response {
                
            case .success(_):
                
                if language == "EN" {
                    
                    L102Language.setAppleLAnguageTo(lang: "en")
                    UIView.appearance().semanticContentAttribute = .forceLeftToRight
                    UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight
                    
                }else if language == "ES" {
                    
                    L102Language.setAppleLAnguageTo(lang: "es")
                    UIView.appearance().semanticContentAttribute = .forceLeftToRight
                    UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight
                    
                } else {
                    
                    L102Language.setAppleLAnguageTo(lang: "ar")
                    UIView.appearance().semanticContentAttribute = .forceRightToLeft
                    UINavigationBar.appearance().semanticContentAttribute = .forceRightToLeft
                }
                
                self.reloadApp()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: - AppMode Change
    func changeAppMode (mode : String?) {
        AppMode.setAppMode(mode: mode ?? "dark")
        self.reloadApp()
    }
    
    func switchToHome(){
        
        
    }
    
    func apiRemovePlayer(gameId: String?, playerId: String?, isLoader: Bool = true, success:@escaping (_ success: Bool) -> ()) {
        
        let router = GameEndPoint.removePlayer(gameId: ^gameId, playerId: ^playerId)
        APIManager.shared.request(with: router, completion: { (response) in
            switch response {
            case .success(_): success(true)
            case .failure(let msg, _): success(false)
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
        }, loader: isLoader)
        
    }
    
    //MARK: - APi's Get Detail Of A Field
    
    func getFieldDetails(promoCode:String? = nil,grpId : String , index : Int , dates : Any?, isFromDiscoverTab : Bool , bookingDetail : BookingDetail, delegate: fieldDetailViewControllerDelegate , indexPath : IndexPath , isHideBottomBtn : Bool) {
        
        //MARK: - Convert date into ******* Format
        
        let type : Bool = bookingDetail.type == Arrays.bookingType.get()[1]
        
        APIManager.shared.request(with: BookAFieldEndPoint.getFieldDetails(groundId: grpId, date: dates ?? "" , bookingType: type ? bookingDetail.type?.uppercased() : nil , frequency: type ? bookingDetail.frequency : nil , period:  type ? bookingDetail.period?.uppercased() : nil), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                // Advertisement
                
                //                let appDelegate = UIApplication.shared.delegate as!  AppDelegate
                //
                //                if appDelegate.adsFieldsId.contains(grpId) {
                //
                //                } else {
                //
                //                    appDelegate.adsFieldsId.append(grpId)
                //                    self?.apiAdvertisement(type: 2, fieldId:grpId)
                
                //                }
                
                if AdsManager.shared.adsFieldsId.contains(grpId) {
                    
                } else {
                    
                    AdsManager.shared.adsFieldsId.append(grpId)
                    AdsManager.shared.apiAdvertisement(type: 2, fieldId:grpId)
                }
                
                
                
                guard let response = responseValue  as? FieldDescriptionModal else {return}
                
//                let vc = StoryboardScene.BookAField.fieldDetailViewController.instantiate()
                let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
                vc.promoCode = promoCode
                vc.fieldDetailModel = response.data
                vc.isFromDiscoverTab = isFromDiscoverTab
                vc.isHideBottomBtn = isHideBottomBtn
                vc.bookingDetail = bookingDetail
                vc.delegate = delegate
                vc.prevoiusIndexPath = indexPath
                self?.pushVC(vc)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    //MARK: - APi's Get Detail Of A Field
    
    func getAcademyDetails(isFromDiscoverTab : Bool , indexPath : IndexPath,id:String?,academy:Academy?) {
        
        let lat = LocationManager.shared.latitude
        let lng = LocationManager.shared.longitude
        
        //MARK: - Convert date into ******* Format
        APIManager.shared.request(with: BookAFieldEndPoint.academiesDetail(_id: id, lat: lat, lng: lng), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
      
         
                guard let response = responseValue  as? AcademyListModel else {return}
                
                let vc = StoryboardScene.BookAField.academyDetailViewController.instantiate()
                vc.detailData = response.detailData
                vc.isFromDiscoverTab = isFromDiscoverTab
                vc.prevoiusIndexPath = indexPath
                self?.pushVC(vc)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetailsAutoCheckOfRedirectionPage(gameId: String?) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: nil, isCreator: nil, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):

                guard let response = responseValue  as? GameDetailModel else {return}
                
                if (^response.data?.completed){
                    
                   // let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                //    let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                  //  vc.gameDetailModel = response
                    vc.gameId = response.data?._id
                    self.pushVC(vc)
                    
                }else{
                    
//                    let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
//                    vc.gameDetailModel = response
//                    self.pushVC(vc)
                    
                 //   let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.controllerTypee = "NewSearchResultsVC"
                    //vc.gameDetailModel = response
                    vc.gameId = response.data?._id
                    self.pushVC(vc)
                }
           
                
            case.failure(let str, let _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String? , viewController : MyGamesResultsViewController? = nil) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType?.rawValue.toString, isCreator: isCreator, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):

                viewController?.tblViewMyGamesCreated.isUserInteractionEnabled = true
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
                    
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                 //   let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = viewController
                    self.pushVC(vc)
                    
                } else {
                //    let vc =  R.storyboard.play.gameDetailPlayerViewController()!

                   // let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                     vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = viewController
                    self.pushVC(vc)
                    
                }
                
                
            case.failure(let str, let msg):
                viewController?.tblViewMyGamesCreated.isUserInteractionEnabled = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK:- Api function _ Post requset
    func callPostRequestAPI(_ router : Router , isLoader : Bool , responseBlock : @escaping APISuccessBlock) {
        
        APIManager.shared.request(with: router, completion: {  (response) in
            switch response {
                
            case .success(let responseValue ):
                responseBlock(responseValue)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: isLoader)
    }
    
    //    //MARK : - API's Advertiement
    //    func apiAdvertisement (type : Double , fieldId : String?) {
    //
    //        APIManager.shared.request(with:  NotificationEndPoint.getAds(fieldId: fieldId ?? nil, adShowState: type) , completion: {
    //            (response) in
    //
    //            switch response {
    //            case .success(let responseValue):
    //                guard let model = responseValue  as? AdvertisementModel else {return}
    //
    //                if  let adsData = model.data   {
    //
    //                    if adsData.id != nil {
    //
    //                        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
    //                        vc.popUpType = adsData.adsType == 1 ? .AdsPopUp : .AdsBannerPopUp
    //                        vc.adsTitle = adsData.adsTitle ?? ""
    //                        vc.adsDescr = adsData.descr ?? ""
    //                        vc.adId = adsData.id
    //                        vc.webUrl = adsData.adsUrl
    //                        vc.imageUrl = adsData.AdsImage?.original
    //
    //                        ez.topMostVC?.presentVC(vc)
    //                    }
    //                }
    //
    //            case.failure(let str, let msg):
    //                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: /str, type: .info)
    //            }
    //            }, loader: true)
    //    }
    
    
    //MARK: - ArrayToJson Conversion
    
    func convertArrayIntoJson(array: [String]?) -> String? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            // string = string.replacingOccurrences(of: " ", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    
    func convertArrayIntoJsonIncludingRemovalOfBackslash(array: [String]?) -> String? {
        
        do {
            
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            string = string.replacingOccurrences(of: " ", with: "") as String
            string = string.replacingOccurrences(of: "[ ", with: "[") as String
            string = string.replacingOccurrences(of: "\"", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    
    func convertArrayIntoJsonForFilterShare(array: [String]?) -> String? {
        
        do {
            
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            //            string = string.replacingOccurrences(of: " ", with: "") as String
            string = string.replacingOccurrences(of: "[ ", with: "") as String
            string = string.replacingOccurrences(of: "]", with: "") as String
            string = string.replacingOccurrences(of: "\"", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            string = string.replacingOccurrences(of: "u 2024", with: "20-24") as String
            string = string.replacingOccurrences(of: "u 24", with: "senior25".localized) as String
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    
    
    func convertArrayOfImageIntoJson(array: [Any]?) -> Any? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            //            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    
    
    func toJSON(dict: [String: Any]) -> String {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: dict, options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            
            return string as String
        }
            
        catch let error as NSError {
            print(error.description)
            return ""
        }
    }
    
    // MARK: -  Call A number
    
    func callToANumber(number : String) {
        
        if let url = URL(string: "tel://\(number)") {
            
            if #available(iOS 10, *) {
                UIApplication.shared.open(url)
                
            } else {
                UIApplication.shared.openURL(url)
            }
        }
    }
    
    //MARK: -  Player Position & Code Function
    func getPlayerPositionCode (position : String?) -> String {
        
        guard let position = position else {return ""}
        
        let arrString : [String?] = position.components(separatedBy: " ")
        var finalCode : String = ""
        
        for str in arrString {
            let str1 = str!.first?.toString
            //String(describing: "\(str.characters.first)")
            finalCode.append(^str1)
        }
        
        return finalCode
    }
    

    
//    //MARK: - BranchIO Func
//    func CreateBranchIOLink(type: String , id : String , txt : String,alias:String? = nil) {
//
//        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
//        branchUniversalObject.title = "Grintafy"
//
//        branchUniversalObject.contentDescription =  "Checkout this link"
//        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")//.addMetadataKey("type", value: type)
//        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")//.addMetadataKey("productId", value: id)
//
//        let linkProperties: BranchLinkProperties = BranchLinkProperties()
//        linkProperties.feature = "sharing"
//        linkProperties.channel = "facebook"
////        linkProperties.alias = "challengeQualified"
//
//        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
//        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
//        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
//        //
//        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
//
//            if error == nil {
//
//                GIFLoader.shared.hideGIFLoaderXib()
//
//                // Sonu:- Check Type to call share API
//                switch type {
//                case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
//                    self?.apiShare(type: ShareType.AppShare.rawValue)
//
//                case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
//                    self?.apiShare(type: ShareType.FeedShare.rawValue)
//
//                case DeeplinkType.gameShared.rawValue :
//                    self?.apiShare(type: ShareType.GameShare.rawValue)
//
//                default:
//                    break
//                }
//
//                var isTxtNeeded = txt != nil ? txt + "\n" : ""
//                self?.openShareSheet(url : isTxtNeeded + url! )
//                isTxtNeeded = ""
//            }
//        }
//    }
//
//    func openShareSheet(url : String) {
//
//        //set up activity view controller
//        let feedToShare = [url]
//        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)
//        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash
//
//        // exclude some activity types from the list (optional)
//        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook]
//
//        ez.runThisInMainThread {
//            // present the view controller
//            self.present(activityViewController, animated: true, completion: nil)
//        }
//    }
//
//    //MARK:- API Share // Sonu
//    func apiShare(type: String) {
//
//        APIManager.shared.request(with: LoginEndpoint.updateShares(type: type), completion:  { [weak self] (response) in
//
//            switch response {
//            case .success(let responseValue):
//                print(responseValue)
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: /str, type: .info)
//            }
//
//        }, loader: false)
//    }
}

//MARK: - Functions
extension BaseViewController{
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
        appDel?.easyTip?.dismiss()
    }
}


extension BaseViewController{
    
    func googleLogin(){
        
        GoogleManager.shared.signIn(vc: self) { [weak self] (auth, error) in
            
            guard let user = GoogleManager.shared.getUserData() else {
                
                if let err = error?.localizedDescription {
                    
                    ez.runThisAfterDelay(seconds: 0.3) {
                        
                        UtilityFunctions.showWithOk(alert: "Alert!".localized, message: err, buttonTitle: "Ok".localized, buttonOk: {
                            
                        })
                        
                    }
                    
                }
                return
            }
            
            self?.apiSocialLogin(fbData: nil, appleLoginData: nil, googleData: user)
            
        }
        
    }
    
    func errorInLogin(){
        
        ez.runThisAfterDelay(seconds: 0.3) {

            UtilityFunctions.showWithOk(alert: "Alert!".localized, message: "Error sign in with apple, please try to refresh by iPhone Settings > Apple Id > Password & Security > Apple ID logins > Grintafy > Stop using Apple ID".localized, buttonTitle: "Ok".localized, buttonOk: {
                
                
            })
           
            
        }
        
    }
    
    @available(iOS 13.0, *)
    func appleLogin() {
        
       
        
        func hideEmailConfirmationMessage(data:AppleLoginData?){
            
            ez.runThisAfterDelay(seconds: 0.3) {

                let arMessage = "هل أنت متأكد أنك تريد استخدام \(^data?.email) للدخول إلى حساب قرنتافاي؟"
                let spMessage = "Estás seguro de que quieres usar \(^data?.email) para acceder a una cuenta grintafy?"
                
                UtilityFunctions.showAlertWithYesNo(alert: "Confirmation".localized, message: L102Language.isRTL ? arMessage : L102Language.isSpanish ? spMessage : "Are you sure that you want to use \(^data?.email) to access grintafy account?".localized, buttonText: "Yes".localized, cancelText:  "Cancel".localized) { [weak self] in
                    
                    self?.apiSocialLogin(fbData: nil, appleLoginData: data, googleData: nil)
                    
                }
                
//                UtilityFunctions.showWithOk(alert: "Confirmation".localized, message: "Are you sure that you want to use \(/data?.email) to access grintafy account ?".localized, buttonTitle: "Ok".localized, buttonOk: { [weak self] in
//
//                    self?.apiSocialLogin(fbData: nil, appleLoginData: self?.appleLoginData, googleData: nil)
//
//                })
//
                
            }
            
        }
        
        AppleLoginManager.shared.continueWithAppleLogin(didCompleteWithAuthorization: { [weak self] (appleData) in
            
//            if appleData.email == nil{
//
//                errorInLogin()
//
//            }else
            if ^(appleData.email?.contains("privaterelay")){
                
                hideEmailConfirmationMessage(data: appleData)
                
            }else{
                
                self?.apiSocialLogin(fbData: nil, appleLoginData: appleData, googleData: nil)
                
            }
            
            
        }) { (err) in
            
            self.errorInLogin()
            
        }
        
    }
    
    
    func facebookLogin() {
        
        self.view.isUserInteractionEnabled = false
        
        FacebookManager.shared.configureLoginManager(sender: self, success: { [unowned self] (fbData) in
            
            self.view.isUserInteractionEnabled = true
            self.apiSocialLogin(fbData: fbData, appleLoginData: nil, googleData: nil)
            
        }) { (error) in
            
            self.view.isUserInteractionEnabled = true
            debugPrint(error)
            
        }
    }
    
   @objc func apiSocialLogin(fbData:Facebook?,appleLoginData:AppleLoginData?,googleData:GIDGoogleUser?){
        
        //TO DO
        //ADD LOADER
       let email = fbData?.email ?? appleLoginData?.email ?? googleData?.profile?.email
        
        if email == nil || (^email).isEmpty{
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
             
                let title = "Not Found".localized
                
                UtilityFunctions.showWithOk(alert: title, message: "Please Try to access with your registered Email address.".localized, buttonTitle: "Ok".localized, buttonOk: {
                    
                })
            }
            
            return
        }
        
       let socialEndpoint = LoginEndpoint.socialSignup(email: fbData?.email ?? appleLoginData?.email ?? googleData?.profile?.email, countryCode: nil, mobileNo: fbData?.phone, facebookId: fbData?.fbId, googleId: googleData?.userID, appleId: appleLoginData?.userId, language: nil, deviceToken: nil, deviceType: nil)//EP_Login_Registration_Profile.login(email: nil, password: nil, fb_id: fbData?.fbId, apple_id: appleLoginData?.userId)
        //
        
        APIManager.shared.request(with: socialEndpoint, completion: {  (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? PlayerLoginModal else {return}
                
                EventsManager.logEvent(withNameString: "MobileVerified", infoDictionary: nil)
                let step = responses.data?.profileSetUpStep
//                btn.isUserInteractionEnabled = true
                
                switch step {
                case "0"? :
                    let vc = StoryboardScene.LoginAndSignup.verifyViewController.instantiate()
                    self.pushVC(vc)
                    
                case "1"? :
                    let vc = StoryboardScene.LoginAndSignup.createLoginViewController.instantiate()
                    vc.appleLoginData = appleLoginData
                    vc.googleData = googleData
                    vc.fbData = fbData
                    self.pushVC(vc)
                case "2"? :
                    let vc = StoryboardScene.LoginAndSignup.personalProfileViewController.instantiate()
                    vc.appleLoginData = appleLoginData
                    vc.googleData = googleData
                    vc.fbData = fbData
                    self.pushVC(vc)
                case "3"? :
                    let vc = StoryboardScene.LoginAndSignup.technicalSkillViewController.instantiate()
                    vc.appleLoginData = appleLoginData
                    vc.googleData = googleData
                    vc.fbData = fbData
                    self.pushVC(vc)
                    
                default : break
                }
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
        
        
    }
    
    
}


