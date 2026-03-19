//
//  KBPhotos.swift
//  Grintafy
//
//  Created by Apple on 18/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import Photos

protocol selectedAssetsDelegate{
    func photosSelected(selectedAssets:[PHAsset])
}

class KBPhotos: UICollectionViewController {
    
    static var isInitialzed:Bool = false
    
    typealias PhotoLibraryBlock = (_ collection: PHFetchResult<PHAsset>, _ error: String?) -> ()
    static var shared = KBPhotos()
    lazy var fetchResult: PHFetchResult<PHAsset> = PHFetchResult<PHAsset>()
    lazy var selectedAssets: [PHAsset] = [PHAsset]()
 
    lazy var selectedImages :[UIImage] = [UIImage]()
     var smartAlbums: PHFetchResult<PHAssetCollection>!
    var assetBlock: PhotoLibraryBlock?
    // 4 to compensate space of 1 pixel,
    var thumbnailSize = CGSize(width: (UIScreen.main.bounds.width - 2)/3,
                               height: (UIScreen.main.bounds.width - 4)/3)
    fileprivate let imageManager = PHCachingImageManager()
    lazy var imageOption = PHImageRequestOptions()
    lazy var videoOption = PHVideoRequestOptions()
    var representedAssetIdentifier: String!
    fileprivate var previousPreheatRect = CGRect.zero
    
    var maxNumberOfAssets: Int!
    
    var delegate:selectedAssetsDelegate?
    
    var assetTypeSelected : PHAssetMediaType?
    var isDismissWithOneSelection:Bool = false
    
    private var isMaxLimitReached: Bool {
        if maxNumberOfAssets == nil { return false }
        else if maxNumberOfAssets > selectedAssets.count { return false }
        else { return true }
    }
    
    init() {
        let layout = UICollectionViewFlowLayout()
        let side = (UIScreen.main.bounds.width - 2)/3 // 4 to compensate space of 1 pixel
        layout.itemSize = CGSize(width: side,
                                 height: side)
        layout.minimumInteritemSpacing = 1
        layout.minimumLineSpacing = 1
        layout.scrollDirection = .vertical
        super.init(collectionViewLayout: layout)
        collectionView.register(KBImageCell.self, forCellWithReuseIdentifier: "KBImageCell")
        view.addSubview(collectionView)
    }
    
    convenience init(maxSelection: Int, alreadySelectedAssets: [PHAsset]) {
        self.init()
        maxNumberOfAssets = maxSelection
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        
        smartAlbums = PHAssetCollection.fetchAssetCollections(with: .moment, subtype: .albumRegular, options: nil)
        addNavigationBar()
        
        fetchAssets { (_, _) in
            self.collectionView.reloadData()
        }
        
        KBPhotos.isInitialzed = true
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        
        print("memory warning")
        // Dispose of any resources that can be recreated.
    }
    
    private func addNavigationBar(){
        let statusBarHeight = UIApplication.shared.statusBarFrame.height;
        let height: CGFloat = 60 + statusBarHeight
        let navbar = UIView(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: height))
        navbar.backgroundColor = #colorLiteral(red: 0.168627451, green: 0.168627451, blue: 0.168627451, alpha: 1)
        
        let lbl = UILabel(frame: .zero)
        lbl.text = "Select Files".localized
        lbl.textColor = .white
        lbl.font = R.font.circularStdBook(size: 16)
        lbl.sizeToFit()
        lbl.center = CGPoint(x: navbar.center.x, y: (statusBarHeight + 30.0))
        navbar.addSubview(lbl)
    
