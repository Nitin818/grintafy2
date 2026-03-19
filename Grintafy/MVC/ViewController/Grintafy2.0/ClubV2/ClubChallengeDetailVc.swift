//
//  ClubChallengeDetailVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import MXSegmentedPager
import EZSwiftExtensions

class ClubChallengeDetailVc: MXSegmentedPagerController {
    
    // MARK: - Outlets
    @IBOutlet weak var buttonSubmitVideo: UIButton!
    @IBOutlet var viewHeader: UIView!
    @IBOutlet weak var viewHeaderTC: NSLayoutConstraint!
    @IBOutlet weak var labelChallengeTitle: UILabel!
    @IBOutlet weak var labelChallengeDesc: UILabel!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var imageViewHeader: UIImageView!
    
    @IBOutlet weak var viewEmpty: UIView!
    @IBOutlet weak var viewSubmitParent: UIView!
    
    // MARK: - Properties
    let clubPostIdentifier = "ClubChallengeVoteCVC"
    var comeFrom: Comefrom?
    var challengeObject: ChallengeModel? = nil
    var challengeId: String?
    var pageNo = 1
    var challengeVoteVc = StoryboardScene.ClubV2.clubChallengeVoteVc.instantiate()
    var isExpired = false
    var buttonVote:UIButton?
    var detailChallenge: ClubHomeDataModel? = nil
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureSegmentation()
        localizationSetup()
        pagerHandle()
        getChallengeDetail()
        

    }

}

// MARK: - Action
extension ClubChallengeDetailVc {
    @IBAction func actionShare(_ sender: UIButton) {
        self.CreateBranchIOLink(type: DeeplinkType.CLUB_CHALLENGE_DETAIL.rawValue , id : challengeId ?? "", txt: getChallengeDetailShareText())
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        challengeVoteVc.timer?.invalidate()
        popVC()
    }
    
    @IBAction func actionSubmitVideo(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if challengeObject?.premium == true && !UserSingleton.shared.isGrintafyPlus{
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.tdcSubscribe
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
        vc.challengeObject = challengeObject
        vc.comeFrom = .clubChallengeDetail
        vc.blockPostCreated = { [weak self] (isVideoUploaded) in
            guard let weakSelf = self else {return}
            weakSelf.getChallengeDetail()
           
        }
    
        self.pushVC(vc)
    }
    
    @objc func actionVote(sender:UIButton) {
   
        let vc = StoryboardScene.ClubV2.clubChallengeVoteVc.instantiate()
        vc.detailChallenge = detailChallenge
        vc.voteSuccess = { [weak self] in 
            guard let weakSelf = self else {return}
            weakSelf.getChallengeDetail()
        }
        self.pushVC(vc)
    }
    
    @IBAction func actionPlay(_ sender: UIButton) {
        self.playVideo(identifier: ^self.challengeObject?.video)
    }
}

// MARK: - Custom Methods
extension ClubChallengeDetailVc {
  
    
    func localizationSetup() {
        buttonSubmitVideo.setTitle("clubChallengeDetail.submitVideo".localized, for: .normal)
        labelHeaderTitle.text = "clubChallenge.challengeDetail".localized;
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func handleVoteButton() {
        let yPosition = UIDevice.current.hasNotch ?  90 : 60
        buttonVote = UIButton(frame: CGRect(x: 24, y: view.frame.size.height - CGFloat(yPosition), width: view.frame.size.width-48, height: 50))
        buttonVote?.backgroundColor = UIColor.colorLightGreen
        buttonVote?.addTarget(self,action:#selector(actionVote),
                              for:.touchUpInside)
        buttonVote?.cornerRadius = 5
        buttonVote?.setTitle("clubChallengeDetail.vote".localized, for: .normal)
        segmentedPager.addSubview(buttonVote ?? UIButton())
        segmentedPager.bringSubviewToFront(buttonVote ?? UIButton())
    }
    
    func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeader
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        segmentedPager.pager.backgroundColor = UIColor.black
       
        segmentedPager.parallaxHeader.height = CGFloat(430)
        segmentedPager.parallaxHeader.mode = .topFill
        segmentedPager.parallaxHeader.minimumHeight = 0
        segmentedPager.bounces = false
       
        segmentedPager.segmentedControl.selectionIndicatorHeight = 0.0
//        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
//        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
//        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
//        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
//        segmentedPager.segmentedControl.selectionIndicatorColor = UIColor.red
//        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
//        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 20, bottom: 0, right: 20)
        viewHeaderTC.constant = UIDevice.current.hasNotch ? 50 : 20
    }
    
    func pagerHandle() {
        challengeVoteVc.isExpired = isExpired
        challengeVoteVc.comeFrom = .clubChallengeDetail
    }
    
    func handleHeaderData() {
        labelChallengeTitle.text = challengeObject?.title ?? ""
        labelChallengeTitle.textAlignment =  L102Language.isRTL ? .right : .left
        labelChallengeDesc.text = challengeObject?.description ?? ""
        labelChallengeDesc.textAlignment =  L102Language.isRTL ? .right : .left
        imageViewHeader.loadImageWithUrl(with: URL(string: challengeObject?.image ?? ""),placeholderImage: UIImage(named: "ic_dummyClubVote_v2"))
        
        if challengeObject?.screen == "winner" || challengeObject?.screen == "voted" {
            segmentedPager.parallaxHeader.height = CGFloat(300)
            segmentedPager.reloadData()
            viewSubmitParent.isHidden = true
            buttonVote?.isHidden = true
        }
        
        if challengeObject?.screen == "voting" {
            handleVoteButton()
            segmentedPager.parallaxHeader.height = CGFloat(300)
            segmentedPager.reloadData()
            viewSubmitParent.isHidden = true
        }
        
        if isExpired, challengeObject?.screen == "voting" || challengeObject?.screen == "voted" {
            segmentedPager.parallaxHeader.height = CGFloat(300)
            segmentedPager.reloadData()
            viewSubmitParent.isHidden = true
            buttonVote?.isHidden = true
            
            return
        }
    }
}

// MARK: - Segment Delegate
extension ClubChallengeDetailVc {
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        let arr = [""]
        return L102Language.isRTL ? arr.reversed()[index] : arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {

    }
    
    override func heightForSegmentedControl(in segmentedPager: MXSegmentedPager) -> CGFloat {
        return 0
    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return 1
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {

        let controllers = [challengeVoteVc]
                
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    }
    
}

// MARK: - Service Implementation
extension ClubChallengeDetailVc {
    
    func getChallengeDetail(isLoader:Bool=true) {
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        var screenType:String? = nil
        
        if pageNo == 1{
            screenType = nil
        }else{
            screenType =  self.challengeObject?.screen
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubChallengeDetail(pageNo: pageNo, challengeId: challengeId ?? "", screen: screenType,deviceId: Utility.shared.guestLogin() ? uniqueDeviceId : nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
               
                guard let data = responseValue  as? ClubHomeDataModel else {
                    return
                }
                weakSelf.detailChallenge = data
                weakSelf.challengeObject = data.data?.challenge
                weakSelf.handleHeaderData()
                weakSelf.challengeVoteVc.detailChallenge = data
                weakSelf.challengeVoteVc.reloadData()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    weakSelf.viewEmpty?.isHidden = true
                }
            
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
          
            
        }, loader: isLoader)
    }
}
