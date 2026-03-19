//
//  CreateGameSettingsViewController.swift
//  Grintafy
//
//  Created by admin on 18/05/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class CreateGameSettingsViewController: BaseViewController {
    
    @IBOutlet weak var switchPinGame: UISwitchCustom!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblJoinedErrorMessage: UILabel!
    @IBOutlet weak var lblGenderError: UILabel!
    @IBOutlet weak var textFieldGender: TextFieldDropDown!
    @IBOutlet weak var standbyView: UIStackView!
    @IBOutlet weak var isStandy: UISwitchCustom!
    @IBOutlet weak var btnPost: UIButton!

    @IBOutlet weak var viewPlayerPositions: JCTagListView!
    @IBOutlet weak var constraintViewPlayerPositionHeight: NSLayoutConstraint!
    @IBOutlet weak var lblSelectedAgeRange: UILabel!

    @IBOutlet weak var sliderAge: RangeSeekSlider!

    @IBOutlet weak var switchIsCallsEnabled: UISwitch!
    @IBOutlet weak var switchIsPrivate: UISwitch!

    @IBOutlet weak var btnGoToInvite: UIButton!
    
    var isSTCPaySelected = false{
        didSet{
       
            
            standbyView?.isHidden = isSTCPaySelected
            isStandy?.isOn = !isSTCPaySelected
            isStandy?.isUserInteractionEnabled = !isSTCPaySelected
//            isStandy?.backgroundColor = isSTCPaySelected ? UIColor.lightGray : UIColor(hexString: "F03030")
                      
        }
    }
    
    var gameDetailModel : GameDetailModel?
    var arrTags = [LanguageHandlerString]()
    var selectedTags = [LanguageHandlerString]()
    var layout = JCCollectionViewTagFlowLayout()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var pickerView = UIPickerView()
    var arrayGender = [LanguageHandlerString(ar: "Both".localized, en: "Both".localized),LanguageHandlerString(ar: "Male".localized, en: "Male".localized),LanguageHandlerString(ar: "Female".localized, en: "Female".localized)]
    var isGameEdit:Bool = false
    var minAge : Int = 8
    var maxAge : Int = 60
    var isStcGameEdit:Bool{
        return isGameEdit && self.gameDetailModel?.data?.paymentType == "stcPay"
    }
    var gameId:String?
    var isAnyPlayerJoined = false
    var createPickupGamesModal:CreatePickupGamesModal?
    var isFromDiscover:Bool = false
    var isFromMyGamePlaceHolder:Bool = false
    var isFromMyBooking:Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()

        
        initialSetup()
     
        setDefaultData()
       
        // Do any additional setup after loading the view.
    }
    
  
    
    func initialSetup(){
        
        switchPinGame.superview?.isHidden = UserSingleton.shared.isGrintafyPlusAvail == false
        
//        if (UserSingleton.shared.canPinGame){
//            switchPinGame.superview?.isHidden = true
//        }else{
//            switchPinGame.superview?.isHidden = UserSingleton.shared.isGrintafyPlus == false
//        }
                
        lblTitle?.text = isGameEdit ? "Edit Game".localized : "Create Game".localized
        
        setupTheme()
        
        if (sliderAge?.handleImage != nil){
            
            if (^sliderAge?.handleImage?.isEqualToImage(UIImage(named: "ic_holder")!)){
                
                sliderAge?.handleImage = AppMode.isDarkMode ? UIImage(named: "ic_holder") : UIImage(named: "ic_holder1")
                
            }
        }
        
        sliderAge?.delegate = self
        
        if (isGameEdit){
            btnGoToInvite.isHidden = true
            btnPost.setTitle("Save".localized, for: .normal)
        }
        
    }
    
