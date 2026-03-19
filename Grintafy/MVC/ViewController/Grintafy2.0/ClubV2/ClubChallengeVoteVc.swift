//
//  ClubChallengeVoteVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import EZSwiftExtensions

class ClubChallengeVoteVc: UIViewController {
    // MARK: - Outlets
    @IBOutlet weak var buttonSubmit: UIButton!
    @IBOutlet weak var labelSubmission: UILabel!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var labelTimeLeft: UILabel!
    @IBOutlet weak var collectionViewPost: UICollectionView!
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var labelSubmissionCount: UILabel!
    @IBOutlet weak var stackTC: NSLayoutConstraint!
    @IBOutlet weak var viewTimer: UIView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var tablewViewPlayerVote: UITableView!
    @IBOutlet weak var lblResultTxt: UILabel!
    
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var viewEmpty: UIView!
    @IBOutlet weak var labelNoDataExpire: UILabel!
    @IBOutlet weak var viewNoDataExpire: UIView!
    // MARK: - Properties
    let clubPostIdentifier = "ClubChallengeVoteCVC"
    var cellWinnerIdentifier = "ChallengeWinnerTVC"
    var cellOtherPlayer = "ManOfTheMatchNewTableViewCell"
    var comeFrom: Comefrom?
    var pageNo = 1
    var arrayVideos: [Feeds]?
    var detailChallenge: ClubHomeDataModel?
    var screen:String? = nil
    var timeLeft : CLongLong?
    var seconds = 60
    var timer : Timer?
    var selectedVideoObject: Feeds?
    var voteSuccess: (()->Void)?
    var isExpired = false

    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerCell()
        localizationSetup()
        viewHeader.isHidden = comeFrom == .clubChallengeDetail
        screen = comeFrom == .clubChallengeDetail ? nil : "forVote"
        buttonSubmit.isHidden = viewHeader.isHidden
//        stackTC.constant = comeFrom == .clubChallengeDetail ? -10 : 0
        if comeFrom != .clubChallengeDetail {
            viewTimer.isHidden = false
            getChallengeDetail()
        }else{
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                self.viewEmpty?.isHidden = true
            }
            
        }
    }

}

// MARK: - Action
extension ClubChallengeVoteVc {
    
    @IBAction func actionBack(_ sender: UIButton) {
        timer?.invalidate()
        popVC()
    }
    
    @IBAction func actionSubmit(_ sender: UIButton) {
        videoVote()
    }

}

// MARK: - Custom Methods
extension ClubChallengeVoteVc {
    
    func registerCell() {
        collectionViewPost.register(UINib(nibName: clubPostIdentifier, bundle: nil), forCellWithReuseIdentifier: clubPostIdentifier)
        collectionViewPost.es.addPullToRefresh { [weak self] in
            self?.pageNo =  self?.comeFrom == .clubChallengeDetail ? 2 : 1
            self?.getChallengeDetail(isLoader: false)
           
        }
        
        collectionViewPost.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getChallengeDetail(isLoader: false)
        }
        
        tablewViewPlayerVote.register(UINib(nibName: cellWinnerIdentifier, bundle: nil), forCellReuseIdentifier: cellWinnerIdentifier)
        tablewViewPlayerVote.register(UINib(nibName: cellOtherPlayer, bundle: nil), forCellReuseIdentifier: cellOtherPlayer)
        tablewViewPlayerVote.estimatedRowHeight = 200
        tablewViewPlayerVote.rowHeight = UITableView.automaticDimension
        tablewViewPlayerVote.es.addPullToRefresh { [weak self] in
            self?.pageNo =  self?.comeFrom == .clubChallengeDetail ? 2 : 1
            self?.getChallengeDetail(isLoader: false)
           
        }
        
