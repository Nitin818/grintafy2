//
//  ClubChallengeWinnerCollectionCVCell.swift
//  Grintafy
//
//  Created by admin on 18/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubChallengeWinnerCollectionCVCell: UICollectionViewCell {
    
    @IBOutlet weak var clubChallengeWinnerNewCV: UICollectionView!
    
    //var object: ClubModel?
    var challenges : [ChallengeModel]?
    
    let clubChallengeWinnerIdentifier = "ClubChallengeWinnerCVCell"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
   
    }
    
    func registerCell(){
        clubChallengeWinnerNewCV.register(UINib(nibName: clubChallengeWinnerIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeWinnerIdentifier)
        clubChallengeWinnerNewCV.delegate = self
        clubChallengeWinnerNewCV.dataSource = self
        clubChallengeWinnerNewCV.reloadData()
    }

}

// MARK: - Collectionview Delegate and Datasources
extension ClubChallengeWinnerCollectionCVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return 5
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeWinnerIdentifier, for: indexPath) as? ClubChallengeWinnerCVCell else {return UICollectionViewCell()}
     
        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
        if challenges?.count == 1{
             cellWidth = self.frame.size.width - 35
        }else{
            cellWidth = self.frame.size.width - 40
        }
        return CGSize(width: cellWidth/3.5, height: 139)
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
//        vc.challengeId = challenges?[indexPath.row]._id
//        ez.topMostVC?.pushVC(vc)
    }
 
}