//    func setPrefilledData(){
//
//        self.isStandy?.isOn = /gameDetailModel?.data?.standByEnable
//        standbyView.isHidden = isSTCPaySelected
//        isStandy?.isUserInteractionEnabled = !isSTCPaySelected
//        self.viewPlayerPositions.isRTL = L102Language.isRTL
//        self.switchIsCallsEnabled?.isOn = /self.gameDetailModel?.data?.showContact
//        if let value = self.gameDetailModel?.data?.isPrivate {
////            self.isPrivate = value ? "true" : "false"
//            self.switchIsPrivate?.setOn(value, animated: false)
//        }
//        self.isStandy?.isOn = /gameDetailModel?.data?.standByEnable
//
//        sliderAge?.isUserInteractionEnabled = !isAnyPlayerJoined
//        sliderAge?.alpha = isAnyPlayerJoined ? 0.3 : 1
//        lblJoinedErrorMessage?.isHidden = !isAnyPlayerJoined
//        textFieldGender.text = self.gameDetailModel?.data?.gender ?? (L102Language.isRTL ? arrayGender[0].ar : arrayGender[0].en)
//
//        self.setPreFilledAge(minAge: /self.gameDetailModel?.data?.minAge , maxAge: /self.gameDetailModel?.data?.maxAge)
//
//        setTagViewValues(arr: self.arrTags)
//
//    }
    
    func setDefaultData(){
        
        switchPinGame.isOn = ^createPickupGamesModal?.data2?.pinned
        
        switchIsPrivate.isOn = ^createPickupGamesModal?.data?.isPrivate
        isStandy.isOn = (!isSTCPaySelected && ^createPickupGamesModal?.data?.standByEnabled)
        standbyView.isHidden = isSTCPaySelected
        isStandy?.isUserInteractionEnabled = !isSTCPaySelected
        switchIsCallsEnabled.isOn = ^createPickupGamesModal?.data?.showContact
        textFieldGender.text = ^createPickupGamesModal?.data?.settings?.gender?.lowercased() == "mixed" ? "Both".localized :  ^createPickupGamesModal?.data?.settings?.gender?.capitalizedFirst().localized
        self.setPreFilledAge(minAge: ^createPickupGamesModal?.data?.minAge , maxAge: ^createPickupGamesModal?.data?.maxAge)
        
        sliderAge?.isUserInteractionEnabled = !isAnyPlayerJoined
        sliderAge?.alpha = isAnyPlayerJoined ? 0.3 : 1
        lblJoinedErrorMessage?.isHidden = !isAnyPlayerJoined
        
        setTagViewValues(arr: self.arrTags)
    
    }
    
    func setPreFilledAge (minAge : Int , maxAge : Int) {
        
        self.minAge = minAge
        self.maxAge = maxAge
        
        lblSelectedAgeRange?.text = L102Language.isRTL ? "\(maxAge) - \(minAge)" : "\(minAge) - \(maxAge)"
        
        
        sliderAge?.selectedMinValue = CGFloat(minAge)
        sliderAge?.selectedMaxValue = CGFloat(maxAge)
        sliderAge?.refresh()
    }
    
    func setupTheme(){
        
        viewPlayerPositions.tagTextColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions.tagStrokeColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions.tagSelectedBackgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        viewPlayerPositions.tagSelectedTextColor = AppMode.isDarkMode ? UIColor.black : UIColor.white
        
        textFieldGender.textAlignment = L102Language.isRTL ? .left : .right
    }
    
    func setTagViewValues(arr : [LanguageHandlerString]?) {
        
        guard let arrayTags = arr else {return}
        let arrForHieght = arrayTags.map{return $0.ar!}
        
        self.viewPlayerPositions?.tags = NSMutableArray(array : arrayTags)
        if (arrayTags.count > 0){
        self.viewPlayerPositions?.selectedTags = NSMutableArray(array : [arrayTags[0]])
        }
        self.viewPlayerPositions.isRTL = L102Language.isRTL
        self.viewPlayerPositions?.tagTextFont = UIFont(name: HelperNames.fontBoldName.get(), size: 12)
        
        guard let arrTemp : [Float] = self.layout.calculateContentHeight(arrForHieght) as? Array else{return}
        
        ez.runThisInMainThread {
            
            self.constraintViewPlayerPositionHeight.constant = CGFloat(arrTemp[0]) + 50.0
            //            self.viewPlayerPositions.layoutIfNeeded()
            self.view.layoutIfNeeded()
        }
        
        // for Game Edit
        if createPickupGamesModal != nil {
            
            var selectedPositionList:[LanguageHandlerString] = []
            arr?.forEach({ (position) in
                
                if ^self.createPickupGamesModal?.data?.position?.contains(where: {$0._id == ^position._id}){
                    selectedPositionList.append(position)
                }
                
            })
            self.viewPlayerPositions?.selectedTags = NSMutableArray(array: selectedPositionList ?? [])
            
            self.selectedTags =  selectedPositionList//self.gameDetailModel?.data?.position ?? []
            
            self.viewPlayerPositions?.collectionView.reloadData()
            
            if (self.selectedTags.count == ^arr?.count - 1){
                
                actionPositionsAllClick()
                
            }
        }
        
        
        self.viewPlayerPositions.delegate = self
        self.viewPlayerPositions.collectionView.reloadData()
        
        self.viewPlayerPositions.setCompletionBlockWithSelected { [weak self] selectedPosition in
            let isAllButtonClick = selectedPosition == 0
            
            if isAllButtonClick{
                
                self?.actionPositionsAllClick()
                
            }else{
                
                self?.doLogicOnPositionTagsClick()
                
            }
        }
        
        
        
    }
    
    func actionPositionsAllClick(){
        
        self.viewPlayerPositions.selectedTags = NSMutableArray.init(array: [self.arrTags[0]])
        self.selectedTags = [(self.arrTags)[0]]
        self.viewPlayerPositions.collectionView.reloadData()
        
    }
    
    func doLogicOnPositionTagsClick(){
        
        self.selectedTags = viewPlayerPositions.selectedTags as? [LanguageHandlerString] ?? []
        
        let isNeedToSelectAll = selectedTags.filter({$0._id != "all_static"}).count == arrTags.count - 1
        
        if isNeedToSelectAll{
            
            self.viewPlayerPositions.selectedTags = NSMutableArray.init(array: [self.arrTags[0]])
            
        }else{
            
            self.viewPlayerPositions.selectedTags.remove(self.arrTags[0])
            
        }
        
        self.viewPlayerPositions.collectionView.reloadData()
        
    }
    
    
    //MARK:- Configure Picker View - For Match Type, Field Type , No Of Players Needed
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.tintColor = UIColor.clear
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
//        textField?.text = L102Language.isRTL ? array[0].ar : array[0].en
//        self.setFieldTypeId(id: array[0]._id)
        
