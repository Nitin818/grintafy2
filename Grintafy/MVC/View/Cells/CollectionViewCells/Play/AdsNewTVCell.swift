//
//  AdsNewTVCell.swift
//  Grintafy
//
//  Created by admin on 13/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions

class AdsNewTVCell: UITableViewCell {
    
    //MARK: - IBOutlet
    @IBOutlet weak var heightConstraintImage: NSLayoutConstraint!
    @IBOutlet weak var imageViewOwner: GrintafyPlayerCardImageView2!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var bView: UIView!
    @IBOutlet weak var btnLearnHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var collectionViewMedia: UICollectionView!{
        didSet{
            self.collectionViewMedia?.register(UINib(nibName: "NewAdMediaCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.NewAdMediaCell.rawValue)
        }
    }
    
    @IBOutlet weak var collectionViewmedia2: UICollectionView!
    @IBOutlet weak var lblBrand: UILabel!
    @IBOutlet weak var lblAd: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var buttonLearnMore: UIButton!
    @IBOutlet weak var pageControlsMedia: UIPageControl!
    @IBOutlet weak var constraintCollectionViewHeight: NSLayoutConstraint!
    @IBOutlet weak var btnReadMore: UIButton!
    @IBOutlet weak var lblHeight: NSLayoutConstraint!
    @IBOutlet weak var heightReadMore: NSLayoutConstraint!
    
    @IBOutlet weak var viewBottom: UIView!
    
    @IBOutlet weak var collectionViewBottomConstriant: NSLayoutConstraint!
    
    @IBOutlet weak var collectionViewSuperViewBottomConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewBottomHeightConstraint: NSLayoutConstraint!
    
    //MARK: - Properties
    var arrImages = [INSPhotoViewable]()
    var collectionDataSource : AdsCollectionDataSource?
    var arrayImg = [ActivityImage]()
    var reloadBlock:(()->Void)?
    var collapsedIndices = [Int:Bool]()
    var modelAds : Advertisement?{
        didSet{
            
          
            imageViewOwner.sd_setImage(with: URL(string: ^modelAds?.ownerImage?.thumbnail), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
            
            if L102Language.isRTL{
                pageControlsMedia.transform = CGAffineTransform(scaleX: -1, y: 1)
                
                
                lblTitle.text = modelAds?.title ?? "" //modelAds?.titleArabic ?? modelAds?.title ?? ""
                lblSubtitle.text = modelAds?.desc ?? "" //modelAds?.descArabic ?? modelAds?.desc ?? ""
                lblAd.text = "إعلان"
            }else{
                lblTitle.text = modelAds?.title ?? "" //modelAds?.titleArabic ?? ""
                lblSubtitle.text = modelAds?.desc ?? "" //modelAds?.descArabic ?? ""
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                if ^modelAds?.url == ""{
                    btnLearnHeightConstraint?.constant = 0
                    heightConstraintImage.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)//103
                    self.viewBottom?.backgroundColor = .clear
                    btnLearnHeightConstraint?.constant = 0
                    self.collectionViewBottomConstriant?.isActive = false
                    self.collectionViewSuperViewBottomConstraint?.isActive = true
                    self.viewBottomHeightConstraint?.constant = 80//103
                    self.collectionViewSuperViewBottomConstraint?.constant = 0
                }else{
                    heightConstraintImage?.constant = ((modelAds?.media?.first?.ratio ?? 0.32) * self.bounds.width)
                    self.viewBottom?.backgroundColor = UIColor(hexString: "0D2712")
                    btnLearnHeightConstraint?.constant = 40
                    self.collectionViewBottomConstriant?.isActive = true
                    self.collectionViewSuperViewBottomConstraint?.isActive = false
                    self.viewBottomHeightConstraint?.constant = 0
                    self.collectionViewSuperViewBottomConstraint?.constant = 143
                }
                if self.modelAds?.media?.count == 1{
                    self.collectionViewMedia?.isScrollEnabled = false
                    self.collectionViewMedia?.isPagingEnabled = false
                }
                self.configureCollectionView(arr: self.modelAds?.media)
            }
            
           
            
            lblBrand?.text = ^modelAds?.owner
            pageControlsMedia?.numberOfPages = modelAds?.media?.count ?? 0
            pageControlsMedia?.isHidden = ^modelAds?.media?.count <= 1
            let descHeight = getLabelHeight(text: modelAds?.desc ?? "", width: UIScreen.main.bounds.size.width - 32, font: lblSubtitle.font)
            if lblSubtitle.calculateMaxLines() > 3{
                btnReadMore?.isHidden = false
                
                heightReadMore?.constant = 30
                // lblHeight.constant = 40.0
            }else{
                heightReadMore?.constant = 8
                btnReadMore?.isHidden = true
            }
            
            buttonLearnMore.isHidden = ^modelAds?.url == ""
            
//            ez.runThisAfterDelay(seconds: 0.2) { [unowned self] in
                
               
                guard let arrImg = modelAds?.media else {return}
                
                self.arrayImg = []
                
                for items in arrImg {
                    
                    guard let original = items.original else {return}
                    
                    if !(original.contains(".mp4")) {
                        self.arrayImg.append(items)
                    }
                }
//            }
            
        }
    }
    weak var delegate : FeedsCellDelegate?
    
    var collectionViewOffset: CGFloat {
        set { collectionViewMedia.contentOffset.x = newValue }
        get { return collectionViewMedia.contentOffset.x }
    }
    
    var showMoreCollapsed:Bool{
        set {
            isReadMore = newValue
        }
        get {
            return isReadMore
        }
    }
    
    var index:IndexPath?
    //MARK: - Cell Initialization Method
    override func awakeFromNib() {
        
        containerView?.backgroundColor = UIColor.clear//AppMode.isDarkMode ? UIColor(hexString: "#333333") : UIColor(hexString: "#D4D4D4")
//        lblTitle.textColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.black
//        lblSubtitle.textColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.black
        btnReadMore?.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        lblTitle.textAlignment = L102Language.isRTL ? .right : .left
        lblSubtitle.textAlignment = L102Language.isRTL ? .right : .left
        
//        bView.semanticContentAttribute = .forceLeftToRight
        //  collectionViewMedia.semanticContentAttribute = .forceLeftToRight
        buttonLearnMore.setTitle("learnMore".localized, for: .normal)
        btnReadMore?.setTitle("readMore".localized, for: .normal)
    }



    
    override func prepareForReuse() {
        super.prepareForReuse()
        

        pageControlsMedia.isHidden = true
//        guard let index = index else { return }
//        if collapsedIndices[index.row] ?? false{
//             btnReadMore?.setTitle("readLess".localized, for: .normal)
//             lblHeight.constant = getLabelHeight(text: self.modelAds?.desc ?? "", width: UIScreen.main.bounds.size.width - 32, font: lblSubtitle.font)
//        }else{
//            btnReadMore?.setTitle("readMore".localized, for: .normal)
//
//            lblHeight.constant = 40
//        }
//        self.reloadBlock?()
    }
   
    @IBAction func btnActionLearnMore(_ sender: Any) {
        self.delegate?.actionViewMore(model: self.modelAds!)
    }
    
    // MARK: - Configure collectionViewImagesOrVideo
    func configureCollectionView (arr : [ActivityImage]?) {
        
        collectionDataSource = AdsCollectionDataSource(items: arr , collectionView: collectionViewMedia, cellIdentifier: CellIdentifiers.NewAdMediaCell.rawValue, headerIdentifier: "", cellHeight:heightConstraintImage.constant ?? 108, cellWidth: self.bounds.width - 10, configureCellBlock: { (cell, item, indexPath) in
            
            guard let mCell = cell as? NewAdMediaCell else { return }
            guard let item = item as? ActivityImage else { return }
            
            mCell.configureCell(model: item , isVideo : item.mediaType == "video")
            
            //            print ("width:\(self.collectionViewMedia.frame.width)")
            //            if let cell = cell as? NewAdMediaCell , let item = item as?  ActivityImage {
            //                cell.configureCell(model: item , isVideo : item.mediaType == "video")
            //            }
            
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
            
            self.delegate?.actionViewMore(model: self.modelAds!)
            
            /* Enable preview action
            if (self.modelAds?.media?[indexPath.row].original?.contains(".mp4") == true) {
                if let url = self.modelAds?.media?[indexPath.row].original {
                    guard let cell = self.collectionViewMedia.cellForItem(at: indexPath) as? NewAdMediaCell else {return}
                    cell.playVideo(url:URL(string : url)!)
                }
                
            } else {
                guard let cell = self.collectionViewMedia.cellForItem(at: indexPath) as? NewAdMediaCell else {return}
                
                self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imageViewPostPhotos?.image)
            }
             */
            
            }, willDisplayCell: {
                (indexPath,cell,item) in
                guard let mCell = cell as? NewAdMediaCell else { return }
                guard let item = item as? ActivityImage else { return }

                mCell.configureCell(model: item , isVideo : item.mediaType == "video")
                
        },didDisplay: { (cell,indexPath) in
            guard let mCell = cell as? NewAdMediaCell else {return}
            mCell.stopVideoEvents()
        }, scrollViewDelegate:{ [weak self] (scrollView) in
            
            let pageWidth: CGFloat = scrollView.frame.width
            if pageWidth > 0 {
                self?.pageControlsMedia?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
            }
            //    NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)
        })
        
        collectionViewMedia.delegate   = collectionDataSource
        collectionViewMedia.dataSource = collectionDataSource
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
    
    var isReadMore = false
    
    @IBAction func btnActionReadMore(_ sender: Any) {
        isReadMore = !isReadMore
        if isReadMore {
            btnReadMore?.setTitle("readLess".localized, for: .normal)
//            lblHeight.constant = getLabelHeight(text: self.modelAds?.desc ?? "", width: UIScreen.main.bounds.size.width - 32, font: lblSubtitle.font)
            lblSubtitle.numberOfLines = 0
        }
        else {
            btnReadMore?.setTitle("readMore".localized, for: .normal)
            
//            lblHeight.constant = 40
            lblSubtitle.numberOfLines = 3
        }
        self.reloadBlock?()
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
    
    @IBAction func didTapLearnMore(_ sender: UIButton) {
        
        self.delegate?.actionViewMore(model: self.modelAds!)

    }
}
