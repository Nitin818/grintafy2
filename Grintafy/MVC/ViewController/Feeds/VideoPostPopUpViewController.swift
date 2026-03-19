//
//  VideoPostPopUpViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 08/08/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit



class VideoPostPopUpViewController: UIViewController {
    
    //MARK:-OUTLETS
    @IBOutlet weak var textFieldIdCard: UITextField!
    @IBOutlet weak var textFieldHeight: UITextField!
    @IBOutlet weak var textFieldWeight: UITextField!
    @IBOutlet weak var btnPlayedFor: UIButton!
    @IBOutlet weak var btnPlayerImage: UIButton!
    @IBOutlet weak var stackPlayedFor: UIStackView!
    @IBOutlet weak var stackViewPlayerImage: UIStackView!
    @IBOutlet weak var stackViewIdCard: UIStackView!
    @IBOutlet weak var stackViewHeight: UIStackView!
    @IBOutlet weak var stackViewWeight: UIStackView!
    @IBOutlet weak var btnInfo: UIButton!
    @IBOutlet weak var btnUpload: UIButton!
    
    
    var profileModel:Profilemodel?
    var gameData:GameDetailModel?
    //MARK:- PROPERTIES
    //    var totalVideoPosted:Int = 0{
    //        didSet{
    //            setData()
    //        }
    //    }
    var blockJoinTryout:(()->())? = nil
    
    //    func setUpTheme() {
    //
    //        btnUpload.tintColor = .clear
    //        btnInfo.tintColor = .clear
    //
    //        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
    //
    //        btnUpload.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
    //        btnInfo.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
    //
    //    }
    //
    //MARK:- VIEW CONTROLLER LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //        setUpTheme()
        //        setData()
        
        
        
        btnPlayedFor.addTarget(self, action: #selector(self.didTapAddPlayedFor(sender:)), for: .touchUpInside)
        
        btnPlayerImage.addTarget(self, action: #selector(self.didTapAddPlayerImage(sender:)), for: .touchUpInside)
        
        setTheme()
        
        
        let isWeightRequired = ^gameData?.data?.settings?.weight
        let isHeightRequired = ^gameData?.data?.settings?.height
        let isIdCardRequired = ^gameData?.data?.settings?.idCard
        let isPlayerImageRequired = ^gameData?.data?.settings?.profilePic
        let isPlayedForRequired = ^gameData?.data?.settings?.playedFor
        
        //hiding not requiring element
        stackViewHeight.isHidden = !isHeightRequired
        stackViewWeight.isHidden = !isWeightRequired
        stackPlayedFor.isHidden = !isPlayedForRequired
        stackViewIdCard.isHidden = !isIdCardRequired
        stackViewPlayerImage.isHidden = !isPlayerImageRequired
        
        self.apiUserProfileData()
        
    }
    
    func setTheme(){
        
        textFieldWeight.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
        textFieldHeight.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
        textFieldIdCard.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
        textFieldWeight.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textFieldHeight.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textFieldIdCard.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        
        textFieldIdCard.placeholder = "--"
        textFieldWeight.placeholder = "--"
        textFieldHeight.placeholder = "--"
        textFieldIdCard.placeHolderColor2 = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textFieldHeight.placeHolderColor2 = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        textFieldWeight.placeHolderColor2 = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        
        
    }
    
    func setData(model:Profilemodel?){
        

        profileModel = model
        
        let playerData = UserSingleton.shared.loggedInUser?.data
        let info = model?.data?.info
        
        textFieldWeight?.text = [^info?.weight?.toString, "KG".localized].joined()
        textFieldHeight?.text = [^info?.height?.toString, "cm".localized].joined()
        
        textFieldIdCard.text = ^playerData?.tryOut?.idNo
        
        textFieldHeight.delegate = self
        textFieldWeight.delegate = self
        textFieldIdCard.delegate = self
        
        enableInteraction(isEnable: ^info?.weight == 0, view: stackViewWeight)
        enableInteraction(isEnable: ^info?.height == 0, view: stackViewHeight)
        enableInteraction(isEnable: ^(playerData?.tryOut?.idNo ?? "")?.isEmpty, view: stackViewIdCard)
        enableInteraction(isEnable: ^(info?.teams ?? [])?.isEmpty, view: stackPlayedFor)
        enableInteraction(isEnable: ^playerData?.profilePicURL?.original == "", view: stackViewPlayerImage)
        
        btnPlayedFor.setTitle(stackPlayedFor.isUserInteractionEnabled ? "Add".localized : "Added".localized, for: .normal)
        btnPlayerImage.setTitle(stackViewPlayerImage.isUserInteractionEnabled ? "Add".localized : "Added".localized, for: .normal)
    }
    
    func enableInteraction(isEnable:Bool,view:UIView){
        
        view.isUserInteractionEnabled = isEnable
        view.alpha = isEnable ? 1.0 : 0.5
        
    }
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        let touch: UITouch? = touches.first
        if touch?.view == self.view {
            //            closePopup()
            self.dismiss(animated: false, completion: nil)
        }
    }
    
    
    
