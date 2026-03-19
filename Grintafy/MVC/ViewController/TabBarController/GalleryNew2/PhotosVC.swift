//
//  PhotosVC.swift
//  CSFHealth
//
//  Created by Rohit Prajapati on 22/07/19.
//  Copyright © 2019 Apple. All rights reserved.
//

import UIKit
import Photos
import EZSwiftExtensions

protocol PhotosVCDelegate:class {
    //    func didRemovePic(newArray:Any?)
    func photosVC(selectedAssets:Any?)
}

extension UICollectionView{
    func registerNibCollectionCell(nibName:String){
        let nib = UINib(nibName: nibName, bundle: nil)
        self.register(nib, forCellWithReuseIdentifier: nibName)
    }
}

class ImageItem: Hashable,Equatable {
    
    static func == (lhs: ImageItem, rhs: ImageItem) -> Bool {
        lhs.asset?.localIdentifier == rhs.asset?.localIdentifier
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(asset?.localIdentifier)
    }
    
    var isSelected: Bool?
    var asset:PHAsset?
    
    
    init(isSelected:Bool?,asset:PHAsset?) {
        self.isSelected = isSelected
        self.asset = asset
    }
    
    //    private let identifier = UUID()
    
}

class ImageUpload:NSObject{
    
    var original:String?
    var thumbnail:String?
    var image:UIImage?
    var isImageUploaded:Bool?
    var isAddButton:Bool = false
    var isLoadFromUrl:Bool = false
    var isSelected:Bool = false
    
    override init() {
    }
    
    init(original:String?,thumbnail:String?,image:UIImage?,isImageUploaded:Bool?,isLoadFromUrl:Bool = false) {
        
        self.original = original
        self.thumbnail = thumbnail
        self.image = image
        self.isImageUploaded = isImageUploaded
        self.isLoadFromUrl = isLoadFromUrl
        
    }
    
    init(isAddButton:Bool) {
        
        self.isAddButton = isAddButton
        
    }
    
    init(image:UIImage?) {
        self.image = image
    }
    
    
}

class PhotosVC: UIViewController {
    
    //MARK: Outlets
    @IBOutlet weak var lblCount: UILabel!
    @IBOutlet weak var stackViewPermission: UIStackView!
    @IBOutlet weak var photosCollectionView: UICollectionView!
    
    @IBOutlet weak var buttonCamera: UIButton!
    @IBOutlet weak var viewHeader: ViewMainBackground!
    @IBOutlet weak var labelGalleryTitle: LabelRadioTitle!
    
    @IBOutlet var mainView: ViewMainBackground!
    
    //MARK: Property
    var arraySelectedAsset:[ImageItem] = []{
        didSet {
            lblCount?.text = "\(arraySelectedAsset.count)/\(maxNumberOfSelection)"
        }
    }
    
    var arrayGallery: [ImageItem] = []
    
    var dataSource: UICollectionViewDiffableDataSource<Int, ImageItem>!
    
    private var phMediaType: PHAssetMediaType?
    private let dispatchGroup = DispatchGroup()
    public var maxNumberOfSelection:Int = 1{
        didSet{
            lblCount?.text = "\(arraySelectedAsset.count)/\(maxNumberOfSelection)"
        }
    }
    public var noOfCellsInRow:CGFloat = 4
    public var cellSpacing:CGFloat = 4
    
    var delegate:PhotosVCDelegate?
    var blockToggleHeaderView:((Bool)->())?
    var blockPermission:((Bool)->())?
    var blockOpenCamera:((PHAssetMediaType?)->())?
    var isFirstTime:Bool = true
    var currentSelectedMediaType:PHAssetMediaType?
    
    private var selectedPhotosCount:Int{
        return self.arraySelectedAsset.count
    }
    
    var isFromPostChallenge:Bool = false
    var isFromCreatePost:Bool = false
    var comeFrom: Comefrom?
    
