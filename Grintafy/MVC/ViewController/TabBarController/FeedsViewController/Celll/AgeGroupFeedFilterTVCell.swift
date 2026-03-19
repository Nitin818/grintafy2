//
//  AgeGroupFeedFilterTVCell.swift
//  Grintafy
//
//  Created by admin on 01/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class AgeGroupFeedFilterTVCell: UITableViewCell {
    
    @IBOutlet weak var ageGroupCV: UICollectionView!
    
    var AgeArr = [String]()
    var selectedIndexes: [Int] = []
    var ageGroups: [String] = []
    var selectedItems: [String] = []
    var selectionChanged: (([String]) -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        let newItems = ["U12", "U14", "U16", "U18", "+U20"]
        for item in newItems {
            AgeArr.append(item)
        }

        ageGroupCV.register(UINib(nibName: AgeGroupFeedFilterCVCell.className, bundle: nil), forCellWithReuseIdentifier: AgeGroupFeedFilterCVCell.className)
        ageGroupCV.delegate = self
        ageGroupCV.dataSource = self
        ageGroupCV.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension AgeGroupFeedFilterTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ageGroups.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AgeGroupFeedFilterCVCell", for: indexPath) as? AgeGroupFeedFilterCVCell else {return UICollectionViewCell()}
        if ageGroups.count > 0 {
            let item = ageGroups[indexPath.item]
            let isSelected = selectedItems.contains(item)
            cell.configure(with: item, isSelected: isSelected)
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: 46, height: 64)
    }

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
     
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        /* if Utility.shared.guestLogin(){
         Utility.shared.showGuestLoginPopUp()
         return
         }*/
      /*  let selectedIndex = indexPath.item
        
        // Toggle selection
        if selectedIndexes.contains(selectedIndex) {
              // Toggle off selection
              selectedIndexes.removeAll { $0 == selectedIndex }
          } else {
              // Add new selection
              if selectedIndexes.count >= 3 {
                  // Remove first (FIFO logic)
                  selectedIndexes.removeLast()
              }
              selectedIndexes.append(selectedIndex)
          }
        
        
        collectionView.reloadData()*/
        
        let item = ageGroups[indexPath.item]

          if selectedItems.contains(item) {
              selectedItems.removeAll { $0 == item }
          } else {
              selectedItems.append(item)
          }

          selectionChanged?(selectedItems)
          collectionView.reloadData()
    }
}
