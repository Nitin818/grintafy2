//
//  AllClubChallengesVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import EZSwiftExtensions

class AllClubChallengesVc: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var collectionViewChallenges: UICollectionView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var viewTopHeader: UIView!
    @IBOutlet weak var buttonBack: UIButton!
    
    // MARK: - Properties
    let clubChallengeIdentifier = "ClubChallengesCVC"
    let clubExpireChallengeIdentifier = "ExpiredChallengeCVCell"
    var comeFrom: Comefrom?
    var arrayChallenge: [ChallengeModel]?
    var challengeType: String? = nil
    var userId: String? = nil
    var pageNo = 1
    
    // MARK: - ViewwLife Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        localizationSetup()
        registerCell()
        if comeFrom == .liveNewChallenge || comeFrom == .pastNewChallenge{
            getAllChallengeWithLiveSection()
        }else if comeFrom == .clubHome {
            getAllChallenges()
        } else {
            getAllChallengeWithSection()
        }
        
        // Do any additional setup after loading the view.
    }
    

}

// MARK: - Custom Methods
extension AllClubChallengesVc {
    
    func registerCell() {
        collectionViewChallenges.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
        collectionViewChallenges.register(UINib(nibName: clubExpireChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubExpireChallengeIdentifier)
        
        collectionViewChallenges.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            if self?.comeFrom == .liveNewChallenge || self?.comeFrom == .pastNewChallenge{
                self?.getAllChallengeWithLiveSection()
            }else if self?.comeFrom == .clubHome {
                self?.getAllChallenges(isLoader: false)
            } else {
                self?.getAllChallengeWithSection(isLoader: false)
            }
        }
        
        collectionViewChallenges.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            if self?.comeFrom == .liveNewChallenge || self?.comeFrom == .pastNewChallenge{
                self?.getAllChallengeWithLiveSection()
            }else if self?.comeFrom == .clubHome {
                self?.getAllChallenges(isLoader: false)
            } else {
                self?.getAllChallengeWithSection(isLoader: false)
            }
        }
    }
    
    func localizationSetup() {
        viewTopHeader.isHidden = comeFrom == .clubProfile ? true : false
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        if comeFrom == .liveNewChallenge{
            labelHeaderTitle.text = "Active Challenges".localized //"Live Challenges".localized
        }else if comeFrom == .pastNewChallenge{
            labelHeaderTitle.text = "club.expiredChallenge".localized //"Live Challenges".localized
        }else if comeFrom == .liveChallenge{
            labelHeaderTitle.text = "club.upcomingChallenge".localized //"Live Challenges".localized
        }else if comeFrom == .ExpiredChallenge{
            labelHeaderTitle.text = "club.expiredChallenge".localized
        }else{
            labelHeaderTitle.text = "club.allchallenges".localized
        }
    }
}

// MARK: - Action
extension AllClubChallengesVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
}

// MARK: - Collectionview Delegate and Datasources
extension AllClubChallengesVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayChallenge?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if comeFrom == .pastNewChallenge{
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubExpireChallengeIdentifier, for: indexPath) as? ExpiredChallengeCVCell else {return UICollectionViewCell()}
            cell.object = arrayChallenge?[indexPath.row]
            return cell
        }
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengesCVC else {return UICollectionViewCell()}
        cell.viewSubmissionVoting.isHidden = challengeType == "past"
        cell.comeFrom = "LiveChallenge"
        cell.object = arrayChallenge?[indexPath.row]
        cell.updateTimerCallBack = { [weak self] seconds in
            guard let weakSelf = self else{return}
            weakSelf.arrayChallenge?[indexPath.row].seconds = seconds
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        if comeFrom == .liveNewChallenge || comeFrom == .pastNewChallenge{
            return CGSize(width: cellWidth, height: 140)
        }
        return CGSize(width: cellWidth, height: 170)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
       /* let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.isExpired = challengeType == "past"
        vc.challengeId = arrayChallenge?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
        let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
        vc.isExpired = challengeType == "past"
        vc.challengeId = arrayChallenge?[indexPath.item]._id ?? ""
        ez.topMostVC?.pushVC(vc)
    }
}

// MARK: - Service Implementation
extension AllClubChallengesVc {
    func getAllChallenges(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.allClubChallenges(pageNo: pageNo), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
           
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayChallenge = data.data?.challenges
                    } else {
                        data.data?.challenges?.forEach({ detail in
                            weakSelf.arrayChallenge?.append(detail)
                        })
                    }
                    if let challenges = weakSelf.arrayChallenge {
                        let updateCallenges  = challenges
                        for i in 0..<updateCallenges.count {
                            let object =  updateCallenges[i]
                            let seconds = CLong((object.timer ?? 0)) / 1000
                            updateCallenges[i].seconds = seconds
                        }
                        weakSelf.arrayChallenge = updateCallenges
                    }
                    weakSelf.collectionViewChallenges.reloadData()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.collectionViewChallenges.es.stopPullToRefresh()
            weakSelf.collectionViewChallenges.es.stopLoadingMore()
            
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
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubChallenge(userId: userId, lat: nil, lng: nil,pageNo: pageNo,challengeType: challengeType), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayChallenge = data.data?.list
                    } else {
                        data.data?.list?.forEach({ detail in
                            weakSelf.arrayChallenge?.append(detail)
                        })
                    }
                    if weakSelf.challengeType != "past" {
                        if let challenges = weakSelf.arrayChallenge {
                            let updateCallenges  = challenges
                            for i in 0..<updateCallenges.count {
                                let object =  updateCallenges[i]
                                let seconds = CLong((object.timer ?? 0)) / 1000
                                updateCallenges[i].seconds = seconds
                            }
                            weakSelf.arrayChallenge = updateCallenges
                        }
                    }
                    weakSelf.collectionViewChallenges.reloadData()
                }
              
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            weakSelf.collectionViewChallenges.es.stopPullToRefresh()
            weakSelf.collectionViewChallenges.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func getAllChallengeWithLiveSection(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
     
        APIManager.shared.request(with: ClubEndPoint.getClubChallenge(userId: nil, lat: nil, lng: nil,pageNo: pageNo,challengeType: challengeType), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayChallenge = data.data?.list
                    } else {
                        data.data?.list?.forEach({ detail in
                            weakSelf.arrayChallenge?.append(detail)
                        })
                    }
                    if weakSelf.challengeType != "past" {
                        if let challenges = weakSelf.arrayChallenge {
                            let updateCallenges  = challenges
                            for i in 0..<updateCallenges.count {
                                let object =  updateCallenges[i]
                                let seconds = CLong((object.timer ?? 0)) / 1000
                                updateCallenges[i].seconds = seconds
                            }
                            weakSelf.arrayChallenge = updateCallenges
                        }
                    }
                    weakSelf.collectionViewChallenges.reloadData()
                }
              
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            weakSelf.collectionViewChallenges.es.stopPullToRefresh()
            weakSelf.collectionViewChallenges.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
}
