//
//  ViewController.swift
//  InstaGallery
//
//  Created by Manpreet Sains on 08/04/21.
//

import UIKit
import Photos
import SideMenu
import EZSwiftExtensions

class GalleryMainViewController: UIViewController, selectedAssetsDelegate {
    
    // MARK: - Outlets
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var contianerView: UIView!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    
    @IBOutlet weak var viewGalleryPermission: UIView!
    @IBOutlet weak var labelPermissionGallery: UILabel!
    @IBOutlet weak var labelPermissionShareGallery: UILabel!
    @IBOutlet weak var buttonOpenSetting: UIButton!
    
    // MARK: -  Properties
    let segmentControllerHome = SJSegmentedViewController()
    let headerVC = StoryboardScene.Feed.galleryHeaderViewController.instantiate()
    let photosVC = StoryboardScene.Feed.photosVC.instantiate()

    var segmentViewDataSource:SegmentViewDataSource? {
        didSet {
            segmentControllerHome.delegate = segmentViewDataSource
        }
    }
    var isFromFav = false
    var isFirstTime:Bool = true
    var isOpeningCamera = false
    var isFromJoinGame:Bool = false
    var blockPostCreated:((Bool)->())? = nil
    var isFromPostChallenge:Bool = false
    var isFromCreatePost:Bool = false
    var maxNumberOfSelection:Int = 1
    var challengeData:Challenge?
    var weekChallengeCategory:FeedCategories?
    var comeFrom: Comefrom?
    var feed: Feeds?
    var challengeObject: ChallengeModel?
    var notificationId: String? = nil
    var submissionNew = false
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL{
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        localizationSetup()
        setupSegments()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        NotificationCenter.default.post(name: .stopPlayerNotification, object: nil)
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        if isOpeningCamera {
            return
        }

    }
    
    @IBAction func didTapNext(_ sender: UIButton) {
        let isPremium = false
        let vc = StoryboardScene.Feed.createPostV2ViewController.instantiate()
        vc.challengeObject = challengeObject
        vc.comeFrom = comeFrom
        vc.submissionNew = submissionNew
        vc.feed = feed
        vc.notificationId = notificationId
        vc.selectedMediaNew = photosVC.currentSelectedMediaType
        vc.photosSelected(selectedAssets: photosVC.arraySelectedAsset.map({$0.asset!}))//choosenAssetsNew = photosVC.arraySelectedAsset.map({$0.asset})
        vc.isPremium = isPremium
        vc.isFromJoinGame = self.isFromJoinGame
        vc.blockPostCreated = self.blockPostCreated
        vc.isFromPostChallenge = self.isFromPostChallenge
        vc.weekChallengeData = self.challengeData
        vc.selectedCategory = self.weekChallengeCategory
        vc.weekChallengeCategory = self.weekChallengeCategory
        vc.isFromCreatePost = self.isFromCreatePost
        pushVC(vc)
        
    }
    
    func setupSegments() {
        
        (headerVC).photosVC = photosVC
        segmentControllerHome.headerViewController = headerVC
        segmentControllerHome.headerViewHeight = UIScreen.main.bounds.height/2
        setupSegmentView(segments: [photosVC])
        
        photosVC.isFromPostChallenge = isFromPostChallenge
        photosVC.comeFrom = comeFrom
        photosVC.isFromCreatePost = isFromCreatePost
        photosVC.maxNumberOfSelection = maxNumberOfSelection
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.01) {
            
            if ^self.photosVC.arrayGallery.isEmpty{
                
                self.segmentControllerHome.segmentedScrollView.contentOffset = CGPoint(x: 0.0,y: UIScreen.main.bounds.height/2)

            }

            //this is for to stop user interaction from header of gallery where gallery written
            //todo sj
//            self.segmentControllerHome.segmentedScrollView.isRTL = false
            self.segmentControllerHome.segmentedScrollView.isScrollEnabled = false
            
        }
        
        photosVC.blockToggleHeaderView = { [weak self] (isOpen) in
            
            if (isOpen && self?.photosVC.photosCollectionView.contentOffset.y == 0.0) || !isOpen {
                
                self?.toggleHeaderView(isOpen: isOpen)
            }
            
            self?.segmentControllerHome.segmentedScrollView.observing = isOpen
            
            self?.enableNextButton(isEnable: isOpen)
            
        }
        
        photosVC.blockPermission = { [weak self] galleryermission in
            self?.viewGalleryPermission.isHidden = galleryermission
        }
        
        photosVC.blockOpenCamera = { [weak self] (mediaType) in
            
            self?.openCamera(currentSelectedMediaType: mediaType)
            
        }
        
