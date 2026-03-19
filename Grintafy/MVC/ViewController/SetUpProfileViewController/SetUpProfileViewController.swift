//
//  SetUpProfileViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 13/07/17.
//  Copyright © 2017 Code-Brew Labs. All rights reserved.
//

import UIKit
import NotificationCenter
import EZSwiftExtensions
import FirebaseAnalytics

class SetUpProfileViewController: BaseViewController  {
    
    //MARK: - Outlets
    @IBOutlet weak var containerViewProfile: UIView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet weak var lblMySkill: UILabel!
    @IBOutlet weak var lblPersonal: UILabel!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var lblNext: UILabel!
    
    //make optional of coountry state ,
    
    //MARK:-Properties
    fileprivate var personalProfileVc = PersonalProfileViewController()
    
    var technicalSkillVc = StoryboardScene.LoginAndSignup.technicalSkillViewController.instantiate()
    var arrPersonal  = [String : String]()
    var primaryPosition   : String?
    var secondaryPosition : String?
    var arrImages = [UIImage]()
    var arrImageNames = [String]()
    var point     : CGPoint?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUpUI()
        
        
    }
    
    //MARK: - Intial Setup
    func setUpUI() {
        lblNext.text = "buttonTitle.next".localized
        if L102Language.isRTL{
            btnSubmit.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func getData(country: String?, state: String?, city: String?, dob: String?, desc: String? , img : UIImage? , imgCover : UIImage?, referralCode: String?, nationalityName:String?,nationalityCountryCode:String?,nationalityCode:String?) {
        
        guard let dobVal = dob , let desVal =  desc else {return}
        
       // arrPersonal[Keys.fullName.rawValue] = nameVal
        arrPersonal[Keys.countryId.rawValue] = country
        arrPersonal[Keys.stateId.rawValue] = state
        arrPersonal[Keys.city.rawValue] = city
        arrPersonal[Keys.dob.rawValue] = dobVal
        arrPersonal[Keys.description.rawValue] = desVal
        arrPersonal[Keys.referralCode.rawValue] = ^referralCode
        arrPersonal[Keys.nationalityName.rawValue] = nationalityName
        arrPersonal[Keys.nationalityCountryCode.rawValue] = nationalityCountryCode
        arrPersonal[Keys.nationalityCode.rawValue] = nationalityCode
        
        
//        arrPersonal.append(nameVal)
//        arrPersonal.append(counVal)
//        arrPersonal.append(stateVal)
//        arrPersonal.append(cityVal)
//        arrPersonal.append(dobVal)
//        arrPersonal.append(desVal)
        
        if let image = profile?.profileImage {
            arrImages.append(image)
            arrImageNames.append("profilePic")
        }
        
        if let coverImage = profile?.coverImage {

            arrImages.append(coverImage)
            arrImageNames.append("coverPic")
        }
    }
    
    //MARK: - Api's Profile SetUp
    func apiProfileSetUp() {
//        let country = personalProfileVc.nationality
//        let router = LoginEndpoint.profilesetUp(
//                                                dob:  arrPersonal[Keys.dob.rawValue],
//                                                city: arrPersonal[Keys.city.rawValue],
//                                                state:  arrPersonal[Keys.stateId.rawValue],
//                                                nationality: arrPersonal[Keys.countryId.rawValue],
//                                                speed:  String(technicalSkillVc.speed),
//                                                shooting:  String(technicalSkillVc.shooting),
//                                                dribbling:  String(technicalSkillVc.dribbling),
//                                                passing:  String(technicalSkillVc.passing),
//                                                stamina:  String(technicalSkillVc.stamina),
//                                                attitude:  String(technicalSkillVc.attitude),
//                                                primary: self.primaryPosition, secondary: self.secondaryPosition,
//                                                lat: Locations.lat.getLoc(),
//                                                lng: Locations.longitutde.getLoc(),
//                                                deviceType:HelperNames.deviceType.get(),
//                                                deviceToken: HelperNames.deviceToken.get(),
//                                                defense: /technicalSkillVc.collectionStackViews?[0].isHidden ? nil : String(technicalSkillVc.defence) ,
//                                                goalKeeping: /technicalSkillVc.collectionStackViews?[1].isHidden ? nil : String(technicalSkillVc.goalKeeping),
//                                                referralCode: arrPersonal[Keys.referralCode.rawValue],
//                                                nationalityName: country?.name,
//                                                nationalityCode: country?.phoneExtension.replacingOccurrences(of: "+", with: ""),
//                                                nationalityCountryCode: /country?.countryCode)
//        APIManager.shared.request(withImages: router, images: arrImages, imageNames: arrImageNames, videos: nil, videosName: nil, videoExtentions: nil, audios: nil , audioNames : nil) { (response) in
//
//            switch response {
//
//                case .success(_):
//                    let paramForGoogleAnalytic: [String: Any] = ["userId": /self.arrPersonal[Keys.userId.rawValue],
//                                                  "userName": /self.arrPersonal[Keys.userName.rawValue]]
//                    Analytics.logEvent("registration_complete", parameters: paramForGoogleAnalytic)
//                    EventsManager.logEvent(withNameString: "ProfileSetupDone", infoDictionary: nil)
//                    UserDefaults.standard.set(true, forKey: "newUser")
//                    UserDefaults.standard.set(false, forKey: "firsttimeEntering")
//
//                    self.changeWindowRootViewController()
//                    self.initializeChatListners()
//
//                case.failure(let str, let msg):
//                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//                    }
//
//        }
        
    }

    // MARK:- Next Button Action

//    @IBAction func actionNext(_ sender: Any) {
//        
//        if lblNext.text == "buttonTitle.submit".localized {
//            
//            switch Validate(primary: /technicalSkillVc.textFieldPrimary.text, secondary: /technicalSkillVc.textFieldSecondary.text) {
//                
//            case .success:
//                self.primaryPosition   = /technicalSkillVc.primaryPositionId
//                self.secondaryPosition = /technicalSkillVc.secondaryPositionId
//                self.apiProfileSetUp()
//                
//            case .failure(let str):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//            }
//        }
//        else {
//            
//            let value =  self.personalProfileVc.ValidatePersonalData()
//            
//            if (value) {
//                
//                self.getData(
//                             country: personalProfileVc.countryId,
//                             state: personalProfileVc.stateId,
//                             city: personalProfileVc.cityId,
//                             dob: personalProfileVc.textFeildDOB.text?.trimmed(),
//                             desc: personalProfileVc.textFieldDescription.text?.trimmed(),
//                             img: personalProfileVc.imgViewProfile.image ,
//                             imgCover: personalProfileVc.imgViewCover.image,
//                             referralCode: personalProfileVc.textfieldReferral.text?.trimmed(),
//                             nationality: personalProfileVc.nationality)
//                
//                    UIView.transition(from: self.personalProfileVc.view, to: self.technicalSkillVc.view, duration: 0.2, options: .transitionCrossDissolve, completion: { (value) in
//                        
//                        self.technicalSkillVc.view.frame = self.personalProfileVc.view.frame
//                        self.personalProfileVc.removeFromParent()
//                        
//                        self.containerViewProfile.addSubview(self.technicalSkillVc.view)
//                        self.lblNext.text = "buttonTitle.submit".localized
//                        ez.runThisAfterDelay(seconds: 0.20, after: {
//                            
//                            self.lblPersonal.textColor = UIColor.gray
//                            
//                            self.point = self.viewSlider.center
//                            self.point?.x = self.lblMySkill.center.x
//                            self.viewSlider.center = self.point!
//                            
//                            self.viewSlider.layoutIfNeeded()
//                        })
//                    })
//                
//                
////                let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
////                vc.popUpType = .SetSkillsPopUp
////                presentVC(vc)
//            }
//        }
//    }
//    
//    func Validate(primary: String , secondary: String) -> Valid {
//        
//        let value : Valid = Validation.sharedInstance.validate(skills : primary , secondary : secondary)
//        return value
//    }
        
    // MARK:- Prepare For Segue
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        let destination = segue.destination
        
        if let personalProVc  = destination as? PersonalProfileViewController {
            personalProfileVc = personalProVc
        }
    }
}
