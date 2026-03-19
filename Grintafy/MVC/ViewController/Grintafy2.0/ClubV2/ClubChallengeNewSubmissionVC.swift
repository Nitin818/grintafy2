//
//  ClubChallengeNewSubmissionVC.swift
//  Grintafy
//
//  Created by admin on 17/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubChallengeNewSubmissionVC: UIViewController {

    @IBOutlet weak var lblUserCount: UILabel!
    @IBOutlet weak var labelTimeLeft: UILabel!
    @IBOutlet weak var viewTimer: UIView!
    @IBOutlet weak var collectionViewPost: UICollectionView!
    @IBOutlet weak var buttonSubmit: UIButton!
    @IBOutlet weak var viewSubmit: UIView!
    @IBOutlet weak var tablewViewPlayerVote: UITableView!
    @IBOutlet weak var viewMainTimer: UIView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblResultTxt: UILabel!
    @IBOutlet weak var btnSubmitHeightConstraint: NSLayoutConstraint! //119
    
    var screenCheck = ""
    let clubPostIdentifier = "ClubChallengeVoteCVC"
    var cellWinnerIdentifier = "ChallengeWinnerTVC"
    var cellOtherPlayer = "ManOfTheMatchNewTableViewCell"
    var comeFrom: Comefrom?
    var pageNo = 1
    var arrayVideos: [Feeds]?
    var detailChallenge: ClubHomeDataModel?
    var arrayVideosList: [Feeds]?
    var screen:String? = nil
    var timeLeft : CLongLong?
    var seconds = 60
    var timer : Timer?
    var selectedVideoObject: Feeds?
    var voteSuccess: (()->Void)?
    var isExpired = false
    var submitClickedGallery :((ClubHomeDataModel)->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        if screenCheck == "winner"{
        collectionViewPost?.isHidden = true
        viewSubmit?.isHidden = true
        viewMainTimer?.isHidden = true
        tablewViewPlayerVote?.isHidden = false
        }
        
        registerCell()
        localizationSetup()
      //  viewHeader.isHidden = comeFrom == .clubChallengeDetail
        screen = comeFrom == .clubChallengeDetail ? nil : "forVote"
     //   buttonSubmit.isHidden = viewHeader.isHidden
        if comeFrom != .clubChallengeDetail {
           // viewTimer.isHidden = false
          //  getChallengeDetail()
        }else{
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
               // self.viewEmpty?.isHidden = true
            }
            
        }
        
        
        
    }
    
    @IBAction func actionSubmit(_ sender: UIButton) {
     //   videoVote()
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if let challengeDataa = detailChallenge{
            submitClickedGallery?(challengeDataa)
        }
        
        
     /*  if detailChallenge?.data?.challenge?.screen == "voting" {
           let vc = StoryboardScene.ClubV2.clubChallengeVoteVc.instantiate()
           vc.detailChallenge = detailChallenge
           vc.voteSuccess = { [weak self] in
               guard let weakSelf = self else {return}
               weakSelf.getChallengeDetail()
           }
           ez.topMostVC?.pushVC(vc)
         //  self.pushVC(vc)
       }else{
           if detailChallenge?.data?.challenge?.premium == true && !UserSingleton.shared.isGrintafyPlus{
               let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
               vc.popUpType = .grintafyPlusOrPremiumAccountAlert
               vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.tdcSubscribe
               ez.topMostVC?.present(vc, animated: false)
               return
           }
           let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
           vc.challengeObject = detailChallenge?.data?.challenge
           vc.comeFrom = .clubChallengeDetail
           vc.blockPostCreated = { [weak self] (isVideoUploaded) in
               guard let weakSelf = self else {return}
               weakSelf.getChallengeDetail()
              
           }
       
           ez.topMostVC?.pushVC(vc)
       }*/
    }

}

// MARK: - Custom Methods
extension ClubChallengeNewSubmissionVC {
    
