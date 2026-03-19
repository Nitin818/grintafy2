//
//  DiscoverBestVideoTVCell.swift
//  Grintafy
//
//  Created by admin on 03/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverBestVideoTVCell: UITableViewCell {
    
    @IBOutlet weak var BestVideoCV: UICollectionView!
    @IBOutlet weak var imgViewArrow: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    
    var data:DiscoverTabData?{
        didSet{
           
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        if L102Language.isRTL {
            imgViewArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        BestVideoCV.register(UINib(nibName: BestVideoCVCell.className, bundle: nil), forCellWithReuseIdentifier: BestVideoCVCell.className)
        BestVideoCV.delegate = self
        BestVideoCV.dataSource = self
        BestVideoCV.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func arrowClick(_ sender: UIButton) {
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if let dataSource = data?.videos {
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.isComingFromVC = IsComingFrom.clubVideoFeed
           vc.arrDataSource = dataSource
            vc.selectedIndex = 0
            vc.comeFrom = .discoverPage
            vc.pageNo = 1//self.pageNo
            vc.userId = dataSource[0]._id //self.comeFrom == .profileSection ? self.userId : self.clubId
            vc.profileScreen = true
            ez.topMostVC?.pushVC(vc)
            ez.runThisAfterDelay(seconds: 1) {
                vc.itemsPageVC?.controllers.forEach({ vc in
                   // (vc as? NewDashboardTabVC)?.delegate = self
                })
                
            }
        }
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension DiscoverBestVideoTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return data?.videos?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BestVideoCVCell.className, for: indexPath) as? BestVideoCVCell else {return UICollectionViewCell()}
        cell.data = data?.videos?[indexPath.item]
        return cell
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      
        return CGSize(width: 86, height: 148)
       
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if let dataSource = data?.videos {
            let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
            vc.isComingFromVC = IsComingFrom.clubVideoFeed
            vc.arrDataSource = dataSource
            vc.selectedIndex = indexPath.row
            vc.selectednewIndex = indexPath.row
            vc.comeFrom = .discoverPage
            vc.pageNo = 1//self.pageNo
            vc.userId = dataSource[indexPath.row]._id //self.comeFrom == .profileSection ? self.userId : self.clubId
            vc.profileScreen = true
            ez.topMostVC?.pushVC(vc)
            ez.runThisAfterDelay(seconds: 1) {
                vc.itemsPageVC?.controllers.forEach({ vc in
                   // (vc as? NewDashboardTabVC)?.delegate = self
                })
                
            }
        }
        
    }
 
}
