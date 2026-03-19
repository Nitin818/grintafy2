//
//  FieldDetailViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 03/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import IBAnimatable
import EasyTipView
import EZSwiftExtensions
import AVFoundation
import AVKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


protocol fieldDetailViewControllerDelegate {
    
    func fieldLike (indexPath : IndexPath , isLiked : Bool?)
}

class FieldDetailViewController: BaseViewController , UIScrollViewDelegate {
    
    //MARK: - Outlets
    @IBOutlet var lblInfoTitles: [UILabel]!
    @IBOutlet weak var collectionViewFieldImg: UICollectionView!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblPriceTime: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblSize: UILabel!
    @IBOutlet weak var lblFieldType: UILabel!
    @IBOutlet weak var lblOwnerName: UILabel!
    @IBOutlet weak var imgOwner: GrintafyPlayerCardImageView2!
    @IBOutlet weak var txtViewDescription: ReadMoreTextView!
    @IBOutlet weak var collectionViewAmenities: UICollectionView!
    @IBOutlet weak var lblDownPayement: UILabel!
    @IBOutlet weak var lblWholePayment: UILabel!
    @IBOutlet weak var imgFieldLocation: UIImageView!
    @IBOutlet weak var lblAvailabilityDate: UILabel!
    @IBOutlet weak var lblAvailabilitySlot: UILabel!
    @IBOutlet weak var lblMapFieldName: UILabel!
    @IBOutlet weak var lblMapFieldAddress: UILabel!
    @IBOutlet weak var btnViewAllReviews: UIButton!
    @IBOutlet weak var btnBooking: AnimatableButton!
    @IBOutlet weak var stackViewAvailableLbl: UIStackView!
    @IBOutlet weak var constraintHeightGLiveLabel: NSLayoutConstraint!
    
    @IBOutlet weak var btnLikeField: UIButton!
    @IBOutlet weak var viewFieldRating: HCSStarRatingView!
    @IBOutlet weak var ratingStackView: UIStackView!
    @IBOutlet weak var pageControlFieldImages: UIPageControl!
    
    @IBOutlet weak var btnWebsiteURL: UIButton!
    @IBOutlet weak var lcConstraintHieghtBottomBtn: NSLayoutConstraint!
    @IBOutlet var lblLiveFieldInfo: UILabel!
    @IBOutlet weak var imgTopGliveBar: UIImageView?
    @IBOutlet weak var viewCenterGliveBar: UIView?
    @IBOutlet weak var constBottomLblGlive: NSLayoutConstraint!
    
    @IBOutlet weak var lblAboutTheField: UILabel!
    @IBOutlet weak var lblWebsiteUrl: UILabel!
    @IBOutlet weak var lblAmenities: UILabel!
    @IBOutlet weak var lblBookingFee: UILabel!
    @IBOutlet weak var lblWholePay: UILabel!
    @IBOutlet weak var lblDownPay: UILabel!

    //MARK: - Properties
    var tipView : EasyTipView?
    var preference =  EasyTipView.Preferences()
    
    var filedImgCollectionDataSource : CollectionViewDataSource?
    var amentiesCollectionDataSource : CollectionViewDataSource?
    var arrFieldImg = ["","" ,"",""]
    var arrAmenities = [Amenities]()
    
    var fieldDetailModel : DescriptionData?
    var isFromDiscoverTab = false
    var isHideBottomBtn = false

    
    var bookingDetail : BookingDetail?
    
    var delegate : fieldDetailViewControllerDelegate?
    
    var prevoiusIndexPath = IndexPath()
    var commentDataSource : [FieldReviewData]?
    
    var arrFieldMedia = [FieldMedia]()
    
    var arrImages = [INSPhotoViewable]()
    var arrayImg = [String]()
    
    var isManualBooking = false
    let disposeBag = DisposeBag()
    var promoCode:String?
    var currency:String{
        
        let currency = (^UserSingleton.currentCountryCode == "EG" && ^fieldDetailModel?.isManual) ? "EGP".localized : "string.SAR".localized
        
        return currency
    }

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        btnBooking.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        imgOwner.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFieldName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPriceTime.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblRating.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblSize.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFieldType.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblWholePayment.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblDownPayement.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAboutTheField.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblWebsiteUrl.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAmenities.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBookingFee.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblWholePay.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblDownPay.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnBooking.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        }


    //MARK: - Life Cycle Function
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        if !isHideBottomBtn{
            self.addBottomView()
        }
        
        apiGetFieldReview()

