//
//  PhotoLibraryAssetCell.swift
//  Grintafy
//
//  Created by Apple on 18/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import Photos

class PhotoLibraryAssetCell: UICollectionViewCell {

    @IBOutlet weak var imgView: UIImageView?
    @IBOutlet weak var lblDuration: UILabel?
    var representedAssetIdentifier: String!
    
    var asset: PHAsset? {
        didSet  {
            configureCell()
        }
    }
    
    private func configureCell() {
        if let asset = asset {
            representedAssetIdentifier = asset.localIdentifier
            asset.squareThumbnail { (image) in
                if self.representedAssetIdentifier == asset.localIdentifier {
                    self.imgView?.image = image
                }
            }
            lblDuration?.text = asset.mediaType == .video ? asset.timeDuration : nil
        }
        
    }
}