        btnNext.setTitle("gallery.continue".localized, for: .normal)
        labelHeaderTitle.text = isFromPostChallenge ? "gallery.newchallenge".localized : "gallery.newpost".localized
    }
   
    
    //MARK: - Segment View DataSource
    func setupSegmentView(segments: Array<UIViewController>?) {
        
        segmentViewDataSource = SegmentViewDataSource(segmentController: segmentControllerHome, containerView: contianerView, segments: segments, segmentViewHeight: 0, segmentTitleFont: UIFont.boldSystemFont(ofSize: 16), segmentTitleColor:#colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.4760541524), selectedSegmentTitleFont: UIFont.boldSystemFont(ofSize: 16), selectedSegmentTitleColor: #colorLiteral(red: 0.3149277866, green: 0.4704856277, blue: 0.6754546762, alpha: 1), selectedSegmentBarHeight: 0, segmentShadow: SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear , radius: 0, opacity: 0) , selectedIndex: { (index) in
            
        }, movedToSegment: { [weak self] (viewController, sjSegmentTab, index) in
            
            
        })
    }

  
    
    @objc func toggleHeaderView(isOpen:Bool){
        
        UIView.animate(withDuration: isFirstTime ? 0 : 0.3) {
           
            self.segmentControllerHome.segmentedScrollView.contentOffset = CGPoint(x: 0.0, y: isOpen ? 0.0 : UIScreen.main.bounds.height/2)
            
            
            self.isFirstTime = false
        }
        
    }
    
    func enableNextButton(isEnable:Bool){
        
        btnNext.alpha = isEnable ? 1 : 0.4
        btnNext.isUserInteractionEnabled = isEnable
        
    }
    
    func photosSelected(selectedAssets: [PHAsset]) {
     
        
    }
    
    func openCamera(currentSelectedMediaType:PHAssetMediaType?) {
        
        self.isOpeningCamera = true
        view.endEditing(true)
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        
        let type:MediaType = isFromPostChallenge || isFromCreatePost || comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail ? .video : .camera
        
        CameraGalleryPickerBlock.sharedInstance.pickerCameraVideoImagePostFeed(type: type) { [weak self] (img, video, type, videoUrl) in
        
            self?.isOpeningCamera = false
            let vc = StoryboardScene.Feed.createPostV2ViewController.instantiate()
            vc.challengeObject = self?.challengeObject
            vc.comeFrom = self?.comeFrom
            vc.submissionNew = self?.submissionNew ?? false
            vc.feed = self?.feed
            vc.notificationId = self?.notificationId
            vc.isFromCamera = true
            vc.isFromPostChallenge = self?.isFromPostChallenge ?? false
            vc.isFromCreatePost = self?.isFromCreatePost ?? false
            vc.blockCameraDataBack = { [weak self] in
                self?.openCamera(currentSelectedMediaType: currentSelectedMediaType)
            }
            
            vc.blockPostCreated = self?.blockPostCreated
            if (type == "image"){
                
                vc.selectedMedia = .image
                vc.choosenAssetsNew.append(img!)
                vc.choosenAssetsImagesNew.append(img!)
                vc.selectedMediaNew = .image
                
            }else if(type == "video"){
                
                vc.cameraVideoData = []
                vc.cameraVideoDataUrl = []
                vc.cameraVideoExtension = []
                vc.choosenAssetsNew = []
                vc.selectedMedia = .video
                vc.choosenAssetsNew.append(img)
                vc.choosenAssetsImagesNew.append(img!)
                vc.cameraVideoData.append(video!)
                vc.cameraVideoDataUrl.append(videoUrl!)
                vc.cameraVideoExtension?.append(^videoUrl?.pathExtension)
                vc.selectedMediaNew = .video
            }
            
            self?.pushVC(vc)
            
        } canceledListner: {
            
            self.isOpeningCamera = false
         
        }
    }
}

// MARK: - Custom Methods
extension GalleryMainViewController {
    
    func localizationSetup() {
        labelPermissionGallery.text = "gallery.allowaccessgallery".localized
        labelPermissionShareGallery.text = "gallery.yousharegallery".localized
        buttonOpenSetting.setTitle("gallery.openSetting".localized, for: .normal)
        labelPermissionGallery.textAlignment = L102Language.isRTL ? .right : .left
        labelPermissionShareGallery.textAlignment = L102Language.isRTL ? .right : .left
    }
}


// MARK: - Action
extension GalleryMainViewController {
    @IBAction func actionOpenSetting(_ sender: UIButton) {
        if !UtilityFunctions.accessToPhotos(){
            CameraGalleryPickerBlock.sharedInstance.openSettings()
        }
    }
}
