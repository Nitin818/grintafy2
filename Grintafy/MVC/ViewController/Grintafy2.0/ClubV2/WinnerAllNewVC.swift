//
//  WinnerAllNewVC.swift
//  Grintafy
//
//  Created by admin on 16/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class WinnerAllNewVC: UIViewController {

    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var winnerCV: UICollectionView!
    
    var winnerCellIdentifier = "WinnerChallengeCVCell"
    var winnerChallenges = [ChallengeModel]()
    var pageNo = 1
    var pagination = false
    var countWinner:Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerCell()
        apiGetWinnerChallenges(loader: true)
    }
    
    
    func registerCell(){
        winnerCV.register(UINib(nibName: winnerCellIdentifier, bundle: nil), forCellWithReuseIdentifier: winnerCellIdentifier)
        winnerCV.delegate = self
        winnerCV.dataSource = self
        
        
        winnerCV.es.addPullToRefresh { [weak self] in
            self?.countWinner = 0
            self?.pageNo = 1
            self?.apiGetWinnerChallenges(loader: false)
        }

        lblHeaderTitle?.text = "Winners in Challenges".localized
        if L102Language.isRTL {
            btnBck?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
}

extension WinnerAllNewVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return winnerChallenges.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: winnerCellIdentifier, for: indexPath) as? WinnerChallengeCVCell else {return UICollectionViewCell()}
        if winnerChallenges.count > 0{
            cell.winnerImg.data = winnerChallenges[indexPath.item].winner
            cell.configureBubbleCell(imageUrl: winnerChallenges[indexPath.item].winner?.profilePicURL?.thumbnail)
            cell.winnerImg?.shield = winnerChallenges[indexPath.item].winner?.shield
            cell.winnerImg?.isFemale = winnerChallenges[indexPath.item].winner?.isFemale ?? false
          //  cell.winnerNameLbl?.text = winnerChallenges[indexPath.item].title
            var str = winnerChallenges[indexPath.item].title
            str = str?.replacingOccurrences(of: "challenge".localized, with: "")
            str = str?.replacingOccurrences(of: "Challenge".localized, with: "")
            cell.winnerNameLbl?.text = str//challenges?[indexPath.item].title
            cell.btnDidSelect.tag = indexPath.item
            cell.didSelectClouser = { [self] tag in
                let vc = StoryboardScene.ClubV2.clubChallengeSubmissionMXVC.instantiate()
                vc.challengeId = winnerChallenges[tag]._id ?? ""
                vc.screenWinner = true
                self.pushVC(vc)
            }
        }
        return cell
    }
    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        var cellWidth = 0.0
////        if challenges?.count == 1{
////             cellWidth = self.frame.size.width - 35
////        }else{
//        cellWidth = self.view.frame.size.width - 60
//      //  }
//        return CGSize(width: 106, height: 145)
//    }
    

    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
//            
//        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 40)
//        
//    }
//
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: /*collectionView.frame.width/2)-40*/113, height: 152)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        if UIDevice().type == .iPhone14Plus || UIDevice().type == .iPhone15Plus || UIDevice().type == .iPhone16Plus || UIDevice().type == .iPhone15ProMax || UIDevice().type == .iPhone14ProMax || UIDevice().type == .iPhone16ProMax{
            return UIEdgeInsets(top: 20, left: 70, bottom: 0, right: 70)
        }else{
            return UIEdgeInsets(top: 20, left: 50, bottom: 0, right: 50)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
     /*   let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
   /*     let vc = StoryboardScene.ClubV2.clubChallengeWinnerSubmissionVC.instantiate()
        vc.challengeId = winnerChallenges[indexPath.row]._id ?? ""
        vc.screenWinner = true
        self.pushVC(vc)*/
        
        let vc = StoryboardScene.ClubV2.clubChallengeSubmissionMXVC.instantiate()
        vc.challengeId = winnerChallenges[indexPath.row]._id ?? ""
        vc.screenWinner = true
        self.pushVC(vc)
    }
 
}

// MARK: - Service Implementation
extension WinnerAllNewVC {
    func apiGetWinnerChallenges(loader:Bool){
        APIManager.shared.request(with: ClubEndPoint.getWinnerChallenge(pageNo: pageNo), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            self?.winnerCV.es.stopPullToRefresh()
            self?.winnerCV.switchRefreshFooter(to: .noMoreData)
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if let listArr = data.data?.winners{
                        
                        self?.countWinner = (data.data?.count as? Int ?? 0) +  (self?.countWinner ?? 0)
                        self?.pagination = false
                        
                        if self?.pageNo == 1{
                            self?.winnerChallenges.removeAll()
                            self?.winnerChallenges = listArr
                        }else{
                            if let listArr1 = self?.winnerChallenges{
                                self?.winnerChallenges = listArr1 + listArr
                            }
                        }
                        
                        self?.winnerCV.reloadData()
                        
                        if listArr.isEmpty{
                            self?.winnerCV.switchRefreshFooter(to: .noMoreData)
                        }else{
                            self?.winnerCV.switchRefreshFooter(to: .normal)
                        }
                        
                        if !listArr.isEmpty{
                            let footerRefreshView = Utility.GetRefreshFooterView()
                            if let cv = self?.winnerCV{
                                self?.winnerCV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                                    if self?.countWinner == Int(data.data?.count as? String ?? ""){
                                        self?.winnerCV.es.stopPullToRefresh()
                                        self?.winnerCV.switchRefreshFooter(to: .noMoreData)
                                        return
                                    }
                                    if listArr.count > 6{
                                        self?.pageNo += 1
                                        self?.pagination = true
                                        self?.apiGetWinnerChallenges(loader: false)
                                    }else{
                                        self?.winnerCV.es.stopPullToRefresh()
                                        self?.winnerCV.switchRefreshFooter(to: .noMoreData)
                                    }
                                }
                            }
                        }
                        
                    }
                    
                }
                break
            case.failure(let str, _):
                weakSelf.winnerCV.isHidden = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: loader)
        
    }
}
