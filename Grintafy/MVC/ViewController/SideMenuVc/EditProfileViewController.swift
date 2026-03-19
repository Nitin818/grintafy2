//
//  EditProfileViewController.swift
//  Grintafy
//
//  Created by OSX on 04/10/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import FirebaseAuth
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

protocol EditProfileViewControllerDelegate:class {
    func editProfileViewControllerDidSave()
}

class ManualImageData{
    var image:UIImage?
    var isFemale:Bool?
    var frame:String?
    
    init(image:UIImage?,isFemale:Bool?,frame:String?) {
        self.image = image
        self.isFemale = isFemale
        self.frame = frame
    }
}

class EditProfileViewController: BaseViewController {
    
    @IBOutlet weak var btnPhoneAlert: UIButton!
    @IBOutlet weak var btnEmailAlert: UIButton!
    @IBOutlet weak var btnEditCard: UIButton!
    @IBOutlet weak var lblChangeCard: UILabel!
    @IBOutlet weak var imageViewUserNameTick: UIImageView!
    @IBOutlet weak var lblUserNameError: UILabel!
    @IBOutlet weak var lblTryoutFillDetail: UILabel!
    
    @IBOutlet weak var viewParentsNumber: UIView!
    @IBOutlet weak var viewSTCNumber: AnimatableView!
    
    @IBOutlet weak var btnFemale: UIButton!
    @IBOutlet weak var btnMale: UIButton!
    @IBOutlet weak var btnImageSTCPayIcon: UIButton!
    @IBOutlet weak var lblVerify: UILabel!
    @IBOutlet weak var btnCheckBox: UIButton!
    @IBOutlet weak var btnVerifySTCNumber: UIButton!
    @IBOutlet weak var textFieldSTCNumber: ACFloatingTextfield!
    @IBOutlet weak var btnSTCCountryCode: UIButton!
    @IBOutlet var viewNonSaudiProofsCollection: [UIView]!
    @IBOutlet var viewNationIDCollection: [UIView]!
    @IBOutlet weak var textFieldSchoolName: UITextField!
    @IBOutlet weak var textFieldIqamaNumber: UITextField!
    @IBOutlet weak var imageViewPassport: AnimatableImageView!
    @IBOutlet weak var btnUploadPassport: UIButton!
    @IBOutlet weak var imageViewCameraPassport: UIImageView!
    @IBOutlet weak var imageViewBirthCert: AnimatableImageView!
    @IBOutlet weak var imageViewIqamaCard: AnimatableImageView!
    @IBOutlet weak var btnUploadIqamaCard: UIButton!
    @IBOutlet weak var imageViewCameraBirthCert: UIImageView!
    @IBOutlet weak var btnUploadBirthCert: UIButton!
    @IBOutlet weak var imageViewCameraIqamaCard: UIImageView!
    @IBOutlet weak var stackViewTryoutForNonSaudi: UIStackView!
    @IBOutlet weak var stackViewTryoutForSaudi: UIStackView!
    @IBOutlet weak var btnVerifyParentsPhoneNumber: UIButton!
    @IBOutlet weak var textFieldAddress: UITextField!
    @IBOutlet weak var textFieldPhoneNumber: ACFloatingTextfield!
    @IBOutlet weak var btnParentsCountryCode: UIButton!
    @IBOutlet weak var imageViewIDProof: AnimatableImageView!
    @IBOutlet weak var imgViewCamera: UIImageView!
    @IBOutlet weak var textFieldIDnumber: UITextField!
    @IBOutlet weak var textFieldChooseClub: AnimatableTextField!
    
    @IBOutlet weak var btnUploadCoverPhoto: UIButton!
    @IBOutlet weak var btnChooseClub: UIButton!
    @IBOutlet weak var viewHeaderTryout: UIView!
    //MARK: - Outlets
    @IBOutlet weak var txtFieldNationality: ACFloatingTextfield!
    @IBOutlet weak var txtFieldCountry: ACFloatingTextfield!
    @IBOutlet weak var txtFieldPrimaryPostion: ACFloatingTextfield!
    @IBOutlet weak var txtFieldSecondaryPosition: ACFloatingTextfield!
    @IBOutlet weak var btnPrimary: UIButton!
    @IBOutlet weak var btnSecondary: UIButton!
    @IBOutlet weak var txtFieldBio: ACFloatingTextfield!
    @IBOutlet weak var imgViewCoverImg  : UIImageView!
    @IBOutlet weak var imgViewProfileImg: GrintafyPlayerCardImageView!
    @IBOutlet weak var txtFieldUserName: ACFloatingTextfield!
    @IBOutlet weak var txtFieldFullName: ACFloatingTextfield!
    @IBOutlet weak var txtFieldEmail: ACFloatingTextfield!
    @IBOutlet weak var txtFieldState: ACFloatingTextfield!
    @IBOutlet weak var txtFieldCity : ACFloatingTextfield!
    @IBOutlet weak var txtFieldDOB: ACFloatingTextfield!
    @IBOutlet weak var btnSecondaryPsoition: UIButton!
    @IBOutlet weak var btnPrimaryPosition: UIButton!
    @IBOutlet weak var txtFieldPhone: ACFloatingTextfield!
    @IBOutlet weak var widthVerifyButton: NSLayoutConstraint!
    @IBOutlet weak var viewPhone: AnimatableView!
    @IBOutlet weak var vwHeader: AnimatableView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var vwBg: UIView!
    @IBOutlet weak var btnSave: UIButton!
    @IBOutlet weak var containerUserName: UIView!
    @IBOutlet weak var parentGenderTypeButton: UIStackView!
    
    @IBOutlet weak var btnSecondaryArrow: UIButton!
    @IBOutlet weak var btnPrimaryArrow: UIButton!
    @IBOutlet weak var btnCityArrow: UIButton!
    @IBOutlet weak var btnCountryArrow: UIButton!
    @IBOutlet weak var btnNationArrow: UIButton!
    @IBOutlet weak var lblRatingEdit: UILabel!
    @IBOutlet weak var ratingVieww: HCSStarRatingView!
    
    
    @IBOutlet weak var lblGameGenderText: UILabel!
    @IBOutlet weak var lblEditCard: UILabel!
    @IBOutlet weak var lblEditImageTxt: UILabel!
    @IBOutlet weak var lblEditHeaderTxt: UILabel!
    
    //MARK: - Properties
    
    @IBInspectable var delayValue : Double = 0.3
    var timer:Timer?
    
    var actionClosure : (()->Void)?
    
    
    var delegate:EditProfileViewControllerDelegate?
    var gender:String?
    var clubPickerViewDataSource: PickerViewCustomDataSource?
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrPostionListing = [LanguageHandlerString]()
    var pickerView = UIPickerView()
    var arrLocationData : [Any]?
    var arrLocation = [LanguageHandlerString]()
    var dictProfileImage : [String : Any]?
    var dictCoverImage:  [String : Any]?
    var countryId : String?
    var stateId : String?
    var cityId: String?
    var index: Int?
    var primaryPositionId : String?
    var secondaryPositionId : String?
    var pickedCountry: Country?{
        didSet{
            
            checkAndSetTryoutLayout()
        }
    }
    var countryPicker: CountryPicker {
        let picker = CountryPicker()
        picker.countryDelegate = self
        return picker
    }
    var clubPickerView = UIPickerView()
    
    @IBOutlet weak var btnCountryCode: UIButton!
    var dictIdProofImage = [String : Any](){
        didSet{
            imgViewCamera.tintColor = UIColor.white
            btnUploadCoverPhoto.setTitleColor(UIColor.white, for: .normal)
        }
    }
    var dictIqamaImage = [String : Any](){
        didSet{
            imageViewCameraIqamaCard.tintColor = UIColor.white
            btnUploadIqamaCard.setTitleColor(UIColor.white, for: .normal)
        }
    }
    var dictPassportImage = [String : Any](){
        didSet{
            imageViewCameraPassport.tintColor = UIColor.white
            btnUploadPassport.setTitleColor(UIColor.white, for: .normal)
        }
    }
    var dictbirthCertImage = [String : Any](){
        didSet{
            imageViewCameraBirthCert.tintColor = UIColor.white
            btnUploadBirthCert.setTitleColor(UIColor.white, for: .normal)
        }
    }
    var arrayClubs:[LanguageHandlerString] = []
    
