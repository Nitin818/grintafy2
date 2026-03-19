//
//  ChallengeSubmissionMXVC.swift
//  Grintafy
//
//  Created by admin on 23/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import MXSegmentedPager
import EZSwiftExtensions

class ChallengeSubmissionMXVC: MXSegmentedPagerController {
    
    @IBOutlet var viewHeader: UIView!
    @IBOutlet weak var imageViewHeader: UIImageView!
    @IBOutlet weak var btnPlay: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDesc: UILabel!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var viewHeaderTC: NSLayoutConstraint!
    
    var challengeWinnerVc = StoryboardScene.ClubV2.clubChallengeWinnerSubmissionVC.instantiate()
    var isExpired = false
    var challengeId:String?
    var screenWinner = false
    var challengeObject: ChallengeModel? = nil
    var footerView: ChallengeDetailFooterView!
    var footerHeightConstraint: NSLayoutConstraint!
    var detailChallenge: ClubHomeDataModel? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        configureSegmentation()
        localizationSetup()
        pagerHandle()
        
        footerView = ChallengeDetailFooterView.loadFromNib()
        footerView.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(footerView)

        footerHeightConstraint = footerView.heightAnchor.constraint(equalToConstant: 118)

        NSLayoutConstraint.activate([
            footerView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor),
            footerView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor),
            footerView.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: 50),
            footerHeightConstraint
        ])
        
        
        footerView.submitClick = { [self] sender in
            if let detailChall = detailChallenge{
                challengeWinnerVc.submitClickedGallery?(detailChall)
            }
        }
    }
    
    //MARK: - IBActions

    @IBAction func shareClicked(_ sender: UIButton) {
        self.CreateBranchIOLink(type: DeeplinkType.CLUB_CHALLENGE_DETAIL.rawValue , id : challengeId ?? "", txt: getChallengeDetailShareText())
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func playClicked(_ sender: UIButton) {
        self.playVideo(identifier: ^self.challengeObject?.video)

    }
}

extension ChallengeSubmissionMXVC{
    
    func localizationSetup() {
        lblHeaderTitle.text = "clubChallenge.challengeDetail".localized;
        if L102Language.isRTL{
            btnBck.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
   /* func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeader

        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = false
            segmentedPager.pager.contentInsetAdjustmentBehavior = .never
        } else {
            automaticallyAdjustsScrollViewInsets = false
        }

        segmentedPager.pager.backgroundColor = .black
        segmentedPager.parallaxHeader.height = 430
        segmentedPager.parallaxHeader.mode = .topFill

        // ✅ Set minimumHeight to safe area top inset
        let topSafeArea = UIApplication.shared.windows.first?.safeAreaInsets.top ?? 44
        segmentedPager.parallaxHeader.minimumHeight = topSafeArea

        self.extendedLayoutIncludesOpaqueBars = true
        self.navigationController?.navigationBar.isTranslucent = true
        segmentedPager.bounces = false
        segmentedPager.segmentedControl.selectionIndicatorHeight = 0.0

        viewHeaderTC.constant = UIDevice.current.hasNotch ? 50 : 20
    }*/
    
    func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeader
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = false
            segmentedPager.pager.contentInsetAdjustmentBehavior = .never
        }
        segmentedPager.pager.backgroundColor = UIColor.black
        
        segmentedPager.parallaxHeader.height = CGFloat(430)
        segmentedPager.parallaxHeader.mode = .topFill
      //  segmentedPager.parallaxHeader.minimumHeight = 0
        let topSafeArea = UIApplication.shared.windows.first?.safeAreaInsets.top ?? 44
        segmentedPager.parallaxHeader.minimumHeight = topSafeArea
        segmentedPager.bounces = false
        
        segmentedPager.segmentedControl.selectionIndicatorHeight = 0.0
        
        challengeWinnerVc.dataHandling = {[weak self] challenge,detailChallengee in
            self?.challengeObject = challenge
            self?.detailChallenge = detailChallengee
            self?.handleHeaderData()
        }
        
        challengeWinnerVc.clouserUpdateSubmitBtn = {[self] index in
            if index == 0{
                updateSubmitBtnMethod()
            }else{
                footerView.isHidden = true
            }
        }
        
        challengeWinnerVc.submitClickedGallery = {[weak self] detailChallenge in
            
            if detailChallenge.data?.challenge?.screen == "voting" {
                let vc = StoryboardScene.ClubV2.clubChallengeVoteVc.instantiate()
                vc.detailChallenge = detailChallenge
                vc.voteSuccess = { [weak self] in
                    guard let weakSelf = self else {return}
                    weakSelf.challengeWinnerVc.pageNo = 1
                    weakSelf.challengeWinnerVc.getChallengeDetail()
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
                    weakSelf.challengeWinnerVc.getChallengeDetail()
                   
                }
            
                self?.pushVC(vc)
            }
        }
        
        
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
        challengeWinnerVc.isExpired = isExpired
       // challengeWinnerVc.comeFrom = .clubChallengeDetail
        challengeWinnerVc.challengeId = challengeId ?? ""
        challengeWinnerVc.screenWinner = screenWinner
    }
    
    func handleHeaderData() {
        lblTitle.text = challengeObject?.title ?? ""
        lblTitle.textAlignment =  L102Language.isRTL ? .right : .left
        lblDesc.text = challengeObject?.description ?? ""
        lblDesc.textAlignment =  L102Language.isRTL ? .right : .left
        imageViewHeader.loadImageWithUrl(with: URL(string: challengeObject?.image ?? ""),placeholderImage: UIImage(named: "ic_dummyClubVote_v2"))
        
        updateSubmitBtnMethod()
    }
    
    func updateSubmitBtnMethod(){
        if challengeObject?.screen == "winner" || challengeObject?.screen == "voted" {
            footerView.viewSubmit?.isHidden = true
            footerView.isHidden = true
            challengeWinnerVc.clubChallengeSubmissionVC?.collectionViewPost.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        }else{
            footerView.btnSubmit.setTitle("buttonTitle.submit".localized, for: .normal)
            footerView.viewSubmit?.isHidden = false
            footerView.isHidden = false
            challengeWinnerVc.clubChallengeSubmissionVC?.collectionViewPost.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 125, right: 0)
        }
        
        if challengeObject?.screen == "voting" {
            footerView.viewSubmit?.isHidden = false
            footerView.isHidden = false
            footerView.btnSubmit?.setTitle("clubChallengeDetail.vote".localized, for: .normal)
            challengeWinnerVc.clubChallengeSubmissionVC?.collectionViewPost.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 125, right: 0)
        }
        
        if isExpired, challengeObject?.screen == "voting" || challengeObject?.screen == "voted" {
            challengeWinnerVc.clubChallengeSubmissionVC?.collectionViewPost.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
            footerView.viewSubmit?.isHidden = true
            footerView.isHidden = true
            return
        }
    }
    
}

// MARK: - Segment Delegate
extension ChallengeSubmissionMXVC {
    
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

        let controllers = [challengeWinnerVc]
                
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    }
    
}
