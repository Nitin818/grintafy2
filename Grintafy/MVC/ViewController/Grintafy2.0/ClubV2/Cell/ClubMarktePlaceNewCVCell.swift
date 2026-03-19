//
//  ClubMarktePlaceNewCVCell.swift
//  Grintafy
//
//  Created by admin on 24/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubMarktePlaceNewCVCell: UICollectionViewCell {
    
    @IBOutlet weak var clubMarketNewCV: UICollectionView!
    
    //var object: ClubModel?
    var arrayCamp: [CampData]?
    var challengeType: String? = nil
    let clubCampIdentifier = "ClubCampCVC"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
   
    }
    
    func registerCell(){
        clubMarketNewCV.register(UINib(nibName: clubCampIdentifier, bundle: nil), forCellWithReuseIdentifier: clubCampIdentifier)
        clubMarketNewCV.delegate = self
        clubMarketNewCV.dataSource = self
        if L102Language.isRTL{
            clubMarketNewCV.semanticContentAttribute = .forceRightToLeft
        }
        clubMarketNewCV.reloadData()
        
        if arrayCamp?.count ?? 0 > 0{
            if L102Language.isRTL{
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                    let indexPath = IndexPath(item: 0, section: 0)
                    clubMarketNewCV.scrollToItem(at: indexPath, at: .left, animated: false)
                }
            }
        }
    }

}

// MARK: - Collectionview Delegate and Datasources
extension ClubMarktePlaceNewCVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return arrayCamp?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubCampIdentifier, for: indexPath) as? ClubCampCVC else {return UICollectionViewCell()}
        cell.object = arrayCamp?[indexPath.row]
        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
        if arrayCamp?.count == 1{
             cellWidth = self.frame.size.width - 35
        }else{
            cellWidth = self.frame.size.width - 40
        }
        return CGSize(width: cellWidth, height: 170)
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = StoryboardScene.ClubV2.clubCampDetailVc.instantiate()
        vc.campId = arrayCamp?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)
    }
 
}