        let btnCancel = UIButton(frame: .zero)
        btnCancel.contentEdgeInsets = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
        btnCancel.setTitle("Cancel".localized, for: .normal)
        btnCancel.setTitleColor(.white, for: .normal)
        btnCancel.titleLabel?.font = R.font.circularStdMedium(size: 14)
        btnCancel.sizeToFit()
        btnCancel.origin = CGPoint(x: 4, y: (statusBarHeight + 15.0))
        navbar.addSubview(btnCancel)
        btnCancel.addTarget(self, action: #selector(popBack), for: .touchUpInside)
        
        let btnDone = UIButton(frame: .zero)
        btnDone.contentEdgeInsets = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
        btnDone.setTitle("Add".localized, for: .normal)
        btnDone.setTitleColor(.white, for: .normal)
        btnDone.titleLabel?.font = R.font.circularStdMedium(size: 14)
        btnDone.sizeToFit()
        let originX = (navbar.frame.size.width - (btnDone.frame.size.width + 4))
        btnDone.origin = CGPoint(x: originX, y: (statusBarHeight + 15.0))
        navbar.addSubview(btnDone)
        btnDone.addTarget(self, action: #selector(doneAction), for: .touchUpInside)
        
        view.addSubview(navbar)
    
        collectionView.frame = CGRect(x: 0, y: height, width: UIScreen.main.bounds.width, height: (UIScreen.main.bounds.height - height))
    }
    
    @objc func popBack() {
        dismiss(animated: true, completion: nil)
    }
    @objc func doneAction() {
        
        delegate?.photosSelected(selectedAssets: selectedAssets)
        dismiss(animated: true, completion: nil)
    }
    
    func fetchAssets(limit: Int? = nil, assetType: PHAssetMediaType = .unknown,
                     completion: @escaping PhotoLibraryBlock) {
        if smartAlbums == nil {
            smartAlbums = PHAssetCollection.fetchAssetCollections(with: .moment, subtype: .albumRegular, options: nil)
        }
        self.assetBlock = completion
        checkPermissionsIfAllowed { [weak self] (authorised) in
            DispatchQueue.main.async {
                self?.fetchAssets(limit: limit, assetType: assetType)
            }
        }
    }
    
    private func checkPermissionsIfAllowed(completion: @escaping (_ permissionGranted: Bool) -> ()) {
        
        let permission = PHPhotoLibrary.authorizationStatus()
        switch permission {
        case .denied, .restricted:
            
            if !UtilityFunctions.accessToPhotos(){
                
                UtilityFunctions.show(alert: "alertTitle.enablePhotosAccess".localized, message: "alert.photoPermission".localized, buttonText: "alertTitle.ok".localized, buttonOk: {
                    
                    CameraGalleryPickerBlock.sharedInstance.openSettings()
                })
                
                return
            }
            
//            let url = URL(string: UIApplication.openSettingsURLString)!
//            UIApplication.shared.open(url, options: [:], completionHandler: nil)
            completion(false)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { (status) in
                if status == .authorized {
                    completion(true)
                }
                else {
                    completion(false)
                }
            }
        default:
            completion(true)
        }
    }
    
    private func fetchAssets(limit: Int?, assetType: PHAssetMediaType) {
        var collection: PHCollection?
        for i in 0..<smartAlbums.count{
            let album = smartAlbums.object(at: i)
            if album.localizedTitle == "Camera Roll" {
                collection = smartAlbums.object(at: i)
            }
        }
        
        let fetchOptions = PHFetchOptions()
        if let limit = limit {
            fetchOptions.fetchLimit = limit
        }
        if assetType != .unknown {
            fetchOptions.predicate = NSPredicate(format: "mediaType = %d", assetType.rawValue)
        }
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        if collection == nil{
            fetchResult = PHAsset.fetchAssets(with: fetchOptions)
        }
        else {
            guard let assetCollection = collection as? PHAssetCollection
                else { fatalError("expected asset collection") }
            fetchResult = PHAsset.fetchAssets(in: assetCollection, options: fetchOptions)
        }
        assetBlock?(fetchResult, nil)
    }
    
    private func checkIfAlreadySelected(_ cell: KBImageCell, asset: PHAsset) {
        if selectedAssets.first(where: {$0 == asset}) != nil {
            cell.overlay.isHidden = false
        }
        else {
            cell.overlay.isHidden = true
        }
    }
}

extension KBPhotos {
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return fetchResult.count
    }
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "KBImageCell", for: indexPath) as! KBImageCell
        cell.setUp()
        let asset = fetchResult[indexPath.row]
        
        print("ffewf\(self.maxNumberOfAssets)")
        print("ffewf\(indexPath.row)")
        print(fetchResult.count)
        
        representedAssetIdentifier = asset.localIdentifier
        asset.squareThumbnail { (image) in
            if self.representedAssetIdentifier == asset.localIdentifier {
                cell.imgView.image = image
            }
        }
        cell.lblTimeDuration.text = asset.timeDuration
        checkIfAlreadySelected(cell, asset: asset)
        return cell
    }
    
    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let asset = fetchResult[indexPath.row]
        
//        if (UserSingleton.shared.menuModal?.package == "organizer" && UserSingleton.shared.isGrintafyPlus){
//            if asset.duration > Constants.basicUserVideoDurationAllowed{
//                
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than \(Constants.basicUserVideoDurationAllowed) sec".localized, type: .info)
//                
//                return
//            }
//        }
        
