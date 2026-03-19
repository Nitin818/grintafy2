//
//  SuccessStoriesTVCell.swift
//  Grintafy
//
//  Created by admin on 29/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class SuccessStoriesTVCell: UITableViewCell {
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var successCV: UICollectionView!
    @IBOutlet weak var arrowImg: UIImageView!
    
    var successStoriesCellIdentifier = "SuccessStoriesCVCell"
    var modelSuccess : [Feeds]?{
        didSet{
            if modelSuccess?.count ?? 0 > 0{
                if L102Language.isRTL{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                        let indexPath = IndexPath(item: 0, section: 0)
                        successCV?.scrollToItem(at: indexPath, at: .left, animated: false)
                    }
                }
            }
            
            successCV?.reloadData()
        }
    }
    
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
        successCV.register(UINib(nibName: successStoriesCellIdentifier, bundle: nil), forCellWithReuseIdentifier: successStoriesCellIdentifier)
        successCV.delegate = self
        successCV.dataSource = self
        
        if L102Language.isRTL{
            successCV.semanticContentAttribute = .forceRightToLeft
            arrowImg?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        successCV.reloadData()

     
    }
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        let vc = StoryboardScene.SideMenu.successStoreViewController.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
    
}

extension SuccessStoriesTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return modelSuccess?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: successStoriesCellIdentifier, for: indexPath) as? SuccessStoriesCVCell else {return UICollectionViewCell()}
        if modelSuccess?.count ?? 0 > 0 {
            cell.data = modelSuccess?[indexPath.item]
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth =  self.frame.size.width
        return CGSize(width: 110, height: 151)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.isComingFromVC = IsComingFrom.clubVideoFeed
      //  vc.arrDataSource = dataSource
        vc.selectedIndex = indexPath.row
        vc.selectednewIndex = indexPath.row
        vc.comeFrom = .successPage
        vc.pageNo = 1//self.pageNo
      //  vc.userId = dataSource[indexPath.row]._id //self.comeFrom == .profileSection ? self.userId : self.clubId
        vc.profileScreen = true
        ez.topMostVC?.pushVC(vc)
        ez.runThisAfterDelay(seconds: 1) {
            vc.itemsPageVC?.controllers.forEach({ vc in
               // (vc as? NewDashboardTabVC)?.delegate = self
            })
            
        }
    }
}
