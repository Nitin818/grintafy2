//
//  AllClubCampVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class AllClubCampVc: UIViewController {

 
    // MARK: - Outlets
    @IBOutlet weak var collectionViewCamp: UICollectionView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var buttonBack: UIButton!
    
    // MARK: - Properties
    let clubCampIdentifier = "ClubCampCVC"
    var comeFrom: Comefrom?
    var campType: String? = nil
    var userId: String? = nil
    var pageNo = 1
    var arrayCamp: [CampData]?
    
    // MARK: - ViewwLife Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
        localizationSetup()
        getAllCampWithSection()
    }
}

// MARK: - Custom Methods
extension AllClubCampVc {
    
    func registerCell() {
        collectionViewCamp.register(UINib(nibName: clubCampIdentifier, bundle: nil), forCellWithReuseIdentifier: clubCampIdentifier)
        
        collectionViewCamp.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getAllCampWithSection(isLoader: false)
        }
        
        collectionViewCamp.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getAllCampWithSection(isLoader: false)
        }
    }
    
    func localizationSetup() {
        
        if comeFrom == .upcomingCamp{
            labelHeaderTitle.text = "Upcoming Camps".localized
        }else if comeFrom == .previousCamp{
            labelHeaderTitle.text = "Expired Camps".localized//"Previous Camp".localized
        }else{
            
            labelHeaderTitle.text = "camp.allcamps".localized
        }
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
}

// MARK: - Action
extension AllClubCampVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
}

// MARK: - Collectionview Delegate and Datasources
extension AllClubCampVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayCamp?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubCampIdentifier, for: indexPath) as? ClubCampCVC else {return UICollectionViewCell()}
        cell.object = arrayCamp?[indexPath.row]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth, height: 190)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = StoryboardScene.ClubV2.clubCampDetailVc.instantiate()
        vc.campId = arrayCamp?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)
    }
}

// MARK: - Service Implementation
extension AllClubCampVc {

    func getAllCampWithSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfileCamps(userId:userId, lat: lat, lng: lng,pageNo: pageNo,campType: campType), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubCampDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayCamp = data.data?.list
                    } else {
                        data.data?.list?.forEach({ detail in
                            weakSelf.arrayCamp?.append(detail)
                        })
                    }
                    weakSelf.collectionViewCamp.reloadData()
                }
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            weakSelf.collectionViewCamp.es.stopPullToRefresh()
            weakSelf.collectionViewCamp.es.stopLoadingMore()
        }, loader: isLoader)
        
    }
    
}
