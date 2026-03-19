//
//  DiscoverBattleTVCell.swift
//  Grintafy
//
//  Created by admin on 31/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverBattleTVCell: UITableViewCell {
    
    @IBOutlet weak var battleCV: UICollectionView!
    @IBOutlet weak var imgViewArrow: UIImageView!
    @IBOutlet weak var lblBattlesTitle: UILabel!
    
    var data:DiscoverTabData?{
        didSet{
           
        }
    }
    var clouserArrowClick :(()->())?
    
    var clouserDidSelectClick :((String)->())?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        if L102Language.isRTL {
            imgViewArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        battleCV.register(UINib(nibName: DiscoverBattleCVCell.className, bundle: nil), forCellWithReuseIdentifier: DiscoverBattleCVCell.className)
        battleCV.delegate = self
        battleCV.dataSource = self
        battleCV.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        clouserArrowClick?()
    }
    
    
}

// MARK: - Collectionview Delegate and Datasources
extension DiscoverBattleTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return data?.battles?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: DiscoverBattleCVCell.className, for: indexPath) as? DiscoverBattleCVCell else {return UICollectionViewCell()}
        if data?.battles?.count ?? 0 > 0{
            cell.data = data?.battles?[indexPath.item]
        }

        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      
        return CGSize(width: 86 /*self.frame.size.width/4*/ , height: 148)
       
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
      let dataaa =  data?.battles?[indexPath.item]
        
        
        if dataaa?.feedType == "Challenge" || dataaa?.feedType == "challenge" {
            
            if let alreadyJoin = dataaa?.alreadyJoined, alreadyJoin {
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: dataaa?.alreadyJoinedMessage ?? "", type: .info)
                return
            }
            clouserDidSelectClick?(dataaa?._id ?? "")
         /*   let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
            vc.blockPostCreated = { (isVideoUploaded) in
                NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
            }
            vc.isFromCreatePost = true
            vc.comeFrom = .acceptChallenge
            vc.feed = dataaa
            ez.topMostVC?.pushVC(vc)*/
            
        }else{
            
            let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
            vc.feedID = dataaa?._id
            vc.openFromFeedBattle = false
            //                vc.feed = weakSelf.feed
          //  vc.selectedIndexPath = weakSelf.selectedIndexPath
            //vc.delegate = self
            ez.topMostVC?.pushVC(vc)
        }
        
    }
 
}
