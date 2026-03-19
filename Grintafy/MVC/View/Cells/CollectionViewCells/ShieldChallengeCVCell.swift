//
//  ShieldChallengeCVCell.swift
//  Grintafy
//
//  Created by admin on 13/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ShieldChallengeCVCell: UICollectionViewCell {

    @IBOutlet weak var winnerImgView: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCrown: UIImageView!
    
    var winnerData: JoinedPeopleProfilePicURL?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
//        let dataa = JoinedPeopleProfilePicURL()
//        dataa.questionMarkShield = false
//        winnerImg.isFemale = false
//        winnerImg?.data = dataa
        winnerImgView.image = #imageLiteral(resourceName: "ic_place_holder")
        winnerImgView.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        winnerImgView.imageData = nil
        if L102Language.isRTL{
            imgViewCrown?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
      /*  winnerImgView?.addTapGesture(action: { [weak self] (_) in
            
            self?.openOtherUserProfile(id: self?.winnerData?.id ?? "")
            
        })*/
    }
    
    override func prepareForReuse() {
        winnerImgView.image = nil
        self.winnerImgView.imageData = nil

    }
    
    func openOtherUserProfile(id:String){
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        let navigationController = UINavigationController(rootViewController: vc)
        navigationController.isNavigationBarHidden = true
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func configureBubbleCell (imageUrl : String?) {
       // imgUrl = imageUrl
//        imageViewPlayerPic.data = imageUrl
        winnerImgView.image = nil
        guard let imageUrl = imageUrl else {return}
        winnerImgView.updateProfileImage(imageUrl)
        winnerImgView.loadImageWithUrl(with: URL(string: imageUrl), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority) { [weak self] (img, error, cacheType, url) in
            if ^url?.absoluteString != imageUrl {
                self?.winnerImgView.image = #imageLiteral(resourceName: "ic_place_holder")
            }
        }
        
    }
    
  /*  override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
//        let dataa = JoinedPeopleProfilePicURL()
//        dataa.questionMarkShield = false
//        winnerImgView.isFemale = false
//        winnerImgView?.data = dataa
    }
    
    func configureBubbleCell (imageUrl : String?) {
       // imgUrl = imageUrl
//        imageViewPlayerPic.data = imageUrl
        if imageUrl == nil || imageUrl == ""{
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = false
            winnerImgView.isFemale = false
            winnerImgView?.data = dataa
        }else{
            winnerImgView.image = nil
            guard let imageUrl = imageUrl else {return}
            winnerImgView.updateProfileImage(imageUrl)
            winnerImgView.loadImageWithUrl(with: URL(string: imageUrl), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority) { [weak self] (img, error, cacheType, url) in
                if ^url?.absoluteString != imageUrl {
                    self?.winnerImgView.image = #imageLiteral(resourceName: "ic_place_holder")
                }
            }
        }
    }*/
}
