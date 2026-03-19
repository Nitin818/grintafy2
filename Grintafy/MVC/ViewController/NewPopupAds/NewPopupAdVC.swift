//
//  NewPopupAdVC.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 11/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions
import SDWebImage
import AVKit
import AVFoundation

protocol NewPopupAdVCDelegate:class {
    func didClosePopupAd()
}

class NewPopupAdVC: UIViewController {
    
    @IBOutlet weak var heightConstraintCollectionView: NSLayoutConstraint!
    //MARK: - IBOutlets
    
    @IBOutlet weak var btnLearnMore: UIButton!
    @IBOutlet weak var bView: UIView!
    @IBOutlet weak var btnClose: UIButton!
    
    @IBOutlet weak var lblAd: UILabel!
    @IBOutlet weak var pageControls: UIPageControl!
    @IBOutlet weak var lblTItle: UILabel!
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var viewAd: AnimatableView!
    @IBOutlet weak var backgroundView: UIView!
    @IBOutlet weak var lblHeight: NSLayoutConstraint!
    @IBOutlet weak var collectionAds: UICollectionView!{
        didSet{
            self.collectionAds?.register(UINib(nibName: "PopupAdCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.PopupAdCell.rawValue)
        }
    }
    
    @IBOutlet weak var btnCloseTrailingConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var btnCloseLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnLearnHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var imageViewOwner: GrintafyPlayerCardImageView!
    
    //MARK: - Properties
    var arrImages = [INSPhotoViewable]()
    var collectionDataSource : AdsCollectionDataSource?
    var arrayImg = [ActivityImage]()
    var modelAds : Advertisement?
    var currentPageId:Int = 0
    var delegate:NewPopupAdVCDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        heightConstraintCollectionView.constant = ((^modelAds?.media?.first?.ratio == 0 ? 0.7 : ^modelAds?.media?.first?.ratio) * (self.view.bounds.width - 20.0))
        
        viewAd.backgroundColor = AppMode.isDarkMode ? UIColor.appColor0D2712 : UIColor(hexString: "#D4D4D4")
        lblTItle.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        lblSubtitle.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
                
        bView.semanticContentAttribute = .forceLeftToRight
        //collectionAds.semanticContentAttribute = .forceLeftToRight
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.dismissVc(tapGestureRecognizer:)))
        self.backgroundView.addGestureRecognizer(tapGestureRecognizer)
        
