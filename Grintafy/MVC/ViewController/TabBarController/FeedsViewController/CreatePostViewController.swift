//
//  CreatePostViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 16/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import IQKeyboardManagerSwift
import EZSwiftExtensions
import Photos
import AVKit
import AVFoundation
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

extension Notification.Name {
    
    public static let feedCreatedNotificationKey = Notification.Name(rawValue: NotificationNames.postFeedCreated.get())
}

enum mediaType{
    case image
    case video
}

class CreatePostViewController: BaseViewController , DelegateDeleteImage , UITextViewDelegate,selectedAssetsDelegate,CheckInPlacePickerViewControllerDelegate {
    
    //MARK:-Outlets
    
    @IBOutlet weak var textViewDescription: GrowingTextView!
    @IBOutlet weak var progressView: LinearProgressView!
    @IBOutlet weak var lblUploadingNo: UILabel!
    @IBOutlet var viewContainerProgress: UIView!
    @IBOutlet weak var btnPost: UIButton!
    
    @IBOutlet weak var imgUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblUserLoaction: UIButton!
    
    @IBOutlet weak var txtViewPost: ABCAutoCompleteTextView!
    @IBOutlet weak var collectionViewPostImg: UICollectionView!
    @IBOutlet weak var lcBottomConstraintsView: NSLayoutConstraint!
    @IBOutlet weak var lcCollectionViewHeight: NSLayoutConstraint!
    
    @IBOutlet weak var heightBottomPickerView: NSLayoutConstraint!
    //    @IBOutlet weak var colxnReusbleVw: UICollectionReusableView!
    
    //    @IBOutlet weak var viewVideoThumbnail: UIView!
    
    @IBOutlet var btnCollectionCreatePost: [UIButton]!
    //    @IBOutlet weak var imageViewVideoThumb: UIImageView!
    
    @IBOutlet weak var viewSuggestionList: UIView!
    @IBOutlet weak var lcConstraintsTextViewHieght: NSLayoutConstraint!
    @IBOutlet weak var collectionView: UICollectionView?
    @IBOutlet weak var btnScore: UIButton!
    //    @IBOutlet weak var btnSelectCameraOrLibrary: UIButton!
    
    @IBOutlet weak var vwHeader: AnimatableView!
    @IBOutlet weak var lblTitle: UILabel!
    
    @IBOutlet weak var viewAddLocation: UIView!
    @IBOutlet weak var labelUserLocation: UILabel!
    
    
    //MARK: - Properties
    var representedAssetIdentifier: String!
    var chosenAssets: [PHAsset] = [PHAsset]()
    var choosenAssetsNew: [Any] = [Any]()
    var choosenAssetsImagesNew: [UIImage] = [UIImage]()
    var choosenAssetsDataNew: [Data] = [Data]()
    var selectedMedia:mediaType?
    var lblUserLocation = ""
    
    var cameraVideoData:[Data] = []
    var cameraVideoDataUrl:[URL] = []
    var cameraVideoExtension :[String]?
    var assetsInCollection = [PHAsset]()
    var assetVideoName = ""
    var assetFileSize : Int64?
    
    var postImgCollectionDataSource : PostFeedCollectionDataSource?
    var photoLibraryDataSource: CollectionViewDataSource? {
        didSet {
            collectionView?.delegate = photoLibraryDataSource
            collectionView?.dataSource = photoLibraryDataSource
        }
    }
    var index : Int?
    
    var lat : Double?
    var long : Double?
    
    //MyGame start now
    var arrPostMedia = [uploadImageOrVideoData]()
    var arrPostMediaMultipleImages = [UploadMultipleImagesModel]()
    var isFromJoinGame:Bool = false
    var arrPostMediaForJson = [Any]()
    var dicPostMediaForJsonSeries = [Int:Any]()
    fileprivate let imageManager = PHCachingImageManager()
    var blockPostCreated:((Bool)->())? = nil
    var pickerListener : onPicked?
    var dispatchCount = 0
    var dispatchGroup: DispatchGroup?
    lazy var dispatchSemaphore = DispatchSemaphore(value: 0)
    // var arrImgURL = [String]()
    
    var selectedCategory:FeedCategories? = nil
    var arraySelectedTags:[String] = []
    var selectedMediaNew: PHAssetMediaType?
    var weekChallengeCategory:FeedCategories?
    var isPremium = false
    var selectedVideoUrl: URL?
    
    var selectedCategoryDropDown:[FeedCategories]? = []
    
    lazy var keywindow:UIWindow? = {
        if #available(iOS 13.0, *) {
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            viewContainerProgress.frame = keyWindow?.bounds ?? .zero
            
            return keyWindow
            
        } else {
            
            viewContainerProgress.frame = (UIApplication.shared.delegate as! AppDelegate).window?.bounds ?? .zero
            
            return (UIApplication.shared.delegate as! AppDelegate).window
            // Fallback on earlier versions
        }
    }()
    
    let disposeBag = DisposeBag()
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        // #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        
        imgUser?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        txtViewPost?.tintColor = AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        labelUserLocation?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :  #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
