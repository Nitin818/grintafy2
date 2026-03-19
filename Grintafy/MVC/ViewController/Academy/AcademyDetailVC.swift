//
//  AcademyDetailVC.swift
//  Grintafy
//
//  Created by Interns on 06/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

enum ENUM_ACADEMY_PAYMENT_POPUP:Int{
    case register = 0
    case renew
    case extend
}

class AcademyDetailVC: FieldDetailViewController {

    @IBOutlet weak var viewAgeGroup: UIStackView!
    @IBOutlet weak var collectionViewAgeGroups: UICollectionView!
    @IBOutlet var lblTitles: [UILabel]!
    @IBOutlet weak var lblEstablishmentDate: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblStartsFrom: UILabel!
    @IBOutlet weak var lblArea: UILabel!
    @IBOutlet weak var lblKm: UILabel!
    @IBOutlet weak var lblAcademyName: UILabel!
    @IBOutlet weak var lblClass: UILabel!
    @IBOutlet weak var imageViewAcademy: UIImageView!
    
    var detailData:Academy?
    var ageGroupCollectionDataSource : CollectionViewDataSource?

    override func viewDidLoad() {
        
        setUpTheme()

        if L102Language.isRTL {
        
            lblEstablishmentDate.textAlignment = .right
            lblPrice.textAlignment = .right
            lblStartsFrom.textAlignment = .right
            lblArea.textAlignment = .right
            lblKm.textAlignment = .right
            lblAcademyName.textAlignment = .right
            lblClass.textAlignment = .right
            txtViewDescription.textAlignment = .right
            
            lblTitles.forEach { (lbl) in
                lbl.textAlignment = .right
            }
            
        } else {
            
            lblEstablishmentDate.textAlignment = .left
            lblPrice.textAlignment = .left
            lblStartsFrom.textAlignment = .left
            lblArea.textAlignment = .left
            lblKm.textAlignment = .left
            lblAcademyName.textAlignment = .left
            lblClass.textAlignment = .left
            
            txtViewDescription.textAlignment = .left
            
            lblTitles.forEach { (lbl) in
                lbl.textAlignment = .left
            }

         //   btnWebsiteURL.c
        }
        
        setupData()
        
        setAlignment()
        
        NotificationCenter.default.addObserver(self, selector: #selector(didCompleteRegistration(notification:)), name: NSNotification.Name.init(rawValue: "ACADEMY_REGISTERED"), object: nil)
        // Do any additional setup after loading the view.
    }
    
    @objc func didCompleteRegistration(notification:Notification){
        
        NotificationCenter.default.removeObserver(self)
        
        if let type = notification.userInfo{
        
            switch (type["type"] as? ENUM_ACADEMY_PAYMENT_POPUP ?? .register){
            
            case .extend:
                Alerts.shared.popUp(with: "Payment Success".localized,
                                    message: "Your request to extend your subscription with %@ has been successfully extended".localizeWithFormat(arguments: ^detailData?.name),
                                    btnTitle: nil)
            case .renew:
                Alerts.shared.popUp(with: "Payment Success".localized,
                                    message: "Your request to renew your subscription with %@ has been successfully renewed.".localizeWithFormat(arguments: ^detailData?.name),
                                    btnTitle: nil)
            case .register:
                Alerts.shared.popUp(with: "Payment Success".localized,
                                    message: "Your registration for this academy is successful".localized,
                                    btnTitle: nil)
            default:
                break
            }
            
       
        }
    }
 
    override func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
 
        themeService.rx
            .bind({ $0.academyTitleColor }, to: (lblKm.rx.textColor))
            .bind({ $0.academyTitleColor }, to: (lblStartsFrom.rx.textColor))
            .bind({ $0.academyTitleColor }, to: (lblPrice.rx.textColor))
            .bind({ $0.academyTitleColor }, to: (lblAcademyName.rx.textColor))
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        lblTitles.forEach { (lbl) in
            lbl.textColor = AppMode.isDarkMode ? UIColor.white : UIColor(hexString: "#1C1C1C")
        }
        
        btnBooking.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }
    
