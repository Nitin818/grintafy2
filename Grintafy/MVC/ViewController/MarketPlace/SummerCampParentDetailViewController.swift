//
//  SummerCampParentDetailViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 12/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class SummerCampParentDetailViewController: BaseViewController {

    @IBOutlet weak var btnSupportChat: UIButton!
    //MARK:- outlets
    @IBOutlet weak var containerView: UIView!

    //MARK:- properties
    var segmentController = SJSegmentedViewController()
    var selectedSegment  : SJSegmentTab?
    
    var headerVC : SummerCampHeaderViewController?
    var aboutVC : SummerCampAboutViewController?
    var descriptionVC : SummerCampDescriptionViewController?
    var galleryVC : SummerCampGalleryViewController?
    var coachesVC : SummerCampCoachesViewController?
    
    var segmentViewDataSource:SegmentViewDataSource2? {
        didSet {
            segmentController.delegate = segmentViewDataSource
        }
    }
    private var campDetailData:CampDetailData?{
        didSet{
            btnSupportChat?.isHidden = !((^campDetailData?.isCreator == false) && (^campDetailData?.joined))
        }
    }
    var campId:String?
    //MARK:- View Controller Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        EventsManager.logEvent(withNameString: "marketplace_camp_details", infoDictionary: nil)

        apiList()
        
    }

    func setupSegments() {
        
        aboutVC = StoryboardScene.MarketPlace.summerCampAboutViewController.instantiate()
        aboutVC?.title = "About".localized
        aboutVC?.campDetailData = self.campDetailData
        aboutVC?.parentVC = self
        
        
        descriptionVC = StoryboardScene.MarketPlace.summerCampDescriptionViewController.instantiate()
        descriptionVC?.title = "Description".localized
        descriptionVC?.campDetailData = self.campDetailData
        
        galleryVC = StoryboardScene.MarketPlace.summerCampGalleryViewController.instantiate()
        galleryVC?.title = "Gallery".localized
        galleryVC?.campId = self.campDetailData?._id
        
        coachesVC = StoryboardScene.MarketPlace.summerCampCoachesViewController.instantiate()
        coachesVC?.title = "Coaches".localized
        coachesVC?.campId = self.campDetailData?._id
        
        headerVC = StoryboardScene.MarketPlace.summerCampHeaderViewController.instantiate()
        headerVC?.campData = self.campDetailData
        
        guard let aboutVC = aboutVC,let descriptionVC = descriptionVC,let galleryVC = galleryVC,let coachesVC = coachesVC,let headerVC = headerVC   else { return }
        
        segmentController.headerViewController = headerVC
        segmentController.headerViewHeight = 300
        setupSegmentView(segments: [aboutVC,descriptionVC,galleryVC,coachesVC])
//        segmentController.setSelectedSegmentAtArabic(L102Language.isRTL ? 3 : 0, animated: false)//todo sj
        
    }
    
    //MARK: - Segment View DataSource
    func setupSegmentView(segments: Array<UIViewController>?) {
        
        segmentViewDataSource = SegmentViewDataSource2(segmentController: segmentController, containerView: containerView, segments: segments, segmentViewHeight: 40, segmentTitleFont: R.font.circularStdBook(size: 13) ?? UIFont.systemFont(ofSize: 13), segmentTitleColor:AppMode.isDarkMode ? UIColor.lightGray : UIColor.darkGray, selectedSegmentTitleFont: R.font.circularStdBold(size: 13) ?? UIFont.boldSystemFont(ofSize: 13), selectedSegmentTitleColor: AppMode.isDarkMode ? UIColor.white : UIColor.black, selectedSegmentBarHeight: 2, segmentShadow: SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear , radius: 0, opacity: 0),selectedSegmentViewColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1),segmentBackgroundColor: AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , selectedIndex: { (index) in
            
            
            
        }, movedToSegment: { (viewController, sjSegmentTab, index) in
            
    
            
            
        })
    }
    
    @IBAction func didTapSupportChat(sender:UIButton){
        
        let supportChat = UserSingleton.shared.supportChatData
        initiateGrintaChat(^supportChat?._id, ^supportChat?.fullName, ^supportChat?.profilePicURL?.thumbnail, askedForSupport: true)
        
    }
    
    @IBAction func didTapShare(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch()
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.summerCampDetail.rawValue , id : ^self.campDetailData?._id, txt: getCampShareText(model: self.campDetailData))
        
    }
}

//MARK: - API
extension SummerCampParentDetailViewController{
    
    func apiList(){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campDetails(campId: campId,lat: nil,lng: nil), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let data = responseValue  as? CampDetailData else {
                    return
                }

                self?.campDetailData = data
                self?.setupSegments()
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: true)
        
    }
    
}

extension SummerCampParentDetailViewController{
    
    // initiate Single Chat
    func initiateGrintaChat(_ userId : String ,_  name : String ,_ profilePicURL : String?,askedForSupport:Bool?) {

        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        vc.isAskedForSupport = ^askedForSupport
        vc.isGrintaSupport = true
        vc.isFromDiscover = true
        vc.isFromCamp = true
//        vc.isFirstTimeOpeningSupport = true
//        vc.isFirstTimeOpeningSupport = ^self.discoverhomeData?.constants?.firstSupport
//        self.discoverhomeData?.constants?.firstSupport = false
        
        pushVC(vc)
    }
    
    
}
