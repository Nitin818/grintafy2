//
//  ChallengeVoteCollectionViewCell.swift
//  Grintafy
//
//  Created by admin on 09/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class ChallengeVoteCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imageViewRadio: UIImageView!
    @IBOutlet weak var viewSelection: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var imageViewBackground: UIImageView!
    @IBOutlet weak var imageViewPlayer: GrintafyPlayerCardImageView!
        
    var model:VoteFeed?
    var selectedVideo:VoteFeed?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imageViewPlayer?.addTapGesture(action: { [weak self] (_) in
            
            self?.openOtherUserProfile(userId: ^self?.model?.createdById)
            
        })
        
//        imageViewRadio?.addTapGesture(action: { [weak self] (_) in
//
//            self?.play(identifier: /self?.model?.activityImage?.first?.original)
//
//        })
        
        imageViewBackground?.addTapGesture(action: { [weak self] (_) in
            
            self?.play(identifier: ^self?.model?.activityImage?.first?.original)
            
        })
        
        // Initialization code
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
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewPlayer?.image = nil
        imageViewPlayer?.imageData = nil
        imageViewBackground?.image = nil
    }
    
    func openOtherUserProfile(userId : String?){
        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
        
//        self.delegate?.openOtherUserProfiles(userId: id)
    }

   
    func configureCell (model : VoteFeed? , indexPath : IndexPath?,selectedVideo:VoteFeed?) {
        
        
        imageViewPlayer.data = model
        imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.model = model

        if let thumbnailURl = model?.createdByimage?.thumbnail {
            imageViewPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewPlayer.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewPlayer?.shield = ^model?.shield
        self.imageViewPlayer?.isFemale = ^model?.isFemale
        self.imageViewBackground.setImage(^model?.activityImage?.first?.thumbnail, placeHolderImage: nil)
        
        viewSelection?.isHidden = ^selectedVideo?._id != ^model?._id
        imageViewRadio?.image = ^selectedVideo?._id == ^model?._id ? #imageLiteral(resourceName: "ic_radio_on") : #imageLiteral(resourceName: "ic_radio_off")
        lblTitle.text = model?.createdByUserName
      
    }
}
