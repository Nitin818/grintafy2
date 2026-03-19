//
//  ClubNewCVC.swift
//  Grintafy
//
//  Created by admin on 10/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubNewCVC: UICollectionViewCell {
    
    @IBOutlet weak var clubNewCV: UICollectionView!
    
    //var object: ClubModel?
    var clubs : [ClubModel]?
    
    let clubCellIdentifier = "ClubCVC"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
   
    }
    
    func registerCell(){
        clubNewCV.register(UINib(nibName: clubCellIdentifier, bundle: nil), forCellWithReuseIdentifier: clubCellIdentifier)
        clubNewCV.delegate = self
        clubNewCV.dataSource = self
        
        if L102Language.isRTL{
            clubNewCV.semanticContentAttribute = .forceRightToLeft
        }
       
        clubNewCV.reloadData()
        
        
        
        if clubs?.count ?? 0 > 0{
            if L102Language.isRTL{
                let indexPath = IndexPath(item: 0, section: 0)
                clubNewCV.scrollToItem(at: indexPath, at: .left, animated: false)
            }
        }
    }

}

// MARK: - Collectionview Delegate and Datasources
extension ClubNewCVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return clubs?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubCellIdentifier, for: indexPath) as? ClubCVC else {return UICollectionViewCell()}
        cell.btnPlusIcon.tag = indexPath.item
      
//        if indexPath.item == 1 || indexPath.item == 2{
//            cell.imgViewPlusIcon.isHidden = false
//            cell.btnPlusIcon.isHidden = false
//        }else{
//            cell.imgViewPlusIcon.isHidden = true
//            cell.btnPlusIcon.isHidden = true
//        }
        
        cell.object = clubs?[indexPath.row]
        let clubsObject = clubs?[indexPath.row]
        if clubsObject?.dot == true {
            cell.imgViewRedDot.isHidden = false
        }else{
            cell.imgViewRedDot.isHidden = true
        }
        
        let clubObject1 = clubs?[indexPath.row]
        if clubObject1?.isFollowing == false{
            cell.imgViewPlusIcon.isHidden = false
            cell.btnPlusIcon.isHidden = false
        }else{
            cell.imgViewPlusIcon.isHidden = true
            cell.btnPlusIcon.isHidden = true
        }
        
        cell.clouserFollowing = {[weak self] value in
            self?.clubs?[value].isFollowing = true
            let indexPath = IndexPath(item: value, section: 0)
            self?.clubNewCV.reloadItems(at: [indexPath])
        }
        
        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let cellWidth = self.frame.size.width-50
        return CGSize(width: (cellWidth / 4), height: 120)
       
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
            let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()
            vc.clubId = clubs?[indexPath.row]._id
            clubs?[indexPath.row].dot = false
            vc.comeFrom = .clubHome
            vc.selectedPreviousIndex = indexPath.item
            vc.clouserUpdateDot = {[weak self] value in
                let indexPath = IndexPath(item: value, section: 0)
                self?.clubNewCV.reloadItems(at: [indexPath])
           }
          vc.clouserUpdateCollection = {[weak self] value,value1 in
            self?.clubs?[value].isFollowing = value1
            let indexPath = IndexPath(item: value, section: 0)
            self?.clubNewCV.reloadItems(at: [indexPath])
        }
        
            ez.topMostVC?.pushVC(vc)
    }
}
