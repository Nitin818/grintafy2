//
//  ClubChallengeNewCVCell.swift
//  Grintafy
//
//  Created by admin on 14/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubChallengeNewCVCell: UICollectionViewCell {

    @IBOutlet weak var clubChallengeNewCV: UICollectionView!
    
    //var object: ClubModel?
    var challenges : [ChallengeModel]?
    var challengeType: String? = nil
    let clubChallengeIdentifier = "ClubChallengesCVC"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
   
    }
    
    func registerCell(){
        clubChallengeNewCV.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
        clubChallengeNewCV.delegate = self
        clubChallengeNewCV.dataSource = self
        if L102Language.isRTL{
            clubChallengeNewCV.semanticContentAttribute = .forceRightToLeft
        }
        clubChallengeNewCV.reloadData()
        
        if challenges?.count ?? 0 > 0{
            if L102Language.isRTL{
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                    let indexPath = IndexPath(item: 0, section: 0)
                    clubChallengeNewCV.scrollToItem(at: indexPath, at: .left, animated: false)
                }
         
            }
        }
    }

}

// MARK: - Collectionview Delegate and Datasources
extension ClubChallengeNewCVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return challenges?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengesCVC else {return UICollectionViewCell()}
        cell.viewSubmissionVoting.isHidden = challengeType == "past"
        cell.comeFrom = "LiveChallenge"
        cell.object = challenges?[indexPath.row]
        cell.updateTimerCallBack = { [weak self] seconds in
            guard let weakSelf = self else{return}
            weakSelf.challenges?[indexPath.row].seconds = seconds
        }
        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
        if challenges?.count == 1{
             cellWidth = self.frame.size.width - 35
        }else{
            cellWidth = self.frame.size.width - 40
        }
        return CGSize(width: cellWidth, height: 140)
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