//        if asset.duration > Constants.videoDurationAllowed{
//
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than \(Constants.videoDurationAllowed) sec".localized, type: .info)
//
//            return
//        }
        
        if let index = selectedAssets.index(of: asset) {
            selectedAssets.remove(at: index)
        }
        else if !isMaxLimitReached {
            
            let asset = fetchResult[indexPath.row]
            self.selectedAssets.append(asset)
            
                representedAssetIdentifier = asset.localIdentifier
                asset.squareThumbnail { (image) in
                    if self.representedAssetIdentifier == asset.localIdentifier {
                        if let img = image{
                            self.selectedImages.append(img)
                        }
                    }
                }
            
            if isDismissWithOneSelection{
                isDismissWithOneSelection = false
                self.doneAction()
            }

        }
        collectionView.reloadData()
    }
    
    // MARK: UIScrollView
    override func scrollViewDidScroll(_ scrollView: UIScrollView) {
        updateCachedAssets()
    }
    
    // MARK: Asset Caching
    fileprivate func resetCachedAssets() {
        imageManager.stopCachingImagesForAllAssets()
        previousPreheatRect = .zero
    }
    
    fileprivate func updateCachedAssets() {
        // Update only if the view is visible.
        guard isViewLoaded && view.window != nil else { return }
        
        // The preheat window is twice the height of the visible rect.
        let preheatRect = view!.bounds.insetBy(dx: 0, dy: -0.5 * view!.bounds.height)
        
        // Update only if the visible area is significantly different from the last preheated area.
        let delta = abs(preheatRect.midY - previousPreheatRect.midY)
        guard delta > view.bounds.height / 3 else { return }
        
        // Compute the assets to start caching and to stop caching.
        let (addedRects, removedRects) = differencesBetweenRects(previousPreheatRect, preheatRect)
        let addedAssets = addedRects
            .flatMap { rect in collectionView!.indexPathsForElements(in: rect) }
            .map { indexPath in fetchResult.object(at: indexPath.item) }
        let removedAssets = removedRects
            .flatMap { rect in collectionView!.indexPathsForElements(in: rect) }
            .map { indexPath in fetchResult.object(at: indexPath.item) }
        
        // Update the assets the PHCachingImageManager is caching.
        imageManager.startCachingImages(for: addedAssets,
                                        targetSize: thumbnailSize, contentMode: .aspectFill, options: nil)
        
        imageManager.stopCachingImages(for: removedAssets,
                                       targetSize: thumbnailSize, contentMode: .aspectFill, options: nil)
        
        // Store the preheat rect to compare against in the future.
        previousPreheatRect = preheatRect
    }
    
    fileprivate func differencesBetweenRects(_ old: CGRect, _ new: CGRect) -> (added: [CGRect], removed: [CGRect]) {
        if old.intersects(new) {
            var added = [CGRect]()
            if new.maxY > old.maxY {
                added += [CGRect(x: new.origin.x, y: old.maxY,
                                 width: new.width, height: new.maxY - old.maxY)]
            }
            if old.minY > new.minY {
                added += [CGRect(x: new.origin.x, y: new.minY,
                                 width: new.width, height: old.minY - new.minY)]
            }
            var removed = [CGRect]()
            if new.maxY < old.maxY {
                removed += [CGRect(x: new.origin.x, y: new.maxY,
                                   width: new.width, height: old.maxY - new.maxY)]
            }
            if old.minY < new.minY {
                removed += [CGRect(x: new.origin.x, y: old.minY,
                                   width: new.width, height: new.minY - old.minY)]
            }
            return (added, removed)
        } else {
            return ([new], [old])
        }
    }
}

private extension UICollectionView {
    func indexPathsForElements(in rect: CGRect) -> [IndexPath] {
        let allLayoutAttributes = collectionViewLayout.layoutAttributesForElements(in: rect)!
        return allLayoutAttributes.map { $0.indexPath }
    }
}