    func registerCell() {
        collectionViewPost.register(UINib(nibName: clubPostIdentifier, bundle: nil), forCellWithReuseIdentifier: clubPostIdentifier)
        collectionViewPost.es.addPullToRefresh { [weak self] in
            self?.pageNo =  self?.comeFrom == .clubChallengeDetail ? 2 : 1
            self?.getChallengeDetail(isLoader: false)
           
        }
        
//        collectionViewPost.es.addInfiniteScrolling { [weak self] in
//            self?.pageNo += 1
//            self?.getChallengeDetail(isLoader: false)
//        }
        if screenCheck != "winner"{
            let footerRefreshView = Utility.GetRefreshFooterView()
            self.collectionViewPost.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                if let list = self?.arrayVideosList{
                    if list.isEmpty{
                        return
                    }
                }
                self?.pageNo += 1
                self?.getChallengeDetail(isLoader: false)
            }
        }
        
        tablewViewPlayerVote.register(UINib(nibName: cellWinnerIdentifier, bundle: nil), forCellReuseIdentifier: cellWinnerIdentifier)
        tablewViewPlayerVote.register(UINib(nibName: cellOtherPlayer, bundle: nil), forCellReuseIdentifier: cellOtherPlayer)
        tablewViewPlayerVote.estimatedRowHeight = 200
        tablewViewPlayerVote.rowHeight = UITableView.automaticDimension
        tablewViewPlayerVote.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getChallengeDetail(isLoader: false)
           
        }
        
       /* tablewViewPlayerVote.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getChallengeDetail(isLoader: false)
        }*/
        if screenCheck == "winner"{
            let footerRefreshView1 = Utility.GetRefreshFooterView()
            self.tablewViewPlayerVote.configRefreshFooter(with: footerRefreshView1, container: self) { [weak self] in
                if let list = self?.arrayVideosList{
                    if list.isEmpty{
                        return
                    }
                }
                self?.pageNo += 1
                self?.getChallengeDetail(isLoader: false)
            }
        }
        
    }
    
    func localizationSetup() {
        buttonSubmit.setTitle("buttonTitle.submit".localized, for: .normal)
       // labelSubmission.text = "clubChallengeDetail.submission".localized
        labelTimeLeft.text = "feed.timeleftvote".localized
 //       labelHeaderTitle.text = "clubChallengeDetail.voting".localized
        lblResultTxt?.text = "alert.noDataAvailable".localized
//        labelNoDataExpire?.text = "alert.noDataAvailable".localized
    }
    
    func reloadData() {
        if isExpired, detailChallenge?.data?.challenge?.screen == "voting" || detailChallenge?.data?.challenge?.screen == "voted" {
            tablewViewPlayerVote.isHidden = true
            collectionViewPost.isHidden = true
            buttonSubmit.isHidden = true
            viewNoData.isHidden = false
//            viewNoDataExpire.isHidden = false
            lblUserCount.text = "0"
            return
        }
        
//        tablewViewPlayerVote.isHidden = detailChallenge?.data?.challenge?.screen == "winner" || detailChallenge?.data?.challenge?.screen == "voted" ? false : true
      //  collectionViewPost.isHidden = !tablewViewPlayerVote.isHidden
        arrayVideos = detailChallenge?.data?.videos
        arrayVideosList = detailChallenge?.data?.videos
//
//        if arrayVideos?.count == 0 {
//            viewNoData?.isHidden = false
//        }
        
        lblUserCount.text = "\(detailChallenge?.data?.count as? CVarArg ?? "0")"
        viewTimer.isHidden = !(detailChallenge?.data?.challenge?.screen == "voting" || detailChallenge?.data?.challenge?.screen == "voted" || detailChallenge?.data?.challenge?.screen == "upcoming")
        
        if detailChallenge?.data?.challenge?.screen == "voted"{
            startLeftTimer()
        }
        
        if detailChallenge?.data?.challenge?.screen == "winner" || detailChallenge?.data?.challenge?.screen == "voted" {
            if screenCheck != "winner"{
                if arrayVideos?.count ?? 0 > 0 {
                    if  detailChallenge?.data?.challenge?.screen == "winner" || detailChallenge?.data?.challenge?.screen == "voted"{
                        buttonSubmit.isHidden = true
                        viewSubmit.isHidden = true
                        btnSubmitHeightConstraint?.constant = 0
                    }else{
//                        buttonSubmit.isHidden = false
//                        viewSubmit.isHidden = false
                        buttonSubmit.isHidden = true
                        viewSubmit.isHidden = true
                        btnSubmitHeightConstraint?.constant = 0//119
                    }
                    collectionViewPost.isHidden = false
                    
                    collectionViewPost.reloadData()
                }else{
                    viewNoData?.isHidden = false
                }
            }else{
                tablewViewPlayerVote.reloadData()
            }
        }
        else if detailChallenge?.data?.challenge?.screen == "voting" || detailChallenge?.data?.challenge?.screen == "upcoming"  {
            startLeftTimer()
            collectionViewPost.reloadData()
        } else {
            collectionViewPost.reloadData()
        }
        
       
    }
    
    func handleResponseData() {
        lblUserCount.text = "\(detailChallenge?.data?.count as? CVarArg ?? "0")"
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
        vc.hideHeaderSeperator = true
        vc.screen = detailChallenge?.data?.challenge?.screen
        vc.comeFrom = .clubChallengeDetails
        ez.topMostVC?.pushVC(vc)
    }
}

