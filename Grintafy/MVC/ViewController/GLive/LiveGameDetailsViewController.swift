//
//  LiveGameDetailsViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 2/27/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class LiveGameDetailsViewController: BaseViewController,UIScrollViewDelegate {

    @IBOutlet var lblGameTitle: UILabel?
    @IBOutlet var lblDateTime: UILabel?
    @IBOutlet var lblPrice: UILabel?
    @IBOutlet var lblOrganizerName: UILabel?
    @IBOutlet var imgOrganizer: GrintafyPlayerCardImageView?
    @IBOutlet var btnChatOrganizer: UIButton?
    @IBOutlet var btnCallOrganizer: UIButton?
    @IBOutlet var imgField: UIImageView?
    @IBOutlet var lblFieldName: UILabel?
    @IBOutlet var lblFieldPrice: UILabel?
    @IBOutlet var lblFieldRatingCount: UILabel?
    @IBOutlet var lblRatingView: HCSStarRatingView?
    @IBOutlet weak var scrollView: UIScrollView?
    @IBOutlet weak var imgArrow: UIImageView?
    @IBOutlet weak var mStackView: UIStackView!
    @IBOutlet var vwTopDetailsBg: UIView!
    @IBOutlet var subViewOrganizer: UIView!
    @IBOutlet var vwSubmit: UIView!

    var gameDataObj: LiveGameData?
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        imgOrganizer?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        btnChatOrganizer?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1), forState: .normal)
        btnCallOrganizer?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1), forState: .normal)

        btnCallOrganizer?.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_call"):  #imageLiteral(resourceName: "ic_call"), for: .normal)
        btnChatOrganizer?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_org"):#imageLiteral(resourceName: "ic_chat_org") , for: .normal)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.gameDetailsVwTopDetailsBg }, to: (vwTopDetailsBg.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (vwSubmit.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblGameTitle?.rx.textColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblDateTime?.rx.textColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblFieldRatingCount?.rx.textColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblPrice?.rx.textColor)!))
            .bind({ $0.gameDetailsVwTopDetailsSubBg }, to: (subViewOrganizer.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblOrganizerName?.rx.textColor)!))

            .disposed(by: self.disposeBag)

        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        if L102Language.isRTL {
            imgArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        scrollView?.isHidden = true
        scrollView?.delegate = self
        imgOrganizer?.addTapGesture {[weak self] (gesture) in
            if let otherUserId  = self?.gameDataObj?.createdBy?._id {
                let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
                vc.otherUserId = otherUserId
                self?.pushVC(vc)
            }
        }
        
        if let obj = gameDataObj {
            self.setupGameAndFieldData(gameData: obj)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.view.endEditing(true)
    }
    
    func setupGameAndFieldData(gameData: LiveGameData) {
        gameDataObj = gameData
        scrollView?.isHidden = false
        lblGameTitle?.text = gameData.title
        let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
            lblDateTime?.text = ^date  +  " · "  + "\u{200E}" + ^gameData.time  +  " · " + ^dayName
            
        } else {
            lblDateTime?.text = ^date  +  " · "   + ^gameData.time + " · " +  ^dayName
        }
        
        let amountTxt = " " + "string.SAR".localized + " " + ^gameData.price?.toString + " · "
        let durationTxt = " " + ^gameData.duration + " " + "string.hrs".localized
        
        lblPrice?.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Price:".localized , amountTxt,  "Duration:".localized, durationTxt], arrColor: [AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1), AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)], arrFont: [AppFontName.bold.get(), AppFontName.normal.get() , AppFontName.bold.get(), AppFontName.normal.get()] , arrSize: [16.0 ,16.0, 16.0 ,16.0], arrNextLineCheck: [false , false, false , false])
        
        lblOrganizerName?.text = gameData.createdBy?.fullName
        imgOrganizer?.data = gameData
        imgOrganizer?.loadImageWithUrl(with: URL(string : ^gameData.createdBy?.profilePicURL?.thumbnail), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        imgField?.loadImageWithUrl(with: URL(string : ^gameData.fieldMainImage?.thumbnail), placeholderImage: R.image.gameBg(), options: .highPriority, completed: nil)
        imgOrganizer?.shield = ^gameData.createdBy?.shield
        imgOrganizer?.isFemale = ^gameData.createdBy?.isFemale

        lblFieldName?.text = gameData.fieldName
        
        lblFieldPrice?.text = "string.SAR".localized + " " + ^gameData.price?.toString
        
        lblFieldName?.textColor = AppMode.isDarkMode ? UIColor.white : UIColor(hexString: "3B3B3B") 
        
        let peopleCount = ^gameData.fieldRating?.toString
        
        let avgRating = ^gameData.fieldAvgRating?.toFloat()
        
        if L102Language.isRTL {
            lblFieldRatingCount?.text = "(\(peopleCount))\(String(format: "%.0f", (^(avgRating) * 20)))"
        } else {
            lblFieldRatingCount?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))(\(peopleCount))"
        }
        lblRatingView?.value = CGFloat(avgRating)
    }
    
    @IBAction func bookNextGame(_ sender: Any) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        guard let vc = R.storyboard.gLive.gliveFieldsVC() else {return}//storyboard?.instantiateVC(GliveFieldsVC.self) else { fatalError() }
//        vc.isFromDiscoverTab = false
      //  StoryboardScene.SideMenu.organiserRatingDetailViewControler.instantiate()
        vc.fieldId = gameDataObj?.fieldId
        ez.topMostVC?.pushVC(vc)
    }
    
    // Call To Game organiser
    @IBAction func actionCallToGameOwner(_ sender: Any) {
        
        if let countryCode = gameDataObj?.createdBy?.countryCode , let phoneNumber =  gameDataObj?.createdBy?.mobileNo {
            self.callToANumber(number : countryCode + phoneNumber)
        }
    }
    
    // Initaiate Group Chat
    @IBAction func btnActionChat(_ sender: Any) {
        
        guard let userId = gameDataObj?.createdBy?._id, let name = gameDataObj?.createdBy?.fullName, let profilePic = gameDataObj?.createdBy?.profilePicURL?.original else {
            return
        }
        self.initiateChat(userId, name, profilePic)
    }
    
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        var previousOffset:CGFloat = 0.0
//        var rect = self.mStackView.frame
//        rect.origin.y += previousOffset - scrollView.contentOffset.y
//        previousOffset = scrollView.contentOffset.y
//        self.mStackView.frame = rect
    }
}
