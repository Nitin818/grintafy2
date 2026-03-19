//
//  ExpiredChallengeCVCell.swift
//  Grintafy
//
//  Created by admin on 13/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ExpiredChallengeCVCell: UICollectionViewCell {
    
    @IBOutlet weak var imgViewBG: UIImageView!
    @IBOutlet weak var sheildCV: UICollectionView!
    @IBOutlet weak var lblHighlight: UILabel!
    @IBOutlet weak var lblWinner: UILabel!
    @IBOutlet weak var sheildCollectionWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgViewGredientBG: UIImageView!
    
    let shieldChallengeIdentifier = "ShieldChallengeCVCell"
    let overlapSpacing: CGFloat = -15
    
    var object: ChallengeModel? {
        didSet {
            imgViewBG.loadImageWithUrl(with: URL(string: object?.image ?? ""))
            lblWinner?.text = object?.title
            if object?.winners?.count == 1{
                sheildCollectionWidthConstraint.constant = 38
            }else if object?.winners?.count == 3{
                sheildCollectionWidthConstraint.constant = 92
            }else if object?.winners?.count == 4{
                sheildCollectionWidthConstraint.constant = 124
            }else if object?.winners?.count == 5{
                sheildCollectionWidthConstraint.constant = 156
            }else if object?.winners?.count == 6{
                sheildCollectionWidthConstraint.constant = 188
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        registerCell()
        self.clipsToBounds = false
        self.contentView.clipsToBounds = false
    }
    
    func registerCell(){
        sheildCV.register(UINib(nibName: shieldChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: shieldChallengeIdentifier)
        sheildCV.delegate = self
        sheildCV.dataSource = self
        sheildCV.reloadData()
        if let layout = sheildCV.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
        }
        sheildCV.clipsToBounds = false
        if L102Language.isRTL{
            imgViewGredientBG?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension ExpiredChallengeCVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return object?.winners?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: shieldChallengeIdentifier, for: indexPath) as? ShieldChallengeCVCell else {return UICollectionViewCell()}
        if object?.winners?.count ?? 0 > 0{
            cell.winnerImgView.data = object?.winners?[indexPath.item]
            cell.winnerData = object?.winners?[indexPath.item]
            cell.configureBubbleCell(imageUrl: object?.winners?[indexPath.item].profilePicURL?.thumbnail)
            cell.winnerImgView?.shield = object?.winners?[indexPath.item].shield
            cell.winnerImgView?.isFemale = object?.winners?[indexPath.item].isFemale ?? false
            
//            cell.winnerImgView?.addTapGesture(action: { [weak self] (gesture) in
//                self?.openOtherUserProfile(id: self?.object?.winners?[indexPath.item].id ?? "")
//            })
        }
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                          sizeForItemAt indexPath: IndexPath) -> CGSize {
          return CGSize(width: 40, height: 70)
      }

      func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                          minimumLineSpacingForSectionAt section: Int) -> CGFloat {
          return -15 // Overlap amount
      }

      func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                          insetForSectionAt section: Int) -> UIEdgeInsets {
          return .zero // Optional: you can tweak this if needed
      }
    
 
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
     /*   let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
    }
 
}