//        lblUserLoaction?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :  #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) , for: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.editProfileTextColor }, to: (lblUserName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (txtViewPost.rx.textColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            //                .bind({ $0.postFeedSelectBtnColor }, to: (btnSelectCameraOrLibrary.rx.backgroundColor))
            
            .disposed(by: self.disposeBag)
        
        txtViewPost?.tableView?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        
    }
    var isUploading = false
    
    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()
        
        btnCollectionCreatePost?[1].setImage(AppMode.isDarkMode ? R.image.ic_score() : R.image.ic_score(), for: .normal)
        
        if L102Language.isRTL {
            
            txtViewPost?.textAlignment = .right
//            collectionViewPostImg?.transform = CGAffineTransform.init(scaleX: 1, y: 1)
        }
        
        txtViewPost?.textAlignment = L102Language.isRTL ? .right : .left
        
        initialSetUp()
        KBPhotos.shared.modalPresentationStyle = .fullScreen
        KBPhotos.shared.selectedAssets.removeAll()
        
        self.updateTextViewHeight()
        
        //        self.configureCollectionViewNew(arr: self.choosenAssetsNew)
        //        self.resizeCollectionView()
        
        //        APIManager.shared.httpClient.uploadProgress = { [weak self] (progress1) in
        //
        //            DispatchQueue.main.async {
        //
        //
        //
        //                self?.progressView.maximumValue = 1.0
        //                self?.progressView.progressLinear = Float(progress1.fractionCompleted)
        //
        //                if self?.selectedMedia == .image{
        //
        //                    self?.lblUploadingNo.text = "Uploading..."
        //
        //                }else{
        //
        //                    self?.lblUploadingNo.text = "Uploading \(/self?.dicPostMediaForJsonSeries.count + 1) of \(/self?.choosenAssetsNew.count)"
        //
        //                }
        //
        //
        //            }
        //
        //        }
        
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewAddLocation?.isHidden = true
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(dismissKeyBoard(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        
        self.view.addSubview(txtViewPost.tableView)
        
//        IQKeyboardManager.shared.enable = true
//        IQKeyboardManager.shared.enableAutoToolbar = true
        KBPhotos.shared.maxNumberOfAssets = 5
        
        if L102Language.isRTL{
            labelUserLocation?.textAlignment = .right
//            lblUserLoaction?.contentHorizontalAlignment = .right
            btnScore?.contentHorizontalAlignment = .right
        }
        else{
            labelUserLocation?.textAlignment = .left
//            lblUserLoaction?.contentHorizontalAlignment = .left
            btnScore?.contentHorizontalAlignment = .left
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        self.updateTextViewHeight()
        
        
        
        //        self.collectionViewPostImg?.isHidden = true
        //        self.resizeCollectionView()
      
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
//        IQKeyboardManager.shared.enable = true
//        IQKeyboardManager.shared.enableAutoToolbar = true
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        txtViewPost.tableView.frame = viewSuggestionList.frame
        txtViewPost.updatePlaceholderFrame()
    }
    
    
    
    func updateScoreButton(isMedia:Bool, isMediaScoreEnable:Bool){
        
        if isMediaScoreEnable{
            self.btnCollectionCreatePost[1].isEnabled = true
            self.btnCollectionCreatePost[1].alpha = 1
            self.btnScore?.alpha = 1
            self.btnScore?.isEnabled = false
        }
        else{
            self.btnCollectionCreatePost[1].isEnabled = false
            self.btnCollectionCreatePost[1].alpha = 0.5
            self.btnScore?.alpha = 0.5
            self.btnScore?.isEnabled = true
        }
        
        
        if isMedia{
            
            btnScore?.isEnabled = true
            btnScore?.setTitle("add_media".localized, for: .normal)
            btnCollectionCreatePost[1].setImage(#imageLiteral(resourceName: "ic_gallery"), for: .normal)
            self.btnScore?.isUserInteractionEnabled = true
            self.btnCollectionCreatePost[0].isUserInteractionEnabled = true
            self.btnScore?.setTitleColor(#colorLiteral(red: 0.99, green: 0.2, blue: 0.1, alpha: 1), for: .normal)
            
        }
        else{
            
            btnScore?.isEnabled = true
            btnScore?.setTitle("add_score".localized, for: .normal)
            btnCollectionCreatePost[1].setImage(AppMode.isDarkMode ? R.image.ic_score() : R.image.ic_score(), for: .normal)
            self.btnScore?.isUserInteractionEnabled = true
            self.btnCollectionCreatePost[0].isUserInteractionEnabled = true
            self.btnScore?.setTitleColor(#colorLiteral(red: 0.99, green: 0.2, blue: 0.1, alpha: 1), for: .normal)
            
        }
        
        
    }
    
    private func choseFileNew(_ asset: [PHAsset], placeholder: UIImage?) {
        
        let dispatchGroupThumb = DispatchGroup()
        
        for asset in asset{
            if asset.mediaType == PHAssetMediaType.image {
                
                self.selectedMedia = .image
                self.choosenAssetsNew.append(asset)
                self.collectionView?.isHidden = true
                self.updateScoreButton(isMedia: true, isMediaScoreEnable: true)
                
            }
            else if asset.mediaType == PHAssetMediaType.video {
                dispatchGroupThumb.enter()
                self.selectedMedia = .video
                self.collectionView?.isHidden = true
                
                self.choosenAssetsNew.append(asset)
//                let resources = PHAssetResource.assetResources(for: asset)
//                if let originalFilename = resources.first?.originalFilename {
//                    print("✅ Original video file name: \(originalFilename)")
//                }
                
                self.updateScoreButton(isMedia: true, isMediaScoreEnable: true)
                representedAssetIdentifier = asset.localIdentifier
                
                asset.squareThumbnailNew(completion: { [weak self] image in
                    
                    dispatchGroupThumb.leave()
                    if let img = image{
                        self?.choosenAssetsImagesNew.append(img)
                        
                    }
                    
                })
            }
        }
        
        dispatchGroupThumb.notify(queue: .main) {
            
            self.configureCollectionViewNew(arr: self.choosenAssetsNew)
            self.resizeCollectionView()
        }
        
        if self.choosenAssetsNew.count == 0{
            self.collectionView?.isHidden = false
            //                    self.heightBottomPickerView.constant = 210
            self.selectedMedia = nil
            KBPhotos.shared.selectedAssets = []
            self.updateScoreButton(isMedia: false, isMediaScoreEnable: true)
            KBPhotos.shared.maxNumberOfAssets = 5
        }
        else{
            self.collectionView?.isHidden = true
            //                    self.heightBottomPickerView.constant = 110
            
        }
        
        //        self.heightBottomPickerView.constant = 110
        if selectedMedia == .image{
            
            self.configureCollectionViewNew(arr: self.choosenAssetsNew)
            self.resizeCollectionView()
        }
    }
    
    deinit {
        
        print("CreatePostViewController biiee bieee")
        
    }
    
    //MARK: - Delegate For Text View
    func textViewDidChange(_ textView: UITextView) {
        txtViewPost.checkPlaceholder()
        if choosenAssetsNew.count == 0{
            self.updateScoreCardBtnState()
        }
        self.updateTextViewHeight()
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        self.collectionView?.isHidden = true
//        self.collectionViewPostImg?.isHidden = true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        
        txtViewPost.tableView.isHidden = true
        
        if ^self.choosenAssetsNew.isEmpty{
//            collectionViewPostImg?.isHidden = true
            self.collectionView?.isHidden = false
        }
        else{
//            collectionViewPostImg?.isHidden = false
            self.collectionView?.isHidden = true
        }
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        
        if text == "" && range.length > 0 { //Backspace
            
        }else if text == "" {
            let results = textView.text.components(separatedBy: .whitespacesAndNewlines)
            textView.selectedRange = range
            let str = textView.text(in: textView.selectedTextRange!)
            
            for (index, obj) in results.enumerated() {
                let secondLastIndex = index - 1
                if results.count > secondLastIndex  && secondLastIndex >= 0{
                    let objStr = results[secondLastIndex]
                    if (obj == str || (obj == "" && str == " ")) && objStr.contains("@") {
                        self.txtViewPost.shouldHide = false
                    }
                }
            }
            
            self.txtViewPost.check(forRemovedUser: self.txtViewPost.text.components(separatedBy: CharacterSet.whitespacesAndNewlines))
            
        } else if text == " " {
            self.txtViewPost.shouldHide = true
            self.txtViewPost.hideTableView()
        } else if text == "@" {
            self.txtViewPost.shouldHide = false
        }
       
        
        return true
    }
    
    func updateTextViewHeight() {
        self.lcConstraintsTextViewHieght?.constant = txtViewPost.contentSize.height + 20
        self.view.layoutIfNeeded()
        self.view.setNeedsDisplay()
    }
    
    //MARK: -  InitialSetUp
    
    func initialSetUp () {
        
        //Fetch Photos
        collectionView?.registerNibs(nibNames: [.PhotoLibraryAssetCell])
        collectionView?.registerFooterReusableNibs(nibNames: [.PhotoLibraryFooter])
        KBPhotos.shared.fetchAssets(limit: 20) { [weak self] (assets, error) in
            if let err = error {
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^err, type: .info)            }
            else {
                self?.photoLibraryConfiguration(assets)
            }
        }
        KBPhotos.shared.delegate = self
        KBPhotos.shared.selectedAssets = []
        
        self.btnScore?.setTitle("add_score".localized, for: .normal)
        
        
        txtViewPost.delegate = self
        txtViewPost.setContentOffset(CGPoint.init(x: 0, y: 8), animated: false)
        self.txtViewPost.setPlaceholder(str : L102Language.isRTL ? "اكتب شي عن كورتك..." : "WriteSomething".localized , fontSize : 20.0)
        //        lcCollectionViewHeight.constant = 0
        lcCollectionViewHeight?.constant = 120
//        self.apiFollowingList()
        
        if let model = UserSingleton.shared.loggedInUser?.data {
            
            imgUser?.data = model
            imgUser?.updateProfileImage( model.profilePicURL?.thumbnail)
            imgUser?.updateProfileImage( model.profilePicURL?.original)
            imgUser?.shield = ^model.shield
            imgUser?.isFemale = ^model.isFemale
            
            lblUserName?.text = model.fullName
            //            lblUserLoaction.text = ""
        }
        
        lblUserName?.textAlignment = L102Language.isRTL ? .right : .left
        
        //        viewVideoThumbnail.isHidden = true
        
        // Custom CollectionView Layout
        //        self.configureCollectionView(arr: [])
        
        self.configureCollectionViewNew(arr: [])
        
        let layout = CollectionViewWaterfallLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.headerHeight = 0
        layout.footerHeight = 0
        layout.minimumColumnSpacing = 10
        layout.minimumInteritemSpacing = 10
        
        
        
        //        collectionViewPostImg.collectionViewLayout = layout
        
        // tapGesture on ImageVie to play Video
        //        imageViewVideoThumb.addTapGesture { (gesture) in
        //        }
    }
    
    func deletePostImg(indexpath : Int? ) {
        
        UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToDeleteItem".localized, buttonText: "buttonTitle.delete".localized) { [unowned self] in
            
            if let index = indexpath {
                
                if let _ =  self.choosenAssetsNew[index] as? PHAsset{
                    let isIndexValid = KBPhotos.shared.selectedAssets.indices.contains(index)
                    if isIndexValid{
                        KBPhotos.shared.selectedAssets.remove(at: index)
                    }
                }
                else{
                    self.choosenAssetsImagesNew.remove(at: index)
                }
                
                self.choosenAssetsNew.remove(at: index)
                self.configureCollectionViewNew(arr: self.choosenAssetsNew)
                
                self.resizeCollectionView()
                if self.choosenAssetsNew.count == 0{
                    
                    self.collectionView?.isHidden = false
                    //                    self.heightBottomPickerView.constant = 210
                    self.selectedMedia = nil
                    KBPhotos.shared.selectedAssets = []
                    self.updateScoreButton(isMedia: false, isMediaScoreEnable: true)
                    KBPhotos.shared.maxNumberOfAssets = 5
                }
                else{
                    self.collectionView?.isHidden = true
                    //                    self.heightBottomPickerView.constant = 110
                    
                }
            }
        }
    }
    
    
    // configure CollectionView New
    
    func configureCollectionViewNew(arr: [Any]){
        
//        let _ = arr.isEmpty ? (self.collectionViewPostImg?.isHidden = true) : (self.collectionViewPostImg?.isHidden = false)
        
        
        postImgCollectionDataSource = PostFeedCollectionDataSource.init(items: arr , collectionView: collectionViewPostImg, cellIdentifier: CellIdentifiers.PostFeedsImgCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 120, cellWidth: 120, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? PostFeedsImgCollectionViewCell
            cell?.delegate = self
            cell?.indexPath = indexPath
            cell?.imgFeeds.image = nil
            
            if let val = arr[^indexPath?.row] as? PHAsset{
                
                cell?.asset = val
                
            }else if let item = arr[^indexPath?.row] as? UIImage{
                
                cell?.imgFeeds.image = item
            }
            
            if self.selectedMedia == .video{
                cell?.iconVideo?.isHidden = false
            }
            else{
                cell?.iconVideo?.isHidden = true
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        self.collectionViewPostImg?.dataSource = postImgCollectionDataSource
        self.collectionViewPostImg?.delegate   = postImgCollectionDataSource
        
    }
    
    
    func photoLibraryConfiguration(_ assets: PHFetchResult<PHAsset>) {
        let footerSize = assets.count > 2 ? CGSize(width: 96, height: 96) : .zero
        let items = Array<Any>(repeating: "", count: assets.count)
        photoLibraryDataSource = CollectionViewDataSource(items: items, collectionView: collectionView,
                                                          cellIdentifier: CellIdentifiers.PhotoLibraryAssetCell.rawValue,
                                                          headerIdentifier: CellIdentifiers.PhotoLibraryHeader.rawValue,
                                                          cellHeight: 96, cellWidth: 96,
                                                          configureCellBlock: { (cell, _, indexPath) in
                                                            
                                                            (cell as? PhotoLibraryAssetCell)?.asset = assets[^indexPath?.row]
                                                            
                                                          }, aRowSelectedListener: { [weak self] (indexPath, _) in
                                                            
                                                            let asset = assets[indexPath.row]
                                                            
                                                            if asset.duration > Constants.videoDurationAllowed{
                                                                
                                                                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than 2 mins".localized, type: .info)
                                                                
                                                                return
                                                                
                                                            }else{
                                                                
                                                                let cell = self?.collectionView?.cellForItem(at: indexPath) as? PhotoLibraryAssetCell
                                                                KBPhotos.shared.selectedAssets.append(asset)
//                                                                self?.collectionViewPostImg?.isHidden = false
                                                                
                                                                if let image = cell?.imgView?.image{
                                                                    self?.choseFileNew([asset], placeholder: image)
                                                                }
                                                                
                                                            }
                                                          }, willDisplayCell: nil, scrollViewDelegate: nil, footerIdentifier: CellIdentifiers.PhotoLibraryFooter.rawValue,
                                                          headerSize: CGSize(width: 96, height: 96), footerSize: footerSize)
        
        photoLibraryDataSource?.reusableFooterView = { (section, footer) in
            (footer as? PhotoLibraryFooter)?.callbackOnChoseGallery = {
                
                KBPhotos.shared.fetchAssets(limit: 6000) { [weak self] (assets, error) in
                    KBPhotos.shared.maxNumberOfAssets = 5
                    KBPhotos.shared.isDismissWithOneSelection = true
                    KBPhotos.shared.selectedAssets.removeAll()
                    KBPhotos.shared.collectionView.reloadData()
                    ez.topMostVC?.presentVC(KBPhotos.shared)
                }
                
            }
        }
    }
    //MARK:- Resize Collectionvie
    func resizeCollectionView () {
        
        ez.runThisAfterDelay(seconds: 0.2, after: { [weak self] in
            
            let height = self?.collectionViewPostImg?.collectionViewLayout.collectionViewContentSize.height
            self?.lcCollectionViewHeight?.constant = ^height
            self?.collectionViewPostImg?.reloadData()
            self?.view.layoutIfNeeded()
        })
    }
    
    
    //MARK: - Delegate Delete Images
    
    func btnDeletePressed(indexpath : IndexPath?) {
        
        self.index = indexpath?.row
        deletePostImg(indexpath: self.index)
        
    }
    
    
    func apiUploadMultipleImages(img  : [UIImage]? , video : [Data]?,videoAssetName:String, videoExtensions: [String]? , type : String) {
        
        self.view?.endEditing(true)
        
        APIManager.shared.request(withImages: HomeEndPoint.uploadMultipleImages, images: img, imageNames: ["images"], videos: nil, videosName: nil, videoAssetName: videoAssetName, videoExtentions: nil, audios: nil, audioNames: nil, completion: { [weak self](response) in
            
            switch response {
            
            case .success(let responseValue):
                guard let model = responseValue  as? UploadMultipleImagesModel else {return}
                guard let arrMedia = model.data else {return}
                
                self?.arrPostMedia = arrMedia
                
                for model in arrMedia{
                    var dict = [String : Any]()
                    dict["original"]  = model.original
                    dict["thumbnail"] = model.thumbnail
                    dict["mediaType"] = ^type.capitalized
                    dict["type"] = model.type
                    self?.arrPostMediaForJson.append(dict)
                }
                
                self?.updateScoreCardBtnState()
                self?.apiPostFeed()
                
            case.failure(let str, let msg):
                self?.btnPost.isUserInteractionEnabled = true
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
    func apiUploadVideo(img  : [UIImage]? , video : [Data]?, videoExtensions: [String]?,assetVideoName : String , type : String,index:Int = 0) {
                
        DispatchQueue.main.async { [weak self] in
            
            self?.view?.endEditing(true)
            
        }
        
        if (self.dispatchCount == 0){
            return
        }
        
        
        let videoNames = Array.init(repeating: "videoToUpload", count: ^video?.count)
        let imageNames = Array.init(repeating: "imageToUpload", count: ^video?.count)
        let audioNames = Array.init(repeating: "audioToUpload", count: ^video?.count)
        
        
        APIManager.shared.request(loaderNeeded:false,withImages: HomeEndPoint.uploadVideo(size: assetFileSize), images: img , imageNames: imageNames, videos: video, videosName: videoNames, videoAssetName: assetVideoName, videoExtentions: videoExtensions, audios: nil, audioNames : audioNames, completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                self?.btnPost?.isUserInteractionEnabled = true
                
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                guard let arrMedia = model.data else {return}
                
                self?.arrPostMedia.append(arrMedia)
                
                var dict = [String : Any]()
                
                dict["original"]  = model.data?.original
                dict["thumbnail"] = model.data?.thumbnail
                dict["mediaType"] = ^type.capitalized
                dict["type"] = model.data?.type
                dict["name"] = model.data?.name
                dict["size"] = model.data?.size
                
                self?.dicPostMediaForJsonSeries[index] = dict
                //                self?.0arrPostMediaForJson.insert(dict, at: index)//append(dict)
                self?.updateScoreCardBtnState()
                
                self?.dispatchGroup?.leave()
                self?.dispatchCount -= 1
            //                self?.dispatchSemaphore.signal()
            
            //                self?.apiPostFeed(isVideo: true)
            
            case.failure(let str, let msg):
                
                self?.btnPost?.isUserInteractionEnabled = true
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
    
    //MARK: - API Followers Following
    
    func apiFollowingList () {
        
        APIManager.shared.request(with: HomeEndPoint.followerFollowingList(playerId: nil, isFollowing: "0", pageNo: 1), completion:  {[weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    
                    self?.txtViewPost.hashtagsArray  = playerList
                    self?.txtViewPost.usernamesArray = playerList
                }
                
            case.failure(let str, let msg):
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    
    func apiFollowingListSearch(search:String?) {
        
        if (search == "@" || search?.trimmed() == ""){
            return
        }
        
       let search2 = search?.replacingOccurrences(of: "@", with: "")
        
        APIManager.shared.request(with: HomeEndPoint.searchForTagging(search: search2), completion:  {[weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    
                    self?.txtViewPost.hashtagsArray  = playerList
                    self?.txtViewPost.usernamesArray = playerList
                    self?.txtViewPost.refreshSearchResults(withUsername: search)
                    
                }
                
            case.failure(let str, _):
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
    func apiPostFeed (isVideo:Bool = false) {
        
        viewContainerProgress?.removeFromSuperview()
                
        var arrayOfMediaJson : Any?
        
        if arrPostMediaForJson.count != 0 {
            
            arrayOfMediaJson = self.convertArrayOfImageIntoJson(array: arrPostMediaForJson)
        }
        
        var taggedUser = [Any]()
        
        if  let tagUser = self.txtViewPost.usernamesRemoved as? [FollowerFollowingData] {
            
            for model in tagUser {
                
                var dict = [String : Any]()
                dict["tagedId"]  = model._id
                dict["tagedUserName"] = model.userName
                taggedUser.append(dict)
            }
        }
        
        let jsonTagUser = taggedUser.count == 0 ?  nil : self.convertArrayOfImageIntoJson(array: taggedUser)
        self.view?.endEditing(true)
        
        APIManager.shared.request(with:  HomeEndPoint.postFeeds(textFeed: txtViewPost.text.trim() == "" ? nil : txtViewPost.text.trim() , score: nil, activityImage: arrayOfMediaJson == nil ? nil : arrayOfMediaJson , location: lblUserLocation == "" ? nil : lblUserLocation, tagList:  jsonTagUser, lat: self.lat  , lng: self.long,categoryId: self.selectedCategory?._id,tags: nil,premium: isPremium, challengeIdV2: nil) , completion: {
            [weak self] (response) in
            self?.btnPost?.isUserInteractionEnabled = true
            switch response {
            case .success(_):
                
                self?.handlePostFeedResponse(isVideo: isVideo)
                
            case.failure(let str, _):
                self?.btnPost.isUserInteractionEnabled = true
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func handlePostFeedResponse(isVideo:Bool){
        
        if !(self.arrPostMedia.isEmpty ?? true) {
            EventsManager.logEvent(withNameString: "PostMediaFeed", infoDictionary: nil)
            
        } else if !((^self.lblUserLocation).isEmpty) {
            EventsManager.logEvent(withNameString: "PostLocationFeed", infoDictionary: nil)
            
        } else {
            EventsManager.logEvent(withNameString: "PostTextFeed", infoDictionary: nil)
        }
        
        NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
        
        self.blockPostCreated?(isVideo)
        self.popVC()
    }
    
    //MARK: -  keyBoard Will Show
    @objc func keyboardWillHide(_ notification: NSNotification) {
        
        if let userInfo = notification.userInfo {
            
            if let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                
                UIView.animate(withDuration: 0.1, animations: { [weak self] in
//                    self?.updateTextViewHeight()
//                    self?.lcBottomConstraintsView?.constant = keyboardSize.height
//                    self?.view.layoutIfNeeded()
                })
            }
        }
    }
    
    // hide Keyword
    @objc func dismissKeyBoard(_ notification: NSNotification) {
        
        UIView.animate(withDuration: 0.20) { [weak self] in
//            self?.lcBottomConstraintsView?.constant = 0
//            self?.view.layoutIfNeeded()
        }
    }
    
    func postMedia(isFromChallenge:Bool=false) {
        if (selectedMediaNew == .video){
            if !isFromChallenge, (selectedCategoryDropDown?.count ?? 0 == 0) {
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Please select category".localized, type: .info)
                return
            }
        }
        
        if ( txtViewPost.text.trim() == "" ) && self.choosenAssetsNew.count == 0 && self.choosenAssetsImagesNew.count == 0 {
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "PostCanNotBeEmpty".localized, type: .info)
            
        }else {
            //            btnPost.isUserInteractionEnabled = false
            if selectedMedia == .video {
                
                processingVideosToUpload()
                
            }
            else if selectedMedia == .image {
                
                processingImagesToUpload()
                
            }
            else{
                
                self.apiPostFeed()
                
            }
        }
    }
    
    @IBAction func actionPost(_ sender: Any) {
        postMedia()

    }
    
    func processingImagesToUpload(){
        assetVideoName = ""
        if isFromJoinGame{
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Please upload video".localized, type: .info)
            return
        }
        
        var arrImages = [UIImage]()
        let requestVideoOption = PHVideoRequestOptions()
        requestVideoOption.version = PHVideoRequestOptionsVersion.original
        
        for asset in choosenAssetsNew{
            
            if let imageAsset = asset as? PHAsset{
                
                representedAssetIdentifier = imageAsset.localIdentifier
                imageAsset.squareThumbnailNew { (image) in
                    if self.representedAssetIdentifier == imageAsset.localIdentifier {
                        //if let image = image{
                        let image = image
                        arrImages.append(image ?? UIImage())
                        if arrImages.count == self.choosenAssetsNew.count{
                            KBPhotos.shared.selectedAssets = []
                            self.apiUploadMultipleImages(img: arrImages, video: nil, videoAssetName: "", videoExtensions:nil, type: "image")
                        }
                        //}
                    }
                }
            }
            else{
                if choosenAssetsNew.count == 1{
                    if let img = choosenAssetsNew[0] as? UIImage{
                        arrImages.append(img)
                        self.apiUploadMultipleImages(img: arrImages, video: nil, videoAssetName: "", videoExtensions:nil, type: "image")
                    }
                }
                else{
                    if let img = choosenAssetsNew[0] as? UIImage{
                        arrImages.append(img)
                    }
                }
            }
        }
        
    }
    
    func processingVideosToUpload() {
        assetVideoName = ""
        if choosenAssetsNew.count != 0 {
            
            self.dicPostMediaForJsonSeries = [:]
            self.arrPostMediaForJson = []
            
            dispatchGroup = DispatchGroup()
            self.dispatchGroup?.enter()
            dispatchCount = 1
            
            //            var compressedVideoData:[Data] = []
            
            let requestVideoOption = PHVideoRequestOptions()
            requestVideoOption.isNetworkAccessAllowed = true
            requestVideoOption.deliveryMode = .fastFormat
            
            DispatchQueue.main.async {
                GIFLoader.shared.showGIFLoaderXib()
                GIFLoader.shared.loaderContainerView?.lblPercent?.isHidden = false
            }
            
            var isCancelled = false
            
            for (index,data) in self.choosenAssetsNew.enumerated(){
                if let asset = data as? PHAsset {
                    let resources = PHAssetResource.assetResources(for: asset)
                    
                    if let videoResource = resources.first(where: { $0.type == .video }) {
                        
                        // File name
                        let fileName = videoResource.originalFilename
                        print("🎬 Original video file name: \(fileName)")
                        
                        // File size
                        //                        if let fileSize = videoResource.value(forKey: "fileSize") as? CLong {
                        //                            let sizeMB = Double(fileSize) / (1024 * 1024)
                        //                            print("📦 Original video size: \(String(format: "%.2f", sizeMB)) MB")
                        //                        }
                        if let fileSize = videoResource.value(forKey: "fileSize") as? CLong {
                            let sizeInBytes = Int64(fileSize)
                            print("📦 Size (bytes): \(sizeInBytes)")
                            assetFileSize = sizeInBytes
                        }
                    }
                    
                    
                    if let originalFilename = resources.first?.originalFilename {
                        print("✅ Original video file name: \(originalFilename)")
                        assetVideoName = "\(originalFilename)"
                    }
                    
                    
                    
                }
                
                if data is UIImage{ //THIS IS SETUP ONLY FOR ONE VIDEOI AT FIRST INDEX SAME LIKE IMAGES
                    
                    for (_,inputUrl) in (self.cameraVideoDataUrl).enumerated(){
                        
                        //                        self.dispatchGroup.enter()
                        
                        let compressedURL = NSURL.fileURL(withPath: NSTemporaryDirectory() + UUID().uuidString + ".mp4")
                        let fileName = inputUrl.lastPathComponent
                        
                        print("fileName",fileName)
                        
                        assetVideoName = "\(fileName)"
                        
                        let sizeInBytes = fileSizeInBytes(url: inputUrl)
                        print("📦 Video size (bytes):", sizeInBytes)
                        assetFileSize = sizeInBytes
                        if #available(iOS 14.0, *) {
                            self.compressVideo(
                                inputURL: inputUrl as URL,
                                outputURL: compressedURL,
                                onProgress: { percent in
                                    DispatchQueue.main.async {
                                        print("\(percent)%")
                                        GIFLoader.shared.loaderContainerView?.lblPercent?.text = "\(percent)%"
                                    }
                                },
                                handler: { [weak self] (exportSession, isCompressed) in
                                    if exportSession == true {
                                        guard let compressedData = try? Data(contentsOf: isCompressed! ? compressedURL : inputUrl) else {
                                            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Upload Error", type: .info)
                                            GIFLoader.shared.hideGIFLoaderXib()
                                            GIFLoader.shared.loaderContainerView?.lblPercent?.isHidden = true
                                            return
                                        }

                                        print("File size after compression: \(Double(compressedData.count) / 1048576.0) MB")

                                        DispatchQueue.main.async { [self] in
                                            if let assetChoosen = self?.choosenAssetsImagesNew[index] {
                                                GIFLoader.shared.loaderContainerView?.lblPercent?.isHidden = true
                                                self?.apiUploadVideo(img: [assetChoosen], video: [compressedData], videoExtensions: [], assetVideoName: self?.assetVideoName ?? "", type: "video", index: index)
                                            }
                                        }
                                    } else {
                                        isCancelled = true
                                        GIFLoader.shared.hideGIFLoaderXib()
                                        GIFLoader.shared.loaderContainerView?.lblPercent?.isHidden = true
                                        Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Upload Error", type: .info)
                                    }
                                }
                            )
                        } else {
                            // Fallback on earlier versions
                        }
                        
                    }
                    
                    
                    continue
                }
                
//                guard let videoAssetData = data as? PHAsset else {return}
                
                //                dispatchGroup.enter()
                
//                self.imageManager.requestAVAsset(forVideo: videoAssetData, options: requestVideoOption) { [weak self] (avAsset, _, _) in
                    
                    DispatchQueue.main.async {
                        
                        self.btnPost?.isUserInteractionEnabled = true
                        guard let urlAsset = self.selectedVideoUrl ,
                              let data = try? Data(contentsOf: urlAsset) else {
                            return
                        }
                        
//                        guard let urlAsset = avAsset as? AVURLAsset,
//                              let data = try? Data(contentsOf: urlAsset.url) else {
//                            return
//                        }
                        
                        
                        print("File size before compression: \(Double(data.count / 1048576)) mb")
                        
                        let compressedURL = NSURL.fileURL(withPath: NSTemporaryDirectory() + UUID().uuidString + ".mp4")
                        
                        let fileName = urlAsset.lastPathComponent
                        
                        print("fileName",fileName)
                        
                        if #available(iOS 14.0, *) {
//                            self?.compressVideo(inputURL: urlAsset.url as URL,
//                                                outputURL: compressedURL) { [weak self] (exportSession,isCompressed) in
                            self.compressVideo(
                                inputURL: urlAsset,
                                outputURL: compressedURL,
                                onProgress: { percent in
                                    DispatchQueue.main.async {
                                        print("\(percent)%")
                                        GIFLoader.shared.loaderContainerView?.lblPercent?.isHidden = false
                                        GIFLoader.shared.loaderContainerView?.lblPercent?.text = "\(percent)%"
                                    }
                                },
                                handler: { [weak self] (exportSession, isCompressed) in
                                    guard let self = self else { return }

                                    if exportSession == true {
                                        let videoURL = isCompressed == true ? compressedURL : urlAsset
                                        guard let compressedData = try? Data(contentsOf: videoURL) else {
                                            GIFLoader.shared.hideGIFLoaderXib()
                                            return
                                        }
                                        
                                        let fileName = videoURL.lastPathComponent
                                        print("Video file name: \(fileName)") // 👉 "myTrip.mov"

                                        print("File size after compression: \(Double(compressedData.count) / 1048576.0) mb")

                                        DispatchQueue.main.async {
                                            let assetChoosen = self.choosenAssetsImagesNew[index]
                                            GIFLoader.shared.loaderContainerView?.lblPercent?.isHidden = true
                                                self.apiUploadVideo(img: [assetChoosen],
                                                                    video: [compressedData],
                                                                    videoExtensions: [], assetVideoName: self.assetVideoName,
                                                                    type: "video",
                                                                    index: index)
                                         //   }
                                        }
                                    } else {
                                        isCancelled = true
                                        GIFLoader.shared.hideGIFLoaderXib()
                                        Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(),
                                                                message: "Upload Error",
                                                                type: .info)
                                    }
                                }
                            )
                        } else {
                            // Fallback on earlier versions
                        }
                    }
//                }
                
            }
            
            dispatchGroup?.notify(queue: .main) { [weak self] in
                
                for index in 0...(^self?.choosenAssetsNew.count - 1){
                    
                    if let dict = self?.dicPostMediaForJsonSeries[index] {
                        self?.arrPostMediaForJson.append(dict)
                    }
                }
                
                
                
                print(^self?.choosenAssetsNew.count)
                
                print(self?.arrPostMediaForJson)
                
                print(self?.dicPostMediaForJsonSeries)
                
                self?.apiPostFeed(isVideo: true)
                
            }
            
        }else{
            self.btnPost?.isUserInteractionEnabled = true
            print("No media picked")
        }
    }
    
    func fileSizeInBytes(url: URL) -> Int64 {
        do {
            let resources = try url.resourceValues(forKeys: [.fileSizeKey])
            return Int64(resources.fileSize ?? 0)
        } catch {
            print("Error reading file size:", error)
            return 0
        }
    }
    
    func getFileSize(url: URL) -> Double {
        if let fileSize = try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize {
            // return size in MB
            return Double(fileSize) / (1024 * 1024)
        }
        return 0
    }
    
    func photosSelected(selectedAssets: [PHAsset]) {
        
        if self.choosenAssetsNew.first as? UIImage != nil{
            
            let image = self.choosenAssetsNew.first as! UIImage
            self.choosenAssetsNew = []
            self.choosenAssetsImagesNew = []
            self.choosenAssetsNew.append(image)
            self.choosenAssetsImagesNew.append(image)
            
        }else{
            
            self.choosenAssetsNew = []
            self.choosenAssetsImagesNew = []
        }
        
        //        self.configureCollectionViewNew(arr: self.choosenAssetsNew)
        //        self.resizeCollectionView()
        self.choseFileNew(selectedAssets, placeholder: nil)
    }
}

extension CreatePostViewController {
    
    @IBAction func btnScoreCard(_ sender: UIButton) {
        
        if self.txtViewPost.isFirstResponder{
            self.view.endEditing(true)
            return
        }
        
        if let val =  selectedMedia{
            switch val{
            case .video:
                
                KBPhotos.shared.fetchAssets(limit: 6000, assetType: .video) { (_, _) in
                    
                    if self.choosenAssetsNew.first as? UIImage != nil{
                        KBPhotos.shared.maxNumberOfAssets = 4
                    }
                    else{
                        KBPhotos.shared.maxNumberOfAssets = 5
                    }
                    KBPhotos.shared.collectionView.reloadData()
                    
                    ez.topMostVC?.presentVC(KBPhotos.shared)
                }
                
                return
            case .image:
                
                KBPhotos.shared.fetchAssets(limit: 6000, assetType: .image) { (_, _) in
                    
                    if  self.choosenAssetsNew.first as? UIImage != nil{
                        KBPhotos.shared.maxNumberOfAssets = 4
                    }
                    else{
                        KBPhotos.shared.maxNumberOfAssets = 5
                    }
                    KBPhotos.shared.collectionView.reloadData()
                    ez.topMostVC?.presentVC(KBPhotos.shared)
                }
                
            }
            return
        }
        
        self.view.endEditing(true)
        let vc = StoryboardScene.Feed.createScoreCardViewController.instantiate()
        pushVC(vc)
    }
    
    @IBAction func btnOpenCamera() {
        view.endEditing(true)
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        CameraGalleryPickerBlock.sharedInstance.pickerCameraVideoImagePostFeed( pickedListner: { (img, video, type, videoUrl) in
            
            guard let img = img else{return}
            
            if (type == "image"){
                self.selectedMedia = .image
                self.choosenAssetsNew.append(img)
                self.choosenAssetsImagesNew.append(img)
                self.collectionView?.isHidden = true
                //                self.heightBottomPickerView.constant = 110
                
                
                self.configureCollectionViewNew(arr: self.choosenAssetsNew)
                self.resizeCollectionView()
                self.updateScoreButton(isMedia: true, isMediaScoreEnable: true)
                KBPhotos.shared.maxNumberOfAssets = 4
                
                
            }else if(type == "video"){
                
                guard let video = video else{return}
                //FOR UPLOAD ONLY ONE CAMERA VIDEO
                self.cameraVideoData = []
                self.cameraVideoDataUrl = []
                self.cameraVideoExtension = []
                self.choosenAssetsNew = []
                
                self.selectedMedia = .video
                self.choosenAssetsNew.append(img)
                self.choosenAssetsImagesNew.append(img)
                self.cameraVideoData.append(video)
                self.cameraVideoDataUrl.append(videoUrl!)
                self.cameraVideoExtension?.append(^videoUrl?.pathExtension)
                self.configureCollectionViewNew(arr: self.choosenAssetsNew)
                self.resizeCollectionView()
                self.collectionView?.isHidden = true
                //                self.heightBottomPickerView.constant = 110
                
                self.updateScoreButton(isMedia: true, isMediaScoreEnable: true)
                KBPhotos.shared.maxNumberOfAssets = 4
                
            }
        }) {}
    }
    
    @IBAction func btnChooseLocation(_ sender: UIButton) {
        
        if self.txtViewPost.isFirstResponder{
            self.view.endEditing(true)
            return
        }
        
        
        ez.runThisInMainThread {
            
            guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
        }
        
        
        
        //        var locationName : String?
        //        var locationAddress : String?
        //
        //        Utility.shared.getPlacePicker {[weak self] (coordinates, address, name, _,_,_) in
        //
        //            locationName = "\(/name)"
        //            locationAddress =  "\(/address)"
        //            guard let location = locationName , let address = locationAddress else {return}
        //            //            self?.lblUserLoaction.text  = location + address
        //            self?.lblUserLoaction.setTitle("at \(location + address)", for: .normal)
        //            self?.lblUserLocation = "\(location + address)"
        //            self?.lat = coordinates.latitude
        //            self?.long = coordinates.longitude
        //
        //            self?.updateScoreCardBtnState()
        //
        //            if self?.choosenAssetsNew.count == 0 && self?.lblUserLocation != ""{
        //                self?.btnScore.isUserInteractionEnabled = false
        //                self?.btnScore.setTitleColor(#colorLiteral(red: 0.6642242074, green: 0.6642400622, blue: 0.6642315388, alpha: 1), for: .normal)
        //                self?.btnCollectionCreatePost[0].isUserInteractionEnabled = false
        //            }
        //        }
    }
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        
        var locationName : String?
        var locationAddress : String?
        
        locationName = "\(^address)"
        locationAddress =  "\(^address)"
        guard let location = locationName , let address = locationAddress else {return}
        //            self?.lblUserLoaction.text  = location + address
//        self.lblUserLoaction?.setTitle("at \(location + address)", for: .normal)
        self.labelUserLocation.text = "\(location + address)"
        self.lblUserLocation = "\(location + address)"
        self.lat = coordinates.latitude
        self.long = coordinates.longitude
        viewAddLocation.isHidden = false
        self.updateScoreCardBtnState()
        
        if self.choosenAssetsNew.count == 0 && self.lblUserLocation != ""{
            self.btnScore?.isUserInteractionEnabled = false
            self.btnScore?.setTitleColor(#colorLiteral(red: 0.6642242074, green: 0.6642400622, blue: 0.6642315388, alpha: 1), for: .normal)
            
            if (self.btnCollectionCreatePost?.count ?? 0 > 1){
                
                self.btnCollectionCreatePost?[1].isUserInteractionEnabled = false
                
            }
        }
        
    }
    
    //MARK : - Update butto Score Card Selection
    func updateScoreCardBtnState() {
        
        
        //        if(self.arrPostMediaForJson.count == 0) && (self.lblUserLocation == "") && (self.txtViewPost.text == ""){
        //
        //            self.btnCollectionCreatePost[0].isUserInteractionEnabled = true
        //            self.btnCollectionCreatePost[0].isEnabled = true
        //            self.btnScore.setTitleColor(#colorLiteral(red: 0, green: 0, blue: 0, alpha: 1), for: .normal)
        //
        //        }else {
        //
        //            if txtViewPost.text.trim() != "" {
        //                self.btnCollectionCreatePost[0].isUserInteractionEnabled = false
        //                self.btnCollectionCreatePost[0].isEnabled = false
        //                self.btnScore.setTitleColor(#colorLiteral(red: 0.6642242074, green: 0.6642400622, blue: 0.6642315388, alpha: 1), for: .normal)
        //            }
        //        }
    }
    
    
    
//    func compressVideo(inputURL: URL,
//                       outputURL: URL,
//                       handler:@escaping (_ exportSession: AVAssetExportSession?) -> Void) {
//
//
////        getVideoMetadata(url: inputURL)
//
//        let urlAsset = AVURLAsset(url: inputURL, options: nil)
//        guard let exportSession = AVAssetExportSession(asset: urlAsset,
//                                                       presetName: AVAssetExportPresetMediumQuality) else {
//            handler(nil)
//
//            return
//        }
//
//        exportSession.outputURL = outputURL
//        exportSession.outputFileType = .mp4
//        exportSession.shouldOptimizeForNetworkUse = true
//        exportSession.exportAsynchronously {
//            handler(exportSession)
//        }
//    }
    

    @available(iOS 14.0, *)
    func compressVideo(inputURL: URL, outputURL: URL, handler:@escaping (_ success: Bool?,_ isCompressed:Bool? ) -> Void) {

        let (reso,bitrate) = getVideoMetadata(url: inputURL)

        let videoCompressor = LightCompressor()
        var compression: Compression?
        
        var dynamicBitrate:Int? = nil
        switch (reso.width){

//        case let x where (1440...2160).contains(x):
//            dynamicBitrate = 2
//            break
//        case let x where (1080...1440).contains(x):
//            dynamicBitrate = 3
//            break
//        case let x where (720...2160).contains(x):
//            dynamicBitrate = 2
//            break
        case let x where (480...2160).contains(x):
            
            if (bitrate > 2){
                dynamicBitrate = 2
            }
            break
//            break
//        case 360:
//            dynamicBitrate = 2
//            break
//
        default:
            dynamicBitrate = nil
            break
        }
        
        
        
        videoCompressor.compressVideo(videos: [.init(source: inputURL, destination: outputURL,configuration: LightCompressor.Video.Configuration(quality: .low,isMinBitrateCheckEnabled: true, videoBitrateInMbps: dynamicBitrate,disableAudio: false,keepOriginalResolution: true,videoSize: nil))]) { progress in
            
            
        } completion: { result in
                                                        
            switch result {
                                                
            case .onSuccess(let index, let path):
                
                self.getVideoMetadata(url: path)
                handler(true,true)
                // Handle onSuccess
                    break
            case .onStart:
                // Handle onStart
                break
            case .onFailure(let index, let error):
                // Handle onFailure
                if (error.title.contains("The provided bitrate is smaller than")){
                    
                    handler(true,false)
                    
                }else{
                    
                    handler(false,false)
                }
                break
            case .onCancelled:
                handler(false,false)
                // Handle onCancelled
                break
            }
            
        }

        // to cancel call
        compression?.cancel = true

    }
    
    @available(iOS 14.0, *)
    func compressVideo(inputURL: URL,
                       outputURL: URL,
                       onProgress: @escaping (_ percent: Int) -> Void,
                       handler:@escaping (_ success: Bool?,_ isCompressed: Bool?) -> Void){

        let (reso,bitrate) = getVideoMetadata(url: inputURL)

        let videoCompressor = LightCompressor()
        var compression: Compression?
        
        var dynamicBitrate:Int? = nil
        switch (reso.width){

//        case let x where (1440...2160).contains(x):
//            dynamicBitrate = 2
//            break
//        case let x where (1080...1440).contains(x):
//            dynamicBitrate = 3
//            break
//        case let x where (720...2160).contains(x):
//            dynamicBitrate = 2
//            break
        case let x where (480...2160).contains(x):
            
            if (bitrate > 2){
                dynamicBitrate = 2
            }
            break
//            break
//        case 360:
//            dynamicBitrate = 2
//            break
//
        default:
            dynamicBitrate = nil
            break
        }
        
        
        
        videoCompressor.compressVideo(videos: [.init(source: inputURL, destination: outputURL,
            configuration: LightCompressor.Video.Configuration(
                quality: .low,
                isMinBitrateCheckEnabled: true,
                videoBitrateInMbps: dynamicBitrate,
                disableAudio: false,
                keepOriginalResolution: true,
                videoSize: nil))
        ]) { progress in
            // This returns 0.0 to 1.0 — convert to 0 to 100%
            let percentage = Int(progress.fractionCompleted * 100)
            DispatchQueue.main.async {
                onProgress(percentage)
            }
        } completion: { result in
            switch result {
            case .onSuccess(let index, let path):
                self.getVideoMetadata(url: path)
                handler(true, true)
            case .onStart:
                break
            case .onFailure(let index, let error):
                if (error.title.contains("The provided bitrate is smaller than")) {
                    handler(true, false)
                } else {
                    handler(false, false)
                }
            case .onCancelled:
                handler(false, false)
            }
        }


        // to cancel call
        compression?.cancel = true

    }

    func getVideoMetadata(url: URL)-> (CGSize,Int) {
        let asset = AVAsset(url: url)

        // Duration
        let durationInSeconds = CMTimeGetSeconds(asset.duration)
        print("Duration: \(durationInSeconds) seconds")

        // Video Track
        guard let videoTrack = asset.tracks(withMediaType: .video).first else {
            print("No video track found")
            return (CGSize.zero,0)
        }

        // Resolution
        let resolution = videoTrack.naturalSize
        print("Resolution: \(resolution.width) x \(resolution.height)")

        // Bitrate
        let bitrate = videoTrack.estimatedDataRate
        let formattedBitrate = String(format: "%.0f", Double(bitrate) / 1_000_000)
        print("Bit Rate: \(formattedBitrate) bit rate")


        // Frame Rate
        let nominalFrameRate = videoTrack.nominalFrameRate
        print("Nominal Frame Rate: \(nominalFrameRate) fps")
        

        // Other metadata
        if let commonMetadata = videoTrack.commonMetadata as? [AVMetadataItem] {
            for metadataItem in commonMetadata {
                if let key = metadataItem.commonKey, let value = metadataItem.value {
                    print("Metadata Key: \(key.rawValue), Value: \(value)")
                }
            }
        }
        
        return (resolution,^formattedBitrate.toInt())
    }
    
}


// Utility to print file size to console
extension URL {
    func verboseFileSizeInMB() {
        let p = self.path
        
        let attr = try? FileManager.default.attributesOfItem(atPath: p)
        
        if let attr = attr {
            let fileSize = Float(attr[FileAttributeKey.size] as! UInt64) / (1024.0 * 1024.0)
            
            print(String(format: "FILE SIZE: %.2f MB", fileSize))
        } else {
            print("No file")
        }
    }
}















