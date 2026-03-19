//
//  PostFeedsImgCollectionViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 16/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import Photos

protocol DelegateDeleteImage {
    func btnDeletePressed(indexpath : IndexPath? )
}

class PostFeedsImgCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgFeeds: UIImageView!
     @IBOutlet weak var iconVideo: UIImageView?
    
    var indexPath : IndexPath?
    var delegate : DelegateDeleteImage?
    var representedAssetIdentifier: String!

    
    var asset: PHAsset? {
        didSet  {
            configureCell()
        }
    }
    
    private func configureCell() {
        
        
        if let asset = asset {
            self.imgFeeds?.image = nil
            representedAssetIdentifier = asset.localIdentifier
            asset.squareThumbnail { (image) in
//                if self.representedAssetIdentifier == asset.localIdentifier {
                    self.imgFeeds?.image = image
//                }
            }
        }
        
    }



    var item : uploadImageOrVideoData? {

        didSet {

            if let img = item?.thumbnail , let org = item?.original {

                iconVideo?.isHidden = org.contains(".mp4") == true ? false : true

                let imgUrl = URL(string : img)
                imgFeeds?.loadImageWithUrl(with: imgUrl)

            } else {

                imgFeeds?.image = nil
            }
        }
    }

//
//    var itemNew :UIImage?{
//        didSet{
//            imgFeeds.image = itemNew
//        }
//    }
//    var itemType:String?{
//        didSet{
//            iconVideo?.isHidden = itemType?.contains(".mp4") == true ? false : true
//        }
//    }
//
    
    override func prepareForReuse() {
          super.prepareForReuse()
          
          imgFeeds.image = nil
      }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        iconVideo?.transform = CGAffineTransform.init(scaleX: 1, y: 1)
//        if L102Language.isRTL  {
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {[weak self] in
//                self?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
//            }
//        }
    }
    
  
    
    //MARK:- Button Delete Action
    
    @IBAction func btnDelete(_ sender: Any ) {
        delegate?.btnDeletePressed(indexpath: indexPath)
    }
    
}