    //    func setData(){
    //
    //        let userData = UserSingleton.shared.loggedInUser?.data
    //        let height = userData?.height
    //        let weight = userData?.weight
    //
    //        let infoButtonTitle = (/height == 0 || /weight == 0) ? "Complete your info".localized : "Info added".localized
    //
    //        btnInfo?.setTitle(infoButtonTitle, for: .normal)
    //
    //        let buttonTitle = totalVideoPosted == 0 ? "Upload video posts".localized : totalVideoPosted == 1 ? "Upload two more video posts".localized : totalVideoPosted == 2 ? "Only one left".localized : "Videos added".localized
    //
    //        btnUpload?.setTitle(buttonTitle, for: .normal)
    //
    //        btnInfo?.isUserInteractionEnabled = (/height == 0 || /weight == 0)
    //        btnUpload?.isUserInteractionEnabled = totalVideoPosted < 3
    //    }
    //
    //    //MARK:- BUTTON ACTIONS
    //    @IBAction func btnActionClose(_ sender: Any) {
    //
    //        self.dismiss(animated: false, completion: nil)
    //    }
    //
    //    @IBAction func didTapAddInfo(_ sender: UIButton) {
    //
    //        let navigationController = UINavigationController.init()
    //        navigationController.isNavigationBarHidden = true
    //        let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
    //        vc.isMyprofile = true
    //        vc.isFromTryout = true
    //        vc.scrolltoInfo = true
    //        vc.otherUserId = UserSingleton.shared.loggedInUser?.data?._id
    //        vc.modalPresentationStyle = .overFullScreen
    //        navigationController.viewControllers = [vc]
    //        navigationController.modalPresentationStyle = .overFullScreen
    //
    //        vc.blockReloadData = { [weak self] in
    //
    //            //            if isVideoUploaded{
    //            //
    //            //
    //            //            }
    //
    //            self?.blockReloadData?()
    //            //            self?.refreshGameDetails()
    //
    //        }
    //        self.navigationController?.pushViewController(vc, animated: true)
    //    }
    //
    //    @IBAction func didTapUploadPost(_ sender: UIButton) {
    //
    ////        self.dismiss(animated: false, completion: nil)
    //
    //        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
    //        vc.isFromJoinGame = true
    //        vc.blockPostCreated = { [weak self] (isVideoUploaded) in
    //
    ////            if isVideoUploaded{
    ////
    ////
    ////            }
    //
    //            self?.blockReloadData?()
    //            //            self?.refreshGameDetails()
    //
    //        }
    //
    //        self.navigationController?.pushViewController(vc, animated: true)
    //
    //    }
    
    @IBAction func didTapJoinTryout(_ sender: Any) {
        
        if (validate()){
            
            apiSaveProfile()
            
        }
    }
    
    func validate() -> Bool{
        
        let weight = textFieldWeight.text?.replacingOccurrences(of: "KG".localized, with: "")
        let height = textFieldHeight.text?.replacingOccurrences(of: "cm".localized, with: "")
        
        if (weight == "" || weight?.toInt() == 0 && stackViewWeight.isHidden == false){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال الوزن" : "Weight can't be empty.".localized, type: .info)

            return false
        }
        
        if (height == "" || ^height?.toInt() == 0 && stackViewHeight.isHidden == false){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال الطول" : "Height can't be empty.".localized, type: .info)

            return false
        }
        
        if (^textFieldIdCard.text?.trimmed() == "" && stackViewIdCard.isHidden == false){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "National Id number can't be empty.".localized, type: .info)

            return false
        }
        
        if (^textFieldIdCard.text?.length < 10 && stackViewIdCard.isHidden == false){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "National Id number length should be 10-15 characters long".localized, type: .info)

