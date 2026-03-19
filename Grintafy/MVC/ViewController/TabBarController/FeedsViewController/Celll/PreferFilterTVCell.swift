//
//  PreferFilterTVCell.swift
//  Grintafy
//
//  Created by admin on 01/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PreferFilterTVCell: UITableViewCell {
    
    @IBOutlet weak var preferCV: UICollectionView!
    
    var preferArr = [String]()
    var preferImgArr = [String]()
    var selectedIndexes: [Int] = []
    var categories: [CategoryAndCountries] = []
    var selectedIds: [String] = []

    var selectionChanged: (([String]) -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
//        let newItems = ["All", "Goal Keeper", "Assets", "Goals", "Skills", "Freestyle"]
//        for item in newItems {
//            preferArr.append(item)
//        }
//        
//        let newImgItems = ["goalkeeperNewIcon", "goalkeeperNewIcon", "footbalPreferIcon", "soccerPreferIcon", "soccerPlayerPreferIconUnselect", "soccerPlayer2PreferIcon"]
//        for item in newImgItems {
//            preferImgArr.append(item)
//        }
        
        preferCV.register(UINib(nibName: PreferFilterCVCell.className, bundle: nil), forCellWithReuseIdentifier: PreferFilterCVCell.className)
        preferCV.delegate = self
        preferCV.dataSource = self
        preferCV.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension PreferFilterTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categories.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PreferFilterCVCell", for: indexPath) as? PreferFilterCVCell else {return UICollectionViewCell()}
        if categories.count > 0 {
            let category = categories[indexPath.item]
            let isSelected = selectedIds.contains(category._id ?? "")
            cell.configure(with: category, isSelected: isSelected)
            cell.preferArr = L102Language.isRTL ? category.ar : category.en
          //  cell.preferImgArr = category.icons?.unSelected
            if selectedIds.contains(category._id ?? "") {
                cell.setSelectedStyle()
            } else {
                cell.setDefaultStyle()
            }
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: (self.frame.size.width / 3) - 20, height: 40)
    }

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
     
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
      /* if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }*/
    /*    let selectedIndex = indexPath.item

            if selectedIndex == 0 {
                // If 'All' is selected, clear all others
                selectedIndexes = [0]
            } else {
                // If 'All' was previously selected, remove it
                if selectedIndexes.contains(0) {
                    selectedIndexes = []
                }

                // Toggle selection
                if selectedIndexes.contains(selectedIndex) {
                    selectedIndexes.removeAll { $0 == selectedIndex }
                } else {
                    if selectedIndexes.count >= 3 {
                        // Max 3 selections allowed
                        return
                    }
                    selectedIndexes.append(selectedIndex)
                }
            }

            collectionView.reloadData()*/
        
     /*   let index = indexPath.item

          if selectedIndexes.contains(index) {
              selectedIndexes.removeAll { $0 == index } // Deselect
          } else {
              selectedIndexes.append(index) // Add new selection
          }

          selectionChanged?(selectedIndexes)
          collectionView.reloadData()*/
        
        let category = categories[indexPath.item]
          guard let id = category._id else { return }

          if selectedIds.contains(id) {
              selectedIds.removeAll { $0 == id }
          } else {
              selectedIds.append(id)
          }

          selectionChanged?(selectedIds)
          collectionView.reloadData()
    }
}
