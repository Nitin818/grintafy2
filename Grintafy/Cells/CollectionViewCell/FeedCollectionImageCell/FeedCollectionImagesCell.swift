//
//  FeedCollectionImagesCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 21/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit



class FeedCollectionImagesCell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewPostPhotos : UIImageView?
    @IBOutlet weak var imgVideoIcon: UIImageView!
    
    var imgThumbUrl: String?
    var imgOrigUrl: String?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageViewPostPhotos?.image = nil
        
    }
    
    func configureCell (model : ActivityImage , isVideo : Bool ) {
        
        if let imageUrlOrg = model.original , let imageThumb = model.thumbnail {
            
            self.imgThumbUrl = imageThumb
            self.imgOrigUrl = imageUrlOrg
            
            if isVideo{
                
                imageViewPostPhotos?.loadImageWithUrl(with: URL(string: imageThumb))
                imgVideoIcon.isHidden = false
                
            } else {
                
                imageViewPostPhotos?.image = nil
                imageViewPostPhotos?.loadImageWithUrl(with: URL(string: imageUrlOrg))
                
        
                /*imageViewPostPhotos?.loadImageWithUrl(with: URL(string: imageThumb), completed: { [weak self] (image, error, cache, url) in
                 if let urlStr = self?.imgOrigUrl {
                 self?.imageViewPostPhotos?.loadImageWithUrl(with: URL(string: urlStr), placeholderImage: image, options: .highPriority, completed: nil)
                 }
                 })*/
                imgVideoIcon.isHidden = true
            }
        } else {
            imageViewPostPhotos?.image = nil
        }
    }
    
    func configureCell2(model : ActivityImage , isVideo : Bool ) {
        
        if let image = model.image {
            
            self.imgThumbUrl = image
            
            if isVideo{
                
                imageViewPostPhotos?.loadImageWithUrl(with: URL(string: image))
                imgVideoIcon.isHidden = false
                
            } else {
                
                imageViewPostPhotos?.image = nil
                imageViewPostPhotos?.loadImageWithUrl(with: URL(string: image))

                imgVideoIcon.isHidden = true
            }
        } else {
            imageViewPostPhotos?.image = nil
        }
    }
}