    //MARK: VIEW CONTROLLER LIFECYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        intialSetup()
        
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            
            if !self.isFirstTime{
                
                self.grabPhotos(mediaType: .image)
                
            }
            
        }
        
    }
    
    //MARK: INTIAL CONTROLLER SETUP
    
    func intialSetup() {
        buttonCamera.isHidden = comeFrom == .commentGallery ? true : false
        configureExploreCV()
        checkGalleryPermission()
        mainView.backgroundColor = UIColor.appColor051909
        NotificationCenter.default.addObserver(forName: NSNotification.Name("RELOAD_GALLERY"), object: nil, queue: nil) { [weak self] (_) in
            self?.grabPhotos(mediaType: .image)
        }
    }
    
    //Gallery Permission checking
    func checkGalleryPermission() {
        
        let permission = PHPhotoLibrary.authorizationStatus()
        
        switch permission {
        
        case .denied, .restricted:
            PHPhotoLibrary.requestAuthorization { (status) in
                
                DispatchQueue.main.async {
                    
                    if status == .authorized {
                        
                        self.blockToggleHeaderView?(true)
                        self.blockPermission?(true)
                        self.grabPhotos(mediaType: .image)
                    }
                    else {
                        self.blockPermission?(false)
                        if self.comeFrom == .commentGallery {
                            self.stackViewPermission.isHidden = false
                        }
                    }
                    
                }
                
            }
            
        case .notDetermined:
            
            PHPhotoLibrary.requestAuthorization { (status) in
                
                DispatchQueue.main.async {
                    
                    if status == .authorized {
                        
                        self.blockToggleHeaderView?(true)
                        self.grabPhotos(mediaType: .image)
                        self.blockPermission?(true)
                    }
                    else {
                        self.blockPermission?(false)
                        if self.comeFrom == .commentGallery {
                            self.stackViewPermission.isHidden = false
                        }
                    }
                    
                }
                
            }
        default:
            
            DispatchQueue.main.async {
                
                self.blockToggleHeaderView?(true)
                self.blockPermission?(true)
                self.grabPhotos(mediaType: .image)
                
            }
            
        }
        
        
    }
    
 
    //MARK:- BUTTON ACTIONS
    
    @IBAction func didTapEnablePermission(_ sender: UIButton) {
        if !UtilityFunctions.accessToPhotos(){
            CameraGalleryPickerBlock.sharedInstance.openSettings()
        }
    }
    
    @IBAction func actionCamera(_ sender: UIButton) {
        self.blockOpenCamera?(self.currentSelectedMediaType)
    }
    
  
}

//MARK: -  COMMON FUNCTIONS

extension PhotosVC {
    
    func configureExploreCV() {
        
        let identifier = String(describing: ImageCollectionViewCell.self)
        
        photosCollectionView.allowsSelection = true
        //        photosCollectionView.allowsMultipleSelection = true
        photosCollectionView.registerNibCollectionCell(nibName: identifier)
        photosCollectionView.collectionViewLayout = createLayout()
        
        photosCollectionView.delegate = self
        
        configureDataSource()
    }
    
    

    
}

//MARK:- GALLERY PHOTOS FETCHING

extension PhotosVC{
    
