//
//  ImageCollectionViewCell.swift
//  Knowmoto
//
//  Created by Apple on 13/08/19.
//  Copyright © 2019 Codebbewlabs. All rights reserved.
//

import UIKit
import Photos

class ImageCollectionViewCell: UICollectionViewCell {
    
    //MARK:- Outlets
    
    @IBOutlet weak var btnSelect: UIButton!
    @IBOutlet weak var btnPlay: UIButton!
    @IBOutlet weak var highlightedView: UIView!
    @IBOutlet weak var btnAddItemView: UIButton!
    @IBOutlet weak var imageViewPhoto: UIImageView!
    @IBOutlet weak var btnRemove: UIButton!
    
    var galleryData:Any?
    var arraySelectedCount:Int = 0
    var currentSelectedMediaType:PHAssetMediaType?

    var selectedGalleryPics:Any?
    
    //MARK:- View controller lifecycle
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.imageViewPhoto.backgroundColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorTooLightGreen
        self.highlightedView.layer.cornerRadius = 4
        self.imageViewPhoto.layer.cornerRadius = 4
        self.btnSelect.layer.cornerRadius = 4
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        self.highlightedView.isHidden = true
        self.imageViewPhoto.image = nil
        self.imageViewPhoto.layer.borderWidth = 0
    }
 

    
    func configureGalleryCell(galleryData:Any?,isSelected:Bool){
        
        
        if let galleryData = galleryData as? ImageItem{
            
            DispatchQueue.main.async {
                
                if galleryData.asset == nil{
                    
                    self.highlightedView.isHidden = true
                    
                    self.btnSelect.setImage(#imageLiteral(resourceName: "ic_post_cam"), for: .normal)
                    self.imageViewPhoto.image = nil
                    self.btnPlay.isHidden = true
                    self.imageViewPhoto.layer.borderWidth = 0
                    
                    return
                }
                
                
                self.btnSelect.setImage(nil, for: .normal)

                let image = galleryData.asset?.getAssetThumbnail(size: CGSize(width: self.frame.width * 4, height: self.frame.height * 4))
                
                self.imageViewPhoto.layer.cornerRadius = 4
          
                if self.currentSelectedMediaType != nil && self.arraySelectedCount > 1{

                    self.highlightedView.isHidden = (self.currentSelectedMediaType != galleryData.asset?.mediaType) ? false : true
                    self.highlightedView.alpha = 1.0

                }else{
                    
                    self.highlightedView.isHidden = true
                    self.highlightedView.alpha = 1.0
                }
                
                self.imageViewPhoto.layer.borderWidth = isSelected ? 2 : 0
                self.imageViewPhoto.layer.borderColor = UIColor.colorLightGreen.cgColor
                self.imageViewPhoto.layer.masksToBounds = true
                
                self.imageViewPhoto.image = image
                
                self.btnPlay.isHidden = galleryData.asset?.mediaType == PHAssetMediaType.image
                self.btnPlay.setTitle(^galleryData.asset?.timeDuration, for: .normal)
                
                
            }
        }else{
            
            self.highlightedView.isHidden = true
            
            self.btnSelect.setImage(#imageLiteral(resourceName: "ic_post_cam"), for: .normal)
            self.imageViewPhoto.image = nil
            self.imageViewPhoto.layer.borderWidth = 0
            
        }
        
    }
    

}

extension PHAsset {
    
    // MARK: - Public methods
    func getAssetThumbnail(size: CGSize) -> UIImage {
        let manager = PHImageManager.default()
        let option = PHImageRequestOptions()
        var thumbnail = UIImage()
        option.isSynchronous = true
        
        manager.requestImage(for: self, targetSize: size, contentMode: .aspectFill, options: option, resultHandler: {(result, info)->Void in
            
            if let image = result{
                thumbnail = image
            }
            
        })
        
        return thumbnail
    }
    
    func getOrginalImage(complition:@escaping (UIImage) -> Void) {
        let manager = PHImageManager.default()
        let option = PHImageRequestOptions()
        option.isSynchronous = true
        var image = UIImage()
        manager.requestImage(for: self, targetSize: PHImageManagerMaximumSize, contentMode: .default, options: option, resultHandler: {(result, info)->Void in
            
            if let result = result{
                
                image = result
                complition(image)
                
            }
           
        })
    }
    
    func getImageFromPHAsset() -> UIImage {
        var image = UIImage()
        let requestOptions = PHImageRequestOptions()
        requestOptions.resizeMode = PHImageRequestOptionsResizeMode.exact
        requestOptions.deliveryMode = PHImageRequestOptionsDeliveryMode.highQualityFormat
        requestOptions.isSynchronous = true
        
        if (self.mediaType == PHAssetMediaType.image) {
            PHImageManager.default().requestImage(for: self, targetSize: PHImageManagerMaximumSize, contentMode: .default, options: requestOptions, resultHandler: { (pickedImage, info) in
                image = pickedImage!
            })
        }
        return image
    }
    
}
 
