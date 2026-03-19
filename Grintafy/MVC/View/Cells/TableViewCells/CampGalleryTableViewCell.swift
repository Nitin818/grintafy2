//
//  CampGalleryTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ActiveLabel
import SDWebImage
import FaveButton
import AVKit

class CampGalleryTableViewCell: UITableViewCell {

    @IBOutlet weak var viewCollectionView: UIView!
    @IBOutlet weak var lblTitle: LabelTitle!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var collectionView: UICollectionView!
    
    var collectionDataSource : CollectionViewDataSource?
    var arrImages = [INSPhotoViewable]()
    var location : String?
    var isVideo = false
    var isFeed = false
    
    var arrayImg = [ActivityImage]()
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    
    func configureCell(data:Any?){
        
        guard let data = data as? GalleryData else { return }
        lblTitle.text = ^data.title
        ez.runThisAfterDelay(seconds: 0.1) {
            self.configureCollectionView(arr: data.media)
        }
    }
    
    // MARK: - Configure collectionViewImagesOrVideo
    func configureCollectionView (arr : [ActivityImage]?) {
        
        arrayImg = arr ?? []
        
        pageControl.numberOfPages = ^arr?.count
        collectionView.registerNibCollectionCell(nibName: FeedCollectionImagesCell.className)
        
        collectionDataSource = CollectionViewDataSource(items: arr , collectionView: collectionView, cellIdentifier: CellIdentifiers.FeedCollectionImagesCell.rawValue, headerIdentifier: "", cellHeight:204, cellWidth: collectionView.frame.width, configureCellBlock: { (cell, item, indexPath) in
            
            
            if let cell = cell as? FeedCollectionImagesCell , let item = item as?  ActivityImage {
                cell.configureCell2(model: item , isVideo : item.type == "video")
            }
//
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
  
            if (^arr?[^indexPath.row].type == "video"){
                
                self.play(identifier: ^arr?[^indexPath.row].video)
                
            }else{
                
                guard let cell = self.collectionView.cellForItem(at: indexPath) as? FeedCollectionImagesCell else {return}

                self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imageViewPostPhotos?.image)
                
            }


            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
                
                let pageWidth: CGFloat = scrollView.frame.width
                if pageWidth > 0 {
                    self?.pageControl?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
                }
        })
        
        collectionView.delegate   = collectionDataSource
        collectionView.dataSource = collectionDataSource
        collectionView.reloadData()
        
    }
    

    func showImageViewer(indexPath : IndexPath , refernceView : UIView, thumbnailImg: UIImage?) {

        if (^self.arrayImg.count <= 0) {
            return
        }

        //MARK:- Enlarge Image
        self.arrImages = []


        for index in 0..<self.arrayImg.count {
            //imageActivities in self.arrayImg {

            if let img =  self.arrayImg[index].image {

                let imgUrl = URL(string : img)
                let thmbUrl = URL(string: ^self.arrayImg[index].image)

                let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
                let thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
                img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
                self.arrImages.append(img)
            }
        }

        let index = self.getIndex(^self.arrayImg[indexPath.row].image)
        let currentPhoto = self.arrImages[(index as NSIndexPath).row]

        let galleryPreview = INSPhotosViewController(photos: self.arrImages, initialPhoto: currentPhoto, referenceView: refernceView)

        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }

    }
    
    
    func getIndex(_ id : String) -> IndexPath{
        
        var indexPath = IndexPath.init(row: 0, section: 0)
        
        for i in 0..<arrayImg.count {
            
            if(id == arrayImg[i].image) {
                
                indexPath =  IndexPath.init(row: i, section: 0)
                break
                
            }else {
                indexPath = IndexPath.init(row: 0, section: 0)
            }
        }
        return indexPath
    }
    
    func play(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        let videoURL = URL(string: identifier)
        let player = AVPlayer(url: videoURL!)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        ez.topMostVC?.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
        
    }
}