    private func grabPhotos(mediaType: PHAssetMediaType) {
        labelGalleryTitle.text = (isFromCreatePost || isFromPostChallenge) ? "VideoGallery".localized : "pickerTitle.gallary".localized
        viewHeader.backgroundColor = UIColor.appColor051909
        mainView.backgroundColor = UIColor.appColor051909
        
        self.arrayGallery = []
        
        let requestOptions = PHImageRequestOptions()
        requestOptions.isSynchronous = false
        requestOptions.resizeMode = .fast
        requestOptions.deliveryMode = .opportunistic
        requestOptions.version = .original

        
       
        var previousSelected:ImageItem? = nil
        let fetchOptionsSingle = PHFetchOptions()
        let collection:PHFetchResult = PHAssetCollection.fetchAssetCollections(with: .smartAlbum, subtype:  isFromPostChallenge || isFromCreatePost || comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail ? .smartAlbumVideos : .smartAlbumUserLibrary, options: fetchOptionsSingle)
        
        if let firstObject = collection.firstObject {
            if comeFrom == .commentGallery {
                fetchOptionsSingle.predicate = NSPredicate(format: "mediaType == %d", PHAssetMediaType.image.rawValue)
            }

            let photos = PHAsset.fetchAssets(in: firstObject, options: fetchOptionsSingle)
            
            photos.enumerateObjects { (asset, index, _) in
                
                let isSelected = self.arraySelectedAsset.contains(where: {$0.asset?.localIdentifier == asset.localIdentifier})
                let item = ImageItem(isSelected:isSelected, asset: asset)
                if (isSelected){
                    previousSelected = item
                }
                self.arrayGallery.insertFirst(item)
            }
            
        }else{
           
            let fetchOptions = PHFetchOptions()
            fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
            
            //Only allowed videos and one video selection
            if (isFromPostChallenge || isFromCreatePost || comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail) {
                
                fetchOptions.predicate = NSPredicate(format: "mediaType = %d",PHAssetMediaType.video.rawValue)
                
            }else{
                if comeFrom == .commentGallery {
                    fetchOptions.predicate = NSPredicate(format: "mediaType = %d",PHAssetMediaType.image.rawValue)
                } else {
                    fetchOptions.predicate = NSPredicate(format: "mediaType = %d || mediaType = %d", PHAssetMediaType.image.rawValue, PHAssetMediaType.video.rawValue)
                }
                
            }
            
            let fetchResult : PHFetchResult = PHAsset.fetchAssets(with: fetchOptions)//fetchAssets(with: mediaType, options: fetchOptions)
            
            
            fetchResult.enumerateObjects { (asset, index, _) in
                
                let isSelected = self.arraySelectedAsset.contains(where: {$0.asset?.localIdentifier == asset.localIdentifier})
                let item = ImageItem(isSelected:isSelected, asset: asset)
                if (isSelected){
                    previousSelected = item
                }
                self.arrayGallery.append(item)
            }
            
        }
       
        
        self.arraySelectedAsset = []
        if (previousSelected != nil){
            self.arraySelectedAsset.append(previousSelected!)
        }
        
//        self.arrayGallery.insertFirst(ImageItem.init(isSelected: false, asset: nil))
        
        
        DispatchQueue.main.async {
            
            self.applySnapshot()
            
            
            if self.arraySelectedAsset.isEmpty && self.isFirstTime {
                
                let button = UIButton()
                button.tag = 0
                
                if (self.arrayGallery.count > 0){
                    
                    if (self.arrayGallery.count > 1){
                        if (self.arrayGallery[0].asset?.mediaType == PHAssetMediaType.video && ^self.arrayGallery[1].asset?.duration < Constants.videoDurationAllowed) || self.arrayGallery[0].asset?.mediaType == PHAssetMediaType.image{
                            
                            self.didSelectItem(sender: button)
                            
                        }
                    }
                }
                
            }
            
            self.isFirstTime = false
            
            
        }
        
        if self.arrayGallery.isEmpty{
            
            self.blockToggleHeaderView?(false)
            
        }
        
        self.delegate?.photosVC(selectedAssets: self.arraySelectedAsset)
        
        
   
    }
    
    
    private func applySnapshot() {
        
        var snapshot = NSDiffableDataSourceSnapshot<Int, ImageItem>()
        snapshot.appendSections([0])
        snapshot.appendItems(self.arrayGallery, toSection: 0)
        dataSource.apply(snapshot, animatingDifferences: true, completion: nil)
        
        //        //...Apply grid snapshot to data source
        //        if #available(iOS 14.0, *) {
        //
        //
        //
        //            var gridSnapshot = NSDiffableDataSourceSectionSnapshot<ImageItem>()
        //            gridSnapshot.append(arrayGallery)
        //            dataSource.apply(gridSnapshot, to: 0, animatingDifferences: true, completion: nil)
        //
        //        } else {
        //            // Fallback on earlier versions
        //        }
        
        
    }
    
    
    
}

//MARK:- CREATE UI

extension PhotosVC:UICollectionViewDelegate{
    
