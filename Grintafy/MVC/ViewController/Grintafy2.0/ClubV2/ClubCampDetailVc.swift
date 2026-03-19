//
//  ClubCampDetailVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 02/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import MXSegmentedPager
import EZSwiftExtensions

class ClubCampDetailVc: MXSegmentedPagerController {
    
    // MARK: - Outlets
    @IBOutlet weak var viewHeaderCamp: UIView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var labelCampName: UILabel!
    @IBOutlet weak var imageViewCoverPic: UIImageView!
    
    @IBOutlet weak var labelDate: UILabel!
    @IBOutlet weak var labelTime: UILabel!
    @IBOutlet weak var labelPrice: UILabel!
    
    @IBOutlet weak var labelAdrress: UILabel!
    @IBOutlet weak var labelDistance: UILabel!
    
    @IBOutlet weak var imageViewOrganizr: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var labelOrganizer: UILabel!
    @IBOutlet weak var labelCity: UILabel!
    
    @IBOutlet weak var collectonViewAgeGroup: UICollectionView!
    
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var viewHeaderTC: NSLayoutConstraint!
    
    // MARK: - Properties
    var campAboutVc = StoryboardScene.ClubV2.campAboutVc.instantiate()
    var campDescriptionVc = StoryboardScene.ClubV2.campDescriptionVc.instantiate()
    var campGalleryVc = StoryboardScene.ClubV2.allClubPostVc.instantiate()
    var campCoachesVc  = StoryboardScene.ClubV2.campCoachesVc.instantiate()
    var campId:String?
    var campDetailData: CampDetailData?
    var cellIdentifier = "AgeGroupCVC"
    // MARK: - View Life Cycles
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
        configureSegmentation()
        localizationSetup()
        pagerControllerManage()
        getCampDetailApi()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print(animated)
    }
    
}

// MARK: - Custom Methods
extension ClubCampDetailVc {
    
    func registerCell() {
        collectonViewAgeGroup.register(UINib(nibName: cellIdentifier, bundle: nil), forCellWithReuseIdentifier: cellIdentifier)
        
    }
    
    func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeaderCamp
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        segmentedPager.pager.backgroundColor = UIColor.black
       
        segmentedPager.parallaxHeader.height = CGFloat(450)
        segmentedPager.parallaxHeader.mode = .topFill
        segmentedPager.parallaxHeader.minimumHeight = UIScreen.main.safeAreaHeightTop
        segmentedPager.bounces = false
        segmentedPager.segmentedControl.selectionIndicatorHeight = 1.0
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = UIColor.appColor1A1A1A

        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
        segmentedPager.segmentedControl.selectionIndicatorColor = UIColor.colorLightGreen
        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 20, bottom: 0, right: 20)
        viewHeaderTC.constant = UIDevice.current.hasNotch ? 50 : 20
        
        if L102Language.isRTL {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.segmentedPager.pager.showPage(at: 3, animated: false)
          }
       }
    }
    
    func localizationSetup() {
        labelHeaderTitle.text = "club.campDetail".localized
        labelDate.textAlignment = L102Language.isRTL ? .right : .left
        labelTime.textAlignment = L102Language.isRTL ? .right : .left
       
    }
    
    func pagerControllerManage() {
        campGalleryVc.comeFrom = .campDetailGallery
    }
    
    func handleData() {
        guard let data = campDetailData else {return}
        labelCampName.text = data.title ?? ""
        let currency = L102Language.isRTL ? ^data.currencyId?.nameAr : ^data.currencyId?.nameEn

        labelPrice.text =  "\(^data.price) " + currency
        
        if let img = data.images?.coverPic {
            let imgUrl = URL(string : img)
            imageViewCoverPic.loadImageWithUrl(with: imgUrl)
        }
        
        imageViewOrganizr?.addTapGesture { [weak self] (gesture) in
            self?.openOtherUserProfile2(userId: data.clubId?._id)
        }
        imageViewOrganizr.data = data.clubId?.profilePicURL?.thumbnail
        
        let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
        if let distance = data.distance {
            if L102Language.isRTL{
                labelDistance?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
            }else{
                labelDistance?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) )) " + strKmAway
            }
        }
        labelCampName.textAlignment = L102Language.isRTL ? .right : .left
        labelOrganizer.textAlignment = L102Language.isRTL ? .right : .left
        labelCity.textAlignment = L102Language.isRTL ? .right : .left
        
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        let date = data.date?.start?.stringToFullDateFormatForChat().toString(format: "dd MMM yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        labelDate.text = date
        
        let time = data.date?.start?.stringToFullDateFormatForChat().toString(format: "hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        labelTime.text = time
        
        labelCity.text = ^data.clubId?.clubName
        
        labelOrganizer.text = "club.club".localized
        labelAdrress.text = data.location?.address ?? ""
        labelAdrress.underlineText()
        
        collectonViewAgeGroup.reloadData()
    }
}

// MARK: - Action
extension ClubCampDetailVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionChat(_ sender: UIButton) {
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : ^self.campDetailData?.clubId?._id , name : ^self.campDetailData?.clubId?.clubName, profilePicURL : ^self.campDetailData?.clubId?.profilePicURL?.original)
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func actionSeeMore(_ sender: UIButton) {
    }
    
    @IBAction func actionShare(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch()
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.summerCampDetail.rawValue , id : ^self.campDetailData?._id, txt: getNewCampShareText())
    }
    
    
    @IBAction func actionLocation(_ sender: UIButton) {
        self.openGoogleMap(latitude: ^self.campDetailData?.location?.latitude , longitude: ^self.campDetailData?.location?.longitude)
    }
}


// MARK: - Segment Delegate
extension ClubCampDetailVc {
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        
        let arr =  ["campDetail.about".localized,"campDetail.descripition".localized,"pickerTitle.gallary".localized,"campDetail.coaches".localized]
        return L102Language.isRTL ? arr.reversed()[index] : arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {

    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return 4
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {

        let controllers = [campAboutVc,campDescriptionVc,campGalleryVc,campCoachesVc]
                
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    }
    
    
    
}

// MARK: - Collectionview Delegate and Datasources
extension ClubCampDetailVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return campDetailData?.filters?.ageGroups?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath) as? AgeGroupCVC else {return UICollectionViewCell()}
        let ageGroup = campDetailData?.filters?.ageGroups ?? []
        cell.labelAgeGroup.text = ageGroup[indexPath.row]
        cell.viewDot.isHidden = ageGroup.count == (indexPath.row+1)
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 45, height: 30)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
      
    }
}


// MARK: - Service Implementation
extension ClubCampDetailVc {
    
    func getCampDetailApi() {
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campDetails(campId: campId ?? "",lat: lat,lng: lng), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let data = responseValue  as? CampDetailData else {
                    return
                }
                
                self?.campDetailData = data
                self?.handleData()
                self?.campAboutVc.campDetailData = data
                self?.campAboutVc.reloadPost()
                
                self?.campDescriptionVc.campDetailData = data
                self?.campDescriptionVc.reloadData()
                
                self?.campGalleryVc.campDetailData = data
                self?.campCoachesVc.campDetailData = data
                if L102Language.isRTL {
                    self?.campCoachesVc.getCoachesApi()
                    self?.campGalleryVc.handleRegisterAndGalleryData()
                }
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: true)
        
    }
}