//MARK: - Timer logic
extension ClubChallengeNewSubmissionVC {
    
    func runTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer?.invalidate()
        } else {
            seconds -= 1
            let text = detailChallenge?.data?.challenge?.screen == "upcoming" ? "Time Left".localized + ":" : "Time Left".localized + ":"
          //  labelTimeLeft?.text = text + " " + Utility.shared.timeString(time: TimeInterval(seconds))
            
            let (days,hours,minute,second) = Utility.shared.timeStringfromDays2(time: TimeInterval(self.seconds))
            if days > 0 {
                labelTimeLeft?.text = text + " " +  String(format: "%02d",days) + " " + "days".localized + " : " + String(format: "%02d",hours) + " " + "hours".localized
            }else{
                if Int(Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(self.seconds)).0) ?? 0 > 0{
                    labelTimeLeft?.text = text + " " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(self.seconds)).0 + " " + "hours".localized +  " : " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(self.seconds)).1 + " " + "minutes".localized
                }else{
                    labelTimeLeft?.text = text + " " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(self.seconds)).1 + " " + "minutes".localized +  " : " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(self.seconds)).2 + " " + "seconds".localized
                   // labelTimeLeft?.text = text + " " + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1 + ":" + Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2
                }
            }
        }
    }
}

// MARK: - Service Implementation
extension ClubChallengeNewSubmissionVC {
    
