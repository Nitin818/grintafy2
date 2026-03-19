//
//  ClubChallengeWinnerSubmissionVC.swift
//  Grintafy
//
//  Created by admin on 17/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubChallengeWinnerSubmissionVC: UIViewController {
    
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var btnPlay: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDesc: UILabel!
    @IBOutlet weak var viewSliderLine: UIView!
    @IBOutlet var btnsSubmissionVoting: [UIButton]!
    @IBOutlet weak var viewSubmission: UIView!
    @IBOutlet weak var imageViewHeader: UIImageView!
    
    var point : CGPoint?
    var segmentedViewController = SJSegmentedViewController()
    var clubChallengeSubmissionVC : ClubChallengeNewSubmissionVC?
    var clubChallengeWinnerVC  : ClubChallengeNewSubmissionVC?
    var selectedSegment: SJSegmentTab?
    var challengeId = ""
    var comeFrom: Comefrom?
    var challengeObject: ChallengeModel? = nil
    var pageNo = 1
    var isExpired = false
    var buttonVote:UIButton?
    var detailChallenge: ClubHomeDataModel? = nil
    var screenWinner = false
    var dataHandling:((ChallengeModel,ClubHomeDataModel)->())?
    var submitClickedGallery :((ClubHomeDataModel)->())?
    var clouserUpdateSubmitBtn:((Int)->())?

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        setupChilds()
        localizationSetup()
        getChallengeDetail()
    }
    
    func localizationSetup() {
     //  buttonSubmitVideo.setTitle("clubChallengeDetail.submitVideo".localized, for: .normal)
        lblHeaderTitle.text = "clubChallenge.challengeDetail".localized;
        btnsSubmissionVoting?[0].setTitle("Submissions".localized, for: .normal)
        btnsSubmissionVoting?[1].setTitle("Voting Winners".localized, for: .normal)
        if L102Language.isRTL{
            btnBck.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
  
    
    func setupChilds() {
        clubChallengeSubmissionVC = StoryboardScene.ClubV2.clubChallengeNewSubmissionVC.instantiate()
        clubChallengeWinnerVC = StoryboardScene.ClubV2.clubChallengeNewSubmissionVC.instantiate()
        
        clubChallengeSubmissionVC?.submitClickedGallery = {[weak self] detailChallenge in
            
            self?.submitClickedGallery?(detailChallenge)
            
            
          /*  if detailChallenge.data?.challenge?.screen == "voting" {
                let vc = StoryboardScene.ClubV2.clubChallengeVoteVc.instantiate()
                vc.detailChallenge = detailChallenge
                vc.voteSuccess = { [weak self] in
                    guard let weakSelf = self else {return}
                    weakSelf.getChallengeDetail()
                }
                self?.pushVC(vc)
            }else{
                if detailChallenge.data?.challenge?.premium == true && !UserSingleton.shared.isGrintafyPlus{
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.tdcSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
                let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
                vc.challengeObject = detailChallenge.data?.challenge
                vc.comeFrom = .clubChallengeDetail
                vc.submissionNew = true
                vc.blockPostCreated = { [weak self] (isVideoUploaded) in
                    guard let weakSelf = self else {return}
                    weakSelf.getChallengeDetail()
                   
                }
            
                self?.pushVC(vc)
            }*/
        }
        
        clubChallengeWinnerVC?.screenCheck = "winner"
        comeFrom = .clubChallengeDetail
        setUpPagination()
    }
    
    //MARK: setup Pagination
    func setUpPagination() {
        
        guard let submission = clubChallengeSubmissionVC , let winner = clubChallengeWinnerVC else {return}
        
        if screenWinner == false{
            segmentedViewController.segmentControllers = [submission]
        }else{
            segmentedViewController.segmentControllers = [submission,winner]
        }
                
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        
        segmentedViewController.delegate = self
        segmentedViewController.view.backgroundColor = .clear
        segmentedViewController.segmentedScrollView.backgroundColor = .clear
        //    segmentedViewController.selectedSegmentViewColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        
        viewSubmission.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = viewSubmission.bounds
        
        if screenWinner == true{
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.submissionButtonUIColor(tag: 1)
                self.scrollViewAnimate(1)
            }
        
            let vc = self.segmentedViewController.segmentControllers[1]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:1)
            self.segmentedViewController.setSelectedSegmentAt(1, animated: true)
        }
        
    }
    
    func submissionButtonUIColor(tag:Int){
        btnsSubmissionVoting?.forEach({ btn in
            if btn.tag == tag{
                btn.setTitleColor(UIColor.white, for: .normal)
            }else{
                btn.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315), for: .normal)
            }
        })
    }
    
    func handleHeaderData() {
        lblTitle.text = challengeObject?.title ?? ""
        lblTitle.textAlignment =  L102Language.isRTL ? .right : .left
        lblDesc.text = challengeObject?.description ?? ""
        lblDesc.textAlignment =  L102Language.isRTL ? .right : .left
        imageViewHeader.loadImageWithUrl(with: URL(string: challengeObject?.image ?? ""),placeholderImage: UIImage(named: "ic_dummyClubVote_v2"))
        
        if challengeObject?.screen == "winner" || challengeObject?.screen == "voted" {
//            segmentedPager.parallaxHeader.height = CGFloat(300)
//            segmentedPager.reloadData()
            clubChallengeSubmissionVC?.viewSubmit?.isHidden = true
//            viewSubmitParent.isHidden = true
//            buttonVote?.isHidden = true
        }else{
            clubChallengeSubmissionVC?.viewSubmit?.isHidden = true//false
        }
        
        if challengeObject?.screen == "voting" {
            clubChallengeSubmissionVC?.viewSubmit?.isHidden = true//false
            clubChallengeSubmissionVC?.buttonSubmit?.setTitle("clubChallengeDetail.vote".localized, for: .normal)
        }
        
        if isExpired, challengeObject?.screen == "voting" || challengeObject?.screen == "voted" {
            clubChallengeSubmissionVC?.viewSubmit?.isHidden = true
            return
        }
    }
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ senderTag : Int) {
        
        UIView.animate(withDuration: 0.25) {
            
            let btn = self.btnsSubmissionVoting[senderTag]
 
            UIView.animate(withDuration: 0.25) { [weak self] in
                self?.point = self?.viewSliderLine?.center
                self?.point?.x = (btn.center.x)
                self?.viewSliderLine?.center = (self?.point!)!
            }
            self.viewSliderLine?.layoutIfNeeded()
            
        }
    }
    
    
    //MARK: - IBActions

    @IBAction func shareClicked(_ sender: UIButton) {
        self.CreateBranchIOLink(type: DeeplinkType.CLUB_CHALLENGE_DETAIL.rawValue , id : challengeId, txt: getChallengeDetailShareText())
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func submissionAndVotingClicked(_ sender: UIButton) {
        
        if challengeObject?.screen != "winner"{
            return
        }
        
        
        submissionButtonUIColor(tag: sender.tag)
        scrollViewAnimate(sender.tag)
        let vc = self.segmentedViewController.segmentControllers[sender.tag]
        self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index:sender.tag)
        self.segmentedViewController.setSelectedSegmentAt(sender.tag, animated: true)
    }
    
    @IBAction func playClicked(_ sender: UIButton) {
        self.playVideo(identifier: ^self.challengeObject?.video)

        
    }
    
}

