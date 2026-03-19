//
//  DiscoverPlayersNewTVCell.swift
//  Grintafy
//
//  Created by admin on 29/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverPlayersNewTVCell: UITableViewCell {
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var discoverPlayerCV: UICollectionView!
    @IBOutlet weak var arrowImg: UIImageView!
    
    var discoverPlayerCellIdentifier = "DiscoverPlayersNewCVCell"
    var playerData : [PlayerIdData]?{
        didSet{
            discoverPlayerCV.reloadData()
        }
    }
    var followClouser:((String,String)->())?
    var inviteClouser:((String)->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        registerCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func registerCell(){
        discoverPlayerCV.register(UINib(nibName: discoverPlayerCellIdentifier, bundle: nil), forCellWithReuseIdentifier: discoverPlayerCellIdentifier)
        discoverPlayerCV.delegate = self
        discoverPlayerCV.dataSource = self
        
        if L102Language.isRTL{
            discoverPlayerCV.semanticContentAttribute = .forceRightToLeft
            arrowImg?.transform = CGAffineTransform(scaleX: -1, y: 1)

        }
        
        discoverPlayerCV.reloadData()
        
        
        
        if L102Language.isRTL{
            let indexPath = IndexPath(item: 0, section: 0)
         //   discoverPlayerCV.scrollToItem(at: indexPath, at: .left, animated: false)
        }
     
    }
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        let vc = StoryboardScene.SideMenu.discoverPlayerListNewViewController.instantiate()
        vc.updateFollowClouser = {[self] id,value,value1 in
            print("")
            
            if let collectionView = discoverPlayerCV {
                for cell in collectionView.visibleCells {
                    if let indexPath = collectionView.indexPath(for: cell),
                       let customCell = cell as? DiscoverPlayersNewCVCell {
                        let model = playerData?[indexPath.item]
                        if model?._id == id {
                            // Add any other updates here
                            playerData?[indexPath.item].isFollowing = value1
                            customCell.updateFollowBtn(following: value1)
                           // followClouser?(id,value)
                        }
                    }
                }
            }
        }
        ez.topMostVC?.pushVC(vc)
    }
    
}

extension DiscoverPlayersNewTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return playerData?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: discoverPlayerCellIdentifier, for: indexPath) as? DiscoverPlayersNewCVCell else {return UICollectionViewCell()}
        if playerData?.count ?? 0 > 0 {
            cell.item2 = playerData?[indexPath.item]
            cell.btnFollowing.tag = indexPath.item
            cell.btnInvite.tag = indexPath.item
            cell.followClouser = {[self] tag in
                let id = playerData?[tag]._id
                if playerData?[tag].isFollowing == true{
                    followClouser?(id ?? "","0")
                    playerData?[tag].isFollowing = false
                    cell.updateFollowBtn(following: false)
                }else{
                    followClouser?(id ?? "","1")
                    playerData?[tag].isFollowing = true
                    cell.updateFollowBtn(following: true)
                }
            }
            cell.inviteClouser = {[self] tag in
                let id = playerData?[tag]._id
                inviteClouser?(id ?? "")
            }
        }
        return cell
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth =  self.frame.size.width
        return CGSize(width: (cellWidth/2) + 20, height: 186)
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
      
    }
}
