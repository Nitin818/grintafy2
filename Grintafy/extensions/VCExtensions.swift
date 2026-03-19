//
//  VCExtensions.swift
//  HungryForJobs
//
//  Created by Sierra 3 on 10/04/17.
//  Copyright © 2017 CB Neophyte. All rights reserved.
//

import Foundation
import UIKit
import SDWebImage
//import Branch
import BranchSDK
import EZSwiftExtensions
import AVKit

extension UIViewController {
    
    func popVC<T: UIViewController>(to type: T.Type) {
        
            guard let vcs = self.navigationController?.viewControllers else {
                self.navigationController?.popViewController(animated: true)
                return
            }
            for v in vcs {
                if v is T {
                    self.navigationController?.popToViewController(v, animated: true)
                }
            }
    }
    
    
    func selectDeselect(_ sender: UIButton?) {
        
        if let superView = sender?.superview {
            for subView in superView.subviews {
                if let btn = subView as? UIButton {
                    btn.isSelected = (btn == sender)
                    btn.backgroundColor = btn.isSelected ? .white : .clear
                }
            }
        }
        
    }
    
    @IBAction func btnBackAction() {
        popVC()
    }
    
    func popVC() {
        
        if isModal {
            dismiss(animated: true, completion: nil)
        }
        else {
            _ = self.navigationController?.popViewController(animated: true)
        }
    }

    var isModal: Bool {
        
        if let navigationController = self.navigationController{
            if navigationController.viewControllers.first != self{
                return false
            }
        }
        
        if self.presentingViewController != nil {
            return true
        }
        
        if self.navigationController?.presentingViewController?.presentedViewController == self.navigationController  {
            return true
        }
        
        if self.tabBarController?.presentingViewController is UITabBarController {
            return true
        }

        return false
    }
    
    func topMostViewController() -> UIViewController {
        if self.presentedViewController == nil {
            return self
        }
        if let navigation = self.presentedViewController as? UINavigationController {
            return (navigation.visibleViewController?.topMostViewController())!
        }
        if let tab = self.presentedViewController as? UITabBarController {
            if let selectedTab = tab.selectedViewController {
                return selectedTab.topMostViewController()
            }
            return tab.topMostViewController()
        }
        return self.presentedViewController!.topMostViewController()
    }