    func setupData(){
        
        if let img = detailData?.logoImage?.original {
            
            let imgUrl = URL(string : img)
            imageViewAcademy.loadImageWithUrl(with: imgUrl)
        }
        
        lblArea.text = ^detailData?.address
        lblClass.text = detailData?.className
        
        lblAcademyName.text = detailData?.name
        
        let currency = L102Language.isRTL ? ^detailData?.currencyId?.nameAr : ^detailData?.currencyId?.nameEn

        
        lblPrice.text = detailData?.enumPaymentType == .online ? currency + " \(^detailData?.pricing?.first?.totalPrice?.removeZerosFromEnd())" : currency + " \(^detailData?.price)"
        
        if let millsec = detailData?.date as? Double {
            
            let dateString = String(millsec).miliSecondToDateStringWithLocale(format: "dd MMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

            lblEstablishmentDate.text = dateString
        }
        
        txtViewDescription.text = ^detailData?.description
        
        setupReadMoreTextView()
        
        if !(detailData?.registration ?? []).isEmpty && detailData?.enumPaymentType == .online{
            
            btnBooking.setTitle(^detailData?.registration?.first?.renew ? "Renew".localized : ^detailData?.registration?.first?.expired ? "Renew".localized : "Extend".localized, for: .normal)
        }
        
        
      if ^detailData?.ageGroup?.isEmpty{

            viewAgeGroup.isHidden = true

        }else{

            viewAgeGroup.isHidden = false
            configureCollectionViewAmenities (arr:detailData?.ageGroup ?? [])
            
        }
        

        if let distance = detailData?.distance {
            let disStr = String(format:"%.1f",distance/1000)
            lblKm.text = disStr + " " + "string.km".localized
        }
        
        self.arrFieldMedia = self.detailData?.academyMedia ?? []
        configureCollectionViewfieldImg(items: self.detailData?.academyMedia ?? [])
        
        for items in arrFieldMedia {
            
            guard let original = items.original else {return}
            if !(original.contains(".mp4")) {
                
                self.arrayImg.append(original)
            }
        }
        
        let latitude = detailData?.location?[1] ?? 0.0
        let longitude = detailData?.location?[0] ?? 0.0
        
        lblMapFieldName.text = ^detailData?.address

        imgFieldLocation.addTapGesture { (gesture) in
            self.openGoogleMapApp(latitude: latitude, longitude: longitude)
        }
        
        plotMapsScreenshot(latitude: latitude, longitude: longitude)

    }
    
    
    override func actionLikeFieldOrShare(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        handleShare()
    }

    override func handleShare() {
        
        guard let academyId = detailData?._id else {return}
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.academy.rawValue , id : academyId, txt: ^self.detailData?.name)
    }
    
    override func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
    }
    
    func isMeetAgeGroup()-> Bool{
        
        let dob = UserSingleton.shared.loggedInUser?.data?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
     
        let ageGroup = checkAgeGroup(age:myAge)
        
        return ^detailData?.ageGroup?.contains(^ageGroup.lowercased())
    }

    func checkAgeGroup(age:Int) -> String{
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
            return "20-24"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
    
    override func btnBookField(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if ez.topMostVC is AcademyRegisterPopupVC {
            return
        }
        
        
        if !(isMeetAgeGroup()){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You don’t meet age restriction".localized, type: .info)
            return
        }
        
        
        if !(^detailData?.registration?.isEmpty) && detailData?.enumPaymentType == .online{
            
            let vc = StoryboardScene.LoginAndSignup.AcademyRegisterPopupVC.instantiate()
            vc.popUpType = .academySubscription
            vc.academy = self.detailData
            self.presentVC(vc)
            
            
            
            return
        }
        
        
        switch detailData?.enumPaymentType {
        
        case .online:
            
            let vc = StoryboardScene.Miscelleneous.academyOnlineRegistrationViewController.instantiate()
            vc.academy = self.detailData
            self.navigationController?.pushViewController(vc, animated: true)
            
        case .cash:
            
            
            let vc = StoryboardScene.LoginAndSignup.AcademyRegisterPopupVC.instantiate()
            vc.popUpType = PopType.academyRegistration
            vc.academy = self.detailData
            vc.blockDataUpdate = { [weak self] (data) in
                
                ez.runThisAfterDelay(seconds: 0.9) {
                    
                    Alerts.shared.popUp(with: "Thank you for your registration".localized, message: "Your request has been successfully sent".localized + "\n" + "Academy will contact you soon.".localized, btnTitle: "Continue",isFromSTCPay: true)
             
                }
                
            }
            ez.topMostVC?.presentVC(vc)
            
        default:
            break
        }
 
        
    }
    
    //MARK: - CONFIGURE AMENTIES COLECTIONVIEW
     func configureCollectionViewAmenities (arr:[String]) {
         
         collectionViewAgeGroups?.registerNibs(nibNames: [.AcademyAgeGroupCollectionViewCell])
         
         ageGroupCollectionDataSource = CollectionViewDataSource.init(items: arr, collectionView: collectionViewAgeGroups, cellIdentifier: "AcademyAgeGroupCollectionViewCell", headerIdentifier: nil, cellHeight: 36, cellWidth: 28, configureCellBlock: { (cell, item, indexPath) in
             
             guard let cell = cell as? AcademyAgeGroupCollectionViewCell else { return }
             cell.configureCell(ageGroup: item as? String)
         
         }, aRowSelectedListener: { (indexPath, item) in
             
             
         }, willDisplayCell: { (indexPath) in
         }, scrollViewDelegate: {  (scrollView) in
         })
         
         self.collectionViewAgeGroups.dataSource = ageGroupCollectionDataSource
         self.collectionViewAgeGroups.delegate   = ageGroupCollectionDataSource
         self.collectionViewAgeGroups.reloadData()
     }
    
}