//MARK:  SJSegmented ViewController Delegate
extension ClubChallengeWinnerSubmissionVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
//        if selectedSegment != nil {
//            selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
//        }
//        
//        if segmentedViewController.segments.count > 0 {
//            selectedSegment = segmentedViewController.segments[index]
//            selectedSegment?.titleColor(.white)
//        }

        if challengeObject?.screen != "winner"{
            return
        }
        
        clouserUpdateSubmitBtn?(index)
        submissionButtonUIColor(tag: index)
        scrollViewAnimate(index)
      //  clouserUpdateSegment?(index)

    }
}

// MARK: - Service Implementation
extension ClubChallengeWinnerSubmissionVC {
    
    func getChallengeDetail(isLoader:Bool=true) {
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        var screenType:String? = nil
        
        if pageNo == 1{
            screenType = nil
        }else{
            screenType =  self.challengeObject?.screen
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubChallengeDetail(pageNo: pageNo, challengeId: challengeId, screen: screenType,deviceId: Utility.shared.guestLogin() ? uniqueDeviceId : nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
               
                guard let data = responseValue  as? ClubHomeDataModel else {
                    return
                }
                weakSelf.detailChallenge = data
                weakSelf.challengeObject = data.data?.challenge
                weakSelf.handleHeaderData()
                if let dataa = data.data?.challenge{
                    weakSelf.dataHandling?(dataa,data)
                }
                weakSelf.clubChallengeSubmissionVC?.detailChallenge = data
                weakSelf.clubChallengeSubmissionVC?.reloadData()
                if weakSelf.screenWinner == true{
                    weakSelf.clubChallengeWinnerVC?.detailChallenge = data
                    weakSelf.clubChallengeWinnerVC?.reloadData()
                }
                if weakSelf.clubChallengeSubmissionVC?.arrayVideos?.count == 0{
                    weakSelf.clubChallengeSubmissionVC?.viewNoData?.isHidden = false
                }
                if weakSelf.screenWinner == true{
                    if weakSelf.clubChallengeWinnerVC?.arrayVideos?.count == 0{
                        weakSelf.clubChallengeWinnerVC?.viewNoData?.isHidden = false
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    //  weakSelf.viewEmpty?.isHidden = true
                }
            
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
          
            
        }, loader: isLoader)
    }
}