//        self.apiAdvertisement(type: 2, fieldId: fieldDetailModel?._id)
        
        if let amenities = fieldDetailModel?.amenities {
            arrAmenities = amenities
        }
        imgTopGliveBar?.isHidden = !(^fieldDetailModel?.gLiveExists) || !GLiveConstants.isGliveEnabled
        viewCenterGliveBar?.isHidden = !(^fieldDetailModel?.gLiveExists) || !GLiveConstants.isGliveEnabled
        lblLiveFieldInfo.isHidden = !(^fieldDetailModel?.gLiveExists) || !GLiveConstants.isGliveEnabled
        
        setupFieldDesc()
        
        // Languafe
        
        if L102Language.isRTL {
        
            lblSize.textAlignment = .left
            lblFieldType.textAlignment = .left
            lblWholePayment.textAlignment = .left
            lblDownPayement.textAlignment = .left
            lblAvailabilityDate.textAlignment = .left
            lblAvailabilitySlot.textAlignment = .left
            viewFieldRating.transform = CGAffineTransform(scaleX: -1, y: 1)
            txtViewDescription.textAlignment = .right
            btnWebsiteURL.contentHorizontalAlignment = .right
            
            
        } else {
            
            
            txtViewDescription.textAlignment = .left
            btnWebsiteURL.contentHorizontalAlignment = .left
         //   btnWebsiteURL.c
        }
        
        lblInfoTitles.forEach { (lbl) in
            lbl.textAlignment = L102Language.isRTL ? .right : .left
        }
        
        lblWholePay.textAlignment = L102Language.isRTL ? .right : .left
        lblDownPay.textAlignment = L102Language.isRTL ? .right : .left
        lblAboutTheField.textAlignment = L102Language.isRTL ? .right : .left
        lblAmenities.textAlignment = L102Language.isRTL ? .right : .left
        lblWebsiteUrl.textAlignment = L102Language.isRTL ? .right : .left
        lblFieldName.textAlignment = L102Language.isRTL ? .right : .left
        lblPriceTime.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if !GLiveConstants.isGliveEnabled {
            constraintHeightGLiveLabel?.constant = 0
        }
    }
    
    //MARK: - Custom Method
    func BottomButtonProperty (titleText : String , textAlignment : UIControl.ContentHorizontalAlignment , titleInset : UIEdgeInsets){
        
        btnBooking.setTitle(titleText, for: .normal)  //"Select booking dates"
        btnBooking.titleEdgeInsets  = titleInset
        btnBooking.contentHorizontalAlignment = textAlignment
        constBottomLblGlive.constant = UIScreen.main.bounds.height >= 812 ? -8:8
    }
    
    func setupFieldDesc() {
        
        // setTipView
        preference.drawing.font = UIFont(name: AppFontName.normal.get() , size: 12)!
        preference.drawing.foregroundColor = #colorLiteral(red: 0.3710597754, green: 0.4802293777, blue: 0.27366817, alpha: 0.9095235475)
        preference.drawing.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        
        preference.drawing.borderColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.4256161972)
        preference.drawing.borderWidth = 2.0
        
        preference.positioning.contentVInset = 8.0
        EasyTipView.globalPreferences = preference
        
        tipView = EasyTipView.init(text: "", preferences: preference, delegate: nil)
        
        // check for coming ViewController
        lcConstraintHieghtBottomBtn.constant = isHideBottomBtn ? 0 : 56.0
        
        if let url = URL(string : ^self.fieldDetailModel?.webUrl)?.absoluteString  {
        self.btnWebsiteURL.setTitle(url , for: .normal)
        }
        
        if( isFromDiscoverTab ) {
            
            stackViewAvailableLbl.isHidden = true
//            let bottomValue: Int = fieldDetailModel?.gLiveExists == true ? 14 : 0
            let gliveEnabled = ^fieldDetailModel?.gLiveExists && GLiveConstants.isGliveEnabled
            BottomButtonProperty(titleText: "buttonTitle.selectBookingDates".localized, textAlignment: .center, titleInset: UIEdgeInsets(top: 0, left: 0 , bottom: gliveEnabled == true ? 14 : 0, right: 0))
        
        } else {
            
            stackViewAvailableLbl.isHidden = (bookingDetail?.timeSlot ?? "").isBlank //bookingDetail?.type == Arrays.bookingType.get()[1] ? true : false
            
            if !stackViewAvailableLbl.isHidden {
                
                if let millsec = bookingDetail?.dateArray as? [String] {
                    
                    let dateString = millsec[0].miliSecondToDateStringWithLocale(format: "dd MMM · EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

                    lblAvailabilityDate.text = dateString
                    lblAvailabilitySlot.text = ^bookingDetail?.timeSlot?.lowercased() + " · " + ^fieldDetailModel?.slotDuration + "string.hrs".localized
                }
                
            }
            
            lblLiveFieldInfo.isHidden = true
            BottomButtonProperty(titleText: "buttonTitle.bookSAR".localized + " \(String(describing: ^fieldDetailModel?.price))", textAlignment: L102Language.isRTL ? .right : .left, titleInset: UIEdgeInsets(top: 0, left: 20 , bottom: 14, right: 20))
        }
        
        // Handle Manaul Booking
        if let bool =  fieldDetailModel?.isManual {
            
            if bool {
                isManualBooking = true
                btnBooking.isUserInteractionEnabled = false
                stackViewAvailableLbl.isHidden = true
                let edge = UIScreen.main.safeAreaHeightTop > 20 ? UIEdgeInsets(top: 0, left: 20 , bottom: 14, right: 20) : UIEdgeInsets(top: 0, left: 20 , bottom: 0, right: 20)
            
                BottomButtonProperty(titleText: L102Language.isRTL ? "امكانية الحجز قريبا" : "Booking coming soon".localized, textAlignment: .center, titleInset: edge)
            }
        }
        
        if let value = fieldDetailModel?.isLiked {
        
            btnLikeField.isSelected = value
        }
        // setUp Property's values
        if fieldDetailModel?.reviewedBy == 0 {
            
                btnViewAllReviews.setTitle("buttonTitle.noReviews".localized, for: .normal)
                btnViewAllReviews.isUserInteractionEnabled = false
            
        }else {
            btnViewAllReviews.setTitle("buttonTitle.viewAll".localized + " \(String(describing: ^fieldDetailModel?.reviewedBy)) " + "buttonTitle.reviews".localized, for: .normal)
        }
        
        lblFieldName.text = fieldDetailModel?.name
        
        lblPriceTime.text = currency + " \(String(describing: ^fieldDetailModel?.price)) " + "string.for".localized + " " + "\(String(describing: ^fieldDetailModel?.slotDuration)) " + "string.hr".localized
        
        let avgRating = ^fieldDetailModel?.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.1f", (avgRating)))"
        
        lblSize.text = fieldDetailModel?.size
        lblFieldType.text = L102Language.isRTL ? fieldDetailModel?.groundType?.ar?.capitalized : fieldDetailModel?.groundType?.en?.capitalized
        
        lblSize.text = fieldDetailModel?.size

        imgOwner.updateProfileImage(fieldDetailModel?.guardImage)
        imgOwner.isFemale = false
//        if let img = fieldDetailModel?.guardImage {
//
//             // guard image
//        }
//        imgOwner?.shield = /fieldDetailModel?.guardImage?.shield
//        imgOwner?.isFemale = /fieldDetailModel?.guardImage?.isFemale

        lblOwnerName.text = fieldDetailModel?.guardName
        
        txtViewDescription.text = fieldDetailModel?.description
        
        if let downpaymentFloat =  fieldDetailModel?.downpayment {
            lblDownPayement.text = currency  +  " " + String(format:"%.2f", downpaymentFloat)
        }
        
//        if let price =  fieldDetailModel?.price?.toFloat {
//            lblWholePayment.text = "string.SAR".localized  +  " " + String(format:"%.2f", price)
//        }
        
        lblWholePayment.text = currency  +  " \(String(describing: ^fieldDetailModel?.price))"
        
        lblMapFieldName.text    = fieldDetailModel?.name
        lblMapFieldAddress.text = fieldDetailModel?.address
        
        guard let latitude = fieldDetailModel?.location?[1] , let  longitude = fieldDetailModel?.location?[0]  , let arrImgFields =  fieldDetailModel?.mainImage else {return}
        
        arrFieldMedia = [arrImgFields]
        
        if var arrMediaField = fieldDetailModel?.fieldMediaList {
        
            if arrMediaField.count != 0 {
                arrMediaField.insert(arrImgFields, at: 0)
                arrFieldMedia = arrMediaField
            }
        }
        
        viewFieldRating.value = CGFloat((^fieldDetailModel?.avgRating as NSString).floatValue)
        
        setupReadMoreTextView()
        
        plotMapsScreenshot(latitude: latitude , longitude: longitude)
        
        configureCollectionViewfieldImg(items: arrFieldMedia)
        configureCollectionViewAmenities()
        
        imgFieldLocation.addTapGesture { [weak self] (gesture) in
            self?.openGoogleMapApp(latitude: latitude , longitude: longitude)
        }
        
        for items in arrFieldMedia {
            
            guard let original = items.original else {return}
            if !(original.contains(".mp4")) {
                
                self.arrayImg.append(original)
            }
        }

    }
      
        // Field share feature
        func handleShare() {
            
            guard let fieldId = fieldDetailModel?._id else {return}
            GIFLoader.shared.showGIFLoaderXib()
            self.CreateBranchIOLink(type: DeeplinkType.fieldShared.rawValue , id : fieldId, txt: ^self.fieldDetailModel?.name)
        }
    
    
    //MARk: -  Playing Video
    func actionPlayVideo(url : URL?) {
        
        guard let urlVideo = url  else { return}
        
        let player = AVPlayer(url: urlVideo)
        
        let playerViewController = AVPlayerViewController()
        
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        
        playerViewController.player = player
        
        player.play()
        
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
            
        }
    }


    
    //MARK: -  Map ScreenShot
    
    func plotMapsScreenshot(latitude : Double , longitude : Double) {
        
        do {
            
           let staticMapUrl: String =  "https://maps.google.com/maps/api/staticmap?markers=icon:https://s3-us-west-2.amazonaws.com/grintafybucket/profilePic_1550754872552.png|\(latitude),\(longitude)&\("zoom=16&size=500x500")&sensor=true&maptype=satellite&zoom=16&key=AIzaSyAJOPZwX4i6qZLpX-Wod7xjlr0wtaIrdOI"
            
            let mapUrl = staticMapUrl.mapURL//staticMapUrl.darkThemeURL
            imgFieldLocation?.loadImageWithUrl(with: mapUrl, completed: { (image, error, cacheType, url) in
                if let error = error {
                    debugPrint("ERROR: game map image- \(error.localizedDescription)")
                }
            })
        } catch let error {
            print("\(error.localizedDescription)")
        }
    }
    
    
    //MARK : - Configure CollectionViews
    func configureCollectionViewfieldImg ( items : [FieldMedia] ) {
        
        pageControlFieldImages.numberOfPages = items.count
        pageControlFieldImages.currentPage = 0
        
        pageControlFieldImages.isHidden = items.count == 1
        
        filedImgCollectionDataSource = CollectionViewDataSource.init(items: items  , collectionView: collectionViewFieldImg, cellIdentifier: CellIdentifiers.FieldImgCollectionCell.rawValue, headerIdentifier: nil, cellHeight: collectionViewFieldImg.bounds.height, cellWidth: Screen.WIDTH, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? FieldImgCollectionViewCell else { return }
            guard let model = item as? FieldMedia else {return}
            cell.item = model
            
//            if model.type == "video" {
//                
//                guard let thumb =  model.thumbnail else {return}
//                cell.imgField.loadImageWithUrl(with: URL(string: thumb))
//
//            }else {
//                
//                guard let original =  model.original else {return}
//                cell.imgField.loadImageWithUrl(with: URL(string: original))
//            }

            
        }, aRowSelectedListener: { (indexPath, item) in
            
            guard let item = item as? FieldMedia else {return}
            
            if item.original?.contains(".mp4") == true {
                
                if let url = item.original {
                    
                    self.actionPlayVideo(url : URL(string : url))
                }
                
            }else {
                
                //MARK:- Enlarge Image
                
                self.arrImages = []
                
                for imageActivities in self.arrayImg {
                    
                    let imgUrl = URL(string : imageActivities)
                    
                    let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: nil)
                    self.arrImages.append(img)
                }
                
                let currentPhoto = self.arrImages[(indexPath as IndexPath).row]
                
                let galleryPreview = INSPhotosViewController(photos: self.arrImages, initialPhoto: currentPhoto, referenceView: self.collectionViewFieldImg)
                
                if let controller = ez.topMostVC  {
                    controller.present(galleryPreview, animated: true, completion: nil)
                }
            }
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
            let pageWidth = scrollView.frame.width
            self.pageControlFieldImages?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
            
        })
        self.collectionViewFieldImg.dataSource = filedImgCollectionDataSource
        self.collectionViewFieldImg.delegate   = filedImgCollectionDataSource
    }
    
    
    //MARK: - CONFIGURE AMENTIES COLECTIONVIEW
    func configureCollectionViewAmenities () {
        amentiesCollectionDataSource = CollectionViewDataSource.init(items: arrAmenities, collectionView: collectionViewAmenities, cellIdentifier: CellIdentifiers.AmenitiesCollectionCell.rawValue, headerIdentifier: nil, cellHeight: 40, cellWidth: 40, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? AmenitiesCollectionViewCell else { return }
            
            if let model = item as? Amenities {
            
                cell.item = AppMode.isDarkMode ? model.darkModeImage : model.greenImage
                cell.amenitiesName = L102Language.isRTL ? model.nameAr :  model.nameEn
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            guard let model    = item as? Amenities  else { return }
            self.tipView?.dismiss()
            
            if  let cell = self.collectionViewAmenities.cellForItem(at: indexPath) {
                self.tipView? = EasyTipView.init(text:^(L102Language.isRTL ? model.nameAr :  model.nameEn))
                self.tipView?.show(animated: true, forView: cell, withinSuperview: self.view)
            }
            
        }, willDisplayCell: { (indexPath) in
        }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewAmenities.dataSource = amentiesCollectionDataSource
        self.collectionViewAmenities.delegate   = amentiesCollectionDataSource
        
    }
    
    
    func setupReadMoreTextView() {
        
        let readMoreTextAttributes: [NSAttributedString.Key: Any] = [
            NSAttributedString.Key.foregroundColor: UIColor.red,
            ]
        let readLessTextAttributes = [
            NSAttributedString.Key.foregroundColor: UIColor.red,
            ]
        
        txtViewDescription.attributedReadMoreText = NSAttributedString(string: "string.more".localized, attributes: readMoreTextAttributes)
        txtViewDescription.attributedReadLessText = NSAttributedString(string: "string.less".localized, attributes: readLessTextAttributes)
        
    }
    
    
    //MARK: - ScrollView Delegate
    func scrollViewDidScroll(_ scrollView: UIScrollView){
    
        self.tipView?.dismiss()    
    } // any offset changes
    
    
    
    //MARK: -  apiGetFieldReview
    
    func apiGetFieldReview () {
        guard let groundId = fieldDetailModel?._id else { return }
        APIManager.shared.request(with: BookAFieldEndPoint.getFieldReviews(groundId: groundId), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue as? FieldReviewModal else { return }
                
                if let arr = response.data {
                    self?.commentDataSource = arr
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
    // Api Fields Like
    func apiLikeField (isLike : String? , fieldId: String?) {
        
        APIManager.shared.request(with: BookAFieldEndPoint.likeFields(fieldId: fieldId, isLike: isLike) , completion: { (response) in
            switch response {
                
            case .success(_):
                self.delegate?.fieldLike(indexPath: self.prevoiusIndexPath, isLiked: (isLike == "true"))
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    //MARK: - Open Browser
    func openLinkInBrowser (url : String) {
        
        var link = "http://"
        
        if url.contains("http") || url.contains("Http") {
            link = url
            
        } else {
            link.append(url)
        }
        
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        DispatchQueue.main.async(execute: {
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
        })
    }
   
}

//MARK:- Button Actions
extension FieldDetailViewController {
    
    @IBAction func actionBtnWebsiteURL(_ sender: Any) {
        
        self.openLinkInBrowser (url : ^self.fieldDetailModel?.webUrl)
        
    }
    
    @IBAction func btnViewAllReviews(_ sender: Any) {
        
        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
        vc.popUpType = .ReviewPopUp
        vc.arrDataSource = commentDataSource
        presentVC(vc)
    }
    
    @IBAction func btnCall(_ sender: Any) {
        
//        if let countryCode = fieldDetailModel , let phoneNumber =  gameDetailModel?.data?.creatorMobileNo {
//            self.callToANumber(number : countryCode + phoneNumber)
//        }
        
        guard let phoneNO = fieldDetailModel?.guardContactNo else {return}
         self.callToANumber(number : phoneNO)
    }
    
    
    @IBAction func btnBookField(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if isManualBooking {
            
        } else {
            
            if isFromDiscoverTab {
                
                let vc = StoryboardScene.BookAField.bookAFieldViewController.instantiate()
                vc.promoCode = self.promoCode
                vc.isFromDiscoverTab = true
                vc.fieldDetailModel = self.fieldDetailModel
                
                pushVC(vc)
                
            }else {
                
                let vc = StoryboardScene.BookAField.orderSummaryViewController.instantiate()
                vc.PromoCode = self.promoCode
                vc.bookingDetail = self.bookingDetail
                vc.fieldDetailModel = self.fieldDetailModel
                
                pushVC(vc)
            }
        }
    }
    
    //MARK: -
    @IBAction func actionLikeFieldOrShare(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch()
        
        switch sender.tag {
            
        case 1:
            handleShare()

        case 2:
//            Pass the reverse option of selection to maintain animation.
            self.apiLikeField (isLike : btnLikeField.isSelected ? "false" : "true" , fieldId: fieldDetailModel?._id)
        default:
            break
            
        }
    }
  
}


