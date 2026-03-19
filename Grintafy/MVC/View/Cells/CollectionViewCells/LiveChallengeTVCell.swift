//
//  LiveChallengeTVCell.swift
//  Grintafy
//
//  Created by admin on 13/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class LiveChallengeTVCell: UITableViewCell {
    
    @IBOutlet weak var liveChallengeCV: UICollectionView!
    @IBOutlet weak var viewPlaceholder: UIView!
    @IBOutlet weak var imgArrow: UIImageView!
    @IBOutlet weak var btnUpload: UIButton!
    
    //var object: ClubModel?
    var challenges : [ChallengeModel]?
    var challengeType: String? = nil
    let clubChallengeIdentifier = "ClubChallengesCVC"
    var uploadClouser : (()->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
     //   registerCell()
    }
    
    func registerCell(){
     //   btnUpload?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 14)
        btnUpload?.setTitle("Upload".localized, for: .normal)
        liveChallengeCV.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
        liveChallengeCV.delegate = self
        liveChallengeCV.dataSource = self
        if L102Language.isRTL{
            liveChallengeCV.semanticContentAttribute = .forceRightToLeft
            imgArrow.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        liveChallengeCV.reloadData()
        
        if challenges?.count ?? 0 > 0{
            viewPlaceholder?.isHidden = true
            liveChallengeCV?.isHidden = false
            if L102Language.isRTL{
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                    let indexPath = IndexPath(item: 0, section: 0)
                    liveChallengeCV.scrollToItem(at: indexPath, at: .left, animated: false)
                }
         
            }
        }else{
            viewPlaceholder?.isHidden = false
            liveChallengeCV?.isHidden = true
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        let vc = StoryboardScene.ClubV2.allClubChallengesVc.instantiate()
        vc.comeFrom = .liveNewChallenge
        vc.challengeType = "upcoming"
       // vc.userId = clubId
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func uploadClicked(_ sender: UIButton) {
        uploadClouser?()
    }
}

// MARK: - Collectionview Delegate and Datasources
extension LiveChallengeTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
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
        /*let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
        let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.item]._id ?? ""
        ez.topMostVC?.pushVC(vc)
    }
 
}