            return false
        }
        
        if (stackViewPlayerImage.isUserInteractionEnabled == true && stackViewPlayerImage.isHidden == false){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please add player image".localized, type: .info)

            return false
        }
        
        if (stackPlayedFor.isUserInteractionEnabled == true && stackPlayedFor.isHidden == false){
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please add who i played for".localized, type: .info)

            return false
        }
        
        return true
    }
    
    @objc func didTapAddPlayerImage(sender:UIButton){
        
        let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
        vc.actionClosure = {
//            self.setData(model: self.profileModel)
            let playerData = UserSingleton.shared.loggedInUser?.data
            
            self.enableInteraction(isEnable: ^playerData?.profilePicURL?.original == "", view: self.stackViewPlayerImage) 
            
            self.btnPlayerImage.setTitle(self.stackViewPlayerImage.isUserInteractionEnabled ? "Add".localized : "Added".localized, for: .normal)
            
        }
        self.pushVC(vc)
        
    }
    
    @objc func didTapAddPlayedFor(sender:UIButton){
        
        let vc = StoryboardScene.SideMenu.editWhoIPlayedForVC.instantiate()
        vc.teams = profileModel?.data?.info?.teams ?? []
        vc.profileModel = profileModel
        vc.actionClosure = { [weak self] (data) in
            
            self?.enableInteraction(isEnable: ^(data.data?.info?.teams ?? [])?.isEmpty, view: (self?.stackPlayedFor)!)
            self?.btnPlayedFor.setTitle(^self?.stackPlayedFor.isUserInteractionEnabled ? "Add".localized : "Added".localized, for: .normal)

//            self?.setData(model: data)
            
        }
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    
    func apiUserProfileData () {
        
        //        self.view.isHidden = true
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: HomeEndPoint.userProfileData(playerId: UserSingleton.shared.loggedInUser?.data?._id ,offset: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                
                guard let responses = responseValue  as? Profilemodel else {return}
                self?.setData(model: responses)
                
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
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
    
    private func apiSaveProfile() {
        
        let tryOut = Tryout(clubId: nil, idNo: stackViewIdCard.isHidden ? nil : textFieldIdCard.text?.trimmed(), idCard: nil, parentCountryCode: nil, parentMobileNo: nil, address: nil)
        let tryoutJson = toJSON(dict: tryOut.toJSON())

        
        let router = LoginEndpoint.updateProfile(email: nil, fullname: nil, city: nil, state: nil,
                                                 nationality: nil, profilePicURL: nil, coverPic: nil,
                                                 description: nil, language: nil, primary: nil, secondary: nil,
                                                 dob: nil,
                                                 nationalityName: nil, nationalityCode: nil, nationalityCountryCode: nil,
                                                 foot: nil,
                                                 height: textFieldHeight.text?.replacingOccurrences(of: "cm".localized, with: ""),
                                                 weight: textFieldWeight.text?.replacingOccurrences(of: "KG".localized, with: ""),
                                                 jersey: nil,
                                                 favClub:nil,
                                                 favBrand: nil, userName: nil, tryOut: tryoutJson, clubChampions: nil, clubEstablishYear: nil, stcPayNo: nil, gender: nil, skip: false, verifyProfilePopup: nil)
        
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
                
            case .success(let data):
                
                guard let response = data  as? PlayerLoginModal else {return}
                let model = response.data
                UserSingleton.shared.loggedInUser?.data = model
                
                
                self?.dismiss(animated: false, completion: {
                    
                    self?.blockJoinTryout?()
                    
                })
                
                
                break
                
            case .failure(let msg, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
                
            }
        }, loader: true)
    }
}

extension VideoPostPopUpViewController:UITextFieldDelegate{
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        if (textField == textFieldWeight){
            textField.text = textField.text?.replacingOccurrences(of: "KG".localized, with: "")
        }
        
        if (textField == textFieldHeight){
            textField.text = textField.text?.replacingOccurrences(of: "cm".localized, with: "")
        }
        
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        
        if (textField == textFieldWeight){
            textField.text = textField.text?.appending("KG".localized)
        }
        
        if (textField == textFieldHeight){
            textField.text = textField.text?.appending("cm".localized)
        }
        
    }
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        let newLength = text.count + string.count - range.length
        
        if(textField == textFieldHeight) {
            return newLength <= 3
        } else if (textField == textFieldWeight) {
            return newLength <= 3
        } else if (textField == textFieldIdCard) {
            return newLength <= 15
        }
        return true
    }
}