    func convertArrayIntoJson(array: [Any]?) -> Any? {
        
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
    
    func convertDictIntoJson1(dict: [String: Any]?) -> String {
        guard let dict = dict else { return "" }
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: dict, options: .prettyPrinted)
            
            var jsonString = String(data: jsonData, encoding: .utf8) ?? ""
            jsonString = jsonString.replacingOccurrences(of: "\n", with: "")
            jsonString = jsonString.replacingOccurrences(of: "\\", with: "")
            
            return jsonString
        } catch let error as NSError {
            print("Error converting dict to JSON: \(error.localizedDescription)")
            return ""
        }
    }
    
    func presentVcModal(_ vc: UIViewController,isFullScreen:Bool=false, isAnimated:Bool=true, isModalAnimate:Bool=false) {
        if isFullScreen {
            if isModalAnimate {
                vc.modalTransitionStyle = .crossDissolve
            }
            vc.modalPresentationStyle = .overFullScreen
        }
        present(vc, animated: isAnimated, completion: nil)
    }
    
    func openGoogleMap(latitude : Double , longitude : Double) {
        let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as! String
        
        guard let url = URL(string:"http://maps.google.com/maps?q=loc:\(latitude),\(longitude)%20(\(appName))") else {return}
        
        if (UIApplication.shared.canOpenURL(url)) {
          //  UIApplication.shared.openURL(url)
            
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
    
    
    func playVideo(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        UserDefaults.standard.setValue(true, forKey: "playerScreenshowww")
        UserDefaults.standard.synchronize()
        let videoURL = URL(string: identifier)
        guard let video = videoURL else {return}
        let player = AVPlayer(url: video)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        self.present(playerViewController, animated: true) {
            playerViewController.player?.play()
        }
        
    }
}

//TO DO MANPREET
extension NSObject{
    
    func getPaymentTypeText(paymentType:String,isTryout:Bool) -> String{
        
        let gameType = isTryout ? "Tryout" : "Game"
        
        return ^paymentType == "free" ? "Free".localized : (paymentType != "stcPay") ? "Cash \(gameType)".localized : "Online \(gameType)".localized
    }
    
    func checkAgeGroup2(age:Int) -> String{
        if age >= 13 && age < 14{
            return "U14"
        }else if age >= 14 && age < 15{
            return "U15"
        }else if age >= 15 && age < 16{
            return "U16"
        }else if age >= 16 && age < 17{
            return "U17"
        }else if age >= 17 && age < 18{
            return "U18"
        }else if age >= 18 && age < 19{
            return "U19"
        }else if age >= 19 && age < 20{
            return "U20"
        }else if age >= 20 && age < 24{
            return "20+"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
    
    func playToNative(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        let videoURL = URL(string: identifier)
        let player = AVPlayer(url: videoURL!)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        ez.topMostVC?.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
        
    }
    
    func getHeightOfThreeChallenges(items:[Any])-> (Challenge?,CGFloat,CGFloat){
        
        let grintaDorItem = items.first(where: {/($0 as? Challenge)?.type == "grintafy"}) as? Challenge

        
        let ratio = (^grintaDorItem?.backgroundHeight)/(^grintaDorItem?.backgroundWidth)//(/testingImage?.size.height)/(/testingImage?.size.width)
        debugPrint("ratio is", ratio)

        let itemCount = CGFloat(items.count >= 3 ? 3 : items.count)
        let cellWidth = ((Screen.WIDTH - (((itemCount + 1) * 16))) / itemCount)
        
        let dynamicHeight = cellWidth * ratio
        
        return (grintaDorItem,cellWidth,dynamicHeight)
    }
    
    func getHeightOfChallenges(items:[Any])-> (Challenge?,CGFloat,CGFloat){
        
        let grintaDorItem = items.first(where: {/($0 as? Challenge)?.type == "grintafy"}) as? Challenge

        
        let ratio = (^grintaDorItem?.backgroundHeight)/(^grintaDorItem?.backgroundWidth)//(/testingImage?.size.height)/(/testingImage?.size.width)
        debugPrint("ratio is", ratio)
        let smallCardWidth = ((35/100) * (Screen.WIDTH - 32))
        let mediumCardWidth = ((80/100) * (Screen.WIDTH - 32))
        let fullCardWidth = Screen.WIDTH - 32
        
        let cellWidth = items.count == 1 ? fullCardWidth : items.count == 2 ? mediumCardWidth : smallCardWidth
        
        let dynamicHeight = cellWidth * ratio
        
        return (grintaDorItem,cellWidth,dynamicHeight)
    }
    
    func getHeightOfChallengesCollectionView(items:[Any])-> (Challenge?,CGFloat,CGFloat){
        
        let grintaDorItem = items.first(where: {/($0 as? Challenge)?.type == "grintafy"}) as? Challenge

        
        let ratio = (^grintaDorItem?.backgroundHeight)/(^grintaDorItem?.backgroundWidth)//(/testingImage?.size.height)/(/testingImage?.size.width)
        debugPrint("ratio is", ratio)
        let smallCardWidth = ((35/100) * (Screen.WIDTH - 32))
        let mediumCardWidth = ((80/100) * (Screen.WIDTH - 32))
        let fullCardWidth = Screen.WIDTH - 32
        
        let cellWidth = items.count == 1 ? fullCardWidth : items.count == 2 ? mediumCardWidth : smallCardWidth
        
        let dynamicHeight = cellWidth * ratio
        
        return (grintaDorItem,cellWidth,dynamicHeight)
    }
    
    //MARK : - Custom's Method
    func getGameType(keyType : Int?) -> GameSectionType {
        
        switch keyType {
            
        case 0?:
            return .Created
            
        case 2?:
            return .Requested
            
        case 3?:
            return .Request
            
        case 1?, 5?:
            return .Upcoming
            
        case 6?:
            return .SendRequest
            
        case 7?:
            return .Played
            
        default:
            return .Created
        }
    }
    
    func getGameStatus(gameId:String, completion:@escaping ((Bool)->())){

        
        APIManager.shared.request(with: GameEndPoint.getGameStatus(gameId: gameId), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                completion(true)
                
            case.failure(let str, let msg):
                
                completion(false)
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        

    }
    
    func openOtherClubProfile2(userId : String?){
        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.clubId = userId
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
        
//        self.delegate?.openOtherUserProfiles(userId: id)
    }
   
    
    func openOtherUserProfile2(userId : String?){
        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
        
//        self.delegate?.openOtherUserProfiles(userId: id)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetails2(gameId: String?, gameType: GameSectionType?, isCreator: String? , viewController : MyGamesResultsViewController? = nil,isOpenNormalGameDetail:Bool = false) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType?.rawValue.toString, isCreator: isCreator, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):

                viewController?.tblViewMyGamesCreated.isUserInteractionEnabled = true
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played && isOpenNormalGameDetail == false{
                    
                //    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                //    let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.gameDetailModel = response
                    vc.gameSectionType = gameType
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = viewController
                    ez.topMostVC?.pushVC(vc)
                    
                } else {
                 //   let vc =  R.storyboard.play.gameDetailPlayerViewController()!

//                    let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.gameDetailModel = response
                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = viewController
                    ez.topMostVC?.pushVC(vc)
                    
                }
                
                
            case.failure(let str, let msg):
                viewController?.tblViewMyGamesCreated.isUserInteractionEnabled = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func downloadImage(url:String?,completion:@escaping(UIImage?,Data?,Error?)->()){
        
        if let url = URL.init(string: ^url){
            
            
            SDWebImageManager.shared.loadImage(with: url, options: .continueInBackground, progress: nil) { image, data, error, cacheType, finished, url in
                if let err = error {
                    // Do something with the error
                    completion(nil,nil,error)
                    return
                }
                
                guard let img = image else {
                    completion(nil,nil,nil)
                    // No image handle this error
                    return
                }
                completion(img,data,nil)
                // Do something with image
            }
           
        }
    }
    
    //MARK: - BranchIO Func
    func CreateBranchIOLinkForManually(type: String , id : String , txt : String,alias:String? = nil,challengeId:String? = nil) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        
        
        branchUniversalObject.contentDescription =  "Checkout this link"
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "categoryId")
        branchUniversalObject.contentMetadata.customMetadata.setValue(challengeId, forKey: "challengeId")
        
        
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        linkProperties.alias = alias//"challengeQualified"
        
        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                // Sonu:- Check Type to call share API
                switch type {
                case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
                    self?.apiShare(type: ShareType.AppShare.rawValue)
                    
                case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
                    self?.apiShare(type: ShareType.FeedShare.rawValue)
                    
                case DeeplinkType.gameShared.rawValue :
                    self?.apiShare(type: ShareType.GameShare.rawValue)
                    
                default:
                    break
                }
                
                var isTxtNeeded = txt != nil ? txt + "\n" : ""
//                self?.openShareSheet(url : isTxtNeeded + url! )
                
                debugPrint("alias:- ",^url)
                
                
                isTxtNeeded = ""
            }
        }
    }
    
    func getAcceptedFeedBattleShareText()-> String{
       
        let text = "Got the skills I got? Yes? Battle me then :crossed_swords:"
        let textSp = "Tengo las habilidades que yo tengo:crossed_swords:"
        let textAr = "ندك مثل مهاراتي ؟ متأكد أنك قدها ؟اذا انت قدها أتحداني :crossed_swords:"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getNormalFeedShareText()-> String{
       
        let text = " Brace yourself for some serious football magic! 🤩 Prepare to be amazed, inspired, and maybe even a little jealous of these skills! Enjoy the video! 🔥😎"
        let textSp = "¡Prepárate para un poco de magia futbolística en serio! 🤩 ¡Prepárate para sorprenderte, inspirarte y tal vez incluso sentir un poco de envidia por estas habilidades! ¡Disfruta del vídeo! 🔥😎"
        let textAr = "جاهز لمشاهدة فيديو كرة قدم رهيب؟ ⚽️👀مهارات وتحديات واكثر تنتظرك لمشاهدتها 🤩🔥"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getChallengeDetailShareText()-> String{
       
        let text = "Attention squad! Competition alert. Get ready to watch the excitement!🤩🔥"
        let textSp = "¡Atención equipo! ¡Alerta de competencia! ¡Prepárense para vivir la emoción! 🤩🔥"
        let textAr = "جاهز لمشاهدة فيديو كرة قدم رهيب؟ ⚽️👀مهارات وتحديات واكثر تنتظرك لمشاهدتهاشوف هذا اللاعب الرهيب ! ⚽️👀شارك في التحديات  او صوت له الان 🔥"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getClubProfileShareText()-> String{
       
        let text = "Check it out! Sent you a sneak peek of the club's latest buzz. Dive in and enjoy the ride!   💪😎"
        let textAr = " اتخيل أن هذا النادي داخل التطبيق ادخل وشوفه الان ! 😎"
        let textSp = " ¡Échale un vistazo! Te envié un adelanto del último revuelo del club. ¡Sumérgete y disfruta del paseo! 💪😎"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getBattleShareText()-> String{
       
        let text = "Check out the skills of these players :tornado: Vote for the best!.💪"
        let textSp = "Echa un vistazo a las habilidades de estos jugadores :tornado: ¡Vota por el mejor!.💪"
        let textAr = "مهارات من اللاعبين أسطورية :tornado: ادخل و صوت للأفضل💪"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getCampShareText(model:CampData?)-> String{
        let text = "Check this football summer camp out by \(^model?.title) in \(^model?.location?.address)! Let's go and improve our football skills together 💪⚽"
        let textSp = "Echa un vistazo a este campamento de verano de fútbol por \(^model?.title) en \(^model?.location?.address)! Vamos a mejorar nuestras habilidades futbolísticas juntos 💪⚽"
        let textAr = "شيك على معسكر كرة القدم لنادي \(^model?.title)في\(^model?.location?.address) شارك في المعسكر و طور مهاراتك الكروية 💪⚽"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getShareSurveyText()-> String{
        let text = "Your football intelligence is desired! I need you to share your answer to the question in the application 😎"
        let textSp = "Se busca tu inteligencia futbolística. Necesito que compartas tu respuesta a la pregunta presente en la aplicación😎🔥"
        let textAr = "شيك على معسكر كرة القدم لنادي يا لعييب ذكائك الكروي مطلوب احتاجك تشاركني اجابتك على السؤال الموجود من خلال التطبيق 😎🔥"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getCampShareText(model:CampDetailData?)-> String{
        let text = "Check this football summer camp out by \(^model?.title) in \(^model?.location?.address)! Let's go and improve our football skills together 💪⚽"
        let textSp = "Echa un vistazo a este campamento de verano de fútbol por \(^model?.title) en \(^model?.location?.address)! Vamos a mejorar nuestras habilidades futbolísticas juntos 💪⚽"
        let textAr = "شيك على معسكر كرة القدم لنادي \(^model?.title)في\(^model?.location?.address) شارك في المعسكر و طور مهاراتك الكروية 💪⚽"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    func getNewCampShareText()-> String{
        let text = "Boom! Sent over a glimpse of campfire tales. Get ready to feel the outdoor vibes and relive the adventure! ⚽️😉"
        let textSp = "¡Boom! Envié un vistazo de las historias alrededor de la fogata. ¡Prepárate para sentir las vibraciones al aire libre y revivir la aventura! ⚽️😉"
      //  let textAr = //" اتخيل هذا النادي داخل التطبيق ادخل وشوفه الان ! 😎"
        
        let textAr = "شوف هذا المعسكر مع النادي الرهيب 🔥 ادخل التطبيق وانضم الان ! 💪😎"
        
        return L102Language.isRTL ? textAr : L102Language.isSpanish ? textSp : text
    }
    
    //MARK: - BranchIO Func
    func CreateBranchIOLink(type: String , id : String , txt : String,alias:String? = nil) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        
        
        branchUniversalObject.contentDescription = "Checkout this link"
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")//.addMetadataKey("type", value: type)
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")//.addMetadataKey("productId", value: id)
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
//        linkProperties.alias = "challengeQualified"
        
        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                // Sonu:- Check Type to call share API
                switch type {
                case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
                    self?.apiShare(type: ShareType.AppShare.rawValue)
                    
                case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
                    self?.apiShare(type: ShareType.FeedShare.rawValue)
                    
                case DeeplinkType.gameShared.rawValue :
                    self?.apiShare(type: ShareType.GameShare.rawValue)
                    
                default:
                    break
                }
                
                var isTxtNeeded = txt != nil ? txt + "\n" : ""
                self?.openShareSheet(url : isTxtNeeded + url! )
                isTxtNeeded = ""
            }
        }
    }
    
    
    func CreateBranchIOLink1(type: String , id : String , txt : String,alias:String? = nil) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        
        
        branchUniversalObject.contentDescription = "Checkout this link"
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")//.addMetadataKey("type", value: type)
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")//.addMetadataKey("productId", value: id)
        
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        linkProperties.alias = alias//"challengeQualified"
        
        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                // Sonu:- Check Type to call share API
                switch type {
                case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
                    self?.apiShare(type: ShareType.AppShare.rawValue)
                    
                case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
                    self?.apiShare(type: ShareType.FeedShare.rawValue)
                    
                case DeeplinkType.gameShared.rawValue :
                    self?.apiShare(type: ShareType.GameShare.rawValue)
                    
                default:
                    break
                }
                
                var isTxtNeeded = txt != nil ? txt + "\n" : ""
              //  self?.openShareSheet(url : isTxtNeeded + url! )
                isTxtNeeded = ""
                
                debugPrint("alias:- ",^url)
            }
        }
    }
    
    
    
    func openShareSheet(url : String) {
        
        //set up activity view controller
        let feedToShare = [url]
        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = ez.topMostVC?.view // so that iPads won't crash
        
        // exclude some activity types from the list (optional)
        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook]
        
        ez.runThisInMainThread {
            // present the view controller
            ez.topMostVC?.present(activityViewController, animated: true, completion: nil)
        }
    }
    
    //MARK:- API Share // Sonu
    func apiShare(type: String) {
        
//        if Utility.shared.guestLogin() {
//            return
//        }
        
        APIManager.shared.request(with: LoginEndpoint.updateShares(type: type), completion:  { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                print(responseValue)
               
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
    func getShareMessage(title:String?,date:String?,time:String,type:String)-> String{
        
        if type == "tryout"{
            let msg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎"
            let engMsg = "Don't miss this chance ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date and Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
            
            return L102Language.isRTL ? msg : engMsg
        }
        
        let msg = "جاهز لمباراة رهيبة ؟ 🔥\n اسم التمرين: \(^title) \n التاريخ والوقت : \(^date) \(^time) \n  اضغط على الرابط للتفاصيل !\nقرنتافاي لعبك ‼️"
        let engMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date and Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        return L102Language.isRTL ? msg : engMsg
    }
    
    func getInviteShareMessage(title:String?,date:String?,time:String,url:String)-> String{
        
        let msg = "جاهز لمباراة رهيبة ؟ 🔥\n اسم التمرين: \(^title) \n التاريخ والوقت : \(^date) \(^time) \n  اضغط على الرابط للتفاصيل !\nقرنتافاي لعبك ‼️\nورينا اذا عندك قرنتا 🔥\n\(^url)"
        
        let engMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date and Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️ \nShow us your Grinta 🔥\n\(^url)"
        
        return L102Language.isRTL ? msg : engMsg
    }
    
}
//TO DO MANPREET
