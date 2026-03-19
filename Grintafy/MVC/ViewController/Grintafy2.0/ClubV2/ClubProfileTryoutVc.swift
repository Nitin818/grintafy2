//
//  ClubProfileTryoutVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ClubProfileTryoutVc: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var tableViewTryout: UITableView!
    
    // MARK: - Properties
    var cellIdentifier = "ClubProfileSectionTVC"
    var sectionArray = ["club.upcomingTryout".localized,"club.expiredTryout".localized]
    var clubObject: ClubModel?
    var clubId: String?
    var arrayPastTryouts: [GameDetailData]?
    var arrayUpcomingTryouts: [GameDetailData]?
    var arrayPastCamp: [CampData]?
    var arrayUpcomingCamp: [CampData]?
    var arrayPastChallenge: [ChallengeModel]?
    var arrayUpcomingChallenge: [ChallengeModel]?
    var comeFrom: Comefrom?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
      
        if comeFrom == .clubProfileTryout {
            getAllTryoutsWithSection()
        } else if comeFrom == .clubProfileCamp {
            sectionArray = ["Upcoming Camps".localized,"Expired Camps".localized]
            getAllCampWithSection()
        } else {
            sectionArray = ["club.upcomingChallenge".localized,"club.expiredChallenge".localized]
            getAllChallengeWithSection()
        }
        registerCell()
    }

}
// MARK: - Custom Methods
extension ClubProfileTryoutVc {
    
    func registerCell() {
        tableViewTryout.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
//        tableViewTryout.estimatedRowHeight = 200
//        tableViewTryout.rowHeight = UITableView.automaticDimension
    }
    
}

// MARK: - Tableview Delegates and Datasources
extension ClubProfileTryoutVc: UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sectionArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? ClubProfileSectionTVC else {return UITableViewCell()}
        cell.comeFrom = comeFrom
        cell.registerCell()
        cell.clubId = clubId
        cell.sectionIndex = indexPath.row
        cell.labelSectionTitle.text = sectionArray[indexPath.row]
        if comeFrom == .clubProfileTryout {
            cell.arrayTryouts = indexPath.row == 0 && sectionArray.count == 2 ? arrayUpcomingTryouts : arrayPastTryouts
        } else if comeFrom == .clubProfileCamp {
            cell.arrayCamp = indexPath.row == 0  && sectionArray.count == 2 ? arrayUpcomingCamp : arrayPastCamp
        } else {
            cell.arrayChallenge = indexPath.row == 0 && sectionArray.count == 2 ? arrayUpcomingChallenge : arrayPastChallenge
        }
       
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if comeFrom == .clubProfileTryout {
            return 320
        }else if comeFrom == .clubProfileCamp{
            return 330
        }
        else{
            return 231//return UITableView.automaticDimension
        }
    }
    
    
}

// MARK: - Service Implementation
extension ClubProfileTryoutVc {
    
    func getAllTryoutsWithSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfileTryouts(userId: clubId ?? "", lat: lat, lng: lng), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    weakSelf.arrayPastTryouts = data.data?.past
                    weakSelf.arrayUpcomingTryouts = data.data?.upcoming
                    if weakSelf.arrayUpcomingTryouts?.count ?? 0 == 0 {
                        weakSelf.sectionArray = ["club.expiredTryout".localized]
                    }
                   
                    weakSelf.tableViewTryout.reloadData()
                    
                    weakSelf.view.layoutIfNeeded()
                    weakSelf.view.layoutSubviews()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
    
    func getAllCampWithSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfileCamps(userId: clubId ?? "", lat: lat, lng: lng,pageNo: nil,campType: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubCampDataModel {
                    weakSelf.arrayPastCamp = data.data?.past
                    weakSelf.arrayUpcomingCamp = data.data?.upcoming
                    if weakSelf.arrayUpcomingCamp?.count ?? 0 == 0 {
                        weakSelf.sectionArray = ["Expired Camps".localized]
                    }
                    weakSelf.tableViewTryout.reloadData()
                }
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
    
    func getAllChallengeWithSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubChallenge(userId: clubId ?? "", lat: nil, lng: nil,pageNo: nil,challengeType: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    weakSelf.arrayPastChallenge = data.data?.pasts
                    weakSelf.arrayUpcomingChallenge = data.data?.upcomings
                    
                    if let challenges = weakSelf.arrayUpcomingChallenge {
                        let updateCallenges  = challenges
                        for i in 0..<updateCallenges.count {
                            let object =  updateCallenges[i]
                            let seconds = CLong((object.timer ?? 0)) / 1000
                            updateCallenges[i].seconds = seconds
                        }
                        weakSelf.arrayUpcomingChallenge = updateCallenges
                    }
                    
                    if weakSelf.arrayUpcomingChallenge?.count ?? 0 == 0 {
                        weakSelf.sectionArray = ["club.expiredChallenge".localized]
                    }
                    weakSelf.tableViewTryout.reloadData()
                    
                }
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
    
    
}
