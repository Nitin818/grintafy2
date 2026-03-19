//
//  ClubMarketPlaceVC.swift
//  Grintafy
//
//  Created by admin on 21/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubMarketPlaceVC: BaseTabViewController {
    
    // MARK: - Outlets
  //  @IBOutlet weak var textFieldSearch: UITextField!
    @IBOutlet weak var collectionViewClubMarketPlace: UICollectionView!
    @IBOutlet weak var labelNoDataFound: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    // MARK: - Properties
    let collectionViewHeaderFooterReuseIdentifier = "ClubCollectionHeader"
    let clubMarketIdentifier = "ClubMarketCollectionPlaceCVC"
    
    
    var sectionArray = ["Upcoming Camps".localized,"Expired Camps".localized]
    var clubHomeModel: ClubHomeModel?
    var index : Double  = 0.0
    var checkFirstMenuClubTab = true
    var arrayPastCamp: [CampData]?
    var arrayUpcomingCamp: [CampData]?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()

        localizationSetup()
        registerCell()

        getAllCampWithSection(isLoader: false)
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
    }
    
   

    override func viewWillAppear(_ animated: Bool) {
        
    
        
       }

    override func viewWillDisappear(_ animated: Bool) {
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
}

// MARK: - Custom Methods
extension ClubMarketPlaceVC {
    
    func registerCell() {
      
        collectionViewClubMarketPlace.register(UINib(nibName: clubMarketIdentifier, bundle: nil), forCellWithReuseIdentifier: clubMarketIdentifier)
        
        if L102Language.isRTL{
            collectionViewClubMarketPlace.semanticContentAttribute = .forceRightToLeft
        }
        
        collectionViewClubMarketPlace.register(UINib(nibName: collectionViewHeaderFooterReuseIdentifier, bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier)
        collectionViewClubMarketPlace.es.addPullToRefresh { [weak self] in
            self?.getAllCampWithSection(isLoader: false)
        }
    }
    
    func localizationSetup() {

        labelNoDataFound.text = "alert.noDataAvailable".localized
        lblNoDataTxt?.text = "No Results Found".localized
    }
}

// MARK: - Collectionview Delegate and Datasources
extension ClubMarketPlaceVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sectionArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

        return section == 0 ? 1 : section == 1 ? 1 : 1
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section == 0 {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubMarketIdentifier, for: indexPath) as? ClubMarketCollectionPlaceCVC else {return UICollectionViewCell()}
            if arrayUpcomingCamp?.count ?? 0 == 0 {
                cell.arrayCamp = arrayPastCamp
            }else{
                cell.arrayCamp = arrayUpcomingCamp
            }
            
            cell.registerCell()
            return cell
        }
        else if indexPath.section == 1 {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubMarketIdentifier, for: indexPath) as? ClubMarketCollectionPlaceCVC else {return UICollectionViewCell()}
            cell.arrayCamp = arrayPastCamp
            cell.registerCell()
            return cell

        }
        return UICollectionViewCell()
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
            
        case UICollectionView.elementKindSectionHeader:
            guard  let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier, for: indexPath) as? ClubCollectionHeader else {return UICollectionReusableView()}
            headerView.labelClubHeaderTitle.text = sectionArray[indexPath.section]
            headerView.seeAllBlock = { [weak self] in
                if indexPath.section == 0 {
                    let vc = StoryboardScene.ClubV2.allClubCampVc.instantiate()
                    vc.campType =  headerView.labelClubHeaderTitle.text == "Expired Camps".localized ? "past" : "upcoming"
                    vc.userId = nil
                    if self?.sectionArray.count == 1{
                        vc.comeFrom = .previousCamp
                    }else{
                        vc.comeFrom = .upcomingCamp
                    }
                    ez.topMostVC?.pushVC(vc)
                } else if indexPath.section == 1 {
                    let vc = StoryboardScene.ClubV2.allClubCampVc.instantiate()
                    vc.campType =  headerView.labelClubHeaderTitle.text == "Expired Camps".localized ? "past" : "upcoming"
                    vc.userId = nil
                    vc.comeFrom = .previousCamp
                    ez.topMostVC?.pushVC(vc)
                }
            }
            return headerView
        default:
            assert(false, "Unexpected element kind")
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let cellWidth = self.view.frame.size.width

        return CGSize(width: cellWidth, height: 200)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: self.view.frame.size.width, height: 55)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
            return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.section == 0 {
//            let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
//            vc.challengeId = clubHomeModel?.challenges?[indexPath.row]._id
//            self.pushVC(vc)
        } else if indexPath.section == 1 {
//            let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
//            vc.challengeId = clubHomeModel?.challenges?[indexPath.row]._id
//            self.pushVC(vc)
        }
    }
}

// MARK: - Service Implementation
extension ClubMarketPlaceVC {
    func getAllCampWithSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfileCamps(userId: nil, lat: lat, lng: lng,pageNo: nil,campType: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            weakSelf.collectionViewClubMarketPlace.es.stopPullToRefresh()
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubCampDataModel {
                    weakSelf.arrayPastCamp = data.data?.past
                    weakSelf.arrayUpcomingCamp = data.data?.upcoming
                    if weakSelf.arrayUpcomingCamp?.count ?? 0 == 0 {
                        weakSelf.sectionArray = ["Expired Camps".localized]
                    }else if weakSelf.arrayPastCamp?.count ?? 0 == 0 {
                        weakSelf.sectionArray = ["Upcoming Camps".localized]
                    }
                    weakSelf.collectionViewClubMarketPlace.reloadData()
                }
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
}