        collectionAds.layer.cornerRadius = 5
        collectionAds.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        pageControls.isHidden = ^modelAds?.media?.count <= 1
        imageViewOwner.data = modelAds?.ownerImage?.thumbnail
        btnLearnMore.isHidden = ^modelAds?.url == ""
        btnLearnMore.setTitle(modelAds?.button ?? "LearnMoreAds".localized, for: .normal)
        lblAd?.text = "AD".localized
        if ^modelAds?.url == ""{
            btnLearnHeightConstraint?.constant = 0
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        //left swipe
        let leftRecognizer = UISwipeGestureRecognizer(target: self, action: #selector(leftSwipeHandle(gestureRecognizer:)))
        leftRecognizer.delegate = self
        leftRecognizer.direction = .left
        self.collectionAds.addGestureRecognizer(leftRecognizer)
        
        //right swipe
        let rightRecognizer = UISwipeGestureRecognizer(target: self, action: #selector(rightSwipeHandle(gestureRecognizer:)))
        rightRecognizer.delegate = self
        rightRecognizer.direction = .right
        self.collectionAds.addGestureRecognizer(rightRecognizer)
        
        if L102Language.isRTL{
            lblTItle.text = modelAds?.titleArabic ?? modelAds?.title ?? ""
            lblSubtitle.text = modelAds?.descArabic ?? modelAds?.desc ?? ""
            pageControls.transform = CGAffineTransform(scaleX: -1, y: 1)
//            if collectionAds.numberOfItems(inSection: 0) > 0  {
//                let indexPath = NSIndexPath(item: 0, section: 0)
//                collectionAds.scrollToItem(at: indexPath as IndexPath, at: .right, animated: false)
//            }
            btnCloseTrailingConstraint.isActive = false
            btnCloseLeadingConstraint.isActive = true
         //   btnClose.trailingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true


        } else {
            lblTItle.text = modelAds?.title ?? modelAds?.titleArabic ?? ""
            lblSubtitle.text = modelAds?.desc ?? modelAds?.descArabic ?? ""
        }

        pageControls.numberOfPages = modelAds?.media?.count ?? 0
              
        
        self.collectionAds.delegate = self
        self.collectionAds.dataSource = self
        self.collectionAds.reloadData()
        //    configureCollectionView(arr: modelAds?.media)
        guard let arrImg = modelAds?.media else {return}
        self.arrayImg = []
        for items in arrImg {
            guard let original = items.original else {return}
            if !(original.contains(".mp4")) {
                self.arrayImg.append(items)
            }
        }
    }
    
    //MARK : - UITapGesture handler
    @objc func dismissVc (tapGestureRecognizer: UITapGestureRecognizer) {
        btnClose.isHidden = true
        UIView.animate(withDuration: 0.25, animations: { [weak self] in
            self?.viewAd.transform = .init(translationX: 0, y: Screen.HEIGHT/1.5)
            self?.backgroundView.backgroundColor = UIColor.clear
        }) { (value) in
            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
           
            self.dismissVC { [weak self] in
                self?.delegate?.didClosePopupAd()
                let comeFromRush = UserDefaults.standard.value(forKey: "comeFromRush") as? Bool
                if comeFromRush == true{
                    UserDefaults.standard.removeObject(forKey: "comeFromRush")
                    UserDefaults.standard.synchronize()
                  //  (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 1
                    let vc = StoryboardScene.Play.newPlayViewController.instantiate()
                    ez.topMostVC?.pushVC(vc)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        NotificationCenter.default.post(name: .rushNotification, object: nil)
                    }
                }
            }
        }
    }
    
    func dismissPopUp () {
        btnClose.isHidden = true
        
        UIView.animate(withDuration: 0.25, animations: { [weak self] in
            self?.viewAd.transform = .init(translationX: 0, y: Screen.HEIGHT/1.5)
            self?.backgroundView.backgroundColor = UIColor.clear
        }) { (value) in
            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
            self.dismissVC { [weak self] in
                self?.delegate?.didClosePopupAd()
                let comeFromRush = UserDefaults.standard.value(forKey: "comeFromRush") as? Bool
                if comeFromRush == true{
                    UserDefaults.standard.removeObject(forKey: "comeFromRush")
                    UserDefaults.standard.synchronize()
                    let vc = StoryboardScene.Play.newPlayViewController.instantiate()
                    ez.topMostVC?.pushVC(vc)
                   // (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        NotificationCenter.default.post(name: .rushNotification, object: nil)
                    }
                }
            }
        }
    }
    
