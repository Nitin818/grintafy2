//
//  WinnerChallengeTVCell.swift
//  Grintafy
//
//  Created by admin on 13/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class WinnerChallengeTVCell: UITableViewCell {
    
    @IBOutlet weak var winnerCV: UICollectionView!
    @IBOutlet weak var imgArrow: UIImageView!
    
    let clubWinnerChallengeIdentifier = "WinnerChallengeCVCell"
    var challenges : [ChallengeModel]?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
      //  registerCell()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func registerCell(){
        winnerCV.register(UINib(nibName: clubWinnerChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubWinnerChallengeIdentifier)
        winnerCV.delegate = self
        winnerCV.dataSource = self
        if L102Language.isRTL{
            winnerCV.semanticContentAttribute = .forceRightToLeft
            imgArrow.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        winnerCV.reloadData()

    }
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        let vc =  StoryboardScene.ClubV2.clubChallengesWinnerAllNewVC.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
}

// MARK: - Collectionview Delegate and Datasources
extension WinnerChallengeTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return challenges?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubWinnerChallengeIdentifier, for: indexPath) as? WinnerChallengeCVCell else {return UICollectionViewCell()}
        if challenges?.count ?? 0 > 0{
            cell.winnerImg.data = challenges?[indexPath.item].winner
            cell.configureBubbleCell(imageUrl: challenges?[indexPath.item].winner?.profilePicURL?.thumbnail)
            cell.winnerImg?.shield = challenges?[indexPath.item].winner?.shield
            cell.winnerImg?.isFemale = challenges?[indexPath.item].winner?.isFemale ?? false
           // cell.winnerImg?.isUserInteractionEnabled = false
            var str = challenges?[indexPath.item].title
            str = str?.replacingOccurrences(of: "challenge".localized, with: "")
            str = str?.replacingOccurrences(of: "Challenge".localized, with: "")
            cell.winnerNameLbl?.text = str//challenges?[indexPath.item].title
            cell.btnDidSelect.tag = indexPath.item
            cell.didSelectClouser = { [self] tag in
                let vc = StoryboardScene.ClubV2.clubChallengeSubmissionMXVC.instantiate()
                vc.challengeId = challenges?[tag]._id ?? ""
                vc.screenWinner = true
                ez.topMostVC?.pushVC(vc)
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
//        if challenges?.count == 1{
//             cellWidth = self.frame.size.width - 35
//        }else{
            cellWidth = self.frame.size.width - 60
      //  }
        return CGSize(width: 106, height: 145)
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
        /*  let vc = StoryboardScene.ClubV2.clubChallengeWinnerSubmissionVC.instantiate()
         vc.challengeId = challenges?[indexPath.row]._id ?? ""
         vc.screenWinner = true
         ez.topMostVC?.pushVC(vc)*/
        
        let vc = StoryboardScene.ClubV2.clubChallengeSubmissionMXVC.instantiate()
        vc.challengeId = challenges?[indexPath.row]._id ?? ""
        vc.screenWinner = true
        ez.topMostVC?.pushVC(vc)
    }
}