//        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        pickerView.addKeyboardToolBar()
        textField?.addDoneOnKeyboardWithTarget(self, action: #selector(self.didDoneOnSelectGender(sender:)))
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
//            guard let item = item as? LanguageHandlerString else {return}
//            textField?.text = L102Language.isRTL ? item.ar : item.en
//            self?.setFieldTypeId(id: item._id)
        })
    }
    
    @objc func didDoneOnSelectGender(sender:UITextField) {
        
        let selectedRow = self.pickerView.selectedRow(inComponent: 0)
        
        let selectedGender = self.arrayGender[selectedRow]
        
        textFieldGender.resignFirstResponder()
        
        if selectedRow == 1 && ((^gameDetailModel?.data?.isFemaleJoined)){
            
//            lblGenderError.isHidden = false
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Players already joined, you cannot edit game gender".localized, type: .info)
            return
            
        }else if selectedRow == 2 && ^gameDetailModel?.data?.isMaleJoined{
            
//            lblGenderError.isHidden = false
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Players already joined, you cannot edit game gender".localized, type: .info)
            return
        }
        
        lblGenderError.isHidden = true
        textFieldGender.text = selectedGender.en
        
    }
    
    @IBAction func didTapSwitchPinGame(_ sender: UISwitch) {

        if ((UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .dreamer) && UserSingleton.shared.isGrintafyPlusAvail){
            
            sender.isOn = false

            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.pinGame
            ez.topMostVC?.present(vc, animated: false)
            return
            
        }
        
    }
    
    @IBAction func didTapGoToInvite(_ sender: UIButton) {
        
        apiCreatePickupGames(true)
    }
    
    @IBAction func didTapGender(_ sender: UIButton) {
        
        configurePickerViews(array: arrayGender, textField: textFieldGender)
        
    }
    
    @IBAction func didTapPost(_ sender: UIButton) {
        
        apiCreatePickupGames(false)
        
    }
    
    
    func apiCreatePickupGames(_ isGotoInvite:Bool = false) {
       
       btnPost.isUserInteractionEnabled = false
   
       var arrTagsId = self.selectedTags.map{return $0._id}
       arrTagsId.removeAll(where: {$0 == "all_static"})

       var allTagsId = self.arrTags.map{return $0._id}
       allTagsId.removeAll(where: {$0 == "all_static"})
       
        let arrTagsJson = convertArrayIntoJson(array: arrTagsId as? [String])
        let finalArrTags = arrTagsJson == "[]" ? convertArrayIntoJson(array: allTagsId as? [String]) : arrTagsJson
       
        let privateGame:String = ((switchIsPrivate.isOn ) ? "true" : "false")
        let minAge1 = self.minAge
        let maxAge1 = self.maxAge
        let standBy = ((isSTCPaySelected ? false : isStandy.isOn))
        let switchIsCallsEnabled = ((self.switchIsCallsEnabled.isOn) ? "true" : "false")
        
        
        
        let genderSelected = ^textFieldGender.text?.localized == "Both".localized ? "mixed" : ^textFieldGender.text?.localized == "Male".localized ? "male" : "female"
        
        let settings = Settings(gender:genderSelected, yob: nil)
           
       var jsonSettings:String?
       do {
           let encodedData = try JSONEncoder().encode(settings)
           jsonSettings = String(data: encodedData,
                                     encoding: .utf8)
       }catch let error{
           debugPrint(error)
       }
       
       
        APIManager.shared.request(with: GameEndPoint.createPickupGames(title: nil, date: nil, time: nil , lat: nil, lng: nil, address: nil, fieldId: nil, isPrivate: privateGame, description: nil, price: nil, minAge: Double(minAge1), maxAge: Double(maxAge1), fieldType: nil , matchType: nil, playersNeeded: nil, position: finalArrTags , coverPic: nil , duration : nil , _id : createPickupGamesModal?.data?._id , offset: nil, standByEnabled: standBy, currencyId: nil, showContact: switchIsCallsEnabled, paymentType: nil, enableGLive: nil, disableGLive: nil, settings: jsonSettings, pinned: switchPinGame.isOn, premium: nil,fieldSize: nil,gameType: nil, captainVsCaptain: "false"), completion:  { [weak self] (response) in
           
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
                   
                   if self?.isFromDiscover == true {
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
                   }
               } else {
                   
                    self?.invitePeopleFlow(fieldData: response, invitePeople: isGotoInvite)
                 
               }
           case.failure(let str, let _):
               Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
           }
       }, loader: true)
       
   }
    
    
    func openSuccessOfEdit(){
        
        ez.runThisAfterDelay(seconds: 1.5 , after: {
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = ^self.gameDetailModel?.data?.tryOut ? .editTryoutPopup : .editGamePopup
            ez.topMostVC?.presentVC(vc)
        })
    }
    
    //MARK: - Invite People Flow
    func invitePeopleFlow(fieldData response: CreatePickupGamesModal, invitePeople:Bool) {
        
        guard let model = response.data else { return }
        
        if invitePeople {
            
            if let id = model._id {
                self.gameId = id
            }
            
            let vc = StoryboardScene.PickupGame.invitePlayerViewController.instantiate()
            vc.gameData = ((gameId : model._id , thumbnailURL : model.coverPic?.thumbnail))
            vc.createPickupModal = response.data
            vc.inviteData = (title :  response.data?.title , date : response.data?.date , time : response.data?.time)
            vc.isFromGamePickUp = true
            vc.isFromSettings = true
            vc.isFromDiscover = self.isFromDiscover
            vc.isFromMyGamePlaceHolder = self.isFromMyGamePlaceHolder
            vc.isFromMyBooking = self.isFromMyBooking
            
            self.pushVC(vc)
            
        } else {
            
            goToBackAfterPost()
            
        }
    }
   
    func goToBackAfterPost(){
       
       if self.isFromMyGamePlaceHolder == false {
           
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

//MARK:- Delegates
extension CreateGameSettingsViewController: reloadTagRowDelegate{
    
    func getSelectedArr(_ selectedArr: [Any]!) {
        
        selectedTags = selectedArr as? [LanguageHandlerString] ?? []
     
    }

}
extension CreateGameSettingsViewController: RangeSeekSliderDelegate {
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        self.maxAge = Int(maxValue)
        self.minAge = Int(minValue)
        lblSelectedAgeRange?.text =  L102Language.isRTL == true ? "\(self.maxAge) - \(self.minAge)": "\(self.minAge) - \(self.maxAge)"
    }
}



