//
//  PredictionMatchVC.swift
//  Grintafy
//
//  Created by admin on 15/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class PredictionMatchVC: UIViewController {
    
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var imgViewProfile: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewClubProfile: UIImageView!//GrintafyPlayerCardImageView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet var btnCollectionSegments: [UIButton]!
    @IBOutlet weak var imgViewNotificationDot: UIImageView!
    @IBOutlet weak var viewTopConstraint: NSLayoutConstraint! //-7
    @IBOutlet weak var leagueListCV: UICollectionView!
    @IBOutlet weak var imgTopBg: UIImageView!
    
    
    var pageNo:Int = 1
    var point : CGPoint?
    var segmentedViewController = SJSegmentedViewController()
    var selectedSegment  : SJSegmentTab?
    var predictionMatchInnerVC : PredictionsMatchesInnerVC?
    var leaderBoardVC  : LeaderboardInnerVC?
    var openNotification = false
    var selectedTeamId = ""
    var leagueID:String?
    var deeplinkLeagueID:String?
    var leaguesArr = [PredictionLeagueData]()
    var clouserLeagueId :((String?)->())?
    var leaguesListArr = [Team2]()
    var roundNoti:Int?
    var notificationNoti:Bool?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        
     //   if DeviceInfo.isProMaxDevice() {
        if UIScreen.main.nativeBounds.height >= 2796 {
            viewTopConstraint.constant = -7
        }
        
        if openNotification == true{
            let vc = PredictionMatchNotificationVC()
            vc.modalPresentationStyle = .overFullScreen
            vc.clouserUpdateDot = {
                self.imgViewNotificationDot?.isHidden = true
            }
            self.pushVC(vc)
        }
        if L102Language.isRTL {
            btnBck?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            imgTopBg?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        setUpPagination()
        initialSetup()
      //  getMatches()
        if leagueID == nil{
            getLeagueApi()
        }else{
            if deeplinkLeagueID != nil{
                leagueID = deeplinkLeagueID
            }
            self.predictionMatchInnerVC?.selectedLeagueId = leagueID
            self.leaderBoardVC?.selectedLeagueID = leagueID
            self.leaderBoardVC?.getLeaderBoardApi(type:  self.leaderBoardVC?.type ?? "saudi", subType:  self.leaderBoardVC?.subType ?? "overall", round: nil, selectedLeagueID: leagueID)
            getMatches()
        }
    }
    
    func registerCell(){
        leagueListCV.register(UINib(nibName: "LeagueListCVCell", bundle: nil), forCellWithReuseIdentifier: "LeagueListCVCell")
        leagueListCV.delegate = self
        leagueListCV.dataSource = self
        
    }
    
    //MARK: IBActions
    @IBAction func bckClicked(_ sender: UIButton) {
        if leagueID != nil{
            clouserLeagueId?(leagueID)
        }
        self.popVC()
    }
    
    @IBAction func infoClicked(_ sender: UIButton) {
        DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
            let vc = InfoPredictionVC()
            vc.modalPresentationStyle = .overFullScreen
            self.presentVC(vc)
        })
    }
    
    @IBAction func notificationClicked(_ sender: UIButton) {
        let vc = PredictionMatchNotificationVC()
        vc.modalPresentationStyle = .overFullScreen
        vc.clouserBackUpdate = {[self] round,leagueIDD in
            let vc = self.segmentedViewController.segmentControllers[0]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:0)
            self.segmentedViewController.setSelectedSegmentAt(0, animated: true)
            self.predictionMatchInnerVC?.btnSegmentCollection[0].isSelected = true
            self.predictionMatchInnerVC?.segmentClicked(UIButton())
            predictionMatchInnerVC?.selectedItem = round
            predictionMatchInnerVC?.roundCV?.reloadData()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                let indexPath = IndexPath(item: round, section: 0)
                self.predictionMatchInnerVC?.roundCV.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
            }
