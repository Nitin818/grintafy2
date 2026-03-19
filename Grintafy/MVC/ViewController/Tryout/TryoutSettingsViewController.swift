//
//  TryoutSettingsViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 23/03/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import IBAnimatable
import EZSwiftExtensions

struct TryoutSetting:Codable{
    
    let ageType:String?
    let yob:[String]?
    let disableChat:Bool?
    let dob:String?
    let nationality:String?
    let location:Bool?
    let height:Bool?
    let weight:Bool?
    let profilePic:Bool?
    let idCard:Bool?
//    let videos:Joi.number(),
    let autoJoin:Bool?
    let showPlayers:Bool?
    let chatWithClub:Bool?
    let chatWithSupport:Bool?
    let joinStartDate:Double?
    let joinEndDate:Double?
    let joinMessage:String?
    let gender:String?
    let teams:Bool?
    
}

class TryoutSettingsViewController: TryoutBaseViewController {

    enum ENUM_TRYOUT_REQUIRED_INFO:Int{
        case height = 0
        case weight
        case previousPlayedFor
        case playerImage
        case nationalId
    }
    
    @IBOutlet weak var switchPremium: UISwitchCustom!
    @IBOutlet weak var switchCallsEnabled: UISwitchCustom!
    @IBOutlet var btnCollectionParticipantChat: [UIButton]!
    @IBOutlet weak var stackViewAutoamaticJoin: UIStackView!
    @IBOutlet weak var viewParticipantChat: UIView!
    @IBOutlet weak var btnPost: UIButton!
    @IBOutlet weak var btnGoToInvite: UIButton!
    @IBOutlet weak var textViewAutomaticMessage: GrowingTextView!
    @IBOutlet weak var btnJoinEndTime: UIButtonPicker!
    @IBOutlet weak var btnJoinEndDate: UIButtonPicker!
    @IBOutlet weak var btnJoinStartTime: UIButtonPicker!
    @IBOutlet weak var btnJoinStartDate: UIButtonPicker!
    @IBOutlet var btnCollectionMessages: [UIButton]!
    @IBOutlet weak var btnAllowToSee: UIButton!
    @IBOutlet var btnCollectionPlayerAcceptance: [UIButton]!
    @IBOutlet weak var textFieldNoOfVideos: AnimatableTextField!
    @IBOutlet var btnCollectionRequiredInfo: [UIButton]!
    @IBOutlet weak var switchEnableLocation: UISwitchCustom!
    @IBOutlet weak var switchPrivate: UISwitchCustom!
    @IBOutlet weak var labelTryoutSetting: UILabel!
    @IBOutlet weak var lblPrTryout: UILabel!
    @IBOutlet weak var lblEnCalls: UILabel!
    @IBOutlet weak var lblGrintPlusUsrs: UILabel!
    
    var nearByInviteCreate = false
    var choosenDate:String?
    var choosenTime:String?
    var selectedJoinStartDate:Date?{
        didSet{
            if let startDate = self.selectedJoinStartDate,let endDate = self.selectedJoinEndDate{
                
                if (startDate > endDate){
                    
                    self.selectedJoinEndDate = nil
                    
                }
            }
            
            if selectedJoinStartDate == nil {
                
                self.btnJoinStartDate.setTitle("Start Date", for: .normal)
                self.btnJoinStartTime.setTitle("Start Time", for: .normal)

                                
            } else{
                let dateString = selectedJoinStartDate?.dateToString(format: "dd MMMM, yyyy")
                self.btnJoinStartDate.setTitle(dateString, for: .normal)
                self.btnJoinStartTime.setTitle(^selectedJoinStartDate?.dateToString(format: "h:mm a").lowercased(), for: .normal)
                
            }
        }
    }
    var selectedJoinEndDate:Date?{
        didSet{
            
            if selectedJoinEndDate == nil {
                
                self.btnJoinEndDate.setTitle("End Date", for: .normal)
                self.btnJoinEndTime.setTitle("End Time", for: .normal)
                                
            } else{
                let dateString = selectedJoinEndDate?.dateToString(format: "dd MMMM, yyyy")
                self.btnJoinEndDate.setTitle(dateString, for: .normal)
                self.btnJoinEndTime.setTitle(^selectedJoinEndDate?.dateToString(format: "h:mm a").lowercased(), for: .normal)
                
            }
        }
    }
    var isSTCPaySelected = false{
        didSet{
       
            
//            standbyView?.isHidden = isSTCPaySelected
//            isStandy?.isOn = !isSTCPaySelected
//            isStandy?.isUserInteractionEnabled = !isSTCPaySelected
//            isStandy?.backgroundColor = isSTCPaySelected ? UIColor.lightGray : UIColor(hexString: "F03030")
                      
        }
    }
    
