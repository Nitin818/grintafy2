//
//  GalleryHeaderViewController.swift
//  InstaGallery
//
//  Created by Manpreet Sains on 08/04/21.
//

import UIKit
import Photos

class GalleryHeaderViewController: UIViewController, PhotosVCDelegate {
    
    
    struct InstaGallery {
        var image:UIImage?
        var identifier:String?
        var isVideo:Bool = false
    }
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    var arraySelectedMedia:[PHAsset] = []
    var representedAssetIdentifier: String!
    var photosVC:PhotosVC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        collectionView.delegate = self
        collectionView.dataSource = self
        
        //        KBPhotos.shared.delegate = self
        photosVC?.delegate = self
    }
    
    func photosVC(selectedAssets: Any?) {
        
        self.arraySelectedMedia = (selectedAssets as? [ImageItem] ?? []).map({$0.asset!})
        
        
        //        let dispatchGroup = DispatchGroup()
        //
        //        let items = (selectedAssets as? [ImageItem])?.map({$0.asset}) ?? []
        //
        //
        //        for asset in items as? [PHAsset] ?? [] {
        //
        //            dispatchGroup.enter()
        //
        //            let size = CGSize(width: UIScreen.main.bounds.width * UIScreen.main.scale, height: self.view.bounds.height * UIScreen.main.scale)
        //
        //            asset.getAssetThumbnail(size: size) { (image) in
        //
        //                let instaObj = InstaGallery(image: image, identifier: asset.localIdentifier,isVideo: asset.mediaType == .video)
        //                self.arraySelectedMedia.append(instaObj)
        //
        //                dispatchGroup.leave()
        //
        //            }
        //        }
        
        self.collectionView.reloadData()
        
        //        dispatchGroup.notify(queue: .main) { [weak self] in
        
        //            self.collectionView.reloadData()
        
        //        }
        
    }
    
    
    func photosSelected(selectedAssets: [PHAsset]) {
        
        
        
        
        
        
    }
    
}

extension GalleryHeaderViewController:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return arraySelectedMedia.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GalleryCollectionViewCell", for: indexPath) as! GalleryCollectionViewCell
        
        //        cell.imageViewMedia.image = self.arraySelectedMedia[indexPath.row].image
        
        representedAssetIdentifier = arraySelectedMedia[indexPath.row].localIdentifier
        
        let size = CGSize(width: UIScreen.main.bounds.width, height: self.view.bounds.height)
        //
        
        arraySelectedMedia[indexPath.row].getAssetThumbnail(size: size) { (image) in
            if self.representedAssetIdentifier == self.arraySelectedMedia[indexPath.row].localIdentifier {
                cell.imageViewMedia.image = image
            }
        }
        cell.btnPlay.isHidden = self.arraySelectedMedia[indexPath.row].mediaType == PHAssetMediaType.image
        cell.btnPlay.setTitle(^arraySelectedMedia[indexPath.row].timeDuration, for: .normal)
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: UIScreen.main.bounds.width, height: self.view.bounds.height)
    }
    
}