    var countryCodeSelectionbtn:UIButton?
    var unifonicCodes = UserSingleton.shared.saudiCountries ?? ["+966","+971","+20"]
    var selectedClub:LanguageHandlerString?{
        didSet{
            
            checkAndSetTryoutLayout()
            textFieldChooseClub.text = selectedClub?.clubName ?? "Choose club".localized
            
        }
    }
    var tryoutData:Tryout?
    var dispatchSemaphore = DispatchSemaphore(value: 0)
    var isVerifiedSTCNumber:Bool = false{
        didSet{
            
            
            
            lblVerify.isHidden = isVerifiedSTCNumber
            btnCheckBox.setImage(isVerifiedSTCNumber ? (#imageLiteral(resourceName: "ic_tick")) : #imageLiteral(resourceName: "ic_check_0"), for: .normal)
            if isVerifiedSTCNumber{
                
                btnCheckBox.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_checkbox_dark") : #imageLiteral(resourceName: "ic_checkbox_dark"), for: .normal)
                
            }else{
                
                btnCheckBox.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_check_0_wt") : #imageLiteral(resourceName: "ic_check_0"), for: .normal)
                
                btnCheckBox.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.lightGray
            }
        }
    }
    var canEditSTCNumber:Bool = false{
        didSet{
            self.textFieldSTCNumber?.isUserInteractionEnabled = canEditSTCNumber
            
        }
    }
    
    var isFromTryoutRequiredInfo = false
    
    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        
        super.viewDidLoad()
       // setUpTheme()
        apiNumberStatus()
        lblUserNameError.isHidden = true
        imageViewUserNameTick.isHidden = false
        
        DispatchQueue.main.async{ [unowned self] in
            
            self.txtFieldUserName.addTarget(self, action: #selector(self.changedTextFieldValue), for: .editingChanged)
            
            self.initalSetup()
          //  self.addBottomView()
            self.txtFieldNationality.inputView = self.countryPicker
            
        }
        
        lblTryoutFillDetail.textAlignment = L102Language.isRTL ? .right : .left
        btnNationArrow?.titleLabel?.textAlignment  = L102Language.isRTL ? .right : .left
        
        
        lblEditCard?.text = "Edit Card".localized
        lblEditImageTxt?.text = "Edit Image".localized
        lblEditHeaderTxt?.text = "Edit Header".localized
        btnMale?.setTitle("Male".localized, for: .normal)
        btnFemale?.setTitle("Female".localized, for: .normal)
        lblGameGenderText?.text = "Game Gender".localized
        
        txtFieldFullName.labelPlaceholder?.text = "Full Name".localized
        txtFieldUserName.labelPlaceholder?.text = "Username".localized
        txtFieldEmail.labelPlaceholder?.text = "Email Address".localized
        txtFieldPhone.labelPlaceholder?.text = "Phone Number".localized
        textFieldSTCNumber.labelPlaceholder?.text = "STC Pay Number".localized
        txtFieldDOB.labelPlaceholder?.text = "Date of Birth".localized
        txtFieldNationality.labelPlaceholder?.text = "Select Nationality".localized
        txtFieldCountry.labelPlaceholder?.text = "Country".localized
        txtFieldCity.labelPlaceholder?.text = "City".localized
        txtFieldBio.labelPlaceholder?.text = "Bio".localized
        
        txtFieldPrimaryPostion.labelPlaceholder?.text = "Primary Position".localized
        txtFieldSecondaryPosition.labelPlaceholder?.text = "Secondary Position".localized
        
        txtFieldPrimaryPostion.labelPlaceholder?.textAlignment    = .right
        txtFieldSecondaryPosition.labelPlaceholder?.textAlignment = .right
        
        if L102Language.isRTL {
            
//            self.changeTextFieldAlignment(textFields: [txtFieldNationality , txtFieldState , txtFieldDOB , txtFieldBio  , txtFieldEmail , txtFieldCity , txtFieldCountry,txtFieldPhone,textFieldPhoneNumber,textFieldAddress,textFieldIDnumber,textFieldIqamaNumber,textFieldSchoolName,textFieldSTCNumber,txtFieldFullName,txtFieldUserName])
            btnNationArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnCountryArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnCityArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnPrimaryArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnSecondaryArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
            txtFieldFullName.labelPlaceholder?.textAlignment = .right
            txtFieldUserName.labelPlaceholder?.textAlignment = .right
            txtFieldEmail.labelPlaceholder?.textAlignment = .right
            txtFieldPhone.labelPlaceholder?.textAlignment = .right
            textFieldSTCNumber.labelPlaceholder?.textAlignment = .right
            txtFieldDOB.labelPlaceholder?.textAlignment = .right
            txtFieldNationality.labelPlaceholder?.textAlignment = .right
            txtFieldCountry.labelPlaceholder?.textAlignment = .right
            txtFieldCity.labelPlaceholder?.textAlignment = .right
            txtFieldBio.labelPlaceholder?.textAlignment = .right
            
            txtFieldPrimaryPostion.labelPlaceholder?.textAlignment    = .right
            txtFieldSecondaryPosition.labelPlaceholder?.textAlignment = .right
            
            
            lblGameGenderText.textAlignment = .right
            txtFieldFullName.textAlignment = .right
            txtFieldUserName.textAlignment = .right
            txtFieldEmail.textAlignment = .right
            textFieldPhoneNumber.textAlignment = .right
            textFieldSTCNumber.textAlignment = .right
            txtFieldDOB.textAlignment = .right
            txtFieldNationality.textAlignment = .right
            txtFieldCountry.textAlignment = .right
            txtFieldCity.textAlignment = .right
            txtFieldBio.textAlignment = .right
            
            txtFieldPrimaryPostion.textAlignment    = .right
            txtFieldSecondaryPosition.textAlignment = .right
            
            textFieldChooseClub.textAlignment = .left
            txtFieldCountry.semanticContentAttribute = .forceRightToLeft
            
            //txtFieldCountry.textAlignment = .left
            btnPrimaryPosition.contentHorizontalAlignment   =  L102Language.isRTL ? .left : .right
            btnSecondaryPsoition.contentHorizontalAlignment =  L102Language.isRTL ? .left : .right
            btnChooseClub.contentHorizontalAlignment =  L102Language.isRTL ? .left : .right
            
            
            viewPhone.semanticContentAttribute = .forceLeftToRight
            viewSTCNumber.semanticContentAttribute = .forceLeftToRight
            viewParentsNumber.semanticContentAttribute = .forceLeftToRight
            
        }else{
            txtFieldFullName.labelPlaceholder?.textAlignment = .left
            txtFieldUserName.labelPlaceholder?.textAlignment = .left
            txtFieldEmail.labelPlaceholder?.textAlignment = .left
            txtFieldPhone.labelPlaceholder?.textAlignment = .left
            textFieldSTCNumber.labelPlaceholder?.textAlignment = .left
            txtFieldDOB.labelPlaceholder?.textAlignment = .left
            txtFieldNationality.labelPlaceholder?.textAlignment = .left
            txtFieldCountry.labelPlaceholder?.textAlignment = .left
            txtFieldCity.labelPlaceholder?.textAlignment = .left
            txtFieldBio.labelPlaceholder?.textAlignment = .left
            
            txtFieldPrimaryPostion.labelPlaceholder?.textAlignment    = .left
            txtFieldSecondaryPosition.labelPlaceholder?.textAlignment = .left
            
            
            
            txtFieldFullName.textAlignment = .left
            txtFieldUserName.textAlignment = .left
            txtFieldEmail.textAlignment = .left
            textFieldPhoneNumber.textAlignment = .left
            textFieldSTCNumber.textAlignment = .left
            txtFieldDOB.textAlignment = .left
            txtFieldNationality.textAlignment = .left
            txtFieldCountry.textAlignment = .left
            txtFieldCity.textAlignment = .left
            txtFieldBio.textAlignment = .left
            
            txtFieldPrimaryPostion.textAlignment    = .left
            txtFieldSecondaryPosition.textAlignment = .left
        }
        
        
        //        viewPhone.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        viewSTCNumber.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        btnCountryCode.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        //        btnParentsCountryCode.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        
        btnVerifySTCNumber.addTarget(self, action: #selector(self.actionSTCVerify(sender:)), for: .touchUpInside)
        
//        lblChangeCard.addTapGesture { _ in
//            
//            if (UserSingleton.shared.isGrintafyPlus){
//               
//                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//                vc.popUpType = .chooseACard
//                ez.topMostVC?.present(vc, animated: false)
//                
//            }else{
//                
//                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.changeCard
//                ez.topMostVC?.present(vc, animated: false)
//                
//            }
//            
//        }
        
//        lblChangeCard.isHidden = !UserSingleton.shared.isGrintafyPlusAvail
        btnEditCard.superview?.isHidden = !UserSingleton.shared.isGrintafyPlusAvail
        apiUserProfileData()
    }
    
    
    let disposeBag = DisposeBag()
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        imgViewCoverImg.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        imgViewProfileImg.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //
        themeService.rx
            .bind({ $0.editProfileTextColor }, to: (lblMale.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (lblFemale.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldCity.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldNationality.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldBio.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldPrimaryPostion.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldSecondaryPosition.rx.textColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
            .disposed(by: self.disposeBag)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (vwBg.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldEmail.rx.textColor))
            .disposed(by: self.disposeBag)
        
        themeService.rx
            .bind({ $0.editProfileTextColor }, to: (txtFieldPhone.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldDOB.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldCountry.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldState.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        themeService.rx
            .bind({ $0.editProfileTextColor }, to: (txtFieldFullName.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (txtFieldUserName.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldIqamaNumber.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldSchoolName.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldAddress.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldIDnumber.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldChooseClub.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldPhoneNumber.rx.textColor))
            .bind({ $0.editProfileTextColor }, to: (textFieldSTCNumber.rx.textColor))
            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (viewHeaderTryout.rx.backgroundColor))
            
            .disposed(by: self.disposeBag)
        
        
        imageViewIqamaCard.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        imageViewPassport.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        imageViewIDProof.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        imageViewBirthCert.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        lblVerify.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.lightGray
        btnImageSTCPayIcon.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_online_card1") : #imageLiteral(resourceName: "ic_stc_logo_light_text1"), for: .normal)
        
        btnSTCCountryCode.theme.titleColor(from: themeService.attrStream { $0.editProfileButtonTitleColor }, for: .normal)
        
        btnParentsCountryCode.theme.titleColor(from: themeService.attrStream { $0.editProfileButtonTitleColor }, for: .normal)
        
        btnCountryCode.theme.titleColor(from: themeService.attrStream { $0.editProfileButtonTitleColor }, for: .normal)
        
        txtFieldEmail.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        txtFieldPhone.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldSTCNumber.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        txtFieldDOB.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        txtFieldBio.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldAddress.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldIDnumber.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldSchoolName.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldIqamaNumber.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldPhoneNumber.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        textFieldChooseClub.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderLightGray : UIColor.lightGray
        
        
        
        
    }
    
    @objc func changedTextFieldValue(){
        timer?.invalidate()
        //setup timer
        timer = Timer.scheduledTimer(timeInterval: delayValue, target: self, selector: #selector(self.executeAction), userInfo: nil, repeats: false)
    }
    
    @objc func executeAction(){
        
        if (^txtFieldUserName.text?.trim().isEmpty){
            self.containerUserName.borderColor = UIColor(hexString: "#282828")
            self.containerUserName.borderWidth = 1
            self.imageViewUserNameTick.isHidden = true
            return
        }
        
        let userData = UserSingleton.shared.loggedInUser?.data
        
        if (^txtFieldUserName.text?.trim() == ^userData?.userName){
            self.containerUserName.borderColor = UIColor(hexString: "#282828")
            self.containerUserName.borderWidth = 1
            self.imageViewUserNameTick.isHidden = false
            return
        }
        
        let userName = txtFieldUserName.text?.trim().replacingOccurrences(of: "@", with: "")
        
        let route = LoginEndpoint.checkUniqueUsername(userName: userName)
        
        APIManager.shared.request(with: route, completion: { [unowned self] (response) in
            
            switch response {
            
            case .success( _):
                
                imageViewUserNameTick.isHidden = false
                lblUserNameError.isHidden = true
                
                self.containerUserName.borderColor = UIColor(hexString: "#282828")
                self.containerUserName.borderWidth = 1
                
                break
                
            case.failure(let str, let msg):
                
                lblUserNameError.isHidden = false
                imageViewUserNameTick.isHidden = true
                self.containerUserName.borderColor = UIColor.colorRed
                self.containerUserName.borderWidth = 2
            //                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
            }
        }, loader: false)
        
        
    }
    
    
    
    @IBAction func didTapPhoneSocialAlert(_ sender: Any) {
        
        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Phone number cannot be edited because it is already linked with the current existing account.".localized, type: .info)
    }
    
    @IBAction func didTapEmailAlert(_ sender: Any) {
        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Email cannot be edited because it is already linked with the current existing account.".localized, type: .info)
    }
    
    //MARK: - Custom Function - initial setup
    func initalSetup() {
        
        if (UserSingleton.shared.menuModal?.socialLink != nil){
            
            textFieldPhoneNumber.isUserInteractionEnabled = !(^UserSingleton.shared.menuModal?.socialLink == "mobile")
            txtFieldEmail.isUserInteractionEnabled = !(^UserSingleton.shared.menuModal?.socialLink == "email")
            
            btnPhoneAlert.isUserInteractionEnabled = !textFieldPhoneNumber.isUserInteractionEnabled
            btnEmailAlert.isUserInteractionEnabled = !txtFieldEmail.isUserInteractionEnabled
        }else{
            
            btnPhoneAlert.isUserInteractionEnabled = false
            btnEmailAlert.isUserInteractionEnabled = false
        }
        
        if L102Language.isRTL {
            ratingVieww.transform = CGAffineTransform(scaleX: -1, y: 1)

        }
        
        isVerifiedSTCNumber = false
        
        self.widthVerifyButton.constant = 0
        self.apiPositionListing()
        
        //configure club accounts pickerview with api
        self.configureClubPicker(ApiRouter: LoginEndpoint.getClubAccounts, textField: textFieldChooseClub)
        
        //add picker view target
        btnChooseClub.addTarget(self, action: #selector(self.actionClubSelection(sender:)), for: .touchUpInside)
        
        let userData = UserSingleton.shared.loggedInUser?.data
        gender = userData?.gender
        btnMale.isSelected = gender == "male"
        btnFemale.isSelected = gender == "female"
        
        if (gender ?? "").isBlank{
            btnMale.isSelected = true
        }
        
        var tagOfSelectedGender = ^ENUM_GENDER_TYPE_FROM_SERVER(rawValue: gender ?? "")?.getTag
        if let foundedGender = parentGenderTypeButton.subviews.first(where: {$0.tag == tagOfSelectedGender}){
            didTapSelectGender(foundedGender as! UIButton)
        }
        
        imgViewProfileImg.image = ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        
        if let img = userData?.coverPic?.thumbnail , let imgOriginal = userData?.coverPic?.original {
            
            let imgUrl = URL(string : img)
            imgViewCoverImg?.loadImageWithUrl(with: imgUrl)
            
            let imgOrgUrl = URL(string : imgOriginal)
            imgViewCoverImg?.loadImageWithUrl(with: imgOrgUrl)
        }
        
        imgViewProfileImg.data = userData
        if let img = userData?.profilePicURL?.thumbnail {
            let imgUrl = URL(string : img)
            
            imgViewProfileImg.loadImageWithUrl(with: imgUrl)
            imgViewProfileImg.isPremium = ^userData?.grintafyPlus
            imgViewProfileImg?.shield = ^userData?.shield
            imgViewProfileImg?.isFemale = ^userData?.isFemale
        }
        imgViewProfileImg.isPremium = ^userData?.grintafyPlus
        imgViewProfileImg?.shield = ^userData?.shield
        imgViewProfileImg?.isFemale = ^userData?.isFemale
        
        imgViewCamera.tintColor = UIColor.gray
        btnUploadCoverPhoto.setTitleColor(UIColor.gray, for: .normal)
        
        imageViewCameraIqamaCard.tintColor = UIColor.gray
        btnUploadIqamaCard.setTitleColor(UIColor.gray, for: .normal)
        
        imageViewCameraPassport.tintColor = UIColor.gray
        btnUploadPassport.setTitleColor(UIColor.gray, for: .normal)
        
        imageViewCameraBirthCert.tintColor = UIColor.gray
        btnUploadBirthCert.setTitleColor(UIColor.gray, for: .normal)
        
        if let img = userData?.tryOut?.idCard {
            if let imgUrl = URL(string : img){
                dictIdProofImage["original"] = img
                imageViewIDProof.loadImageWithUrl(with: imgUrl)
            }
        }
        
        if let img = userData?.tryOut?.passportCard {
            if let imgUrl = URL(string : img){
                dictPassportImage["original"] = img
                imageViewPassport.loadImageWithUrl(with: imgUrl)
            }
        }
        
        if let img = userData?.tryOut?.birthCard {
            if let imgUrl = URL(string : img){
                dictbirthCertImage["original"] = img
                imageViewBirthCert.loadImageWithUrl(with: imgUrl)
            }
        }
        
        if let img = userData?.tryOut?.iqamaCard {
            if let imgUrl = URL(string : img){
                dictIqamaImage["original"] = img
                imageViewIqamaCard.loadImageWithUrl(with: imgUrl)
            }
        }
        
        guard let states =  GetLocation.State.get() as? Router  else {return}
        
        self.setupAPILocation(ApiRouter: states, array: self.arrLocationData as Any, textField: self.txtFieldState, isInitial: true)
        
      
        
        primaryPositionId = userData?.position?.primary?._id
        secondaryPositionId = userData?.position?.secondary?._id
        
        countryId = userData?.nationality?._id
        stateId   = userData?.state?._id
        cityId    = userData?.city?._id
        
        self.txtFieldUserName.delegate = self
        self.txtFieldFullName.delegate = self
        
        self.txtFieldFullName?.disableFloatingLabel = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
            self.txtFieldFullName.text = userData?.fullName
            self.txtFieldUserName.text  = ^userData?.userName//"@" + /userData?.userName
            self.txtFieldSecondaryPosition.text = L102Language.isRTL ? userData?.position?.secondary?.ar : userData?.position?.secondary?.en
            self.txtFieldPrimaryPostion.text =   L102Language.isRTL ? userData?.position?.primary?.ar : userData?.position?.primary?.en
            
            
            
            self.txtFieldBio.text = userData?.description
            
            self.txtFieldEmail.text = userData?.email
            
            self.textFieldSTCNumber.text = ^userData?.stcPayNo?.replacingOccurrences(of: "+966", with: "")
            //        self.textFieldSTCNumber.isUserInteractionEnabled = userData?.stcPayNo == nil || /userData?.stcPayNo?.replacingOccurrences(of: "+966", with: "").isBlank
            self.btnCountryCode.setTitle((userData?.countryCode ?? setCurrentCountryImage()), for: .normal)
            
            
            self.txtFieldPhone.text = userData?.mobileNo
            
            self.txtFieldState.text = L102Language.isRTL ? userData?.state?.ar : userData?.state?.en
            self.txtFieldCity.text  = L102Language.isRTL ? userData?.city?.ar : userData?.city?.en
            self.txtFieldCountry.text = L102Language.isRTL ? userData?.nationality?.ar : userData?.nationality?.en
            
            let countryObj = CountryPicker.shared.getCountryObj(Country.countryBy(countryCode: ^userData?.nationalityCC))
            self.txtFieldNationality.text = L102Language.isRTL ? ^countryObj?.nameArabic : ^countryObj?.name
            
            self.txtFieldDOB.text = userData?.dob?.stringToFullDateFormat().dateToString(format: "dd MMMM, yyyy")
            self.txtFieldPhone.delegate = self
            self.textFieldPhoneNumber.delegate = self
            self.textFieldSTCNumber.delegate = self
            
            //        textFieldChooseClub.text = userData?.tryOut?.clubData?.clubName == "" || userData?.tryOut?.clubData?.clubName == nil ? "Choose club" : /userData?.tryOut?.clubData?.clubName
            textFieldAddress.text = ^userData?.tryOut?.address
            textFieldIDnumber.text = ^userData?.tryOut?.idNo
            textFieldPhoneNumber.text = ^userData?.tryOut?.parentMobileNo
            textFieldIqamaNumber.text = ^userData?.tryOut?.iqamaNumber
            textFieldSchoolName.text = ^userData?.tryOut?.schoolName
            
            selectedClub = userData?.tryOut?.clubData?._id == nil ? nil : userData?.tryOut?.clubData
            
            if (userData?.tryOut?.parentMobileNo ?? "").isEmpty || (userData?.tryOut?.parentCountryCode ?? "").isEmpty{
                
                btnParentsCountryCode.setTitle(setCurrentCountryImage(), for: .normal)
                
            }else{
                
                btnParentsCountryCode.setTitle(userData?.tryOut?.parentCountryCode ?? setCurrentCountryImage(), for: .normal)
            }
            
            //        let pastDate = userData?.dob?.stringToFullDateFormat().dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.000Z")
            //
            //        let formatter = DateFormatter()
            //        formatter.locale =  Locale(identifier: "en_US_POSIX")
            //        // initially set the format based on your datepicker date / server String
            //        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.000Z"
            //        let myStringafd = formatter.date(from: pastDate!)
            //        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            //
            //
            //        let myString = formatter.string(from: /myStringafd) // string purpose I add here
            //        // convert your string to date
            //        dobChosen = formatter.date(from: myString)
            //then again set the date format whhich type of output you need
            
            // again convert your date to string
            
            
            
        }
        imgViewProfileImg.addTapGesture { [weak self] (gesture) in
            
            guard let self = self else {return}
            
            CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
            
            if ^self.dictProfileImage?.isEmpty{
                
                CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { [weak self] (img, _, _, videoUrl) in
                    
                    guard let self = self else {return}

                    if (img == nil && videoUrl == nil){
                        
                        self.imgViewCoverImg.image = nil
                        self.dictProfileImage = [:]
                        
                    }else{
                        
                        let data = ManualImageData(image: img, isFemale: UserSingleton.shared.loggedInUser?.data?.isFemale, frame: UserSingleton.shared.loggedInUser?.data?.frame)
                        self.imgViewProfileImg.data = data
                        
                        self.imgViewProfileImg.image = img
                        self.apiUploadImageOrVideo(img: img, type: ImageType.profilePic.get())
                        
                    }
                    
                }) { }
                
            }else{
                
                CameraGalleryPickerBlock.sharedInstance.pickerImage2(pickedListner: { [weak self] (img, _, _, videoUrl) in
                    
                    guard let self = self else {return}

                    if (img == nil && videoUrl == nil){
                        
                        self.imgViewCoverImg.image = nil
                        self.dictProfileImage = [:]
                        
                    }else{
                        
                        let data = ManualImageData(image: img, isFemale: UserSingleton.shared.loggedInUser?.data?.isFemale, frame: UserSingleton.shared.loggedInUser?.data?.frame)
                        self.imgViewProfileImg.data = data
                        
                        self.imgViewProfileImg.image = img
                        self.apiUploadImageOrVideo(img: img, type: ImageType.profilePic.get())
                        
                    }
                    
                }) { }
            }
        }
        countryId = userData?.nationality?._id
        let country = Country.countryBy(phoneExtension: userData?.nationalityCode ?? "966")
        pickedCountry = country
        
    }
    
    func checkAndSetTryoutLayout(){
        
        
        let isSaudi = pickedCountry?.countryCode == "SA"
        let isClubSelected = selectedClub?._id != nil
        
        viewNationIDCollection.forEach { (view) in
            view.isHidden = !isSaudi
        }
        
        viewNonSaudiProofsCollection.forEach { (view) in
            view.isHidden = isSaudi
        }
        
        //        stackViewTryoutForNonSaudi.isHidden = isSaudi || !isClubSelected
        //        stackViewTryoutForSaudi.isHidden = !isSaudi && isClubSelected
        
    }
    
    //Set Location  - Nationality , State  ,And City Id's
    func setLocationId(Id : String) {
        
        guard let index = self.index else {
            return
        }
        
        switch index {
        
        case 1:
            countryId = Id;
            
        case 2:
            stateId = Id
            self.txtFieldCity.text = nil
            cityId = nil
            
        case 3:
            cityId = Id
            
        default:
            break
        }
    }
    
    //Set Player Position   - primary  & Secondary  Id's
    func setPlayerPositionId (Id : String) {
        
        guard let index = self.index else { return }
        switch index {
        
        case 1:
            primaryPositionId = Id
            
        case 2:
            secondaryPositionId = Id
            
        default:
            break
        }
    }
    
    @objc func actionSTCVerify(sender:UIButton){
        
        isVerifiedSTCNumber = !isVerifiedSTCNumber
        
    }
    
    func handleButtonAction( tag : Int) {
        
        self.index = tag
        
        switch (tag)  {
            
        case 1 :
            
            let vc = StoryboardScene.New.searchCountryViewController.instantiate()
            vc.selectionType = .country
            vc.delegate = self
            self.present(vc, animated: true, completion: nil)
            
            //            if let countries =  GetLocation.Country.get() as? Router {
            //                self.setupAPILocation(ApiRouter: countries, array: self.arrLocationData as Any, textField: self.txtFieldCountry, isInitial: false)
            //            }
            
        case 2 :
            
            //            let vc = StoryboardScene.New.searchCountryViewController.instantiate()
            //            vc.selectionType = .nationality
            //            vc.delegate = self
            //            self.present(vc, animated: true, completion: nil)
            guard let states =  GetLocation.State.get() as? Router  else {return}
            self.setupAPILocation(ApiRouter: states, array: self.arrLocationData as Any, textField: self.txtFieldState, isInitial: false)
            
        case 3 :
            
            if !(^txtFieldCountry.text).isEmpty {
                
                let vc = StoryboardScene.New.searchCountryViewController.instantiate()
                vc.selectionType = .city
                vc.selectedCountryId = self.countryId
                vc.delegate = self
                self.present(vc, animated: true, completion: nil)
            }
            
//            if !(^txtFieldCountry.text).isEmpty {
//                guard let cities =  GetLocation.City(^countryId).get() as? Router else {return}
//                self.setupAPILocation(ApiRouter: cities, array: self.arrLocationData as Any, textField: self.txtFieldCity, isInitial: false)
//            }
            
        default :
            break
        }
    }
    
    @IBAction func didTapChangeCard(_ sender: Any) {
        
        EventsManager.logEvent(withNameString: "profile_edit_card", infoDictionary: nil)
        
//        if (UserSingleton.shared.isGrintafyPlus){
           
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .chooseACard
            ez.topMostVC?.present(vc, animated: false)
            
//        }else{
//
//            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.changeCard
//            ez.topMostVC?.present(vc, animated: false)
//
//        }
    }
    
    // MARK:- Functions Get Index of Currently Selected State
    func getIndex(state :  String?) -> Int? {
        
        if state == "" {
            return -1
        }
        
        guard let stateName = state else {return -1}
        //  guard let count = self.arrLocation?.count else {return 0}
        var index = Int()
        
        for item in 0..<self.arrLocation.count {
            
            if L102Language.isRTL {
                
                if(self.arrLocation[item].ar == stateName ) {
                    index =  item
                }
                
            } else {
                
                if(self.arrLocation[item].en == stateName ) {
                    index =  item
                }
            }
        }
        return index
    }
    
    //MARK: - Functions Validate
    func Validate() -> Valid {
        
        switch STCPhoneValidate(){
        
        case .success:
            
            let email = ^txtFieldEmail.text?.trimmed()
            let isPhoneChanged = UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^txtFieldPhone.text
            let isEmailChanged = UserSingleton.shared.loggedInUser?.data?.email ?? "" != email
            
            let value : Valid = Validation.sharedInstance.validate(updateProfile: txtFieldEmail.text?.trimmed(),
                                                                   nationality : txtFieldNationality.text ,
                                                                   state : txtFieldState.text ,
                                                                   city : txtFieldCity.text ,
                                                                   Bio: txtFieldBio.text,
                                                                   primary: txtFieldPrimaryPostion.text,
                                                                   secondary: txtFieldSecondaryPosition.text, userName: txtFieldUserName.text,tryout: tryoutData,nationalityIsoCode: pickedCountry?.countryCode)
            return value
            
        case .failure(_):
            return STCPhoneValidate()
        }
        
        
    }
    
    // MARK: - Configure Picker View With Positioning Listing
    func configurePickerViews(array : [LanguageHandlerString] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        if !array.isEmpty{
            
            textField?.text = L102Language.isRTL ?  array[0].ar : array[0].en
            self.setPlayerPositionId(Id: ^array[0]._id)
        }
        
        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: {[weak self] (index , item) in
            
            guard let item = item as? LanguageHandlerString else {return}
            textField?.text = L102Language.isRTL ? item.ar : item.en
            self?.setPlayerPositionId(Id: ^item._id)
        })
    }
    
    func showDatePicker() {
        
        let calendar = NSCalendar.current
        let maxDate =  calendar.date(byAdding: .year, value: -8 , to: Date())
        let minDate = calendar.date(byAdding: .year, value: -60 , to: Date())
        
        DatePickerDialog(showCancelButton: true).show("pickerTitle.selectDOB".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: minDate, maximumDate: maxDate, datePickerMode: .date , lastText: self.txtFieldDOB.text) { [weak self] (date) in
            
            guard let self = self else {return}
            if date == nil {
                self.txtFieldDOB.text = self.txtFieldDOB.text
                
            } else{
                let dateString = date?.dateToString(format: "dd MMMM, yyyy")
                self.txtFieldDOB.text = dateString
            }
        }
    }
    
    // MARK: - Api's Positioning Listing
    func apiPositionListing() {
        
        APIManager.shared.request(with: LoginEndpoint.positionListing, completion: { [weak self] (response) in
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? PositionListingModal else {return}
                guard let arr = responses.data else {return}
                
                self?.arrPostionListing = arr
                
            //                if let count =  self?.arrPostionListing.count  {
            //
            //                    if count > 2 {
            //                        self?.textFieldPrimary.text   = L102Language.isRTL ?  self?.arrPostionListing[0].ar : self?.arrPostionListing[0].en
            //                        self?.textFieldSecondary.text = L102Language.isRTL ?  self?.arrPostionListing[1].ar : self?.arrPostionListing[1].en
            //                    }
            //                }
            
            
            //                self?.arrPostionListing = (responses.data?.map{return L102Language.isRTL ? $0.ar! :  $0.en!}) ?? []
            
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func configureClubPicker(ApiRouter : Router,textField:UITextField?){
        
        APIManager.shared.request(with: ApiRouter, completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                guard let model = responses.data  else {return}
                
                
                self?.arrayClubs = [LanguageHandlerString(clubName: "Choose club".localized)] + model
                
                textField?.inputView = self?.clubPickerView
                textField?.tintColor = UIColor.clear
                //                textField?.isUserInteractionEnabled = false
                self?.clubPickerView.selectRow(0, inComponent: 0, animated: false)
                
                
                self?.textFieldChooseClub.addDoneOnKeyboardWithTarget(self, action: #selector(self?.actionDoneOnClubName(sender:)))
                //                self?.clubPickerView.addKeyboardToolBar()
                
                let arrayList = self?.arrayClubs.map({/$0.clubName})
                
                self?.clubPickerViewDataSource = PickerViewCustomDataSource(picker: self?.clubPickerView, items: arrayList, columns: 1, aSelectedStringBlock: { [weak self] (index, value) in
                    
                    //                    textField?.text = /self?.arrayClubs[index].clubName
                    
                })
                
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
        
    }
    
    @objc func actionDoneOnClubName(sender:UIPickerView){
        
        selectedClub = self.arrayClubs[self.clubPickerView.selectedRow(inComponent: 0)]
        
        //        textFieldChooseClub.text = /self.arrayClubs[self.clubPickerView.selectedRow(inComponent: 0)].clubName
        textFieldChooseClub.resignFirstResponder()
    }
    
    //MARK : - API Location  - Country , state ,District , cities
    func setupAPILocation(ApiRouter : Router, array : Any , textField: UITextField? ,isInitial : Bool?){
        
        APIManager.shared.request(with: ApiRouter, completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let self = self else {return}
                
                guard let responses = responseValue  as? LocationModal else {return}
                guard let model = responses.data  else {return}
                
                if( (responses.data?.count) == 0 ){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.noDataAvailable".localized, type: .info)
                    return
                }
                
                self.arrLocationData = []
                self.arrLocationData = model
                
                if (isInitial == false) {
                    
                    textField?.inputView = self.pickerView
                    textField?.text = L102Language.isRTL ?  responses.data?[0].ar : responses.data?[0].en
                    self.pickerView.selectRow(0, inComponent: 0, animated: false)
                    
                    self.setLocationId(Id: ^responses.data?[0]._id)
                    textField?.becomeFirstResponder()
                    self.pickerView.addKeyboardToolBar()
                    
                    self.pickerViewDataSource = PickerViewCustomDataSource(picker: self.pickerView, items: self.arrLocationData, columns: 1, aSelectedStringBlock: { (index, value) in
                        
                        if self.txtFieldCountry.isFirstResponder{
                            self.txtFieldCity.text = ""
                        }
                        
                        guard let model : LanguageHandlerString = value as? LanguageHandlerString else{ return }
                        textField?.text = L102Language.isRTL ? ^model.ar  : ^model.en
                        self.setLocationId(Id: ^model._id)
                    })
                    
                }else {
                    
                    self.arrLocation = model
                    let index = self.getIndex(state: self.txtFieldState.text)
                    self.stateId =  index == -1 ? nil : ^model[^index]._id
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    @IBAction func btnActionVerify(_ sender: Any) {
    }
    
    @IBAction func btnActionCountryCode(_ sender: UIButton) {
        
        self.view.endEditing(true)
        let vc = StoryboardScene.LoginAndSignup.countryCodeSearchViewController.instantiate()
        vc.isRTL = L102Language.isRTL
        vc.delegate = self
        presentVC(vc)
        
        countryCodeSelectionbtn = sender
    }
    
    
    func apiGetLocation(ApiRouter : Router, array : Any , textField: UITextField? ,isInitial : Bool?){
        
        APIManager.shared.request(with: ApiRouter, completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let self = self else {return}
                guard let responses = responseValue  as? LocationModal else {return}
                guard let model = responses.data  else {return}
                
                if( (responses.data?.count) == 0 ){
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.noDataAvailable".localized, type: .info)
                    return
                }
                
                self.arrLocationData = []
                self.arrLocationData = model
                
                if (isInitial == false) {
                    
                    textField?.inputView = self.pickerView
                    textField?.text = L102Language.isRTL ?  responses.data?[0].ar : responses.data?[0].en
                    self.pickerView.selectRow(0, inComponent: 0, animated: false)
                    
                    self.setLocationId(Id: ^responses.data?[0]._id)
                    textField?.becomeFirstResponder()
                    self.pickerView.addKeyboardToolBar()
                    
                    self.pickerViewDataSource = PickerViewCustomDataSource(picker: self.pickerView, items: self.arrLocationData, columns: 1, aSelectedStringBlock: { (index, value) in
                        
                        guard let model : LanguageHandlerString = value as? LanguageHandlerString else{ return }
                        textField?.text = L102Language.isRTL ? ^model.ar  : ^model.en
                        self.setLocationId(Id: ^model._id)
                    })
                    
                }else {
                    
                    self.arrLocation = model
                    let index = self.getIndex(state: self.txtFieldState.text)
                    self.stateId = index == -1 ? nil : ^model[^index]._id
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK: - Api Upload Image & Video & Post
    func apiUploadImageOrVideo(img  : UIImage? , type : String) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo, image: img , imageName: "imageToUpload", completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                guard let self = self else {return}
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                
                var dict = [String : Any]()
                dict["original"]  = model.data?.original
                dict["thumbnail"] = model.data?.thumbnail
                
                if(type == ImageType.profilePic.get()) {
                    
                    self.dictProfileImage = dict
                    
                }else {
                    
                    self.dictCoverImage = dict
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
    // Api Upload Image
    func apiUploadImageOrVideo(img  : UIImage?,btn:UIButton) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo , image: img , imageName : "imageToUpload")  {[weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                
                self?.setIDProofImageDict(original : ^model.data?.original , thumbnail : ^model.data?.thumbnail, btn: btn)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }
    }
    
    // setGameImageDict
    func setIDProofImageDict(original : String? , thumbnail : String?,btn:UIButton) {
        
        if btn == self.btnUploadIqamaCard{
            
            self.dictIqamaImage["original"]  = ^original
            self.dictIqamaImage["thumbnail"] = ^thumbnail
            
        }else if btn == self.btnUploadPassport{
            
            self.dictPassportImage["original"]  = ^original
            self.dictPassportImage["thumbnail"] = ^thumbnail
            
        }else if btn == self.btnUploadBirthCert{
            
            self.dictbirthCertImage["original"]  = ^original
            self.dictbirthCertImage["thumbnail"] = ^thumbnail
            
        }else{
            
            self.dictIdProofImage["original"]  = ^original
            self.dictIdProofImage["thumbnail"] = ^thumbnail
            
        }
        
    }
    
    //MARK: - Api Edit profile
    func apiEditProfile(router : Router) {
        
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
            
            case .success(let responseValue):
                
                guard let self = self else {return}
                
                EventsManager.logEvent(withNameString: "EditedProfile", infoDictionary: nil)
                
                
               // if let city = gamePlayData?.citiesForElite{
                  //  if gamePlayData?.eliteEnabled == true && city.contains(cityId ?? ""){
                   // }
               // }
                
                self.popVC()
                
                guard let response = responseValue  as? PlayerLoginModal else {return}
                let model = response.data
                UserSingleton.shared.loggedInUser?.data = model
                UserSingleton.shared.menuModal?.gPlusForCashGame = model?.gPlusForCashGame
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
                self.delegate?.editProfileViewControllerDidSave()
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "REFRESH_PROFILE_POSTS") , object: nil , userInfo: nil)
                NotificationCenter.default.post(name: Notification.Name("NotificationChangeMenuIconIdentifier"), object: nil)

                self.actionClosure?()
                NotificationCenter.default.post(name: .updateGameTabNotification, object: nil)
                Alerts.shared.show(alert: Alert.success.getLocalised(), message: "alert.profileUpdated".localized, type: .info)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    //MARK: - Action DOB
    @IBAction func actionDOB(_ sender: Any) {
        self.showDatePicker()
    }
}

//MARK: - Buttton Actions
extension EditProfileViewController {
    
    @IBAction func actionBtnUploadIdProofImage(_ sender: UIButton) {
        
        self.view.endEditing(true)
        
        EventsManager.logEvent(withNameString: "profile_edit_image", infoDictionary: nil)
        
        ez.runThisInMainThread {
            CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: {[weak self] (img , _ , _, videoUrl) in
                
                if sender == self?.btnUploadIqamaCard{
                    
                    self?.imageViewIqamaCard.image = img
                    
                }else if sender == self?.btnUploadPassport{
                    
                    self?.imageViewPassport.image = img
                    
                }else if sender == self?.btnUploadBirthCert{
                    
                    self?.imageViewBirthCert.image = img
                    
                }else{
                    
                    self?.imageViewIDProof.image = img
                }
                //                sender.setTitle("", for: .normal)
                //                self?.imgViewCamera.image = nil
                //                self?.btnUploadCoverPhoto.setTitle("", for: .normal)
                
                self?.apiUploadImageOrVideo(img: img,btn: sender)
            }) {}
        }
    }
    
    // Upload Cover Image
    @IBAction func actionUploadCoverImage(_ sender: UIButton) {
        
        if UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail{
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.common
            ez.topMostVC?.present(vc, animated: false)
            
            return
        }
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = true
        
        
        if imgViewCoverImg.image == nil{
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { [weak self] (img, _, _, videoUrl) in
                
                guard let self = self else {return}
                
                if (img == nil && videoUrl == nil){
                    
                    self.imgViewCoverImg.image = nil
                    self.dictCoverImage = [:]
                    
                }else{
                    
                    self.imgViewCoverImg.image = img
                    self.apiUploadImageOrVideo(img: img, type: ImageType.coverPic.get())
                }
                
            }) { }
            
        }else{
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage2(pickedListner: { [weak self] (img, _, _, videoUrl) in
                
                guard let self = self else {return}
                
                if (img == nil && videoUrl == nil){
                    
                    self.imgViewCoverImg.image = nil
                    self.dictCoverImage = [:]
                    
                }else{
                    
                    self.imgViewCoverImg.image = img
                    self.apiUploadImageOrVideo(img: img, type: ImageType.coverPic.get())
                }
                
            }) { }
        }
    }
    
    // Upload Profile Image
    @IBAction func actionUploadProfileImage(_ sender: UIButton) {
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        
        if ^self.dictProfileImage?.isEmpty{
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage(isForProfilePic: true, pickedListner: { [weak self] (img, _, _, videoUrl) in
                
                guard let self = self else {return}
                
                if (img == nil && videoUrl == nil){
                    
                    let userData = UserSingleton.shared.loggedInUser?.data
                    
                    self.imgViewProfileImg.image = ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                    self.dictProfileImage = [:]
                    let data = ManualImageData(image: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), isFemale: UserSingleton.shared.loggedInUser?.data?.isFemale, frame: UserSingleton.shared.loggedInUser?.data?.frame)
                    self.imgViewProfileImg.data = data
                    
                }else{
                    
                    let data = ManualImageData(image: img, isFemale: UserSingleton.shared.loggedInUser?.data?.isFemale, frame: UserSingleton.shared.loggedInUser?.data?.frame)
                    self.imgViewProfileImg.data = data
                    self.imgViewProfileImg.image = img
                    self.apiUploadImageOrVideo(img: img, type: ImageType.profilePic.get())
                    
                }
            }) { }
            
        }else{
            
            
            
            CameraGalleryPickerBlock.sharedInstance.pickerImage2(isForProfilePic: true, pickedListner: { [weak self] (img, _, _, videoUrl) in
                
                guard let self = self else {return}
                if (img == nil && videoUrl == nil){
                    
                    let userData = UserSingleton.shared.loggedInUser?.data
                    
                    self.imgViewProfileImg.image = ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                    self.dictProfileImage = [:]
                    
                    let data = ManualImageData(image: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), isFemale: UserSingleton.shared.loggedInUser?.data?.isFemale, frame: UserSingleton.shared.loggedInUser?.data?.frame)
                    self.imgViewProfileImg.data = data
                    
                }else{
                    
                    let data = ManualImageData(image: img, isFemale: UserSingleton.shared.loggedInUser?.data?.isFemale, frame: UserSingleton.shared.loggedInUser?.data?.frame)
                    self.imgViewProfileImg.data = data
                    
                    self.imgViewProfileImg.image = img
                    self.apiUploadImageOrVideo(img: img, type: ImageType.profilePic.get())
                    
                }
            }) { }
            
        }
    }
    
    @objc func actionClubSelection(sender:UIButton){
        
        textFieldChooseClub.becomeFirstResponder()
        
    }
    
    // Choose Primary Secondary Positions
    @IBAction func actionChoosePostions(_ sender: UIButton) {
        
        self.index = sender.tag
        let selectedPrimary = txtFieldPrimaryPostion.text
        let selectedSecondary = txtFieldSecondaryPosition.text
        var positionArray = self.arrPostionListing
        
        switch (sender.tag)  {
        
        case 1 :
            
            if L102Language.isRTL{
                
                let secondaryArray = positionArray.filter({$0.ar == selectedSecondary})
                if secondaryArray.count > 0{
                    let secondaryObject = secondaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: secondaryObject!)
                    positionArray.remove(at: index)
                }
                
            }else{
                
                let secondaryArray = positionArray.filter({$0.en == selectedSecondary})
                if secondaryArray.count > 0{
                    let secondaryObject = secondaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: secondaryObject!)
                    positionArray.remove(at: index)
                }
                
            }
            
            self.configurePickerViews(array : positionArray , textField : txtFieldPrimaryPostion)
            
        case 2  :
            
            if L102Language.isRTL{
                let primaryArray = positionArray.filter({$0.ar == selectedPrimary})
                if primaryArray.count > 0{
                    let primaryObject = primaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: primaryObject!)
                    positionArray.remove(at: index)
                }
                
            }else{
                let primaryArray = positionArray.filter({$0.en == selectedPrimary})
                if primaryArray.count > 0{
                    let primaryObject = primaryArray.first
                    let arr = positionArray as NSArray
                    let index = arr.index(of: primaryObject!)
                    positionArray.remove(at: index)
                }
            }
            self.configurePickerViews(array : positionArray , textField : txtFieldSecondaryPosition)
        default :
            break
        }
    }
    
    //Handle Selection of State , Country And City
    @IBAction func actionEditNationalityStateCity(_ sender: UIButton) {
        
        self.handleButtonAction(tag: sender.tag)
    }
    
    
    
    //Save And Edit Profile Data
    @IBAction func actionBtnSave(_ sender: UIButton) {
        
        //        setTryoutData()
        
        let value = Validate()
        switch value{
        case .success:
            
            let email = ^txtFieldEmail.text?.trimmed()
            let isPhoneChanged = UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^txtFieldPhone.text
            let iscountryCodeChanged = UserSingleton.shared.loggedInUser?.data?.countryCode ?? "" != btnCountryCode?.titleLabel?.text
            let isEmailChanged = UserSingleton.shared.loggedInUser?.data?.email ?? "" != email
            let isSTCPayChanged = UserSingleton.shared.loggedInUser?.data?.stcPayNo ?? "" != "+966" + ^textFieldSTCNumber.text?.trimmed() && ^textFieldSTCNumber.text?.trimmed() != ""
            
            let isClubSelected = selectedClub?._id != nil
            
            let dq1 = DispatchQueue(label: "q1", attributes: .concurrent)
            let dq2 = DispatchQueue(label: "q2", attributes: .concurrent)
            
            DispatchQueue.global(qos: .userInteractive).async { [weak self] in
                
                if isEmailChanged{
                    
                    self?.dispatchSemaphore = DispatchSemaphore(value: 0)
                    
                    self?.sendOTPForEmail(email: email)
                    
                    self?.dispatchSemaphore.wait()
                }
                
                
                if isPhoneChanged || isClubSelected || iscountryCodeChanged{
                    
                    DispatchQueue.main.async {
                        
                        self?.linkMobile()
                        
                    }
                    
                    self?.dispatchSemaphore.wait()
                    
                }
                
                DispatchQueue.main.async {
                    
                    if isSTCPayChanged{
                        
                        self?.linkSTCMobile()
                        
                    }else{
                        
                        
                        self?.saveDataApi()
                        
                    }
                    
                }
                
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
        
    }
    
    @IBAction func didTapSelectGender(_ sender: UIButton) {
        
        parentGenderTypeButton.subviews.forEach { view in
            view.backgroundColor = UIColor(hexString: "#333333")
            (view as? UIButton)?.isSelected = false
        }
        
        sender.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        sender.isSelected = true
        
        btnMale.isSelected = btnMale == sender
        btnFemale.isSelected = btnFemale == sender
        
        gender = btnMale.isSelected ? "male" : "female"
    }
    
    func setTryoutData(){
        
        //tryout data
        let clubId = selectedClub?._id
        
        //        viewNonSaudiProofsCollection.first?.isHidden
        
        let idCard = ^viewNationIDCollection.first?.isHidden ? nil : (dictIdProofImage["original"] as? String)
        let iqamaCard = ^viewNonSaudiProofsCollection.first?.isHidden ? nil : (dictIqamaImage["original"] as? String)
        let birthCert = ^viewNonSaudiProofsCollection.first?.isHidden ? nil : (dictbirthCertImage["original"] as? String)
        let passportImage = ^viewNonSaudiProofsCollection.first?.isHidden ? nil : (dictPassportImage["original"] as? String)
        
        let idNo = ^viewNationIDCollection.first?.isHidden ? nil :textFieldIDnumber.text
        let iqamaNumber = ^viewNonSaudiProofsCollection.first?.isHidden ? nil : textFieldIqamaNumber.text
        let schoolName = textFieldSchoolName.text
        
        
        let tryOut = Tryout(clubId: clubId, idNo: ^idNo?.trimmed().isBlank ? nil : idNo, idCard: ^idCard?.trimmed().isBlank ? nil : idCard, parentCountryCode: btnParentsCountryCode.currentTitle, parentMobileNo: ^textFieldPhoneNumber.text?.trimmed().isBlank ? nil : ^textFieldPhoneNumber.text, address: ^textFieldAddress.text?.trimmed().isBlank ? nil : ^textFieldAddress.text)
        
        tryOut.iqamaNumber = ^iqamaNumber?.trimmed().isBlank ? nil : iqamaNumber
        tryOut.iqamaCard = ^iqamaCard?.trimmed().isBlank ? nil : iqamaCard
        tryOut.birthCard = ^birthCert?.trimmed().isBlank ? nil : birthCert
        tryOut.passportCard = ^passportImage?.trimmed().isBlank ? nil : passportImage
        tryOut.schoolName = ^schoolName?.trimmed().isBlank ? nil : schoolName
        
        self.tryoutData = tryOut
        
    }
    
    func apiNumberStatus () {
        
        APIManager.shared.request(with: BookAFieldEndPoint.getNumberStatus , completion: { [weak self] (response) in
            switch response {
            
            case .success(let responseData):
                
                guard let data = responseData as? AcademyListModel else {return}
                self?.canEditSTCNumber = ^data.data?.editNumber
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
    }
    
    func saveDataApi(){
        
        //        setTryoutData()
        
        let value = Validate()
        switch value {
        
        case .success:
            
            var profileImageJson : String?
            var coverImageJson : String?
            
            if  dictProfileImage != nil {
                profileImageJson = toJSON(dict: dictProfileImage!)
            }
            
            if dictCoverImage != nil {
                coverImageJson = toJSON(dict: dictCoverImage!)
            }
            
            let loggedInUserData = UserSingleton.shared.loggedInUser?.data
            
            txtFieldUserName.text == loggedInUserData?.userName ? nil : txtFieldUserName.text
            let userNameStr =  txtFieldUserName.text?.replacingOccurrences(of: "@", with: "")
            
            let stcPayNo = ^loggedInUserData?.stcPayNo == "" && ^textFieldSTCNumber.text?.trimmed().isEmpty ? nil : ^loggedInUserData?.stcPayNo != "" && ^textFieldSTCNumber.text?.trimmed().isEmpty ? "" : "+966" + ^textFieldSTCNumber.text?.trimmed()
            let tryoutJson = toJSON(dict: tryoutData?.toJSON() ?? [:])
            
            let router = LoginEndpoint.updateProfile(email: txtFieldEmail.text == ^loggedInUserData?.email ? nil : txtFieldEmail.text,
                                                     fullname: txtFieldFullName.text?.trimmed() == loggedInUserData?.fullName ? nil : txtFieldFullName.text?.trimmed(),
                                                     city: cityId == nil ? "" : cityId,
                                                     state: stateId == loggedInUserData?.state?._id ? nil : stateId,
                                                     nationality: countryId,
                                                     profilePicURL: profileImageJson != nil  ? profileImageJson : nil ,
                                                     coverPic: coverImageJson != nil ? coverImageJson : nil,
                                                     description: txtFieldBio.text == loggedInUserData?.description ? nil : txtFieldBio.text,
                                                     language: L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN",
                                                     primary:  primaryPositionId , secondary: secondaryPositionId,
                                                     dob: txtFieldDOB.text,
                                                     nationalityName: pickedCountry?.name,
                                                     nationalityCode: pickedCountry?.phoneExtension.replacingOccurrences(of: "+", with: ""),
                                                     nationalityCountryCode: ^pickedCountry?.countryCode,
                                                     foot: nil, height: nil, weight: nil, jersey: nil, favClub: nil, favBrand:nil, userName:userNameStr?.trim(), tryOut: nil, clubChampions: nil, clubEstablishYear: nil, stcPayNo: stcPayNo, gender: gender, skip: false, verifyProfilePopup: nil)
            self.apiEditProfile(router: router)
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
    }
    
    
    func showPhonePopup(){
        let vc = StoryboardScene.LoginAndSignup.phoneVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    func showOTPPopup(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        vc.countryCode = countryCode
        vc.phoneNumber = phoneNum
        vc.isSaudiNumber = isSaudi
        vc.isSTCPay = isSTC
        self.present(vc, animated: false, completion: nil)
    }
    
    func showOTPPopupForEmail(email:String?){
        let vc = StoryboardScene.LoginAndSignup.otpVerifyPopup.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.email = email
        vc.delegate = self
        self.present(vc, animated: false, completion: nil)
    }
    
    func sendOTPForEmail(email:String?){
        
        APIManager.shared.request(with: LoginEndpoint.changeEmail(email: email), completion: {[weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                self?.showOTPPopupForEmail(email: email! )
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    func linkMobile() {
        let value = PhoneValidate()
        switch value{
        case .success:
            if UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^txtFieldPhone.text || UserSingleton.shared.loggedInUser?.data?.countryCode ?? "" != ^btnCountryCode?.titleLabel?.text {
                
                APIManager.shared.request(with: LoginEndpoint.linkMobile(countryCode: btnCountryCode.title(for: .normal), mobileNo: txtFieldPhone.text), completion: {[weak self] (response) in
                    
                    switch response {
                    
                    case .success(let responseValue):
                        self?.handleResponse(response: responseValue)
                        
                    case.failure(let str, let msg):
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                    }
                }, loader: true)
                
            }else{
                saveDataApi()
            }
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
        
    }
    
    
    func linkSTCMobile() {
        let value = STCPhoneValidate()
        switch value{
        case .success:
            if UserSingleton.shared.loggedInUser?.data?.stcPayNo ?? "" != ^textFieldSTCNumber.text{
                
                APIManager.shared.request(with: LoginEndpoint.linkSTCMobile(countryCode: btnSTCCountryCode.title(for: .normal), mobileNo: textFieldSTCNumber.text), completion: {[weak self] (response) in
                    
                    switch response {
                    
                    case .success(let responseValue):
                        self?.handleSTCLinkResponse(response: responseValue)
                        
                    case.failure(let str, let msg):
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                    }
                }, loader: true)
                
            }else{
                saveDataApi()
            }
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
        
    }
    
    func handleSTCLinkResponse(response:AnyObject?){
        // guard let responses = response  as? PlayerLoginModal else {return}
        
        EventsManager.logEvent(withNameString: "STCPhoneRegistered", infoDictionary: nil)
        
        //   let step = responses.data?.profileSetUpStep
        
        let phoneNo = "(\(^self.btnSTCCountryCode.title(for: .normal))\(^self.textFieldSTCNumber.text))"
        
        self.dismiss(animated: false, completion: nil)
        self.otpSent(countryCode:^self.btnSTCCountryCode.title(for: .normal),phoneNum:^self.textFieldSTCNumber.text,isSaudi: true,isSTC:true)
        
    }
    
    func handleResponse(response:AnyObject?){
        // guard let responses = response  as? PlayerLoginModal else {return}
        
        EventsManager.logEvent(withNameString: "PhoneRegistered", infoDictionary: nil)
        
        //   let step = responses.data?.profileSetUpStep
        
        let phoneNo = "(\(^self.btnCountryCode.title(for: .normal))\(^self.txtFieldPhone.text))"
        print(^self.btnCountryCode.title(for: .normal))
        
        
        if (unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.saudi != "firebase") || (!unifonicCodes.contains(^self.btnCountryCode.title(for: .normal)) && UserSingleton.shared.outsideSaudi != "firebase"){
            
            self.dismiss(animated: false, completion: nil)
            self.otpSent(countryCode:^self.btnCountryCode.title(for: .normal),phoneNum:^self.txtFieldPhone.text,isSaudi: true)
            
        }else{
            
            PhoneAuthProvider.provider().verifyPhoneNumber(phoneNo, uiDelegate: nil) { [weak self] (verificationID, error) in
                
                guard let self = self else {return}
                if let error = error {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error.localizedDescription, type: .info)
                    return
                }
                
                UserDefaults.standard.set(verificationID, forKey: "authVerificationID")
                self.dismiss(animated: false, completion: nil)
                self.otpSent(countryCode:^self.btnCountryCode.title(for: .normal),phoneNum:^self.txtFieldPhone.text,isSaudi: false)
                
            }
            
        }
    }
}

extension EditProfileViewController: CountryPickerDelegate,PhoneVerificationPopupDelegate, OTPVerificationPopupDelegate,CountryCodeSearchDelegate{
    
    func otpVerifiedSTC(countryCode: String, phoneNum: String) {
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.stcPayNo = phoneNum
        //        loggedInUser?.data?. = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        saveDataApi()
        
    }
    
    
    func didTap(onCode detail: [AnyHashable : Any]!) {
        
        if countryCodeSelectionbtn == btnCountryCode{
            
            self.btnCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
            
        }else if countryCodeSelectionbtn == btnParentsCountryCode{
            
            self.btnParentsCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
        }else if countryCodeSelectionbtn == btnSTCCountryCode{
            
            self.btnSTCCountryCode.setTitle((detail["dial_code"] as! String), for: .normal)
        }
        
    }
    
    
    func otpSent(countryCode:String,phoneNum:String,isSaudi:Bool,isSTC:Bool = false) {
        showOTPPopup(countryCode:countryCode,phoneNum:phoneNum,isSaudi:isSaudi,isSTC:isSTC)
    }
    
    func otpVerified(countryCode:String,phoneNum:String){
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.mobileNo = phoneNum
        loggedInUser?.data?.countryCode = countryCode
        UserSingleton.shared.loggedInUser = loggedInUser
        
        dispatchSemaphore.signal()
        
        //        saveDataApi()
        
    }
    
    func otpVerifiedForEmail(email: String) {
        
        let loggedInUser = UserSingleton.shared.loggedInUser
        loggedInUser?.data?.email = email
        UserSingleton.shared.loggedInUser = loggedInUser
        dispatchSemaphore.signal()
    }
    
    func countryPicker(_ picker: CountryPicker, didSelectCountry country: CountryObj) {
        
        txtFieldNationality.text = L102Language.isRTL ? country.nameArabic : country.name
        let country = Country.countryBy(countryCode: country.iso)
        pickedCountry = country
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        guard let text = textField.text else { return true }
        if textField == txtFieldPhone || textField == textFieldPhoneNumber || textField == textFieldSTCNumber{
            let aSet = NSCharacterSet(charactersIn:"0123456789").inverted
            let compSepByCharInSet = string.components(separatedBy: aSet)
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if  string == numberFiltered {
                
                if text == "" && string == "0" {
                    return false
                }
                
                let newLength = text.count + string.count - range.length
                
                if textField == textFieldPhoneNumber{
                    
                    if btnParentsCountryCode.title(for: .normal) == "+966" {
                        return newLength <= 9
                    } else {
                        return newLength <= 12
                    }
                    
                }else if textField == textFieldSTCNumber{
                    
                    if btnSTCCountryCode.title(for: .normal) == "+966" {
                        return newLength <= 9
                    } else {
                        return newLength <= 12
                    }
                    
                }else{
                    
                    if btnCountryCode.title(for: .normal) == "+966" {
                        return newLength <= 9
                    } else {
                        return newLength <= 12
                    }
                }
                
            } else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "alertTitle.PhoneNoEnglish".localized , type: .info)
                return false
            }
        }
        
        if textField == txtFieldFullName{
            let maxLength = 25
            let currentText = textField.text ?? ""

            guard let stringRange = Range(range, in: currentText) else { return false }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)

            // Digit count check
            let digitCount = updatedText.filter { $0.isNumber }.count

            // Alert if digits exceed 3
            if digitCount > 3 {
             //  showDigitLimitAlert()
                txtFieldFullName.showErrorWithText(errorText: "You can not enter more than 3 numbers in fullname".localized)
                return false
            }
            txtFieldFullName.hideError()
            // Length limit check
            return updatedText.count <= maxLength
        }
        
        
        if (textField == txtFieldUserName) {
            //lblUsernameTip.isHidden = false
            
            
            let maxLength = 25
            let currentText = textField.text ?? ""

            guard let stringRange = Range(range, in: currentText) else { return false }
            let updatedText = currentText.replacingCharacters(in: stringRange, with: string)

            // Digit count check
            let digitCount = updatedText.filter { $0.isNumber }.count

            // Alert if digits exceed 3
            if digitCount > 3 {
             //  showDigitLimitAlert()
                txtFieldUserName.showErrorWithText(errorText: "You can not enter more than 3 numbers in username".localized)
                return false
            }
            txtFieldUserName.hideError()
            // Length limit check
            return updatedText.count <= maxLength
            
            
            let aSet = NSCharacterSet(charactersIn:"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_").inverted
            let compSepByCharInSet = string.components(separatedBy: aSet)
            let numberFiltered = compSepByCharInSet.joined(separator: "")
            
            if  string == numberFiltered {
                
                if text == "" && string == "0" {
                    return false
                }
                
            } else {
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "OnlyAlphabetsAndEnglishNumberAreAllowed".localized , type: .info)
                return false
            }
        }
        
        let newLength = text.count + string.count - range.length
        
        if (textField == txtFieldUserName) {
            return newLength <= 25
        } else {
            return true
        }
        
        
        return true
        
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        //        if textField == txtFieldPhone {
        //            txtFieldPhone.textAlignment = .left
        //        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == txtFieldPhone {
            
            txtFieldPhone.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : (L102Language.isRTL ? .right : .left)
            
        }else if textField == textFieldSTCNumber{
            
            textFieldSTCNumber.textAlignment = (textField.text == textField.placeholder || (textField.text?.isEmpty ?? true)) ? (L102Language.isRTL ? .right : .left) : (L102Language.isRTL ? .right : .left)
            
        }
    }
    
    //MARK: - Functions
    func PhoneValidate() -> Valid {
        
        let value:Valid = Validation.sharedInstance.validate(registerPhone: txtFieldPhone.text, btnCountryCode: btnCountryCode.title(for: .normal))
        return value
        
    }
    
    //MARK: - Functions
    func STCPhoneValidate() -> Valid {
        
        let value:Valid = Validation.sharedInstance.validateSTCPayNo(registerPhone: textFieldSTCNumber.text?.trimmed(), btnCountryCode: "+966")
        return value
        
    }
    
    func setCurrentCountryImage(countryCode:String? = nil)-> String{// fetching current from locale
        
        if var currentCountryCode = (Locale.current as NSLocale).object(forKey: .countryCode) as? String {
            
            currentCountryCode = countryCode == nil ? currentCountryCode : ^countryCode?.uppercased()
            
            let (dialCode,countryName) = Utility.shared.getCountryCallingCode(countryRegionCode: currentCountryCode)
            
            return "+" + dialCode
            
            
        }
        
        return "+966"
    }
}

extension EditProfileViewController:SearchCountryViewControllerDelegate{
    
    func didSelectedItem(item: LanguageHandlerString?, selectionType: SelectionType?) {
        
        switch selectionType{
            
        case .country:
            
            if self.countryId != ^item?._id{
                
                self.txtFieldCity.text = ""
                self.cityId = nil
                
            }
            
            txtFieldCountry.text = L102Language.isRTL ? ^item?.ar : ^item?.en
            self.countryId = item?._id

            break
            
        case .city:
            
            self.cityId = item?._id
            self.txtFieldCity.text = L102Language.isRTL ? ^item?.ar : ^item?.en
            
            
            break
            
        case .nationality:
            
            if L102Language.isRTL{
                txtFieldNationality.text = item?.ar
            }else{
                txtFieldNationality.text = item?.en
            }
            
            let country = Country.countryBy(countryCode: ^item?.iso)
            pickedCountry = country
    
         
        default:
            break
        }
        
    }
    
    
    //MARK: - Api userProfile
    func apiUserProfileData () {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: HomeEndPoint.userProfileData(playerId: UserSingleton.shared.loggedInUser?.data?._id ,offset: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? Profilemodel else {return}
                
                UserSingleton.shared.framesSequence = responses.data?.frames ?? []
                UserSingleton.shared.myProfileData = responses.data
                
                let userDataMyProfile =   UserSingleton.shared.myProfileData
                
                let rating = ^userDataMyProfile?.rating?.toFloat()
                let playerRatedCount = ^userDataMyProfile?.ratedBy?.toString
                if L102Language.isRTL {
                    self?.lblRatingEdit?.text = "(\(playerRatedCount))\(String(format: "%.0f", (^(rating) * 20)))"
                } else {
                    self?.lblRatingEdit?.text = "\(String(format: "%.0f", (^(rating) * 20)))(\(playerRatedCount))"
                }
                
                self?.ratingVieww?.value = CGFloat(rating)
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
}
