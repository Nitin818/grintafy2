//
//  VotesChallengeListViewController.swift
//  Grintafy
//
//  Created by admin on 23/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class VotesChallengeListViewController: ChallengeListViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    
    override func didTapCategorySelection(indexPath: IndexPath) {
        
        ActionCategorySelection(indexPath:indexPath,isRedirectionAnimated: true)
        
    }
    
    private func ActionCategorySelection(indexPath: IndexPath,isRedirectionAnimated:Bool = true){
        
        if let category = (self.challengeTableDataSource?.items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row]{
            
            let isChallengeEnded = ^(self.challengeTableDataSource?.items?[indexPath.section] as? WeekChallengeData)?.timeLeft <= 0
       
            if (^category.feedForVote == 0 && isChallengeEnded == false){
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "No videos added to vote".localized, type: .info)
                return
            }else if (^category.feedForVote == 0 && isChallengeEnded){
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Voting is Ended".localized, type: .info)
                return
            }
            
            if (^category.isVoted || isChallengeEnded){
                
                apiGetChallengeVideos(pageNo: 1, categoryId: category._id) { (challengeFeed) in
                    
                    let vc = StoryboardScene.Challenge.challengeResultViewController.instantiate()
                    vc.challenge = self.challenge
                    vc.category = category
                    vc.isFromChallengeResult = true
                    vc.isResultDeclared = isChallengeEnded
                    vc.isFromChallengeResult = true
                    vc.data = challengeFeed
                    vc.isCameDirectFromVote = isRedirectionAnimated == false
                    self.navigationController?.pushViewController(vc, animated: isRedirectionAnimated)
                    
                }
               
            }else{
                
                let vc = StoryboardScene.Challenge.challengeVotingViewController.instantiate()
                
                vc.challenge = self.challenge
                vc.category = (self.challengeTableDataSource?.items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row]
                vc.indexPath = indexPath
                vc.delegate = self
                vc.presentFrom = self
                self.pushVC(vc)
                
            }
            
        }
        
    }
    
    func apiGetChallengeVideos(pageNo: Int,categoryId:String?,completion:@escaping (ChallengeFeed)->()) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getFeedForVote(challengeId: challenge?._id, categoryId: categoryId, pageNo: pageNo, forVote: nil), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeFeed else {
                    return
                }
                
                completion(responses)
                
            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    override func getHeaderView(section: Int) -> UIView? {
        
        guard let headerView = self.tableView.dequeueReusableHeaderFooterView(withIdentifier: "ChallengeHeaderView") as? ChallengeHeaderView else {
            fatalError()
        }
        
        headerView.configureHeaderData(data: self.challengeTableDataSource?.items?[section],isVoting: true)
        
        return headerView
    }
}

extension VotesChallengeListViewController:ChallengeVotingViewControllerDelegate{
    
    func ChallengeVotingViewController(didVoted: Bool,indexPath:IndexPath?) {
        
        if let indexPath = indexPath{
            
            ActionCategorySelection(indexPath:indexPath,isRedirectionAnimated: false)
            
            
            
        }
        
    }
    
}