    func getChallengeDetail(isLoader:Bool=true) {
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        
        var screenType:String? = nil
        
        if pageNo == 1{
//            if comeFrom != .clubChallengeDetail{
//                screenType = screen
//            }else{
                screenType = nil
          //  }
        }else{
//            if comeFrom != .clubChallengeDetail{
//                screenType = screen
//            }else{
                screenType =  detailChallenge?.data?.challenge?.screen
          //  }
        }
        
        APIManager.shared.request(with: ClubEndPoint.getClubChallengeDetail(pageNo: pageNo, challengeId: detailChallenge?.data?.challenge?._id,screen: screenType,deviceId: Utility.shared.guestLogin() ? uniqueDeviceId : nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
               
                guard let data = responseValue  as? ClubHomeDataModel else {
                    return
                }
                weakSelf.arrayVideosList = data.data?.videos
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
                
                if let list = data.data?.videos {
                    
                    if list.isEmpty{
                        weakSelf.tablewViewPlayerVote.switchRefreshFooter(to: .noMoreData)
                        weakSelf.collectionViewPost.switchRefreshFooter(to: .noMoreData)
                    }else{
                        weakSelf.tablewViewPlayerVote.switchRefreshFooter(to: .normal)
                        weakSelf.collectionViewPost.switchRefreshFooter(to: .normal)
                    }
                    
                    if !list.isEmpty{
                        if weakSelf.screenCheck == "winner"{
                            let footerRefreshView = Utility.GetRefreshFooterView()
                            weakSelf.tablewViewPlayerVote.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                                self?.pageNo += 1
                                //                            if self?.pageNo ?? 0 > 2{
                                //                                self?.tablewViewPlayerVote.es.stopPullToRefresh()
                                //                                self?.tablewViewPlayerVote.switchRefreshFooter(to: .noMoreData)
                                //                                return
                                // }
                                weakSelf.getChallengeDetail(isLoader: false)
                            }
                        }else{
                            let footerRefreshView = Utility.GetRefreshFooterView()
                            weakSelf.collectionViewPost.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                                if let list = self?.arrayVideosList{
                                    if list.isEmpty{
                                        return
                                    }
                                }
                                self?.pageNo += 1
                                weakSelf.getChallengeDetail(isLoader: false)
                            }
                        }
                    }
                }
                
              //  weakSelf.viewEmpty.isHidden = true
                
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

// MARK: - Collectionview Delegate and Datasources
extension ClubChallengeNewSubmissionVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayVideos?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubPostIdentifier, for: indexPath) as? ClubChallengeVoteCVC else {return UICollectionViewCell()}
        cell.comeFrom = .clubChallengeDetail
        cell.screen = "voting"//detailChallenge?.data?.challenge?.screen
        cell.object = arrayVideos?[indexPath.row]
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
      //  if comeFrom == .clubChallengeDetail {
            if let dataSource = self.arrayVideos {
                playVideo(object: dataSource[indexPath.row])
            }
       // } else {
            
           /* if let object = arrayVideos?[indexPath.row] {
                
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
                
            }*/
            
       // }
    }
}

// MARK: - Tableview Delegates and Datasource
extension ClubChallengeNewSubmissionVC: UITableViewDelegate, UITableViewDataSource {

        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            // Check if we need to show the special top cell
            if detailChallenge?.data?.challenge?.screen != "voted" {
                return (arrayVideos?.count ?? 0) + 1
            } else {
                return arrayVideos?.count ?? 0
            }
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

            let isExtraCell = detailChallenge?.data?.challenge?.screen != "voted"

            if isExtraCell && indexPath.row == 0 {
                // First special winner cell
                guard let cell = tableView.dequeueReusableCell(withIdentifier: cellWinnerIdentifier, for: indexPath) as? ChallengeWinnerTVC else {
                    return UITableViewCell()
                }

                cell.challengeObject = detailChallenge?.data?.challenge
                cell.object = arrayVideos?.first

                cell.watchVideoCallback = { [weak self] in
                    if let dataSource = self?.arrayVideos, !dataSource.isEmpty {
                        self?.playVideo(object: dataSource[0])
                    }
                }

                return cell
            } else {
                // Other player cells
                guard let cell = tableView.dequeueReusableCell(withIdentifier: cellOtherPlayer, for: indexPath) as? ManOfTheMatchNewTableViewCell else {
                    return UITableViewCell()
                }

                let modelIndex = isExtraCell ? indexPath.row - 1 : indexPath.row

                if let videos = arrayVideos, modelIndex >= 0 && modelIndex < videos.count {
                    if let challenge = detailChallenge?.data?.challenge {
                        cell.configureChallengePlayerCell(model: videos[modelIndex], indexPath: indexPath, challengeObject: challenge)
                    }
                }

                return cell
            }
        }

        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            // Optional: handle row selection if needed
        }
    /*func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if detailChallenge?.data?.challenge?.screen != "voted"{
            if let count = arrayVideos?.count{
                return count + 1
            }
        }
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
                if detailChallenge?.data?.challenge?._id != nil || detailChallenge?.data?.challenge?._id != "" {
                    cell.configureChallengePlayerCell(model: arrayVideos?[indexPath.row - 1], indexPath: indexPath, challengeObject: detailChallenge?.data?.challenge)
                }
            }
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }*/
}
