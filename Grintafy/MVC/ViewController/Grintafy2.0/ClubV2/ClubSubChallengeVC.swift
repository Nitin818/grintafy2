//
//  ClubSubChallengeVC.swift
//  Grintafy
//
//  Created by admin on 17/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class ClubSubChallengeVC: UIViewController {

    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var subClubCV: UICollectionView!
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var viewTopBG: UIView!
    @IBOutlet weak var viewInner: UIView!
    
    let clubChallengeIdentifier = "ClubChallengesCVC"
    let clubExpireChallengeIdentifier = "ExpiredChallengeCVCell"
    let clubSubChallengeHeaderIdentifier = "ClubSubChallengeHeaderCVCell"
    var clubHomeModel: ClubHomeModel?
    var challengeId = ""
    var challenges : [ChallengeModel]?
    var isExpired = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerCell()
        apiGetSubChallenge()
    }
    
    func registerCell(){
        subClubCV.register(UINib(nibName: clubSubChallengeHeaderIdentifier, bundle: nil), forCellWithReuseIdentifier: clubSubChallengeHeaderIdentifier)
        subClubCV.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
        subClubCV.register(UINib(nibName: clubExpireChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubExpireChallengeIdentifier)
        subClubCV.delegate = self
        subClubCV.dataSource = self
        if L102Language.isRTL{
            subClubCV.semanticContentAttribute = .forceRightToLeft
            btnBck.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        subClubCV.reloadData()
        lblHeaderTitle?.text = "clubChallenge.challengeDetail".localized;
 /*       if challenges?.count ?? 0 > 0{
//            viewPlaceholder?.isHidden = true
//            liveChallengeCV?.isHidden = false
//            if L102Language.isRTL{
//                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
//                    let indexPath = IndexPath(item: 0, section: 0)
//                    liveChallengeCV.scrollToItem(at: indexPath, at: .left, animated: false)
//                }
//         
//            }
        }else{
//            viewPlaceholder?.isHidden = false
//            liveChallengeCV?.isHidden = true
        }*/
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func shareClicked(_ sender: UIButton) {
        self.CreateBranchIOLink(type: DeeplinkType.CLUB_CHALLENGE_DETAIL_MAIN.rawValue , id : challengeId, txt: getChallengeDetailShareText())
    }
}

// MARK: - Collectionview Delegate and Datasources
extension ClubSubChallengeVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section == 0{
            return 1
        }
        return challenges?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if indexPath.section == 0{
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubSubChallengeHeaderIdentifier, for: indexPath) as? ClubSubChallengeHeaderCVCell else {return UICollectionViewCell()}
            cell.object = clubHomeModel
            return cell
        }
        
        if challenges?.count ?? 0 > 0 {
            if challenges?[indexPath.item].screen == "winner"{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubExpireChallengeIdentifier, for: indexPath) as? ExpiredChallengeCVCell else {return UICollectionViewCell()}
                  cell.object = challenges?[indexPath.row]
                return cell
            }else{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengesCVC else {return UICollectionViewCell()}
               //   cell.viewSubmissionVoting.isHidden = challengeType == "past"
                  cell.comeFrom = ""
                  cell.object = challenges?[indexPath.row]
                cell.updateTimerCallBack = { [weak self] seconds in
                    guard let weakSelf = self else{return}
                      weakSelf.challenges?[indexPath.row].seconds = seconds
                }
                return cell
            }
        }
        return UICollectionViewCell()
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
        cellWidth = self.view.frame.size.width - 51
        if indexPath.section == 0{
            return CGSize(width: self.view.frame.size.width, height: 348)
        }
        return CGSize(width: cellWidth, height: 140)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        if section == 0{
            return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        }
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
     /*   let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
        vc.challengeId = challenges?[indexPath.row]._id
        ez.topMostVC?.pushVC(vc)*/
        if indexPath.section != 0{
            
            if challenges?.count ?? 0 > 0 {
                let vc = StoryboardScene.ClubV2.clubChallengeSubmissionMXVC.instantiate()
                vc.isExpired = isExpired
                vc.challengeId = challenges?[indexPath.row]._id ?? ""
                if challenges?[indexPath.item].screen == "winner"{
                    vc.screenWinner = true
                }
                self.pushVC(vc)
                
               /* let vc = StoryboardScene.ClubV2.clubChallengeWinnerSubmissionVC.instantiate()
                vc.isExpired = isExpired
                vc.challengeId = challenges?[indexPath.row]._id ?? ""
                if challenges?[indexPath.item].screen == "winner"{
                    vc.screenWinner = true
                }
                self.pushVC(vc)*/
            }
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
            print("scrollview content y",scrollView.contentOffset.y)

            if scrollView.contentOffset.y > -5 {
                viewInner?.alpha = 1
                viewTopBG?.alpha = 1
            }else{
                viewInner?.alpha = 0
                viewTopBG?.alpha = 0
            }
    }
}

// MARK: - Service Implementation
extension ClubSubChallengeVC {
    func apiGetSubChallenge(){
        APIManager.shared.request(with: ClubEndPoint.getClubSubChallenge(challengeId: challengeId), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    weakSelf.clubHomeModel = data.data
                    if let challenges = data.data?.challenges {
                        let updateCallenges  = challenges
                        for i in 0..<updateCallenges.count {
                            let object =  updateCallenges[i]
                            let seconds = CLong((object.timer ?? 0)) / 1000
                            updateCallenges[i].seconds = seconds
                        }
                        data.data?.challenges = updateCallenges
                    }
                    
                    weakSelf.challenges = data.data?.challenges

                    
//                    weakSelf.labelNoDataFound.isHidden = true
//                    weakSelf.clubChallengeTV.isHidden = false
                      weakSelf.subClubCV.reloadData()
                }
                break
            case.failure(let str, _):
//                weakSelf.labelNoDataFound.isHidden = false
//                weakSelf.clubChallengeTV.isHidden = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
}
