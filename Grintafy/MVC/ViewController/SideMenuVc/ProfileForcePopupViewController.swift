//
//  ProfileForcePopupViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 10/11/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class ProfileForcePopupViewController: CampRegisterConfirmDetailViewController {

    @IBOutlet weak var viewSecondaryPosition: UIView!
    @IBOutlet weak var viewPrimaryPosition: UIView!
    @IBOutlet weak var stackViewPositions: UIStackView!
    @IBOutlet weak var lblPositions: LabelTitle!
    @IBOutlet weak var viewNationality: UIView!
    @IBOutlet weak var viewCity: UIView!
    @IBOutlet weak var viewCountry: UIView!
    @IBOutlet weak var viewMobileNo: UIView!
    @IBOutlet weak var viewDateOfBirth: UIView!
    
    var profilePopupData:ProfilePopupData?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        handlingFieldsUIFromServerData()
        
        
    }
    
    func handlingFieldsUIFromServerData(){
        
        viewNationality.isHidden = ^profilePopupData?.nationalityField == false
        viewDateOfBirth.isHidden = ^profilePopupData?.dobField == false
        viewMobileNo.isHidden = ^profilePopupData?.mobileNoField == false
        viewCity.isHidden = ^profilePopupData?.cityField == false
        viewCountry.isHidden = ^profilePopupData?.countryField == false
        viewSecondaryPosition.isHidden = ^profilePopupData?.secondaryPositionField == false
        lblFullName.isHidden = ^profilePopupData?.fullNameField == false
        viewPrimaryPosition.isHidden = ^profilePopupData?.primaryPositionField == false
        lblPositions.isHidden = viewSecondaryPosition.isHidden && viewPrimaryPosition.isHidden
    }
    
    override func dismissVc(tapGestureRecognizer: UITapGestureRecognizer) {
        
        
        
    }
    
    override func didTapConfirmDetails(_ sender: UIButton) {
        
        let valid : Valid = validate(confirmCampDetails: ^lblFullName.text?.trimmed(), dob: textFieldDOB.text?.trimmed(), country: tfCountry.text, city: textFieldCity.text, nationality: textFieldNationality.text, primary: textFieldPrimary.text, secondary: textFieldSecondary.text,mobileNum:textFieldMobileNumber.text,countryCode: btnCountryCode.currentTitle)
        
        switch valid {
            
        case .success:
            
            let isPhoneChanged = UserSingleton.shared.loggedInUser?.data?.mobileNo ?? "" != ^textFieldMobileNumber.text
            
            self.dispatchSemaphore = DispatchSemaphore(value: 0)
            DispatchQueue.global(qos: .userInteractive).async { [weak self] in
           
                if isPhoneChanged{
                    
                    DispatchQueue.main.async {
                        self?.linkMobile()
                    }
                    
                    self?.dispatchSemaphore.wait()
                }
                
                DispatchQueue.main.async {
                    
                    self?.saveDataApi2()
                    
                }
                
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
        }
    }
    
    override func saveDataApi2() {
            
            let router = LoginEndpoint.updateProfile(email: nil,
                                                     fullname: ^lblFullName.text?.trimmed(),
                                                     city: cityId == nil ? "" : cityId,
                                                     state: nil,
                                                     nationality: countryId,
                                                     profilePicURL: nil ,
                                                     coverPic: nil,
                                                     description: nil,
                                                     language: nil,
                                                     primary:  primaryPositionId , secondary: secondaryPositionId,
                                                     dob: textFieldDOB.text,
                                                     nationalityName: nationality?.name,
                                                     nationalityCode: nationality?.phoneExtension.replacingOccurrences(of: "+", with: ""),
                                                     nationalityCountryCode: nationality?.countryCode,
                                                     foot: nil, height: nil, weight: nil, jersey: nil, favClub: nil, favBrand:nil, userName:nil, tryOut: nil, clubChampions: nil, clubEstablishYear: nil, stcPayNo: nil, gender: nil,skip: false, verifyProfilePopup: true)
            self.apiConfirmDetails2(router: router)
    }

    func validate(confirmCampDetails fullName:String?,dob:String?,country: String? ,city : String? ,nationality:String?,primary : String?, secondary : String?,mobileNum:String?,countryCode:String?  ) -> Valid {
        
        if (^fullName).isEmpty && lblFullName.isHidden == false{
            return .failure("alert.enterFullName".localized)
        }
        if (^dob).isEmpty && viewDateOfBirth.isHidden == false{
            return .failure("alert.enterDOB".localized)
        }
        
        var phoneValid:Valid = .success
        
        if (viewMobileNo.isHidden == false){
          phoneValid = Validation.sharedInstance.validate(registerPhone: mobileNum, btnCountryCode: countryCode)
        }
        
        switch phoneValid{
        case .success:
            
            if (^country).isEmpty && viewCountry.isHidden == false{
                return .failure("alert.enterCountry".localized)
            }
            if (^city).isEmpty && viewCity.isHidden == false{
                return .failure("alert.enterCity".localized)
            }

            if (^nationality).isEmpty && viewNationality.isHidden == false{
                return .failure("alert.enterNationality".localized)
            }
            
            if (^primary).isEmpty && viewPrimaryPosition.isHidden == false{
                return .failure("alert.enterPrimaryPosition".localized)
            }
            if (^secondary).isEmpty && viewSecondaryPosition.isHidden == false{
                
                return .failure("alert.enterSecondaryPosition".localized)
            }
            
            if (^primary == ^secondary) {
            
                return .failure("alert.PrimarySecondaryPositionCanNotBeSame".localized)
            }
            
            return .success
            
        default:
            
            return phoneValid
        }
        
       
    }
}