//            predictionMatchInnerVC?.getRoundMatches(round: round, selectedLeagueId: leagueIDD)

            if leagueIDD != leagueID{
                self.predictionMatchInnerVC?.selectedLeagueId = leagueIDD
                self.leagueID = leagueIDD
                self.leaderBoardVC?.selectedLeagueID = leagueIDD
                self.leaderBoardVC?.pageNo = 1
                self.leaderBoardVC?.getLeaderBoardApi(type:  self.leaderBoardVC?.type ?? "saudi", subType:  self.leaderBoardVC?.subType ?? "overall", round: nil, selectedLeagueID: leagueIDD)
                self.roundNoti = round
                self.notificationNoti = true
                self.getMatches()
            }else{
                predictionMatchInnerVC?.getRoundMatches(round: round, selectedLeagueId: leagueIDD)
            }
        }
        
        vc.selectedLeagueID = leagueID
        
        vc.clouserUpdateDot = {
            self.imgViewNotificationDot?.isHidden = true
        }
        self.pushVC(vc)
    }
    
    @IBAction func actionSelectSegment(_ sender: UIButton) {
        
        segmentedViewController.setSelectedSegmentAt(sender.tag, animated: true) //L102Language.isRTL ? segmentedViewController.segments.count - 1 - sender.tag : sender.tag, animated: true)
    }
    
    //MARK: - Select Segment Title Action
    func moveSegment(_ sender: UIButton) {
        
        var count = 0
       /* btnCollectionSegments.forEach { (button) in
            
            if count != sender.tag {
                
                button.setTitleColor(UIColor(hexString: "#CCCCCC"), for: .normal)
                
            }
            
            count += 1
        }
        
        btnCollectionSegments[sender.tag].setTitleColor(UIColor.white, for: .normal)*/
        scrollViewAnimate(sender)
    }
    
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        UIView.animate(withDuration: 0.25) {
            
            let btn = self.btnCollectionSegments[sender.tag]
 
            UIView.animate(withDuration: 0.25) { [weak self] in
                self?.point = self?.viewSlider?.center
                self?.point?.x = (btn.center.x)
                self?.viewSlider?.center = (self?.point!)!
            }
            self.viewSlider?.layoutIfNeeded()
            
        }
    }
    
    //MARK:- Setup SJSegmentedScrollView
    func setUpPagination() {
        
        predictionMatchInnerVC = PredictionsMatchesInnerVC()
        leaderBoardVC    = LeaderboardInnerVC()
        
       // predictionMatchInnerVC?.delegate = self
      //  leaderBoardVC?.delegate = self
        
        guard let  predictionVC = predictionMatchInnerVC , let lastGameVC = leaderBoardVC else {return}
        
        segmentedViewController.segmentControllers = [predictionVC, lastGameVC]
        
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        
        segmentedViewController.delegate = self
        segmentedViewController.view.backgroundColor = UIColor.clear
        segmentedViewController.segmentedScrollView.backgroundColor = UIColor.clear

        containerView.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = containerView.bounds
    }
    
    func initialSetup() {
        
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(predictionMatchInnerVC!, segment: segmentedViewController.segments[1], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(3 , animated: true)//todo sj
        } else {
            
            segmentedViewController.delegate?.didMoveToPage!(predictionMatchInnerVC!, segment: segmentedViewController.segments[0], index: 0)
            //        segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
        }
        
        imgViewClubProfile?.addTapGesture { [weak self] (gesture) in
            
            
            if UserSingleton.shared.isGrintafyPlus == false{
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.clubPrediction
                ez.topMostVC?.present(vc, animated: false)
                return
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
                let vc = PredictionMatchSelectClubVC()
                if let teamss = self?.predictionMatchInnerVC?.teams{
                    vc.teams = teamss
                }
                vc.selectedLeagueId = self?.leagueID
                vc.modalPresentationStyle = .overFullScreen
                vc.clouserUpdateClubImage = {[self] img,id in
                    self?.selectedTeamId = id
                    self?.imgViewClubProfile?.loadImageWithUrl(with: URL(string: img))
                    self?.predictionMatchInnerVC?.selectedTeamId = id
                    self?.predictionMatchInnerVC?.standingTV.reloadData()
                }
                self?.presentVC(vc)
            })
        }
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension PredictionMatchVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       return max(leaguesListArr.count - 1, 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LeagueListCVCell", for: indexPath) as? LeagueListCVCell else {return UICollectionViewCell()}
     
        let realIndex = indexPath.row + 1   // skip item at index 0
        
        if let leagueImage = leaguesListArr[realIndex].image{
            cell.leagueListImgView?.loadImageWithUrl(with: URL(string: leagueImage))
        }
        
        let teamID = leaguesListArr[realIndex].teamId
        if teamID == nil{
            cell.leagueListImgView.alpha = 0.5
            cell.leagueCircleImView.alpha = 0.5
        }else{
            cell.leagueListImgView.alpha = 1
            cell.leagueCircleImView.alpha = 1
        }
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 30, height: 30)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        
     /*   if UserSingleton.shared.isGrintafyPlus == false{
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.clubPrediction
            ez.topMostVC?.present(vc, animated: false)
            return
        }*/
        
        let realIndex = indexPath.row + 1   // skip item at index 0
        let teamID = leaguesListArr[realIndex].teamId
        
        if teamID == nil{
            getleagueClubTeams(leagueIDD: leaguesListArr[realIndex].id)
        }else{
            self.predictionMatchInnerVC?.selectedLeagueId = leaguesListArr[realIndex].id
            self.leagueID = leaguesListArr[realIndex].id
            self.leaderBoardVC?.pageNo = 1
            self.leaderBoardVC?.selectedLeagueID = leaguesListArr[realIndex].id
            self.leaderBoardVC?.getLeaderBoardApi(type:  self.leaderBoardVC?.type ?? "saudi", subType:  self.leaderBoardVC?.subType ?? "overall", round: nil, selectedLeagueID: leaguesListArr[realIndex].id)
            self.getMatches()
        }
    }
}