    private func createLayout() -> UICollectionViewLayout {
        
        let sectionProvider = {(sectionIndex: Int, layout: NSCollectionLayoutEnvironment) -> NSCollectionLayoutSection? in
            
            //Item
            let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)
            item.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 4, bottom: 4, trailing: 4)
            
            
            //Group
            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalWidth(0.25))
            let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitem: item, count: 4)
            
            
            //Section
            let section: NSCollectionLayoutSection
            section = NSCollectionLayoutSection(group: group)
            
            return section
        }
        
        return UICollectionViewCompositionalLayout(sectionProvider: sectionProvider)
    }
    
    
    private func configureDataSource() {
        
        dataSource = UICollectionViewDiffableDataSource<Int, ImageItem>(collectionView: photosCollectionView, cellProvider: { [self] (collectionView, indexPath, item) -> UICollectionViewCell? in
            
            let identifier = String(describing: ImageCollectionViewCell.self)
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! ImageCollectionViewCell
            
            cell.arraySelectedCount = self.arraySelectedAsset.count
            cell.currentSelectedMediaType = self.currentSelectedMediaType
            cell.configureGalleryCell(galleryData: item, isSelected: item.isSelected ?? false)
            cell.btnSelect.tag = indexPath.row
            
            if (isFromPostChallenge){
                
                cell.btnSelect.addTarget(self, action: #selector(self.didSelectItemInPostChallenge(sender:)), for: .touchUpInside)
                
            }else{
                
                cell.btnSelect.addTarget(self, action: #selector(self.didSelectItem(sender:)), for: .touchUpInside)
                
            }
            
            return cell
        })
        
        
    }
    
    @objc func didSelectItemInPostChallenge(sender:UIButton){
        
        //Open camera
//        if sender.tag == 0 {
//            
//            self.blockOpenCamera?(self.currentSelectedMediaType)
//            
//            return
//        }
        
        
        guard let selectedMedia = dataSource.itemIdentifier(for: IndexPath(item: sender.tag, section: 0)) else {
            return
        }
        

        
        
//        if ^selectedMedia.asset?.duration > Constants.videoDurationAllowed && selectedMedia.asset?.mediaType == PHAssetMediaType.video{
//            
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than 2 mins".localized, type: .info)
//            
//            return
//        }
        
//        if ^selectedMedia.asset?.duration > Constants.basicUserVideoDurationAllowed && selectedMedia.asset?.mediaType == PHAssetMediaType.video && ^UserSingleton.shared.discoverhomeData?.constants?.grintafyPlus == false{
//
//            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.video
//            ez.topMostVC?.present(vc, animated: false)
//
//            return
//        }
        
        //Return if selected media is already selected
        if arraySelectedAsset.count == 1 && ^selectedMedia.isSelected{
            
            return
        }
        
        arraySelectedAsset.forEach { (media) in
            
            media.isSelected = false
            
        }
        
        selectedMedia.isSelected = !(selectedMedia.isSelected ?? false)
        
        let previousSelectedAsset = arraySelectedAsset
        
        arraySelectedAsset = []
        
        self.currentSelectedMediaType = selectedMedia.asset?.mediaType
        
        arraySelectedAsset.append(selectedMedia)
        
        var newSnapshot = dataSource.snapshot()
        
        newSnapshot.reloadItems([selectedMedia] + previousSelectedAsset)
        
        dataSource.apply(newSnapshot)
        
        lblCount?.text = "\(arraySelectedAsset.count)/\(maxNumberOfSelection)"
        
        delegate?.photosVC(selectedAssets: arraySelectedAsset)
    }
    
    
    @objc func didSelectItem(sender:UIButton){
        
        //Open camera
//        if sender.tag == 0{
//            
//            self.blockOpenCamera?(self.currentSelectedMediaType)
//            
//            return
//        }
        
        
        guard let selectedMedia = dataSource.itemIdentifier(for: IndexPath(item: sender.tag, section: 0)) else {
            return
        }
        
        
//        if ^selectedMedia.asset?.duration > Constants.videoDurationAllowed && selectedMedia.asset?.mediaType == PHAssetMediaType.video{
//            
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than 2 mins".localized, type: .info)
//            
//            return
//        }
//        
//        if ^selectedMedia.asset?.duration > Constants.basicUserVideoDurationAllowed && selectedMedia.asset?.mediaType == PHAssetMediaType.video && ^UserSingleton.shared.discoverhomeData?.constants?.grintafyPlus == false{
//            
//            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.video
//            ez.topMostVC?.present(vc, animated: false)
//            
//            return
//        }
        
        //Return if selected media is already selected
        if arraySelectedAsset.count == 1 && ^selectedMedia.isSelected{
            
            return
        }
        
        arraySelectedAsset.forEach { (media) in
            
            media.isSelected = false
            
        }
        
        selectedMedia.isSelected = !(selectedMedia.isSelected ?? false)
        
        let previousSelectedAsset = arraySelectedAsset
        
        arraySelectedAsset = []
        
        self.currentSelectedMediaType = selectedMedia.asset?.mediaType
        
        arraySelectedAsset.append(selectedMedia)
        
        var newSnapshot = dataSource.snapshot()
        
        var reloadImageItems:[ImageItem] = []
        
        if (arrayGallery.contains(selectedMedia)){
            reloadImageItems.append(selectedMedia)
        }
        
        if (arrayGallery.contains(previousSelectedAsset)){
            reloadImageItems += previousSelectedAsset
        }
                
        newSnapshot.reloadItems(reloadImageItems)
        
        dataSource.apply(newSnapshot,animatingDifferences: false)
        
        lblCount?.text = "\(arraySelectedAsset.count)/\(maxNumberOfSelection)"
        
        delegate?.photosVC(selectedAssets: arraySelectedAsset)
        
//
//        //Open camera
//        if sender.tag == 0{
//
//            self.blockOpenCamera?(self.currentSelectedMediaType)
//
//            return
//        }
//
//
//        guard let selectedMedia = dataSource.itemIdentifier(for: IndexPath(item: sender.tag, section: 0)) else {
//            return
//        }
//
//
//        //Return if selected media is already selected
//        if arraySelectedAsset.count == 1 && /selectedMedia.isSelected{
//
//            return
//
//        }else if arraySelectedAsset.count == 1 && arraySelectedAsset.first?.asset?.mediaType != selectedMedia.asset?.mediaType{ //deselect all previous selection on changing mediatype image to video or video to image
//
//            arraySelectedAsset.forEach { (media) in
//
//                media.isSelected = false
//
//            }
//
//        }
//
//        var isNeedToReloadAll = false
//
//        selectedMedia.isSelected = !(selectedMedia.isSelected ?? false)
//
//        if selectedMedia.isSelected ?? false{ // selection
//
//            if (selectedPhotosCount >= maxNumberOfSelection){
//
//                selectedMedia.isSelected = !(selectedMedia.isSelected ?? false)
//
//                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message:currentSelectedMediaType == .video ? "Please select maximum 5 videos".localized :  "Please select maximum 5 images".localized , type: .info)
//
//                return
//            }
//
//            isNeedToReloadAll = onMediaSelection(selectedMedia: selectedMedia)
//
//
//        }else{ //deselection
//
//            isNeedToReloadAll = onMediaDesselection(selectedMedia: selectedMedia)
//        }
//
//        if isNeedToReloadAll {
//
//            self.disableAnotherMedia(selectedMedia: selectedMedia)
//
//        }else{
//
//            var newSnapshot = dataSource.snapshot()
//
//            newSnapshot.reloadItems([selectedMedia])
//
//            dataSource.apply(newSnapshot)
//
//        }
//
//        lblCount?.text = "\(arraySelectedAsset.count)/\(maxNumberOfSelection)"
//
//        delegate?.photosVC(selectedAssets: arraySelectedAsset)
        
    }
    
    
    private func onMediaSelection(selectedMedia:ImageItem)->Bool{
        
        var isNeedToReloadAll = false
        
        if (arraySelectedAsset.count == 1 && arraySelectedAsset.first?.asset?.mediaType != selectedMedia.asset?.mediaType){
            
            arraySelectedAsset = []
            isNeedToReloadAll = true
        }
        
        if (arraySelectedAsset.count == 1){
            isNeedToReloadAll = true
        }
        
        self.currentSelectedMediaType = selectedMedia.asset?.mediaType
        
        arraySelectedAsset.append(selectedMedia)
        
        return isNeedToReloadAll
    }
    
    private func onMediaDesselection(selectedMedia:ImageItem)->Bool{
        
        var isNeedToReloadAll = false
        
        arraySelectedAsset.removeAll(where: {$0.asset?.localIdentifier == selectedMedia.asset?.localIdentifier})
        
        if arraySelectedAsset.count == 1{
            
            isNeedToReloadAll = true
        }
        
        if arraySelectedAsset.isEmpty{
            
            self.currentSelectedMediaType = nil
            isNeedToReloadAll = arraySelectedAsset.isEmpty
            blockToggleHeaderView?(false)
        }
        
        return isNeedToReloadAll
    }
    
    
    private func disableAnotherMedia(selectedMedia:ImageItem){
        
        photosCollectionView.indexPathsForVisibleItems.forEach { (indexPath) in
            
            if (self.arrayGallery[indexPath.row].asset?.mediaType != self.currentSelectedMediaType){
                
                self.arrayGallery[indexPath.row] = ImageItem(isSelected:false, asset: self.arrayGallery[indexPath.row].asset)
                
            }
            
            if self.arrayGallery[indexPath.row].asset?.localIdentifier == selectedMedia.asset?.localIdentifier{
                
                self.arrayGallery[indexPath.row] = ImageItem(isSelected:selectedMedia.isSelected, asset: self.arrayGallery[indexPath.row].asset)
                
            }
            
        }
        
        var snapshot = NSDiffableDataSourceSnapshot<Int, ImageItem>()
        snapshot.appendSections([0])
        snapshot.appendItems(self.arrayGallery, toSection: 0)
        dataSource.apply(snapshot, animatingDifferences: true, completion: nil)
        
    }
    
}

// MARK: - Action
extension PhotosVC {
    @IBAction func actionOpenSetting(_ sender: UIButton) {
        if !UtilityFunctions.accessToPhotos(){
            CameraGalleryPickerBlock.sharedInstance.openSettings()
        }
    }
}

//observe offset change according to collection view
extension PhotosVC:SJSegmentedViewControllerViewSource {
    
    func viewForSegmentControllerToObserveContentOffsetChange() -> UIView {
        return photosCollectionView
    }
    
}