        tablewViewPlayerVote.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getChallengeDetail(isLoader: false)
        }
    }
    
    func localizationSetup() {
        buttonSubmit.setTitle("buttonTitle.submit".localized, for: .normal)
        labelSubmission.text = "clubChallengeDetail.submission".localized
        labelTimeLeft.text = "feed.timeleftvote".localized
        labelHeaderTitle.text = "clubChallengeDetail.voting".localized
        lblResultTxt?.text = "alert.noDataAvailable".localized
        labelNoDataExpire?.text = "alert.noDataAvailable".localized
        if L102Language.isRTL{
            btnBck.transform = CGAffineTransform(scaleX: -1, y: 1)
        }

    }
    
    func reloadData() {
        if isExpired, detailChallenge?.data?.challenge?.screen == "voting" || detailChallenge?.data?.challenge?.screen == "voted" {
            tablewViewPlayerVote.isHidden = true
            collectionViewPost.isHidden = true
            buttonSubmit.isHidden = true
            viewNoData.isHidden = true
            viewNoDataExpire.isHidden = false
            labelSubmissionCount.text = "0"
            return
        }
        
        tablewViewPlayerVote.isHidden = detailChallenge?.data?.challenge?.screen == "winner" || detailChallenge?.data?.challenge?.screen == "voted" ? false : true
        collectionViewPost.isHidden = !tablewViewPlayerVote.isHidden
        arrayVideos = detailChallenge?.data?.videos
        labelSubmissionCount.text = "\(detailChallenge?.data?.count as? CVarArg ?? "0")"
        viewTimer.isHidden = !(detailChallenge?.data?.challenge?.screen == "voting" || detailChallenge?.data?.challenge?.screen == "upcoming")
      
        if detailChallenge?.data?.challenge?.screen == "winner" || detailChallenge?.data?.challenge?.screen == "voted" {
            tablewViewPlayerVote.reloadData()
        }
        else if detailChallenge?.data?.challenge?.screen == "voting" || detailChallenge?.data?.challenge?.screen == "upcoming"  {
            startLeftTimer()
            collectionViewPost.reloadData()
        } else {
            collectionViewPost.reloadData()
        }
        
       
    }
    
    func handleResponseData() {
        labelSubmissionCount.text = "\(detailChallenge?.data?.count as? CVarArg ?? "0")"
        startLeftTimer()
        handleSubmitButton(isEnable: false)
    }
    
    func handleSubmitButton(isEnable:Bool) {
        buttonSubmit.backgroundColor = isEnable ? UIColor.colorLightGreen : UIColor.appColorB3B3B3
        buttonSubmit.isEnabled = isEnable
        
    }
    
    func startLeftTimer() {
        self.timeLeft  = CLongLong(Date().millisecondsSince1970/1000 ) -  abs(CLongLong(detailChallenge?.data?.challenge?.timer ?? 0))
        self.seconds = CLong((detailChallenge?.data?.challenge?.timer ?? 0)) / 1000 //- NSTimeZone.local.secondsFromGMT()
        self.runTimer()
    }
    
    func playVideo(object:Feeds) {
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = [object]
        vc.selectedIndex = 0
        vc.screen = detailChallenge?.data?.challenge?.screen
        vc.comeFrom = .clubChallengeDetails
        ez.topMostVC?.pushVC(vc)
    }
}

//MARK: - Timer logic
extension ClubChallengeVoteVc {
    
    func runTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer?.invalidate()
        } else {
            seconds -= 1
            let text = detailChallenge?.data?.challenge?.screen == "upcoming" ? "feed.timeleftchallenge".localized : "feed.timeleftvote".localized
            labelTimeLeft?.text = text + " " + Utility.shared.timeString(time: TimeInterval(seconds))
        }
    }
}
// MARK: - Collectionview Delegate and Datasources
extension ClubChallengeVoteVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayVideos?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubPostIdentifier, for: indexPath) as? ClubChallengeVoteCVC else {return UICollectionViewCell()}
        cell.comeFrom = comeFrom
        cell.screen = detailChallenge?.data?.challenge?.screen
        if arrayVideos?.count ?? 0 > 0{
            cell.object = arrayVideos?[indexPath.row]
        }
        cell.playVideo = { [weak self]  in
            if let dataSource = self?.arrayVideos {
                self?.playVideo(object: dataSource[indexPath.row])
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth/2, height: 250)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if comeFrom == .clubChallengeDetail {
            if let dataSource = self.arrayVideos {
                playVideo(object: dataSource[indexPath.row])
            }
        } else {
            
            if let object = arrayVideos?[indexPath.row] {
                
                for i in 0..<(arrayVideos?.count ?? 0) {
                    if let restobject = arrayVideos?[i] {
                        if object._id == restobject._id {
                            restobject.clubChallengeSubmitVideo = object.clubChallengeSubmitVideo == 1 ? 0 : 1
                            handleSubmitButton(isEnable: restobject.clubChallengeSubmitVideo == 1)
                            selectedVideoObject = restobject.clubChallengeSubmitVideo == 1 ? object : nil
                        } else {
                            restobject.clubChallengeSubmitVideo = 0
                        }
                        arrayVideos?[i] = restobject
                    }
                }
               
                collectionViewPost.reloadData()
                
            }
            
        }
    }
}

