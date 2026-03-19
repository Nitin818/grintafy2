//
//  ExpiredChallengeTVCell.swift
//  Grintafy
//
//  Created by admin on 13/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ExpiredChallengeTVCell: UITableViewCell {
    
    @IBOutlet weak var expiredCV: UICollectionView!
    @IBOutlet weak var imgArrow: UIImageView!
    
    let clubExpireChallengeIdentifier = "ExpiredChallengeCVCell"
    var challenges : [ChallengeModel]?
    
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
        expiredCV.register(UINib(nibName: clubExpireChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubExpireChallengeIdentifier)
        expiredCV.delegate = self
        expiredCV.dataSource = self
        if L102Language.isRTL{
            expiredCV.semanticContentAttribute = .forceRightToLeft
            imgArrow.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        expiredCV.reloadData()
        
        if challenges?.count ?? 0 > 0{
            if L102Language.isRTL{
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                    let indexPath = IndexPath(item: 0, section: 0)
                    expiredCV.scrollToItem(at: indexPath, at: .left, animated: false)
                }
            }
        }
    }
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        
        let vc = StoryboardScene.ClubV2.allClubChallengesVc.instantiate()
        vc.comeFrom = .pastNewChallenge
        vc.challengeType = "past"
       // vc.userId = clubId
        ez.topMostVC?.pushVC(vc)
        
    }
}

// MARK: - Collectionview Delegate and Datasources
extension ExpiredChallengeTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return challenges?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubExpireChallengeIdentifier, for: indexPath) as? ExpiredChallengeCVCell else {return UICollectionViewCell()}
        cell.object = challenges?[indexPath.row]
        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
        if challenges?.count == 1{
             cellWidth = self.frame.size.width - 35
        }else{
            cellWidth = self.frame.size.width - 60
        }
        return CGSize(width: cellWidth, height: 140)//119)
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
     /*   let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
        let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.item]._id ?? ""
        ez.topMostVC?.pushVC(vc)
    }
 
}