extension PHAsset {
    
//    func squareThumbnail(completion: @escaping (_ image: UIImage?) -> ()) {
//        let thumbnailSide = UIScreen.main.bounds.width/3 * UIScreen.main.scale
//        let thumbnailSize = CGSize(width: thumbnailSide,
//                                       height: thumbnailSide)
//        let imageManager = PHCachingImageManager()
//        let imageOption = PHImageRequestOptions()
////        imageOption.version = .original
//        imageOption.resizeMode = .exact
////        imageOption.normalizedCropRect = CGRect(origin: .zero, size: thumbnailSize)
//        imageManager.requestImage(for: self, targetSize: thumbnailSize, contentMode: .aspectFill, options: imageOption, resultHandler: { image, _ in
//            completion(image)
//        })
//
//    }

    
    func squareThumbnail(completion: @escaping (_ image: UIImage?) -> ()) {
        let thumbnailSide = UIScreen.main.bounds.width/3 * UIScreen.main.scale
        let thumbnailSize = CGSize(width: thumbnailSide,
                                   height: thumbnailSide)
        let imageManager = PHCachingImageManager()
        let imageOption = PHImageRequestOptions()
        imageOption.version = .current
        imageOption.isNetworkAccessAllowed = true
//        imageOption.isSynchronous = true
        imageOption.deliveryMode = PHImageRequestOptionsDeliveryMode.opportunistic
        imageManager.requestImage(for: self, targetSize: thumbnailSize, contentMode: .default, options: imageOption, resultHandler: { image, _ in
            completion(image)
        })
    }

    func createThumbnail(completion: @escaping (_ image: UIImage?) -> ()) {
        
        let thumbnailSide = UIScreen.main.bounds.width/3 * UIScreen.main.scale
        let thumbnailSize = CGSize(width: thumbnailSide,
                                   height: thumbnailSide)
        let imageManager = PHCachingImageManager()
        let imageOption = PHImageRequestOptions()
        imageOption.version = .original
        imageOption.isNetworkAccessAllowed = true
        //        imageOption.isSynchronous = true
        imageOption.deliveryMode = PHImageRequestOptionsDeliveryMode.highQualityFormat
        imageManager.requestImage(for: self, targetSize: thumbnailSize, contentMode: .default, options: imageOption, resultHandler: { image, _ in
            completion(image)
        })
    }
    
    func squareThumbnailNew(completion: @escaping (_ image: UIImage?) -> ()) {
        let thumbnailSide = UIScreen.main.bounds.width/3 * UIScreen.main.scale
        _ = CGSize(width: thumbnailSide,
                                   height: thumbnailSide)
        let imageManager = PHCachingImageManager()
        let imageOption = PHImageRequestOptions()
        imageOption.version = .current
        imageOption.resizeMode = .exact
        imageOption.isNetworkAccessAllowed = true
        imageOption.isSynchronous = true
//        imageOption.deliveryMode = PHImageRequestOptionsDeliveryMode.highQualityFormat
        imageManager.requestImage(for: self, targetSize: PHImageManagerMaximumSize, contentMode: .default, options: imageOption, resultHandler: { image, _ in
            completion(image)
        })
    }
    
    func getAssetThumbnail(size:CGSize,completion: @escaping (_ image: UIImage?) -> ()) {
        let manager = PHImageManager.default()
        let option = PHImageRequestOptions()
        
        option.deliveryMode = .highQualityFormat
        option.resizeMode = .exact
        option.isSynchronous = true
        manager.requestImage(for: self, targetSize: PHImageManagerMaximumSize, contentMode: .default, options: option, resultHandler: {(result, info)->Void in
            completion(result)
        })
        
    }
    
    var timeDuration: String? {
        if mediaType == .image {
            return nil
        }
        let seconds = self.duration
        if seconds > 3600 {
            let hours = Int(seconds) / 3600
            let minutes = Int(seconds) % 3600
            let second = Int(minutes % 60)
            return "\((String(format: "%02d", hours))):\((String(format: "%02d", minutes))):\((String(format: "%02d", seconds)))"
        }
        else if seconds > 60 {
            let minutes = Int(seconds) / 60
            let second = Int(minutes % 60)
            return "\(String(format: "%02d", minutes)):\((String(format: "%02d", second)))"
        }
        else {
            return "00:\(((String(format: "%02d", Int(seconds)))))"
        }
    }
}

extension NSObject {
    func saveToPhotoLibrary(image: UIImage? = nil,
                            videoUrl: URL? = nil,
                            functionComletion: @escaping ((_ success: Bool, _ error: Error?) -> ())) {
        if let img = image {
            PHPhotoLibrary.shared().performChanges({
                PHAssetChangeRequest.creationRequestForAsset(from: img)
            }) { (status, error) in
                functionComletion(status, error)
            }
        }
        else if let url = videoUrl {
            PHPhotoLibrary.shared().performChanges({
                PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: url)
            }) { (status, error) in
                functionComletion(status, error)
            }
        }
    }
}
