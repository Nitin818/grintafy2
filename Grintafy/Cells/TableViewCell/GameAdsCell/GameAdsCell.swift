//
//  GameAdsCell.swift
//  Grintafy
//
//  Created by Apple on 13/03/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions

class GameAdsCell: UITableViewCell {
    
    //MARK: - IBOutlets
    @IBOutlet weak var cvAds: UICollectionView!{
        didSet{
            self.cvAds?.register(UINib(nibName: "NewAdMediaCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.NewAdMediaCell.rawValue)
        }
    }
    @IBOutlet weak var pageControls: UIPageControl!
    @IBOutlet weak var constraintCVHeight: NSLayoutConstraint!
    
    @IBOutlet weak var btnLearnMore: UIButton!
    
    //MARK: - Properties
    var arrImages = [INSPhotoViewable]()
    var collectionDataSource : CollectionViewDataSource?
    var arrayImg = [ActivityImage]()
    
    var modelAds : Advertisement?{
        didSet{
            //  imgVwAd?.loadImageWithUrl(with: URL(string: modelAds?.ownerImage?.original ?? ""))
            //     lblBrand.text = modelAds?.owner ?? ""
            //    lblTitle.text = modelAds?.title ?? ""
            //    lblSubtitle.text = modelAds?.desc ?? ""
            pageControls.numberOfPages = modelAds?.media?.count ?? 0
            pageControls.isHidden = ^modelAds?.media?.count <= 1
            configureCollectionView(arr: modelAds?.media)
            guard let arrImg = modelAds?.media else {return}
            
            self.arrayImg = []
            
            for items in arrImg {
                
                guard let original = items.original else {return}
                
                if !(original.contains(".mp4")) {
                    self.arrayImg.append(items)
                }
            }
            
            
            
        }
    }
    weak var delegate : FeedsCellDelegate?
    
    //MARK: - Cell Initialization Methods
    override func awakeFromNib(){
        super.awakeFromNib()
        btnLearnMore.setTitle("learnMore".localized, for: .normal)
        configureCollectionView(arr: arrayImg)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    @IBAction func btnActionLearnMore(_ sender: Any) {
        self.delegate?.actionViewMore(model:self.modelAds!)
        
    }
    
    // MARK: - Configure collectionViewImagesOrVideo
    func configureCollectionView (arr : [ActivityImage]?) {
        
        collectionDataSource = CollectionViewDataSource(items: arr , collectionView: cvAds, cellIdentifier: CellIdentifiers.NewAdMediaCell.rawValue, headerIdentifier: "", cellHeight:(constraintCVHeight?.constant) ?? 200.0, cellWidth: UIScreen.main.bounds.size.width - 20, configureCellBlock: { (cell, item, indexPath) in
            
            
            print ("width:\(self.cvAds.frame.width)")
            if let cell = cell as? NewAdMediaCell , let item = item as?  ActivityImage {
                cell.configureCell(model: item , isVideo : item.mediaType == "video")
            }
            
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
            
            self.delegate?.actionViewMore(model: self.modelAds!)

            /*
            if (self.modelAds?.media?[indexPath.row].original?.contains(".mp4") == true) {
                if let url = self.modelAds?.media?[indexPath.row].original {
                    self.delegate?.actionVideo(url : URL(string : url))
                }
                
            } else {
                guard let cell = self.cvAds.cellForItem(at: indexPath) as? NewAdMediaCell else {return}
                
                self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imageViewPostPhotos?.image)
            }
             */
            
            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
                
                let pageWidth: CGFloat = scrollView.frame.width
                if pageWidth > 0 {
                    self?.pageControls?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
                }
        })
        
        cvAds.delegate   = collectionDataSource
        cvAds.dataSource = collectionDataSource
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
}
