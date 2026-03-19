//
//  DiscoverChallengeTVCell.swift
//  Grintafy
//
//  Created by admin on 10/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverChallengeTVCell: UITableViewCell {
    
    @IBOutlet weak var challengeCV: UICollectionView!
    @IBOutlet weak var imgViewArrow: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    
    let clubChallengeIdentifier = "ClubChallengesCVC"
    var challengeType: String? = nil
    var clouserArrowClick : (()->())?
    
    var data:DiscoverTabData?{
        didSet{
          
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        if L102Language.isRTL {
            imgViewArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        challengeCV.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
        challengeCV.delegate = self
        challengeCV.dataSource = self
        challengeCV.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func allChallengeClicked(_ sender: UIButton) {
        clouserArrowClick?()
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension DiscoverChallengeTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data?.challengesV2?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengesCVC else {return UICollectionViewCell()}
        cell.viewSubmissionVoting.isHidden = challengeType == "past"
        cell.comeFrom = "LiveChallenge"
        cell.object = data?.challengesV2?[indexPath.row]
        cell.updateTimerCallBack = { [weak self] seconds in
            guard let weakSelf = self else{return}
            weakSelf.data?.challengesV2?[indexPath.row].seconds = seconds
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.frame.size.width - 40, height: 140)
    }

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
      /*  let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = data?.challenges?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
        
        let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
        vc.challengeId = data?.challengesV2?[indexPath.item]._id ?? ""
        ez.topMostVC?.pushVC(vc)
    }
}
