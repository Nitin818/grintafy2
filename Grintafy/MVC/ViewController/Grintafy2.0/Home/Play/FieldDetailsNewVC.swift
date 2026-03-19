//
//  FieldDetailsNewVC.swift
//  Grintafy
//
//  Created by admin on 30/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class FieldDetailsNewVC: BaseViewController {

    @IBOutlet weak var imgViewFieldBG: UIImageView!
  //@IBOutlet weak var imgOrganiser: GrintafyPlayerCardImageView2!
    @IBOutlet weak var collectionViewFieldImg: UICollectionView!
    @IBOutlet weak var imageOrganiser: GrintafyPlayerCardImageView2!
    @IBOutlet weak var lblFieldTopTitle: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblUsers: UILabel!
    @IBOutlet weak var lblGroundType: UILabel!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var imgViewMappin: UIImageView!
    @IBOutlet weak var imgViewEditIcon: UIImageView!
    @IBOutlet weak var lblOrganiserName: UILabel!
    @IBOutlet weak var lblOrganiserUserName: UILabel!
    @IBOutlet weak var imgViewCall: UIImageView!
    @IBOutlet weak var lblAllReview: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblDateFirst: UILabel!
    @IBOutlet weak var lblDateSecond: UILabel!
    @IBOutlet weak var lblTimeFirst: UILabel!
    @IBOutlet weak var lblTimeSecond: UILabel!
    @IBOutlet weak var btnBookField: UIButton!
    @IBOutlet weak var tableViewNewReview: UITableView!
    @IBOutlet weak var lblReviewNoData: UILabel!
    @IBOutlet weak var viewLoad: UIView!
    @IBOutlet weak var stackViewAvailability: UIStackView!
    @IBOutlet weak var stackAvailabilityWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var pageControlFieldImages: UIPageControl!
    @IBOutlet weak var pageControlTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnFieldDetailBack: UIButton!
    
    var arrAmenities = [Amenities]()
    var bookingDetail : BookingDetail?
    var isFromDiscoverTab = false
    var isHideBottomBtn = false
    var fieldDetailModel : DescriptionData?
    var fieldDetailId = ""
    var delegate : fieldDetailViewControllerDelegate?
    var prevoiusIndexPath = IndexPath()
    var filedImgCollectionDataSource : CollectionViewDataSource?
  //var commentDataSource : [FieldReviewData]?
    
    var arrFieldMedia = [FieldMedia]()
    var arrImages = [INSPhotoViewable]()
    var arrayImg = [String]()
    
    var isManualBooking = false
    var promoCode:String?
    var currency:String{
        let currency = (^UserSingleton.currentCountryCode == "EG" && ^fieldDetailModel?.isManual) ? "EGP".localized : "string.SAR".localized
        return currency
    }
    
    var reviews:[FieldReviewData] = []{
        didSet{
            
            lblReviewNoData.isHidden = !reviews.isEmpty
            tableViewNewReview.isHidden = reviews.isEmpty
            tableViewNewReview.reloadData()
            if ^(reviews.isEmpty){
                self.tableViewNewReview.tableHeaderView = nil
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblFieldTopTitle?.text = "Field Detail".localized
        lblAllReview?.text = "All Reviews".localized
        if L102Language.isRTL{
            btnFieldDetailBack?.transform =  CGAffineTransform(scaleX: -1, y: 1)
        }
        apiGetFieldReview()
        
        if let amenities = fieldDetailModel?.amenities {
            arrAmenities = amenities
        }
        tableViewNewReview.rowHeight = UITableView.automaticDimension
        tableViewNewReview.estimatedRowHeight = 100
        tableViewNewReview.delegate = self
        tableViewNewReview.dataSource = self
        
        if fieldDetailId != ""{
            viewLoad.isHidden = false
            getFieldDetail(fieldId: fieldDetailId)
        }else{
            setupFieldDesc()
        }
    }
    
    
    //MARK: -  SetupUI
    func setupFieldDesc() {
        lblFieldName.text = fieldDetailModel?.name
        lblPrice.text = currency + " \(String(describing: ^fieldDetailModel?.price)) " + "string.for".localized + " " + "\(String(describing: ^fieldDetailModel?.slotDuration)) " + "string.hr".localized
        
        let avgRating = ^fieldDetailModel?.avgRating?.toFloat()
        if avgRating > 0 {
            lblRating.text = "\(String(format: "%.1f", (avgRating)))"
        }
        
        lblUsers.text = fieldDetailModel?.size
        lblGroundType.text = L102Language.isRTL ? fieldDetailModel?.groundType?.ar?.capitalized : fieldDetailModel?.groundType?.en?.capitalized
        
      //  lblSize.text = fieldDetailModel?.size

        imageOrganiser.updateProfileImage(fieldDetailModel?.guardImage)
        imageOrganiser.isFemale = false
        
        if let img = fieldDetailModel?.mainImage?.original {
            let imgUrl = URL(string : img)
            imgViewFieldBG.sd_setImage(with: imgUrl)
        }
        
        
//        if let img = fieldDetailModel?.guardImage {
//
//             // guard image
//        }
//        imgOwner?.shield = /fieldDetailModel?.guardImage?.shield
//        imgOwner?.isFemale = /fieldDetailModel?.guardImage?.isFemale

        lblOrganiserName.text = fieldDetailModel?.guardName
        lblOrganiserUserName.text = fieldDetailModel?.ownerUserName
        
       // txtViewDescription.text = fieldDetailModel?.description
        
//        if let downpaymentFloat =  fieldDetailModel?.downpayment {
//            lblDownPayement.text = currency  +  " " + String(format:"%.2f", downpaymentFloat)
//        }
        
//        if let price =  fieldDetailModel?.price?.toFloat {
//            lblWholePayment.text = "string.SAR".localized  +  " " + String(format:"%.2f", price)
//        }
        
        //lblWholePayment.text = currency  +  " \(String(describing: ^fieldDetailModel?.price))"
        
     //   lblMapFieldName.text    = fieldDetailModel?.name
      //  lblMapFieldAddress.text = fieldDetailModel?.address
        
        
        if( isFromDiscoverTab ) {
            
            stackViewAvailability.isHidden = true
            stackAvailabilityWidthConstraint.constant = 0
//            let bottomValue: Int = fieldDetailModel?.gLiveExists == true ? 14 : 0
            let gliveEnabled = ^fieldDetailModel?.gLiveExists && GLiveConstants.isGliveEnabled
            BottomButtonProperty(titleText: "buttonTitle.selectBookingDates".localized, textAlignment: .center, titleInset: UIEdgeInsets(top: 0, left: 0 , bottom: gliveEnabled == true ? 14 : 0, right: 0))
        
        } else {
            
           // stackViewAvailableLbl.isHidden = (bookingDetail?.timeSlot ?? "").isBlank //bookingDetail?.type == Arrays.bookingType.get()[1] ? true : false
            
          //  if !stackViewAvailableLbl.isHidden {
            stackViewAvailability.isHidden = false
            stackAvailabilityWidthConstraint.constant = 163
                if let millsec = bookingDetail?.dateArray as? [String] {
                    
                    let dateString = millsec[0].miliSecondToDateStringWithLocale(format: "dd MMM · EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)

                    lblDateFirst.text = dateString
                    lblTimeFirst.text = ^bookingDetail?.timeSlot?.lowercased() + " · " + ^fieldDetailModel?.slotDuration + "string.hrs".localized
                }
                
         //   }
            
         //   lblLiveFieldInfo.isHidden = true
            BottomButtonProperty(titleText: "buttonTitle.bookSAR".localized + " \(String(describing: ^fieldDetailModel?.price))", textAlignment: L102Language.isRTL ? .right : .left, titleInset: UIEdgeInsets(top: 0, left: 20 , bottom: 14, right: 20))
        }
        
        
        // Handle Manaul Booking
        if let bool =  fieldDetailModel?.isManual {
            
            if bool {
                isManualBooking = true
                btnBookField.isUserInteractionEnabled = false
                let edge = UIScreen.main.safeAreaHeightTop > 20 ? UIEdgeInsets(top: 0, left: 20 , bottom: 14, right: 20) : UIEdgeInsets(top: 0, left: 20 , bottom: 0, right: 20)
            
                BottomButtonProperty(titleText: L102Language.isRTL ? "امكانية الحجز قريبا" : "Booking coming soon".localized, textAlignment: .center, titleInset: edge)
            }
        }
        
        
        
        imgViewCall.addTapGesture { [weak self] (gesture) in
            guard let phoneNO = self?.fieldDetailModel?.guardContactNo else {return}
            self?.callToANumber(number : phoneNO)
        }
        
        guard let latitude = fieldDetailModel?.location?[1] , let  longitude = fieldDetailModel?.location?[0]  , let arrImgFields =  fieldDetailModel?.mainImage else {return}
        
        arrFieldMedia = [arrImgFields]
        
        if var arrMediaField = fieldDetailModel?.fieldMediaList {
        
            if arrMediaField.count != 0 {
                arrMediaField.insert(arrImgFields, at: 0)
                arrFieldMedia = arrMediaField
            }
        }
        
        configureCollectionViewfieldImg(items: arrFieldMedia)
        
        for items in arrFieldMedia {
            
            guard let original = items.original else {return}
            if !(original.contains(".mp4")) {
                self.arrayImg.append(original)
            }
        }
        
      //  viewFieldRating.value = CGFloat((^fieldDetailModel?.avgRating as NSString).floatValue)
        
      //  setupReadMoreTextView()
        
      //  plotMapsScreenshot(latitude: latitude , longitude: longitude)
        
      //  configureCollectionViewfieldImg(items: arrFieldMedia)
        
      //  configureCollectionViewAmenities()
        
        imgViewMappin.addTapGesture { [weak self] (gesture) in
            self?.openGoogleMapApp(latitude: latitude , longitude: longitude)
        }
    }
    
    //MARK: Configure CollectionViews
    func configureCollectionViewfieldImg(items : [FieldMedia]){
        
        pageControlFieldImages.numberOfPages = items.count
        pageControlFieldImages.currentPage = 0
        
        pageControlFieldImages.isHidden = items.count == 1
        
        if pageControlFieldImages.isHidden == true{
            pageControlTopConstraint.constant = -17
        }
        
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
    
    //MARK:  Playing Video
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
    
    //MARK: - Custom Method
    func BottomButtonProperty (titleText : String , textAlignment : UIControl.ContentHorizontalAlignment , titleInset : UIEdgeInsets){
        
        btnBookField.setTitle(titleText, for: .normal)  //"Select booking dates"
      //  btnBookField.titleEdgeInsets  = titleInset
        //btnBookField.contentHorizontalAlignment = textAlignment
        //constBottomLblGlive.constant = UIScreen.main.bounds.height >= 812 ? -8:8
    }
    
    //MARK: - Api FieldDetail
    func getFieldDetail(fieldId : String) {
        let dates = UtilityFunctions.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
        APIManager.shared.request(with: BookAFieldEndPoint.getFieldDetails(groundId: fieldId, date: dates ?? "" , bookingType:  nil , frequency: nil , period: nil), completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                // Advertisement
                
//                let appDelegate = UIApplication.shared.delegate as!  AppDelegate
//
//                if appDelegate.adsFieldsId.contains(fieldId) {
//
//                } else {
//
//                    appDelegate.adsFieldsId.append(fieldId)
//                    self.apiAdvertisement(type: 2, fieldId:fieldId)
//                }
                
                if AdsManager.shared.adsFieldsId.contains(fieldId) {
                    
                } else {
                    
                    AdsManager.shared.adsFieldsId.append(fieldId)
                    //AdsManager.shared.apiAdvertisement(type: 2, fieldId:fieldId)
                }
                
                guard let response = responseValue  as? FieldDescriptionModal else {return}
                
               // DispatchQueue.main.async {
//                    let vc = StoryboardScene.BookAField.fieldDetailViewController.instantiate()
                self.fieldDetailModel = response.data
                
                self.setupFieldDesc()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self.viewLoad.isHidden = true
                }
               // }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: -  All IBActions
    @IBAction func bckClick(_ sender: UIButton) {
        self.popVC()
    }
    
    
    @IBAction func btnShareClick(_ sender: UIButton) {
        guard let fieldId = fieldDetailModel?._id else {return}
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.fieldShared.rawValue , id : fieldId, txt: ^self.fieldDetailModel?.name)
    }
    
    @IBAction func btnBookFieldClick(_ sender: UIButton) {
        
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
    
    //MARK: -  apiGetFieldReview
    func apiGetFieldReview () {
        guard let groundId = fieldDetailModel?._id else { return }
        APIManager.shared.request(with: BookAFieldEndPoint.getFieldReviews(groundId: groundId), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue as? FieldReviewModal else { return }
                
                if let arr = response.data {
                    self?.reviews = arr
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
}

//MARK: Table View Delegates
extension FieldDetailsNewVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ReviewsTableViewCell.className) as? ReviewsTableViewCell
        cell?.configureFieldCell(data: self.reviews[indexPath.row])
        cell?.selectionStyle = .none
        return cell!
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.reviews.count
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}