    func dismissAdsPopUp () {
        btnClose.isHidden = true
        
        UIView.animate(withDuration: 0.25, animations: { [weak self] in
            self?.viewAd.transform = .init(translationX: 0, y: Screen.HEIGHT/1.5)
            self?.backgroundView.backgroundColor = UIColor.clear
        }) { (value) in
            NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
            self.dismissVC { [weak self] in
                self?.delegate?.didClosePopupAd()
                    UserDefaults.standard.removeObject(forKey: "comeFromRush")
                    UserDefaults.standard.synchronize()
                let vc = StoryboardScene.Play.newPlayViewController.instantiate()
                ez.topMostVC?.pushVC(vc)
               //     (ez.topMostVC as? LMRootViewController)?.leftVc?.homeTabVC?.selectedIndex = 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        NotificationCenter.default.post(name: .rushNotification, object: nil)
                    }
            }
        }
    }
    
    @IBAction func btnActionVisitWeb(_ sender: Any) {
        
    }
    
    
    @IBAction func btnClose(_ sender: Any) {
        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        self.dismissPopUp()
    }
    
    
    func getLabelHeight(text: String, width: CGFloat, font: UIFont) -> CGFloat {
        let lbl = UILabel(frame: .zero)
        lbl.frame.size.width = width
        lbl.font = font
        lbl.numberOfLines = 0
        lbl.text = text
        lbl.sizeToFit()
        
        return lbl.frame.size.height
    }
    
    
    @IBAction func btnActionLearnMore(_ sender: Any) {
        
        guard let modelAds = self.modelAds else { return }
        let url  = URL(string: modelAds.url ?? "" )
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            NotificationCenter.default.post(name: .stopPlayerNotification, object: nil)
        }
        if let URL = url,UIApplication.shared.canOpenURL(URL) {
            
            self.apiNewAdsClick(modelAds: modelAds)

            if modelAds.url == "https://grintafyapp.com/BRANCH_GRINTA_RUSH"{
                dismissAdsPopUp()
            }else{
                
                if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                    
               //     _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                   // if let url = URL(string: "https://grintafyapp.com/LnWdtqA1cPb"){
                     //   UIApplication.shared.open(URL, options: [:], completionHandler: nil)
                   // }
                    self.dismissVC{[weak self] in
                        UIApplication.shared.open(URL, options: [:], completionHandler: nil)

                    }
                    
                }else{
                    self.dismissVC{[weak self] in
                        UIApplication.shared.open(URL, options: [:], completionHandler: nil)

                    }
                   // UIApplication.shared.open(URL, options: [:], completionHandler: nil)
                    
                }
            }
            
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
        }
    }
    
    
    // MARK: - Configure collectionViewImagesOrVideo
    
    func configureCollectionView (arr : [ActivityImage]?) {
        
        collectionDataSource = AdsCollectionDataSource(items: arr , collectionView: collectionAds, cellIdentifier: CellIdentifiers.PopupAdCell.rawValue, headerIdentifier: "", cellHeight:(self.collectionAds.bounds.size.height), cellWidth: UIScreen.main.bounds.size.width - 20, configureCellBlock: { (cell, item, indexPath) in
            
            // print ("width:\(self.collectionAds.frame.width)")
            
            if let cell = cell as? PopupAdCell , let item = item as?  ActivityImage {
                cell.configureCell(model: item , isVideo : item.mediaType == "video",width:UIScreen.main.bounds.size.width - 20, height: (self.collectionAds.bounds.size.height), index: indexPath!, mediaCount: self.modelAds?.media?.count ?? 0)
            }
            
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
            
            guard let modelAds = self.modelAds else { return }
            let url  = URL(string: modelAds.url ?? "" )
            
            if let URL = url,UIApplication.shared.canOpenURL(URL) {
                
                self.apiNewAdsClick(modelAds: modelAds)

                
                if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                    
                    _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                    
                }else{
                    
                    
                    UIApplication.shared.open(URL, options: [:], completionHandler: nil)
                    
                }
                
            } else {
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
            }
            
            /*
            //guard let mCell = cell as? PopupAdCell else { return }
            if (self.modelAds?.media?[indexPath.row].original?.contains(".mp4") == true) {
                if let url = self.modelAds?.media?[indexPath.row].original {
                    //  self.actionVideo(url : URL(string : url))
                    guard let cell = self.collectionAds.cellForItem(at: indexPath) as? PopupAdCell else {return}
                    cell.playVideo(url:URL(string : url)!)
                }
            } else {
                guard let cell = self.collectionAds.cellForItem(at: indexPath) as? PopupAdCell else {return}
                
                self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imgAd?.image)
            }
            */
            
            }, willDisplayCell: {
                (indexPath,cell,item) in
                //                    guard let mCell = cell as? PopupAdCell else { return }
                //                    guard let item = item as? ActivityImage else { return }
                //                print("currentItem ,",indexPath.item)
                //                 mCell.configureCell(model: item , isVideo : item.mediaType == "video", width: UIScreen.main.bounds.size.width - 20, height: (self.collectionAds.bounds.size.height))
                
        },didDisplay: { (cell,indexPath) in
            guard let mCell = cell as? PopupAdCell else {return}
            mCell.stopVideoEvents()
        }, scrollViewDelegate:{ [weak self] (scrollView) in
            
            let pageWidth: CGFloat = scrollView.frame.width
            if pageWidth > 0 {
                self?.pageControls?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
            }
            //NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        })
        
        collectionAds.delegate   = collectionDataSource
        collectionAds.dataSource = collectionDataSource
    }
    
    func showImageViewer(indexPath : IndexPath , refernceView : UIView, thumbnailImg: UIImage?) {
        
        if (^self.modelAds?.media?.count <= 0) {
            return
        }
        
        guard let modal = self.modelAds?.media else { return }
        
        //MARK:- Enlarge Image
        self.arrImages = []
        
        
        for index in 0..<self.arrayImg.count {
            //imageActivities in self.arrayImg {
            
            if let img =  self.arrayImg[index].original {
                
                let imgUrl = URL(string : img)
                let thmbUrl = URL(string: ^self.arrayImg[index].thumbnail)
                
                let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
                var thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
                img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
                self.arrImages.append(img)
            }
        }
        
        let index = self.getIndex(^modal[indexPath.row]._id)
        let currentPhoto = self.arrImages[(index as NSIndexPath).row]
        
        let galleryPreview = INSPhotosViewController(photos: self.arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
        
        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }
        
    }
    
    //MARK:- get index
    
    func getIndex(_ id : String) -> IndexPath{
        
        var indexPath = IndexPath.init(row: 0, section: 0)
        
        for i in 0..<arrayImg.count {
            
            if(id == arrayImg[i]._id) {
                
                indexPath =  IndexPath.init(row: i, section: 0)
                break
                
            }else {
                indexPath = IndexPath.init(row: 0, section: 0)
            }
        }
        return indexPath
    }
    
    func actionVideo(url : URL?) {
        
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
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: ^modelAds.viewId == "" ? nil : modelAds.viewId), completion: {
            (response) in
            
            switch response {
            case .success(_):
                print("success")
                //                guard let url  = URL(string: modelAds.url ?? "www.google.com") else { return }
                //
                //                if UIApplication.shared.canOpenURL(url) {
                //                    UIApplication.shared.openURL(url)
                //                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
}

extension NewPopupAdVC:UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate,UIScrollViewDelegate{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.modelAds?.media?.count ?? 0
    }
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PopupAdCell", for: indexPath) as! PopupAdCell
        guard let item = modelAds?.media?[indexPath.item] else { return cell}
        cell.configureCell(model: item , isVideo : item.mediaType == "video", width: UIScreen.main.bounds.size.width - 20, height: (self.collectionAds.bounds.size.height), index: indexPath, mediaCount: modelAds?.media?.count ?? 0)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if (self.modelAds?.media?[indexPath.item].original?.contains(".mp4") == true) {
            if let url = self.modelAds?.media?[indexPath.row].original {
                //  self.actionVideo(url : URL(string : url))
                guard let cell = self.collectionAds.cellForItem(at: indexPath) as? PopupAdCell else {return}
                cell.playVideo(url:URL(string : url)!,needAspectFit: ^self.modelAds?.media?[indexPath.item].ratio == 0)
            }
        } else {
            guard let cell = self.collectionAds.cellForItem(at: indexPath) as? PopupAdCell else {return}
            
            self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imgAd?.image)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        guard let mCell = cell as? PopupAdCell else { return }
        guard let item = modelAds?.media?[indexPath.row] else { return }
//        mCell.num.text = ""
        mCell.configureCell(model: item , isVideo : item.mediaType == "video", width: UIScreen.main.bounds.size.width, height: (self.collectionAds.bounds.size.height), index: indexPath, mediaCount: modelAds?.media?.count ?? 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        guard let mCell = cell as? PopupAdCell else {return}
        mCell.stopVideoEvents()
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth: CGFloat = scrollView.frame.width
        if pageWidth > 0 {
            self.pageControls?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
        }
        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        print("currentPageId \(currentPageId)")
        
        if (self.modelAds?.media?[currentPageId].original?.contains(".mp4") == true) {
            if let url = self.modelAds?.media?[currentPageId].original {
                
                var visibleRect = CGRect()
                visibleRect.origin = collectionAds.contentOffset
                visibleRect.size = collectionAds.bounds.size
                
                let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
                
                guard let indexPath = collectionAds.indexPathForItem(at: visiblePoint) else { return }
                
                guard let cell = self.collectionAds.cellForItem(at: indexPath) as? PopupAdCell else {return}
                cell.playVideo(url:URL(string : url)!,needAspectFit: ^self.modelAds?.media?[indexPath.item].ratio == 0)
            }
        }
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: UIScreen.main.bounds.size.width - 20, height: (self.collectionAds.bounds.size.height))
    }
    
    
}


// MARK: - UISwipeGestureRecognizer

extension NewPopupAdVC:UIGestureRecognizerDelegate{
    
    //Left swipe handler
    @objc func leftSwipeHandle(gestureRecognizer: UISwipeGestureRecognizer) {
        currentPageId >= 0 && currentPageId < (modelAds?.media?.count ?? 0) - 1 ? currentPageId = currentPageId + 1 : print("")
    }
    
    //Right swipe handler
    @objc func rightSwipeHandle(gestureRecognizer: UISwipeGestureRecognizer) {
        currentPageId > 0 ? currentPageId = currentPageId - 1 : print("")
    }
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
    
}