extension PredictionMatchVC{
    func getMatches(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getMatchesPredictions(round: roundNoti, leagueId: leagueID, notification: notificationNoti), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
              //  self?.successStoreCV.es.stopPullToRefresh()
                guard let matchData = responseValue as? MatchesPredictionModel, let list = matchData.data?.teams else {
                    return
                }
                print(list.count)
                
                if let userdata = matchData.data?.userData{
                    
                    self?.imgViewProfile?.data = userdata
                    if let img = userdata.profilePicURL?.thumbnail {
                        self?.imgViewProfile?.updateProfileImage(img)
                    } else {
                        self?.imgViewProfile?.image = ^userdata.profilePicURL?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                    }
                 
                    self?.imgViewProfile?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

                   
                    
                    self?.imgViewProfile?.shield = ^userdata.profilePicURL?.shield
                    self?.imgViewProfile?.isFemale = ^userdata.profilePicURL?.isFemale
                    
//                    
//                    self?.imgViewProfile?.loadImageWithUrl(with: URL(string: userdata.profilePicURL?.thumbnail ?? ""))
                }
                
                self?.predictionMatchInnerVC?.matchPredictionDataArr = matchData.data
               // self?.predictionMatchInnerVC?.copyMatchPredictionDataArr = matchData.data
                
                if let json = matchData.data?.toJSONString(),
                   let copyData = MatchesPredictionData(JSONString: json) {
                    self?.predictionMatchInnerVC?.copyMatchPredictionDataArr = copyData
                }
                
                if matchData.data?.notificationDot == true{
                    self?.imgViewNotificationDot?.isHidden = false
                }
                
                self?.predictionMatchInnerVC?.matchTV?.reloadData()
                self?.predictionMatchInnerVC?.selectedItem = (matchData.data?.activeRound ?? 0) - 1
                self?.predictionMatchInnerVC?.activeRound = matchData.data?.activeRound
                self?.predictionMatchInnerVC?.defaultActiveRound = (matchData.data?.activeRound ?? 0) - 1
                self?.predictionMatchInnerVC?.roundSelected =  matchData.data?.activeRound ?? 0
                
              //  self?.predictionMatchInnerVC?.roundDigitArr = Array(1...(matchData.data?.totalRounds ?? 0))//Array(1...34)
                
//                if let total = matchData.data?.totalRounds, total > 0 {
//                    self?.predictionMatchInnerVC?.roundDigitArr = Array(1...total)
//                } else {
//                    self?.predictionMatchInnerVC?.roundDigitArr = []
//                }
                
                let total = max(matchData.data?.totalRounds ?? 0, 1)
                self?.predictionMatchInnerVC?.roundDigitArr = Array(1...total)

                self?.leaderBoardVC?.saveActiveRound = matchData.data?.activeRound
                self?.predictionMatchInnerVC?.roundCV?.reloadData()
                let indexPath = IndexPath(item: (matchData.data?.activeRound ?? 0) - 1, section: 0) // replace 5 with your target item
                self?.predictionMatchInnerVC?.roundCV?.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: false)
                