    var gameDetailModel : GameDetailData?
 
    var isGameEdit:Bool = false

    var isStcGameEdit:Bool{
        return isGameEdit && self.gameDetailModel?.paymentType == "stcPay"
    }
    var gameId:String?
    var isAnyPlayerJoined = false
    var createPickupGamesModal:CreatePickupGamesModal?
    var isFromDiscover:Bool = false
    var isFromMyGamePlaceHolder:Bool = false
    var isFromMyBooking:Bool = false
    var countryCodeSelectedOfField:String? = nil
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if self.view.frame.origin.y == 0 {
            if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                self.view.frame.origin.y -= keyboardSize.height / 2 // Or fixed value
            }
        }
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Keyboard observers
           NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
           NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        
        setupTheme()
        setDefaultData()
        
        
        if (isGameEdit){
            
            btnGoToInvite.isHidden = true
            btnPost.setTitle("Save".localized, for: .normal)
            
        }
    }
    
    func setupTheme(){
        
        
        textViewAutomaticMessage?.placeholder = "Enter message here".localized
        if isGameEdit{
            lblTitle?.text = "Edit Tryout".localized
        }
        textViewAutomaticMessage.placeholderColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        textViewAutomaticMessage.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textViewAutomaticMessage.textAlignment = L102Language.isRTL ? .right : .left
        
        self.btnJoinEndTime.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new, for: .normal)
        self.btnJoinEndDate.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new, for: .normal)
        self.btnJoinStartTime.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new, for: .normal)
        self.btnJoinStartDate.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new, for: .normal)
    }
    
    func setDefaultData(){
        
        stackViewAutoamaticJoin.isHidden = !isSTCPaySelected
        
        btnCollectionRequiredInfo.forEach { (btn) in
            
            switch (ENUM_TRYOUT_REQUIRED_INFO.init(rawValue: btn.tag) ?? .height){
            
            case .height:
                
                btn.isSelected = ^gameDetailModel?.settings?.height
                
            case .weight:
                
                btn.isSelected = ^gameDetailModel?.settings?.weight
                
            case .previousPlayedFor:
                
                btn.isSelected = ^gameDetailModel?.settings?.playedFor
                
            case .playerImage:
                
                btn.isSelected = ^gameDetailModel?.settings?.profilePic
                
            case .nationalId:
                
                btn.isSelected = ^gameDetailModel?.settings?.idCard
                
                
            }
            
        }
        
        switchPremium.isOn = ^gameDetailModel?.premium
        
        switchPrivate.isOn = ^gameDetailModel?.isPrivate
        
        if let btnPlayerAcceptance = btnCollectionPlayerAcceptance.filter({^gameDetailModel?.settings?.autoJoin ? $0.tag == 1  : $0.tag == 0}).first{
            
            didTapPlayerAcceptance(btnPlayerAcceptance)
            
        }
        
        btnAllowToSee.isSelected = ^gameDetailModel?.settings?.showPlayers
        
        if let btnSelectedMessageType = btnCollectionMessages.filter({^gameDetailModel?.settings?.chatWithClub ? $0.tag == 0 : $0.tag == 1}).first{
            
            didTapMessage(btnSelectedMessageType)
            
        }
        
        ^gameDetailModel?.settings?.disableChat ? didTapDisableParticipantToChat(btnCollectionParticipantChat.filter({$0.tag == 1}).first!) : didTapEnablePaticipantToChat(btnCollectionParticipantChat.filter({$0.tag == 0}).first!)
        
        self.selectedJoinStartDate = self.gameDetailModel?.settings?.joinStartDate?.stringToFullDateFormatForChat()
        self.selectedJoinEndDate = self.gameDetailModel?.settings?.joinEndDate?.stringToFullDateFormatForChat()
        
        textViewAutomaticMessage.text = self.gameDetailModel?.settings?.joinMessage

        switchCallsEnabled.isOn = ^self.gameDetailModel?.showContact
        
        btnCollectionRequiredInfo.forEach { btn in
            btn.isUserInteractionEnabled = !isAnyPlayerJoined
            btn.alpha = isAnyPlayerJoined ? 0.5 : 1.0
        }
        
        btnCollectionPlayerAcceptance.forEach { btn in
            btn.isUserInteractionEnabled = !isAnyPlayerJoined
            btn.alpha = isAnyPlayerJoined ? 0.5 : 1.0
        }
        
        if let buttonIdCard = btnCollectionRequiredInfo.filter({$0.tag == ENUM_TRYOUT_REQUIRED_INFO.nationalId.rawValue}).first{
            
            var isDefaultSelected = (countryCodeSelectedOfField == "ZA")
            
            if (isDefaultSelected){
                
                buttonIdCard.isUserInteractionEnabled = !(isDefaultSelected)
                buttonIdCard.isSelected = isDefaultSelected
            }
        }
        
        labelTryoutSetting.text = "tryout.tryoutSetting".localized
        
        if L102Language.isRTL {
            lblPrTryout.textAlignment = .right
            lblEnCalls.textAlignment = .right
            lblGrintPlusUsrs.textAlignment = .right
            
        }else{
            lblPrTryout.textAlignment = .left
            lblEnCalls.textAlignment = .left
            lblGrintPlusUsrs.textAlignment = .left
        }
    }

    @IBAction func didTapDisableParticipantToChat(_ sender: UIButton) {
        
        if sender.isSelected{
            return
        }
        
        btnCollectionParticipantChat.forEach { (btn) in
            btn.isSelected = btn.tag == 1
        }
        
        btnCollectionMessages.forEach { (btn) in
            btn.isSelected = btn.tag == 0
        }
    }
    
    @IBAction func didTapEnablePaticipantToChat(_ sender: UIButton) {
        
        if sender.isSelected{
            return
        }
        
        btnCollectionParticipantChat.forEach { (btn) in
            btn.isSelected = btn.tag == 0
        }
        
        btnCollectionMessages.forEach { (btn) in
            btn.isSelected = btn.tag == 0
        }
    }
    
    @IBAction func didTapGoToInvite(_ sender: UIButton) {
        
        apiCreatePickupGames(true)
    }
    
    @IBAction func didTapRequiredInfo(_ sender: UIButton) {
        
        sender.isSelected = !sender.isSelected
        
    }
    
    @IBAction func didTapPlayerAcceptance(_ sender: UIButton) {
        
        if sender.isSelected{
            return
        }
        
        btnCollectionPlayerAcceptance.forEach { (btn) in
            btn.isSelected = btn == sender
        }
    }
    
    @IBAction func didTapAllowToSee(_ sender: UIButton) {
        
        sender.isSelected = !sender.isSelected
    }
    
    @IBAction func didTapMessage(_ sender: UIButton) {
        
        if sender.isSelected{
            return
        }
        
        btnCollectionMessages.forEach { (btn) in
            btn.isSelected = sender == btn
        }
        
        if (sender.tag == 0){
            
//            viewParticipantChat.isHidden = false
            
            btnCollectionParticipantChat.forEach { (btn) in
                btn.isSelected = btn.tag == 0
            }
                        
        }else{
            
            btnCollectionParticipantChat.forEach { (btn) in
                btn.isSelected = false
            }
//            viewParticipantChat.isHidden = true
        }
        
    }
    
    @IBAction func didTapJoinDurationStartDate(_ sender: Any) {
    
        let maxDate = (^self.choosenDate + " " + ^self.choosenTime).stringToDateWithFormat(format: "yyyy-MM-dd h:mm a")
        
        DatePickerDialog(showCancelButton: true).show("Chosse date and time".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: Date(), maximumDate: maxDate, datePickerMode: .dateAndTime , lastText: self.btnJoinStartDate.currentTitle) { (date) in
            
            if (date != nil) {
                
                self.selectedJoinStartDate = date
                
            }
            
        }
    }
    
    @IBAction func didTapJoinDurationEndDate(_ sender: Any) {
       
        let maxDate = (^self.choosenDate + " " + ^self.choosenTime).stringToDateWithFormat(format: "yyyy-MM-dd h:mm a")
       
        DatePickerDialog(showCancelButton: true).show("Chosse date and time".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: self.selectedJoinStartDate, maximumDate: maxDate, datePickerMode: .dateAndTime , lastText: self.btnJoinStartDate.currentTitle) { (date) in
          
            if (date != nil){
                self.selectedJoinEndDate = date
            }
           
        }
    }
    
    @IBAction func didTapPost(_ sender: UIButton) {
        
        apiCreatePickupGames(false)
        
    }
    
    func apiCreatePickupGames(_ isGotoInvite:Bool = false) {
       
        if (self.selectedJoinEndDate == nil){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select End date", type: .info)

            return
        }
        
        btnPost.isUserInteractionEnabled = false
        
        let clubAllowChat = btnCollectionMessages.filter({$0.tag == 0}).first?.isSelected
        let disableChat = ^btnCollectionParticipantChat.filter({$0.tag == 1}).first?.isSelected
        let height = btnCollectionRequiredInfo.filter({$0.tag == ENUM_TRYOUT_REQUIRED_INFO.height.rawValue}).first?.isSelected
        let weight = btnCollectionRequiredInfo.filter({$0.tag == ENUM_TRYOUT_REQUIRED_INFO.weight.rawValue}).first?.isSelected
        let playedFor = btnCollectionRequiredInfo.filter({$0.tag == ENUM_TRYOUT_REQUIRED_INFO.previousPlayedFor.rawValue}).first?.isSelected
        let playerImage = btnCollectionRequiredInfo.filter({$0.tag == ENUM_TRYOUT_REQUIRED_INFO.playerImage.rawValue}).first?.isSelected
        let idCard = btnCollectionRequiredInfo.filter({$0.tag == ENUM_TRYOUT_REQUIRED_INFO.nationalId.rawValue}).first?.isSelected
        let autoJoin = btnCollectionPlayerAcceptance.filter({$0.tag == 1}).first?.isSelected
        let showPlayers = btnAllowToSee.isSelected
        let switchIsCallsEnabled = ((self.switchCallsEnabled.isOn) ? "true" : "false")

        
        let settings = TryoutSetting(ageType: nil, yob: nil, disableChat: ^clubAllowChat ? disableChat : nil, dob: nil, nationality: nil, location: nil, height: height, weight: weight, profilePic: playerImage, idCard: idCard, autoJoin: autoJoin, showPlayers: showPlayers, chatWithClub: clubAllowChat, chatWithSupport: ^clubAllowChat == false, joinStartDate: ^selectedJoinStartDate?.millisecondsSince1970, joinEndDate: ^selectedJoinEndDate?.millisecondsSince1970, joinMessage: textViewAutomaticMessage.text.isEmpty ? nil : textViewAutomaticMessage.text, gender: nil,teams: playedFor)
        
        var jsonSettings:String?
        do {
            let encodedData = try JSONEncoder().encode(settings)
            jsonSettings = String(data: encodedData,
                                  encoding: .utf8)
        }catch let error{
            debugPrint(error)
        }
        
        
        APIManager.shared.request(with: GameEndPoint.createPickupGames(title: nil, date: nil, time: nil , lat: nil, lng: nil, address: nil, fieldId: nil, isPrivate: switchPrivate.isOn ? "true" : "false", description: nil, price: nil, minAge: nil, maxAge: nil, fieldType: nil , matchType: nil, playersNeeded: nil, position: nil , coverPic: nil , duration : nil , _id : gameDetailModel?._id , offset: nil, standByEnabled: nil, currencyId: nil, showContact: switchIsCallsEnabled, paymentType: nil, enableGLive: nil, disableGLive: nil, settings: jsonSettings, pinned: nil, premium: switchPremium.isOn,fieldSize: nil,gameType: nil, captainVsCaptain: "false"), completion:  { [weak self] (response) in
           
           self?.btnPost.isUserInteractionEnabled = true
           
           switch response {
           
           case .success(let responseValue):
               
               GIFLoader.shared.hideGIFLoaderXib()
               
               guard let response = responseValue  as? CreatePickupGamesModal else {return}
               guard let model = response.data else {return}
               
               guard let isGameEdit = self?.isGameEdit else {return}
               
               // Post Notification to refresh MyGame Screen
               NotificationCenter.default.post(name: .refreshMyGameScreen , object: nil , userInfo: nil)
               
               self?.gameId = ^model._id
               
               if isGameEdit {
                   
                   /*if self?.isFromDiscover == true {
                       guard let vcs = self?.navigationController?.viewControllers else {
                           self?.navigationController?.popViewController(animated: true)
                           return
                       }
                       for v in vcs {
                           if v is DiscoverFieldsGamesViewController {
                               
                               if let vc = v as? DiscoverFieldsGamesViewController {
                                   vc.gamesVc.apiGameListCallWithRouter()
                               }
                               
                               self?.navigationController?.popToViewController(v, animated: true)
                            self?.openSuccessOfEdit()
                           }
                       }
                   } else {
                       self?.popVC(to: LMRootViewController.self)
                    self?.openSuccessOfEdit()
                   }*/
                   
                   

                   if self?.isFromDiscover == true {

                       if let nav = self?.navigationController {

                           // 🔹 PUSH FLOW
                           if let targetVC = nav.viewControllers.first(
                               where: { $0 is DiscoverFieldsGamesViewController }
                           ) as? DiscoverFieldsGamesViewController {

                               targetVC.gamesVc.apiGameListCallWithRouter()

                               self?.dismissAllAndExecute {
                                   nav.popToViewController(targetVC, animated: true)
                                   self?.openSuccessOfEdit()
                               }

                           } else {

                               self?.dismissAllAndExecute {
                                   nav.popViewController(animated: true)
                                   self?.openSuccessOfEdit()
                               }
                           }

                       } else {

                           // 🔹 PRESENT FLOW
                           self?.dismissAllAndExecute {
                               self?.openSuccessOfEdit()
                           }
                       }

                   } else {

                       if let nav = self?.navigationController {

                           // 🔹 PUSH FLOW → ROOT
                           self?.dismissAllAndExecute {
                               nav.popToRootViewController(animated: true)
                               self?.openSuccessOfEdit()
                           }

                       } else {

                           // 🔹 PRESENT FLOW
                           self?.dismissAllAndExecute {
                               self?.openSuccessOfEdit()
                           }
                       }
                   }

                   
                   
               } else {
                    self?.invitePeopleFlow(fieldData: response, invitePeople: isGotoInvite,gameData: response.data2)
               }
           case.failure(let str, _):
               Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
           }
       }, loader: true)
       
   }
    
    func dismissAllAndExecute(_ completion: @escaping () -> Void) {
        if let rootVC = getRootViewController() {
            rootVC.dismiss(animated: true, completion: completion)
        } else {
            completion()
        }
    }
    
    func openSuccessOfEdit(){
        
        ez.runThisAfterDelay(seconds: 1.5 , after: {
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = ^self.gameDetailModel?.tryOut ? .editTryoutPopup : .editGamePopup
            ez.topMostVC?.presentVC(vc)
        })
    }
    
    //MARK: - Invite People Flow
    func invitePeopleFlow(fieldData response: CreatePickupGamesModal, invitePeople:Bool,gameData:GameDetailData?) {
        
        guard let model = response.data else { return }
        
        if invitePeople {
            
            if let id = model._id {
                self.gameId = id
            }
            let vc = StoryboardScene.CreateGame.invitePlayersTOViewController.instantiate()
            vc.gameData = ((gameId : model._id , thumbnailURL : model.coverPic?.thumbnail))
            vc.createPickupModal = response.data
            vc.gameDetailData = gameData
            vc.inviteData = (title :  response.data?.title , date : response.data?.date , time : response.data?.time)
            vc.isFromGamePickUp = true
            vc.isFromSettings = true
            vc.isFromDiscover = self.isFromDiscover
            vc.isFromMyGamePlaceHolder = self.isFromMyGamePlaceHolder
            vc.isFromMyBooking = self.isFromMyBooking
            vc.comeFrom = .addTryout
            vc.isGameEdit = self.isGameEdit
            vc.nearByInvite = nearByInviteCreate
//            let vc = StoryboardScene.PickupGame.invitePlayerViewController.instantiate()
//            vc.gameData = ((gameId : model._id , thumbnailURL : model.coverPic?.thumbnail))
//            vc.createPickupModal = response.data
//            vc.inviteData = (title :  response.data?.title , date : response.data?.date , time : response.data?.time)
//            vc.isFromGamePickUp = true
//            vc.isFromSettings = true
//            vc.isFromDiscover = self.isFromDiscover
//            vc.isFromMyGamePlaceHolder = self.isFromMyGamePlaceHolder
//            vc.isFromMyBooking = self.isFromMyBooking
            vc.clouserBack = {[self] value in
                if value == true{
                    nearByInviteCreate = true
                }
            }
            //self.pushVC(vc)
            
            self.presentVC(vc)
            
        } else {
            
            goToBackAfterPost(gameData: gameData)
            
        }
    }
    
    func getRootViewController() -> UIViewController? {
        if #available(iOS 13.0, *) {
            return UIApplication.shared
                .connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .flatMap { $0.windows }
                .first { $0.isKeyWindow }?
                .rootViewController
        } else {
            return UIApplication.shared.keyWindow?.rootViewController
        }
    }
    
    func dismissAllPresented(_ completion: @escaping () -> Void) {
        if let rootVC = getRootViewController() {
            rootVC.dismiss(animated: true, completion: completion)
        } else {
            completion()
        }
    }
   
    func goToBackAfterPost(gameData:GameDetailData?) {
       
     /*  if self.isFromMyGamePlaceHolder == false {
           
           let viewControllers: [UIViewController] = (self.navigationController!.viewControllers) as [UIViewController];
           
           _ = self.navigationController!.popToViewController(viewControllers[viewControllers.count - (isFromMyBooking ? 4 : 3)], animated: true);
           
       } else {
           
           if self.navigationController?.isModal == true {
               self.navigationController?.dismiss(animated: false, completion: nil)
           }
           self.popVC(to: LMRootViewController.self)
       }*/
        
        if self.isFromMyGamePlaceHolder == false {

            if let nav = self.navigationController {

                let vcs = nav.viewControllers
                let popIndex = vcs.count - (isFromMyBooking ? 4 : 3)

                // 🔹 DISMISS ALL PRESENTED FIRST
                dismissAllPresented {

                    if popIndex >= 0 && popIndex < vcs.count {
                        nav.popToViewController(vcs[popIndex], animated: true)
                    } else {
                        nav.popViewController(animated: true)
                    }
                }

            } else {

                // 🔹 PRESENT FLOW ONLY
                dismissAllPresented { }
            }

        } else {

            // 🔹 ALWAYS DISMISS ALL → GO TO ROOT
            dismissAllPresented {

                if let nav = self.navigationController {
                    nav.popToRootViewController(animated: true)
                }
            }
        }


       
       ez.runThisAfterDelay(seconds: 1.5 , after: {
        
//           let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//           vc.popUpType = .CreateGamePopUp
//           ez.topMostVC?.presentVC(vc)
           let vc = StoryboardScene.CreateGame.gameCreationSuccessViewController.instantiate()
           vc.comeFrom = .addTryout
           vc.gameDetailData = gameData
           ez.topMostVC?.presentVC(vc)
        
       })
       
   }
}