// MARK: - Tableview Delegates and Datasource
extension ClubChallengeVoteVc: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayVideos?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if detailChallenge?.data?.challenge?.screen != "voted", indexPath.row == 0 {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: cellWinnerIdentifier, for: indexPath) as? ChallengeWinnerTVC else {return UITableViewCell()}
            cell.challengeObject = detailChallenge?.data?.challenge
            cell.object = arrayVideos?[indexPath.row]
            cell.watchVideoCallback = { [weak self] in
                if let dataSource = self?.arrayVideos {
                    self?.playVideo(object: dataSource[indexPath.row])
                }
            }
            return cell
        } else {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: cellOtherPlayer, for: indexPath) as? ManOfTheMatchNewTableViewCell else {return UITableViewCell()}
            if arrayVideos?.count ?? 0 > 0 {
                cell.configureChallengePlayerCell(model: arrayVideos?[indexPath.row], indexPath: indexPath, challengeObject: detailChallenge?.data?.challenge)
            }
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
}


// MARK: - Service Implementation
extension ClubChallengeVoteVc {
    
    func getChallengeDetail(isLoader:Bool=true) {
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        
        var screenType:String? = nil
        
        if pageNo == 1{
            if comeFrom != .clubChallengeDetail{
                screenType = screen
            }else{
                screenType = nil
            }
        }else{
            if comeFrom != .clubChallengeDetail{
                screenType = screen
            }else{
                screenType =  detailChallenge?.data?.challenge?.screen
            }
        }
        
        APIManager.shared.request(with: ClubEndPoint.getClubChallengeDetail(pageNo: pageNo, challengeId: detailChallenge?.data?.challenge?._id,screen: screenType,deviceId: Utility.shared.guestLogin() ? uniqueDeviceId : nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
               
                guard let data = responseValue  as? ClubHomeDataModel else {
                    return
                }
                if weakSelf.pageNo == 1 {
                    weakSelf.arrayVideos = data.data?.videos
                    weakSelf.detailChallenge = data
                    weakSelf.handleResponseData()
                } else {
                    data.data?.videos?.forEach({ detail in
                        weakSelf.arrayVideos?.append(detail)
                    })
                }
                weakSelf.collectionViewPost.reloadData()
                weakSelf.tablewViewPlayerVote.reloadData()
                
                if weakSelf.arrayVideos?.count == 0 {
                    weakSelf.viewNoData?.isHidden = false
                }else{
                    weakSelf.viewNoData?.isHidden = true
                }
                
                weakSelf.viewEmpty.isHidden = true
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
          
            weakSelf.collectionViewPost.es.stopPullToRefresh()
            weakSelf.collectionViewPost.es.stopLoadingMore()
            weakSelf.tablewViewPlayerVote.es.stopPullToRefresh()
            weakSelf.tablewViewPlayerVote.es.stopLoadingMore()
        
        }, loader: isLoader)
    }
    
    func videoVote(isLoader:Bool=true) {
        let uniqueDeviceId = UIDevice.current.getUUID()
        APIManager.shared.request(with: ClubEndPoint.clubChallengeVote(feedId: selectedVideoObject?._id, challengeId: detailChallenge?.data?.challenge?._id,deviceId: Utility.shared.guestLogin() ? uniqueDeviceId : nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(_): 
                
                weakSelf.voteSuccess?()
                weakSelf.popVC()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
          
            weakSelf.collectionViewPost.es.stopPullToRefresh()
            weakSelf.collectionViewPost.es.stopLoadingMore()
        
        }, loader: isLoader)
    }
}
