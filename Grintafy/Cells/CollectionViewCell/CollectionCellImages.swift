//
//  CollectionCellImages.swift
//  Grintafy
//
//  Created by Aseem 14 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

protocol FeedsCellFollowUser {
    
    func actionFollow(indexpath : IndexPath? , suggestionListModel : Suggestionlist?)
    func actionRemoveSuggestionUser(indexPath : IndexPath?)

}


class CollectionCellImages: UICollectionViewCell {
    
    //MARK: - IBOutlet
    @IBOutlet weak var imageViewProfilePic: UIImageView?
    @IBOutlet weak var lblUserName: UILabel?
    @IBOutlet weak var btnFollow: UIButton!
    @IBOutlet weak var btnCross: UIButton!
    
    
    
    // MARK: - Property
    
    var delegate : FeedsCellFollowUser?
    var suggestionListModel : Suggestionlist?
    var selectedIndexPath : IndexPath?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnFollow.addBorder(width: 1.0, color: UIColor.black.withAlphaComponent(0.88))
        imageViewProfilePic?.image = nil

        self.bringSubviewToFront(btnCross)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewProfilePic?.image = nil
    }
    
    
    //MARK: - Configure SuggestionList Collection CollectionCellImages
    
    func configure ( model : Suggestionlist? , indexPath : IndexPath? ) {
        
        suggestionListModel = model
        selectedIndexPath = indexPath
        
        
        imageViewProfilePic?.loadImageWithUrl(with: URL(string: ^model?.profilePicURL?.thumbnail), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: [], completed: { (image, error, type, url) in
            
        })
        
//        if let imageUrl = model?.profilePicURL?.original {
//            imageViewProfilePic?.loadImageWithUrl(with: URL(string: imageUrl))
//            
//        } else {
//            imageViewProfilePic?.image = nil
//        }
    
        lblUserName?.text = model?.userName
        self.bringSubviewToFront(btnCross)
    }
    
    //MARK: - IBAction
    @IBAction func actionFollow(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.isUserInteractionEnabled = false
        btnFollow.setTitle("LabelTitle.following".localized, for: .normal)
        self.delegate?.actionFollow(indexpath : selectedIndexPath , suggestionListModel : suggestionListModel)
        
        ez.runThisAfterDelay(seconds: 1.0) { 
            sender.isUserInteractionEnabled = true
        }
    }
    
    
    @IBAction func actionRemoveUser(_ sender: UIButton) {        
            self.delegate?.actionRemoveSuggestionUser(indexPath : selectedIndexPath)
    }
}