                if let teamss = matchData.data?.teams{
                    self?.predictionMatchInnerVC?.teams = teamss
                    self?.predictionMatchInnerVC?.standingTV?.reloadData()
                }
                
//                if let teamClubImg = matchData.data?.userData?.favSplTeam{
//                    self?.predictionMatchInnerVC?.selectedTeamId = teamClubImg.teamId ?? 0
//                    self?.predictionMatchInnerVC?.standingTV.reloadData()
//                    self?.imgViewClubProfile?.loadImageWithUrl(with: URL(string: teamClubImg.image ?? ""))
//                }
                
                
                if let teamClubImg = matchData.data?.userData?.leagues{
                    self?.leaguesListArr = teamClubImg
                    self?.predictionMatchInnerVC?.selectedTeamId = teamClubImg[0].teamId ?? ""
                    self?.predictionMatchInnerVC?.standingTV.reloadData()
                    self?.imgViewClubProfile?.loadImageWithUrl(with: URL(string: teamClubImg[0].teamImage ?? ""))
                    self?.leagueListCV?.reloadData()
                }
                
                if self?.deeplinkLeagueID != nil{
                    DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
                        let vc = PredictionMatchSelectClubVC()
                        vc.teams = list
                        vc.selectedLeagueId = self?.deeplinkLeagueID
                        vc.openWith = ""
                        vc.modalPresentationStyle = .overFullScreen
                        vc.clouserUpdateClubImage = {[self] img,id in
                            self?.predictionMatchInnerVC?.selectedLeagueId = self?.deeplinkLeagueID
                            self?.leagueID = self?.deeplinkLeagueID
                            self?.leaderBoardVC?.selectedLeagueID = self?.deeplinkLeagueID
                            self?.leaderBoardVC?.pageNo = 1
                            self?.leaderBoardVC?.getLeaderBoardApi(type:  self?.leaderBoardVC?.type ?? "saudi", subType:  self?.leaderBoardVC?.subType ?? "overall", round: nil, selectedLeagueID: self?.deeplinkLeagueID)
                            self?.deeplinkLeagueID = nil
                            self?.getMatches()
                        }
                        self?.presentVC(vc)
                    })
                }
                
                if list.count > 0 {
                   if matchData.data?.userData?.favSplTeam == nil{
                      /*  DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
                            let vc = PredictionMatchSelectClubVC()
                            vc.teams = list
                            vc.openWith = "first"
                            vc.modalPresentationStyle = .overFullScreen
                            
                            vc.clouserBack = {
                                self?.popVC()
                            }
                            
                            vc.clouserUpdateClubImage = {[self] img,id in
                                self?.selectedTeamId = id
                                self?.imgViewClubProfile?.loadImageWithUrl(with: URL(string: img))
                                self?.predictionMatchInnerVC?.selectedTeamId = id
                                self?.predictionMatchInnerVC?.standingTV.reloadData()
                            }
                            self?.presentVC(vc)
                        })*/
                    }
                }
                
            //    self?.countGame = list.count +  (self?.countGame ?? 0)
            //    self?.pagination = false
              
                if self?.pageNo == 1{
//                    self?.successListArr.removeAll()
//                    self?.successListArr = list
                 
                }else{
//                    if let listArr = self?.successListArr{
//                        self?.successListArr = listArr + list
//                    }
                }

               // self?.successStoreCV.reloadData()
                
                if list.isEmpty{
                 //   self?.successStoreCV.switchRefreshFooter(to: .noMoreData)
                }else{
                  //  self?.successStoreCV.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                  /*  if let cv = self?.successStoreCV{
                        self?.successStoreCV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                            if self?.countGame == successData.data?.count{
                                self?.successStoreCV.es.stopPullToRefresh()
                                self?.successStoreCV.switchRefreshFooter(to: .noMoreData)
                                return
                            }
                            self?.pageNo += 1
                            self?.pagination = true
                            self?.getSuccessStory()
                        }
                    }*/
                }
                
                break
            case.failure(let str, _):
              //  self?.successStoreCV.es.stopPullToRefresh()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
         //   weakSelf.postCV.es.stopPullToRefresh()
          //  weakSelf.postCV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func getLeagueApi(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.predictionLeagues, completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
            case .success(let responseValue):
                guard let leagueData = responseValue as? MatchesPredictionModel, let list = leagueData.data?.leagues else {
                    return
                }
                print(list.count)
                
                self?.leaguesArr = list
                
                if list.count > 0{
                    DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
                        let vc = PredictionLeagueVC()
                        vc.leaguesArr = list
                        vc.openWith = "first"
                        vc.modalPresentationStyle = .overFullScreen
                        vc.clouserUpdateLeagueIds = {[self] leaguessId,leaguessClubId in
                            self?.setTeamApi(leagueID: leaguessId, leagueClubID: leaguessClubId)
                        }
                        vc.clouserBack = {
                            self?.popVC()
                        }
                        self?.presentVC(vc)
                        return
                    })
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        
        }, loader: isLoader)
    }
    
    func getleagueClubTeams(isLoader:Bool=true,leagueIDD:String?) {
        APIManager.shared.request(with: ClubEndPoint.getleagueClubTeams(leagueId: leagueIDD), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
              //  self?.successStoreCV.es.stopPullToRefresh()
                guard let matchData = responseValue as? MatchesPredictionModel, let list = matchData.data?.teams else {
                    return
                }
                print(list.count)
                

                if list.count > 0 {
                    DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
                        let vc = PredictionMatchSelectClubVC()
                        vc.teams = list
                        vc.selectedLeagueId = leagueIDD
                        vc.openWith = ""
                        vc.modalPresentationStyle = .overFullScreen
                        vc.clouserUpdateClubImage = {[self] img,id in
                            self?.predictionMatchInnerVC?.selectedLeagueId = leagueIDD
                            self?.leagueID = leagueIDD
                            self?.leaderBoardVC?.selectedLeagueID = leagueIDD
                            self?.leaderBoardVC?.pageNo = 1
                            self?.leaderBoardVC?.getLeaderBoardApi(type:  self?.leaderBoardVC?.type ?? "saudi", subType:  self?.leaderBoardVC?.subType ?? "overall", round: nil, selectedLeagueID: leagueIDD)
                            self?.getMatches()
                        }
                        self?.presentVC(vc)
                    })
                }
                
                break
            case.failure(let str, _):
              //  self?.successStoreCV.es.stopPullToRefresh()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
         //   weakSelf.postCV.es.stopPullToRefresh()
          //  weakSelf.postCV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func setTeamApi(isLoader:Bool=true, leagueID:String?, leagueClubID:String?) {
        APIManager.shared.request(with: ClubEndPoint.clubSetTeam(id: leagueClubID, leagueId: leagueID), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
            case .success(_):
                self?.predictionMatchInnerVC?.selectedLeagueId = leagueID
                self?.leagueID = leagueID
                self?.leaderBoardVC?.selectedLeagueID = leagueID
                self?.leaderBoardVC?.pageNo = 1
                self?.leaderBoardVC?.getLeaderBoardApi(type:  self?.leaderBoardVC?.type ?? "saudi", subType:  self?.leaderBoardVC?.subType ?? "overall", round: nil, selectedLeagueID: leagueID)
                self?.getMatches()
                self?.dismiss(animated: true)
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        
        }, loader: isLoader)
    }
    
}

//MARK:-  SJSegmented ViewController Delegate
extension PredictionMatchVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        self.moveSegment(btnCollectionSegments[index])
      //  self.currentSegment = index
        
    }
}
