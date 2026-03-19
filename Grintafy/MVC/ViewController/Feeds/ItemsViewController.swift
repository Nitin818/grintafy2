//
//  ItemsViewController.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 19/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions
import GSPlayer
//import Branch
import BranchSDK

protocol ItemsViewControllerDelegate {
    
    func updateVideosSection()
}


class ItemsViewController: UIViewController, FeedPageView3 {
    func presentInitialFeed(_ feed: Feeds, count: Int) {
        
    }
    
    func presentAllFeed(_ feed: [Feeds], count: Int) {
        self.totalFeeds  = count
        profilePostfeed = feed
        print(profilePostfeed.count)
        self.profilePostTV.reloadData()
        if selectedIndex > 0 {
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in

                let indexPath = IndexPath(row: selectedIndex, section: 0) // Adjust section if needed

                if profilePostTV.numberOfRows(inSection: 0) > selectedIndex {
                    
                    profilePostTV.scrollToRow(at: indexPath, at: .middle, animated: true)

                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [self] in
                        //profilePostTV.scrollToRow(at: indexPath, at: .bottom, animated: false)
//                        let cellRect = profilePostTV.rectForRow(at: indexPath)
//                        
//                        // Adjust the rect to account for the height of the cell
//                        let adjustedRect = CGRect(x: cellRect.origin.x, y: cellRect.origin.y, width: cellRect.size.width, height: UIScreen.main.bounds.height)
//                        
//                        profilePostTV.scrollRectToVisible(adjustedRect, animated: true)
//                        profilePostTV.layoutIfNeeded()
                        
                    }
                   // profilePostTV.scrollToRow(at: indexPath, at: .bottom, animated: false)
                 //   }
                    
//                    profilePostTV.scrollToRow(at: indexPath, at: .none, animated: false) // .middle can be replaced with .top or .bottom
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [self] in
//                        profilePostTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
//                    }
                }
                
        }
            
            
//            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [self] in
//                profilePostTV.contentInset = UIEdgeInsets(top: 100, left: 0, bottom: 0, right: 0)
//            }
            
            
    }
    }
    
    func paginationAllFeed(_ feed: [Feeds], count: Int) {
        if totalFeeds != count {
            self.totalFeeds  = count
            profilePostfeed = feed
            profilePostTV.reloadData()
        }else{
            noFeedData = true
        }
    }
    
    func updatedFeedCount(count: Int) {
        
    }
    
    func emptyNoData() {
        noFeedData = true
    }
    
    func didUpdateChallengeData(challenge: Challenge?) {
        
    }
    

    // MARK: - Outlets
    @IBOutlet weak var container: UIView!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var labelHeader: UILabel!
    
    @IBOutlet weak var viewQuizShare: UIView!
    @IBOutlet weak var profilePostTV: UITableView!
    @IBOutlet weak var buttonShare: UIButton!
    @IBOutlet weak var viewHeaderBottomLine: UIImageView!
    // MARK: - Properties
    var arrDataSource  = [Feeds]()
    var selectedIndex:Int = 0
    var hideHeaderSeperator = false
    var selectednewIndex:Int = 0
    var pageNo:Int = 1
    var quizId:String?
    var isComingFromVC:Int? = 4
    var userId : String? = ""
    var delegate : ItemsViewControllerDelegate?
    var challenge:Challenge?
    var weekChallengeCategory:FeedCategories?
    var itemsPageVC:ItemsPageViewController?
    var comeFrom:Comefrom?
    var screen: String?
    var profileScreen = false
    fileprivate var presenter: FeedPagePresenterProtocol3!
    fileprivate var profilePostfeed: [Feeds] = []
    var totalFeeds: Int?
    var visibleCell:FeedTVCell?
    var willDisplayVisibleCell:FeedTVCell?
    var delayTimer: Timer?
    var noFeedData = false
    var feedPageNo = 0.0
    var feedDataFirst = true
    var pageNumberFeed :Int = 1
    var isFeaturedGoal:Bool?
    var isFeaturedSkill:Bool?
    var firstPostCheck = true
    var paginationVideo = true
    var autoScroll = true
    var firstPlayVideo = true
    var visibleCell1: FeedTVCell?
    var comeFromQuiz = false

    deinit {
        debugPrint("Deinit ",self.className)
    }
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        profilePostTV.register(UINib(nibName: "FeedTVCell", bundle: nil), forCellReuseIdentifier: "FeedTVCell")
        switch UIDevice().type {
        case .iPhone14Plus,.iPhone15Plus,.iPhone11ProMax,.iPhone12ProMax,.iPhone13ProMax,.iPhone14ProMax,.iPhone15ProMax:   if selectedIndex == 0 {
            profilePostTV.contentInset = UIEdgeInsets(top: -45, left: 0, bottom: 0, right: 0)
        }else{
            profilePostTV.contentInset = UIEdgeInsets(top: -14, left: 0, bottom: 0, right: 0)
            //            profilePostTV.contentInset = UIEdgeInsets(top: 100, left: 0, bottom: 0, right: 0)
            //  profilePostTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        }
            default:
            
            if selectedIndex == 0 {
                profilePostTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
            }else{
                profilePostTV.contentInset = UIEdgeInsets(top: -27, left: 0, bottom: 0, right: 0)
                //            profilePostTV.contentInset = UIEdgeInsets(top: 100, left: 0, bottom: 0, right: 0)
                //  profilePostTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
            }
        }
        
//        if UIDevice().type == .iPhone14Plus  {
//            if selectedIndex == 0 {
//                profilePostTV.contentInset = UIEdgeInsets(top: -45, left: 0, bottom: 0, right: 0)
//            }else{
//                profilePostTV.contentInset = UIEdgeInsets(top: -14, left: 0, bottom: 0, right: 0)
//                //            profilePostTV.contentInset = UIEdgeInsets(top: 100, left: 0, bottom: 0, right: 0)
//                //  profilePostTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
//            }
//        }else{
//            
//            if selectedIndex == 0 {
//                profilePostTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
//            }else{
//                profilePostTV.contentInset = UIEdgeInsets(top: -27, left: 0, bottom: 0, right: 0)
//                //            profilePostTV.contentInset = UIEdgeInsets(top: 100, left: 0, bottom: 0, right: 0)
//                //  profilePostTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
//            }
//        }
        
//        profilePostTV.contentInset = UIEdgeInsets.zero
//        profilePostTV.scrollIndicatorInsets = UIEdgeInsets.zero
        
        if profileScreen == true{
           // UserDefaults.standard.set(true, forKey: "PostProfileScreens")
          //  UserDefaults.standard.synchronize()
        }
        if L102Language.isRTL {
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        print(arrDataSource)
        if comeFrom == .comeFromQuizDeepLink{
            if comeFromQuiz == true{
                self.viewQuizShare.isHidden = false
            }
            quizDataApi(quizId: quizId)
        }else if comeFrom == .successPage{
            getDiscoverVideos(comeFrom:comeFrom ?? .successPage)
        }
        else if comeFrom == .discoverPage{
            getDiscoverVideos(comeFrom: comeFrom ?? .discoverPage)
        }else if comeFrom == .clubProfilePost || comeFrom == .clubChallengeDetails{
            profilePostTV?.isHidden = false
            container?.isHidden = true
            presenter = FeedPagePresenter3(view: self)
            presenter.viewDidLoad(arrDataSource: self.arrDataSource, selectedIndex:selectedIndex, pageNo:self.pageNo, isComingFromVC: isComingFromVC ?? 4,challengeId:challenge?._id,categoryId: weekChallengeCategory?._id, filterData: nil)
          
        }else{
            profilePostTV?.isHidden = true
            container?.isHidden = false
            
            itemsPageVC = StoryboardScene.Feed2.itemsPageViewController.instantiate()
            guard let vc = itemsPageVC else { return }
            vc.arrDataSource = self.arrDataSource
            vc.selectedIndex = self.selectedIndex
            vc.pageNumber = self.pageNo
            vc.isComingFromVC = isComingFromVC
            vc.userId = self.userId
            vc.challengeId = challenge?._id
            vc.categoryId = weekChallengeCategory?._id
            vc.challengeData = challenge
            vc.comeFrom = comeFrom
            vc.screen = screen
            self.addChild(vc)
            vc.view.frame = self.container.frame
            self.container.addSubview(vc.view)
            vc.didMove(toParent: self)
        }
        localizationSetup()

    }
    
   
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        itemsPageVC?.currentVisiblePage?.resume()
        
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = .clear
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = .clear
                keyWindow?.addSubview(statusBarView)
                
            }
            
        }else{
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = .clear
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
       // itemsPageVC?.currentVisiblePage?.pause()
        let cells = profilePostTV.visibleCells.first
        if let cell = cells as? FeedTVCell{
            cell.mediaPlayerView?.pause(reason: .userInteraction)
        }
        
        if willDisplayVisibleCell != nil{
            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
        }
        
        if #available(iOS 13.0, *) {
            
            let tag = 3848245
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                keyWindow?.addSubview(statusBarView)
            }

        }else{
            
            UIApplication.shared.statusBarStyle = .lightContent
                   let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
                   statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)  //UIColor.black
        }

    }
    
    func handleDelayTimerChallenge(feed:Feeds,selectedIndexPath : IndexPath?) {
        handleDelayTimerInvalidate()
        
        let timeChallengeVote = feed.voteTime
        guard let challengeVoteTime = timeChallengeVote?.stringToFullDateFormatForChat() else {return}
        let currentDatefirst = Date()
        if challengeVoteTime < currentDatefirst || timeChallengeVote ?? "" == "" {
            return
        }
        delayTimer =  Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { [weak self] (Timer) in
            guard let weakSelf = self else {return}
            if feed.feedType == "acceptChallenge" {
                let selectedFeedTap = UserDefaults.standard.value(forKey: "SelectedFeedTap") as? Int
                if selectedFeedTap != 0 {
                  /*  let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
                    vc.feedID = feed._id
                    vc.openFromFeedBattle = false
                    //                vc.feed = weakSelf.feed
                    vc.selectedIndexPath = selectedIndexPath
                //    vc.delegate = weakSelf
                    ez.topMostVC?.pushVC(vc)*/
                }
            }
            
        }
    }
    
    func handleDelayTimerInvalidate() {
        delayTimer?.invalidate()
    }
    
    func getLocalPagePosition(globalPosition: Int, pageSize: Int = 10) -> Int {
        return globalPosition % pageSize
    }

    /// Returns the page number (1-based index)
    func getPageFromPosition(globalPosition: Int, pageSize: Int = 10) -> Int {
        return (globalPosition / pageSize) + 1
    }
    
    func quizDataApi(quizId: String?) {

        let router = DiscoverPlayerEndPoint.quizData(quizId: quizId)

        APIManager.shared.request(with: router, completion: { [weak self] response in
            guard let self = self else { return }

            switch response {

            case .success(let responseQuiz):

                guard let quizData = responseQuiz as? ProfileFeedsModel else {
                    return
                }

                // -----------------------------
                // PREPARE QUIZ STATE (🔥 IMPORTANT)
                // -----------------------------
                quizData.data1?.selectedAnswerId = quizData.data1?.myAnswer
                quizData.data1?.correctAnswerId = quizData.data1?.correctAnswer
                quizData.data1?.isAnswered = !(quizData.data1?.myAnswer?.isEmpty ?? true)

                // -----------------------------
                // FEED ARRAY (single object)
                // -----------------------------

                self.profilePostfeed.removeAll()
                if let data = quizData.data1{
                    self.profilePostfeed.append(data)
                }
                
                print( self.profilePostfeed.count)
                

                // -----------------------------
                // IF YOU ALSO USE `feed` VARIABLE
                // -----------------------------
             //   self.feed = quizData

                // -----------------------------
                // RELOAD UI
                // -----------------------------
                self.profilePostTV.reloadData()

            case .failure(let str, _):
                Alerts.shared.show(
                    alert: Alert.oops.getLocalised(),
                    message: ^str,
                    type: .info
                )
            }

        }, loader: true)
    }
    
    func getDiscoverVideos(isLoader:Bool=true,comeFrom:Comefrom) {
        if self.paginationVideo == false{
            return
        }
        var best : Bool?
        var success : Bool?
        if comeFrom == .successPage{
            best = nil
            success = true
        }else{
            best = true
            success = nil
        }
        
        let page = self.getPageFromPosition(globalPosition: self.selectednewIndex, pageSize: 10) // 2

        if comeFrom == .successPage{
            pageNo = page
        }
        
        APIManager.shared.request(with: ClubEndPoint.getDiscoverVideos(pageNo: pageNo, best: best, success: success), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if weakSelf.pageNo == 1 {
                        if let videoss = data.data?.videos{
                            weakSelf.profilePostfeed = videoss
                        }
                    } else {
                        data.data?.videos?.forEach({ detail in
                            weakSelf.profilePostfeed.append(detail)
                        })
                    }
                    
                    if data.data?.videos?.count == 0{
                        self?.paginationVideo = false
                    }
                    
                  //  weakSelf.postCV.reloadData()
                    
                    weakSelf.profilePostTV.reloadData()
                    if  weakSelf.autoScroll == true{
                        if weakSelf.selectedIndex > 0 {
                            
                            let localIndex = self?.getLocalPagePosition(globalPosition: self?.selectednewIndex ?? 0, pageSize: 10) // 3
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                                if comeFrom == .successPage{
                                    let indexPath = IndexPath(row: localIndex ?? 0, section: 0) // Adjust section if needed
                                    if weakSelf.profilePostTV.numberOfRows(inSection: 0) > localIndex ?? 0 {
                                        DispatchQueue.main.async {
                                            weakSelf.profilePostTV.scrollToRow(at: indexPath, at: .middle, animated: true)
                                            if self?.selectednewIndex ?? 0 > 1{
                                                self?.willDisplayVisibleCell?.removePlayer()
                                            }
                                        }
                                    }
                                }else{
                                    let indexPath = IndexPath(row: weakSelf.selectedIndex, section: 0) // Adjust section if needed
                                    if weakSelf.profilePostTV.numberOfRows(inSection: 0) > weakSelf.selectedIndex {
                                        DispatchQueue.main.async {
                                            weakSelf.profilePostTV.scrollToRow(at: indexPath, at: .middle, animated: true)
                                            if self?.selectednewIndex ?? 0 > 1{
                                                self?.willDisplayVisibleCell?.removePlayer()
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        if self?.selectednewIndex ?? 0 > 1 {
                            let localIndex = self?.getLocalPagePosition(globalPosition: self?.selectednewIndex ?? 0, pageSize: 10) // 3
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                                if comeFrom == .successPage{
                                    if let index = self?.selectednewIndex {
                                        let indexPath1 = IndexPath(row: localIndex ?? 0, section: 0)
                                        self?.profilePostTV.reloadRows(at: [indexPath1], with: .automatic)
                                        self?.willDisplayVisibleCell?.removePlayer()
                                    }
                                }else{
                                    let indexPath1 = IndexPath(row: self?.selectednewIndex ?? 0, section: 0) // Adjust section if needed
                                    self?.profilePostTV.reloadRows(at: [indexPath1], with: .automatic)
                                    self?.willDisplayVisibleCell?.removePlayer()
                                }
                            }
                        }
                    }
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
         //   weakSelf.postCV.es.stopPullToRefresh()
          //  weakSelf.postCV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    
    func apiLikeANDDeleteFeeds1(router : Router) {
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(let responses):
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    
                    if router.route == APIConstants.deletePost {
                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                    }
//                    self?.getCoinDetail(isLoader: false)
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: router.route != APIConstants.likeFeeds)
    }
    
    
    func CreateBranchIOLink1(type: String , id : String , txt : String, mediaType : String) {
        
        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")
        branchUniversalObject.title = "Grintafy"
        branchUniversalObject.contentDescription =  "Checkout this link".localized
        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")
        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")
        
        let linkProperties: BranchLinkProperties = BranchLinkProperties()
        linkProperties.feature = "sharing"
        linkProperties.channel = "facebook"
        
        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)
        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)
        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)
        //
        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in
            
            if error == nil {
                
                GIFLoader.shared.hideGIFLoaderXib()
                
                if mediaType == "Image" || mediaType == "Video" || mediaType == "image" || mediaType == "video" {
                    switch type {
                    case DeeplinkType.appShare.rawValue, DeeplinkType.userProfileShare.rawValue :
                        self?.apiShare(type: ShareType.AppShare.rawValue)
                        
                    case DeeplinkType.feedPage.rawValue, DeeplinkType.postShared.rawValue :
                        self?.apiShare(type: ShareType.FeedShare.rawValue)
                        
                    case DeeplinkType.gameShared.rawValue :
                        self?.apiShare(type: ShareType.GameShare.rawValue)
                        
                    default:
                        break
                    }
                }
                
                var isTxtNeeded = txt != "" ? txt + "\n" : ""
                self?.openShareSheet(url : isTxtNeeded + url! )
                isTxtNeeded = ""
            }
        }
    }

}

// MARK: - Feed Page delegate
extension ItemsViewController:FeedPageVcDelegate {
    func voteCoinUpdate() {
       // handleGcoins()
    }
    
}

// MARK: - Custom Methods
extension ItemsViewController {
    
    func localizationSetup() {
        if comeFrom == .clubProfilePost{
            labelHeader.text = "clubPost.postDetail".localized
        }else{
            labelHeader.text = ""
        }
        if comeFrom == .successPage{
            labelHeader?.text = "Success Stories".localized
        }else if comeFrom == .discoverPage{
            labelHeader?.text = "Best Video".localized
        }
        viewHeaderBottomLine.isHidden = comeFrom == .clubChallengeDetail
        buttonShare.isHidden = true//!(comeFrom == .clubChallengeDetail)
        labelHeader.isHidden = viewHeaderBottomLine.isHidden
        
        if hideHeaderSeperator == true{
            viewHeaderBottomLine.isHidden = true
        }
        if comeFromQuiz == true{
            viewHeaderBottomLine.isHidden = true
        }
    }
}

// MARK: - Action
extension ItemsViewController {
    @IBAction func btnBackPressed(_ sender: Any) {
        self.popVC()
    }
    
    @IBAction func actionShare(_ sender: UIButton) {
    }
    
    @IBAction func quizShareClicked(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        guard let postId = profilePostfeed.first?._id else  {return}
        self.CreateBranchIOLink(type: DeeplinkType.Quiz_Data.rawValue , id : postId, txt: "")
    }
}

extension ItemsViewController {
    
    
    func showReportOrDeleteAlert(str: String , type: String,index:IndexPath,idFeed:String) {
        UtilityFunctions.showWithCancelAction(alert: Alert.confirm.getLocalised(), message: str , buttonText: "Yes".localized) { [weak self] (value) in
            
            if value {
                
                let isAdminAccount = UserSingleton.shared.isAdminAccount
                
                if (type == "0" && isAdminAccount){
                    self?.deletePost12(indexPath: index, type : type,id: idFeed)
                    //self?.adminDeletePost(reasonEn: ^selectedReason?.en, reasonAr:^selectedReason?.ar)
                    /*  let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
                     vc.popUpType = PopType.selectReason
                     vc.cancelReasonType = .feeds
                     vc.blockUpdateOnSelectReason = { [weak self] (selectedReason,text) in
                     
                     //                        let reason = selectedReason?._id != nil ? ^selectedReason?._id : text
                     //
                     //                        debugPrint("selected reason ", selectedReason)
                     
                     self?.adminDeletePost(reasonEn: ^selectedReason?.en, reasonAr:^selectedReason?.ar)
                     
                     }
                     
                     self?.presentVC(vc)*/
                    
                } else {
                    
                    self?.deletePost12(indexPath: index, type : type,id: idFeed)
                    
                }
            }
        }
    }
    
    func deletePost12(indexPath : IndexPath? ,type: String,id:String) {
        
        //guard let postId = feed._id else {return}
        self.apiLikeANDDeleteFeedss(router: HomeEndPoint.deletePost(postId: id , type: type))
        
        if type == "0" {
            
            if ^(UserDefaults.standard.object(forKey: "followingOrForYou") as? String) == "following" {
                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
            }else{
                NotificationCenter.default.post(name: NSNotification.Name(rawValue:"refreshForYouFeed"), object: nil)
            }
            
            if comeFrom == .clubProfilePost{
                UserDefaults.standard.set(true, forKey: "PostProfileScreens")
                UserDefaults.standard.setValue(true, forKey:"PostDeleteScreen")
                UserDefaults.standard.synchronize()
            }
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
            
         //   if shouldBackBtnHide {
                //                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "videoDeletedFromFeed"), object: nil, userInfo: ["feedId":feed._id])
               // delegate?.feedViewControllerDeleteFeed(feedId: ^feed._id)
            let cells = profilePostTV.visibleCells.first
            if let cell = cells as? FeedTVCell{
                cell.mediaPlayerView?.pause(reason: .userInteraction)
            }
            
            if willDisplayVisibleCell != nil{
                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
            }
                self.popVC()
           // }
        }
    }
    
    func apiLikeANDDeleteFeedss (router : Router) {
        
        APIManager.shared.request(with: router , completion: {[weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(let responses):
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    if router.route == APIConstants.deletePost || router.route == APIConstants.adminDeletePost {
                        Alerts.shared.showOnTop(alert: Alert.success.getLocalised(), message: dict["data"] as? String ?? "", type: .info)
                    }
                    
                }
                break
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    
}

// MARK: - Custom Methods
extension ItemsViewController {
    
    func scrollDisableEnable(isScrollEnable:Bool = true) {
        // horizontalCallBack?(isScrollEnable)
        for view in self.view.subviews {
            if let scrollView = view as? UIScrollView {
                scrollView.isScrollEnabled = isScrollEnable
            }
        }
    }

}

// MARK: - Table View Methods
extension ItemsViewController :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if comeFrom == .clubProfilePost{
            return 1
        }
            return profilePostfeed.count
       
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            if profilePostfeed.count > 0 {
            //    let feeddData = profilePostfeed[indexPath.row]
                
                let feeddData = (comeFrom == .clubProfilePost)
                       ? profilePostfeed[selectedIndex]
                       : profilePostfeed[indexPath.row]
                
                
                //  cell.removeContentViewController()
                // cell.parentViewController = self
                if let cell = tableView.dequeueReusableCell(withIdentifier: "FeedTVCell", for: indexPath) as? FeedTVCell{
                    cell.backgroundColor = .clear
                    cell.comeFromPost = true
                    if cell.mediaPlayerView == nil {
                        cell.mediaPlayerView = VideoPlayerView()
                        cell.mediaPlayerView?.frame = cell.mediaViewContainer.bounds
                        cell.mediaPlayerView?.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                        cell.mediaPlayerView?.isAutoReplay = true
                        cell.mediaViewContainer.addSubview(cell.mediaPlayerView!)
                    }
                    cell.viewbgggg.tag = indexPath.item
                    cell.viewPlayIcon.tag = indexPath.item
                 //   cell.mediaPlayerView.tag = indexPath.item
                    cell.feed = feeddData
                    cell.initialiseFeeds()
                    cell.contentView.layoutMargins = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
                    cell.preservesSuperviewLayoutMargins = false
                    cell.likeClouser = { [self] value in
                        apiLikeANDDeleteFeeds1(router: HomeEndPoint.likeFeeds(feedId: feeddData._id, isLike: value,clubNews: feeddData.feedType == "clubNews"))
                    }
                    cell.shareClouser = { [self] value,value1,value2,value3 in
                        self.CreateBranchIOLink1(type: value , id : value1, txt: value2, mediaType: value3)
                    }
                    
                    cell.deleteFeedClouser = { [self] value,value1,value2,value3 in
                        showReportOrDeleteAlert(str: value, type: value1, index: value2,idFeed: value3)
                    }
                    
                    
                    let feedFirstImage = feeddData.activityImage?.first
                    
                    
                    if let videlurl = URL.init(string:^feedFirstImage?.original),^feedFirstImage?.isVideo{
                        
                        self.getContentType(urlPath: videlurl.absoluteString) { (type) in
                            //todo feed
                            debugPrint("mime type is: \(videlurl) -", type)
                            if (type.contains("video/")){
                               // VideoPreloadManager.shared.set(waiting:[videlurl])
                            }
                        }
                        //self?.preloadVideoUrls.append(videlurl)
                    }
                    
                    
                    
                    //cell.btnVoteNow.tag = indexPath.item
                    cell.voteNowClouser = { value in
                        if Utility.shared.guestLogin() {
                            Utility.shared.showGuestLoginPopUp()
                            return
                        }
                        let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
                        vc.feedID = value
                        //        vc.feed = feed
                        vc.selectedIndexPath = cell.selectedIndexPath
                        vc.openFromFeedBattle = false
                       // vc.delegate = self
                        ez.topMostVC?.pushVC(vc)
                    }
                    cell.horizontalCallBack = { [weak self] isScrollEn,value1 in
                        if isScrollEn == false{
                            self?.tabBarController?.tabBar.isHidden = true
                        }else{
                            self?.tabBarController?.tabBar.isHidden = false
                            self?.profilePostTV.contentInset = UIEdgeInsets(top: -58, left: 0, bottom: 0, right: 0)
                            let indexPath = IndexPath(row: value1, section: 0) // Adjust section if needed
                            self?.profilePostTV.scrollToRow(at: indexPath, at: .top, animated: false)
                        }
                        self?.scrollDisableEnable(isScrollEnable: isScrollEn)
                    }
                    cell.labelAcceptChallenge?.text = ^feeddData.alreadyJoined ? "feed.joinedBattle".localized : "feed.joinBattle".localized
                    cell.viewTextView?.isHidden = true
                    cell.viewClubNewsDesc?.isHidden = true
                    cell.view1ReadMore?.isHidden = true
                    cell.viewVoteTime?.isHidden = true
                    cell.viewAcceptChallenge?.isHidden = true
                    cell.viewVoteNow?.isHidden = true
                    cell.viewClubFollow?.isHidden = true
                    cell.viewClubFollowing?.isHidden = true
                    cell.labelVotes?.isHidden = true
                    cell.viewResult?.isHidden = true
                    cell.viewClubJoin?.isHidden = true
                    cell.view5?.isHidden = true
                    cell.viewTextFeed?.isHidden = true
                    cell.viewParentClubNews?.isHidden = true
                    cell.viewSurvey?.isHidden = true
                    cell.viewQuiz?.isHidden = true
                    cell.viewStandingClub?.isHidden = true
                    cell.viewChallengeDetails?.isHidden = true
                    cell.buttonHorizontalView?.isHidden = true
                    cell.buttonPotraitView.isHidden = true
                    cell.buttonPotraitView.tag = indexPath.item
                    cell.buttonHorizontalView.tag = indexPath.item
                    cell.selectedIndexPath =  IndexPath(row: indexPath.item, section: 0)
                    cell.btnMore.tag = indexPath.item
                    cell.btnVw1Comment.tag = indexPath.item
                    cell.viewChallengeDetails?.tag = indexPath.item
                    cell.viewStandingClub?.tag = indexPath.item
                    cell.vw1StackVw?.isHidden =  comeFrom == .clubChallengeDetails
                    if comeFromQuiz == true{
                        cell.viewQuizShare.isHidden = true
                    }
                    switch (feeddData.feedType) {
                    case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                        cell.viewbgggg?.backgroundColor = .clear
                        cell.playVideo(feed: feeddData)
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.textViewView1?.text = feeddData.textFeed
                        cell.viewTextView?.isHidden = feeddData.textFeed ?? "" == "" ? true : false
                        cell.setupTextView(textView: cell.textViewView1)
                        cell.configureMediaView()
                    case "Challenge" ,"challenge":
                        DispatchQueue.main.asyncAfter(deadline: .now()) {
                            cell.viewSingleUser?.isHidden = true
                            cell.viewBottomClub?.isHidden = true
                          //  cell.playVideo(feed: feeddData)
                            cell.viewTOTWM.isHidden = true
                            cell.view1.isHidden = false
                            cell.viewLike?.isHidden = false
                            cell.viewComment?.isHidden = false
                            cell.viewShare.isHidden = false
                            cell.viewMore.isHidden = false
                            cell.viewChallengeUser?.isHidden = false
                            cell.viewChallengeDetails?.isHidden = true
                            cell.configureMediaView()
                            
                            var joinBattle = "feed.joinBattle".localized
                            if let alreadyJoin = feeddData.alreadyJoined, alreadyJoin {
                                joinBattle = "feed.joinedBattle".localized
                            }
                            
                            cell.labelAcceptChallenge?.text = feeddData.challengeType == "allPlayer" ? joinBattle : "challenge.acceptChallenge".localized
                        }
                        
                    case "TOTM", "TOTW":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = false
                        cell.teamWMSetup()
                        cell.viewComment?.isHidden = false
                        cell.viewLike?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                    case "ScoreCard":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.configureScoreCardView()
                    case "Text":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = false
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewTextFeed?.isHidden = false
                        cell.configureTextFeedView()
                    case "AcceptChallenge", "acceptChallenge", "Result":
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            cell.view1.isHidden = false
                            cell.viewTOTWM.isHidden = true
                            cell.viewLike?.isHidden = feeddData.feedType != "Result"
                            cell.viewComment?.isHidden = cell.viewLike.isHidden
                            cell.viewShare?.isHidden = cell.viewLike.isHidden
                            cell.viewLike?.isHidden = false
                            cell.viewMore.isHidden = false
                            cell.viewSingleUser?.isHidden = true
                            cell.viewChallengeUser?.isHidden = false
                            cell.viewBottomClub?.isHidden = true
                            cell.acceptChallengeViewSetup()
                        }
                    case "survey":
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewSurvey?.isHidden = false
                        cell.surveyFeedSetup()
                    case "quiz":
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewQuiz?.isHidden = false
                        cell.quizFeedSetup()
                    case "grintafy","club":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = true
                        cell.viewComment?.isHidden = true
                        cell.viewMore?.isHidden = true
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = true
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = false
                        cell.viewClubJoin?.isHidden = false
                        cell.grintafyAndClubChallenge()
                    case "clubNews":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewParentClubNews?.isHidden = false
                        cell.viewClubNewsDesc?.isHidden = false
                        cell.handleClubNews()
                    case "clubStanding":
                        cell.view1.isHidden = false
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.viewStandingClub?.isHidden = false
                        cell.handleStandingClub(feedData: feeddData)
                    default:
                        cell.view1.isHidden = true
                        cell.viewTOTWM.isHidden = true
                        cell.viewLike?.isHidden = false
                        cell.viewComment?.isHidden = false
                        cell.viewShare.isHidden = false
                        cell.viewViewsCount?.isHidden = true
                        cell.viewMore.isHidden = false
                        cell.viewSingleUser?.isHidden = true
                        cell.viewChallengeUser?.isHidden = true
                        cell.viewBottomClub?.isHidden = true
                        cell.view5?.isHidden = false
                        cell.configureAdsView()
                        /* cell.setContentViewController(controller: {
                         //  let controller = ContentViewController()
                         //  let controller = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "FeedSurveyVC") as? FeedSurveyVC
                         controllerFeedd = StoryboardScene.Feed2.feedViewController.instantiate()
                         controllerFeedd.view.translatesAutoresizingMaskIntoConstraints = false
                         controllerFeedd.feed = feeddData
                         controllerFeedd.index = indexPath.row
                         controllerFeedd.pageType = .foryou
                         controllerFeedd.initializeFeed()
                         controllerFeedd.stopVideo()
                         return controllerFeedd
                         }())*/
                    }
                    if UserDefaults.standard.object(forKey: "isGLiveEnabled") != nil {
                        cell.alignAccToDevice()
                    }
                    if comeFrom == .successPage{
                        cell.viewMenu.isHidden = true
                    }
                    return cell
                }
                
            }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        
        (cell as? FeedTVCell)?.removePlayer()
     //   (cell as? FeedTVCell)?.viewPlayIcon.isHidden = false
        
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool

        
       // let i = IndexPath(row: indexPath.row-1, section: 0)
   //     guard let cell = tableView.cellForRow(at: i) as? FeedTVCell else { return }
        
      //  if indexPath.row == 0 {
//            if visibleCell != nil {
//                visibleCell?.removePlayer()
//            }
                
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
                    print(indexPath.row)
            
            if comeFrom == .clubProfilePost{

                willDisplayVisibleCell = cell as? FeedTVCell
                
                
                if willDisplayVisibleCell?.mediaPlayerView != nil{
                    willDisplayVisibleCell?.removePlayer()
                }
                
            //    let feeddData = profilePostfeed[selectedIndex]
                    let feeddData = (comeFrom == .clubProfilePost)
                           ? profilePostfeed[selectedIndex]
                           : profilePostfeed[indexPath.row]
              //  if selectedIndex + 1 == indexPath.row {
                  //  selectedIndex = 0
                //}
                willDisplayVisibleCell?.viewChallengeDetails?.isHidden = true
                switch (feeddData.feedType) {
                case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                    guard let feedData1 = feeddData.activityImage?.first else {return}
                    //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                    
                    
                    
                    
                    if tutorialMenu != nil {
                        // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                        //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                        // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                        // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                        //   }
                        
                        
                        
                        
                        if let url = URL(string: ^feedData1.original) {
                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                oldCell.removePlayer()
                            }
                            willDisplayVisibleCell = cell as? FeedTVCell
                            visibleCell = willDisplayVisibleCell
                            visibleCell?.configure(with: url)

                          //  willDisplayVisibleCell?.configure(with: url)
                            
                            
//                                            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
//                                                self.willDisplayVisibleCell?.didTapSingleOnScreen()
//                                                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//                                                    //self.willDisplayVisibleCell?.didTapSingleOnScreen()
//                                                }
//                                            }
                            
                           
                            
                            
                        }
                        
                        
                    }else{
                        
                        if let url = URL(string: ^feedData1.original) {
                            
                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                oldCell.removePlayer()
                            }
                            willDisplayVisibleCell = cell as? FeedTVCell
                            visibleCell = willDisplayVisibleCell
                            visibleCell?.configure(with: url)
                            
                            
                        }
                        
                        //willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                        
                    }
                    //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                    // apiViewFeed(feed: feeddData)
                    
                    
                case "Challenge" ,"challenge":
                    guard let feedData1 = feeddData.activityImage?.first else {return}
                    if tutorialMenu != nil {
                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                        //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                        if let url = URL(string: ^feedData1.original) {
                            
                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                oldCell.removePlayer()
                            }
                            willDisplayVisibleCell = cell as? FeedTVCell
                            visibleCell = willDisplayVisibleCell
                            visibleCell?.configure(with: url)
                            
                            
                        }
                    }else{
                        if let url = URL(string: ^feedData1.original) {
                            
                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                oldCell.removePlayer()
                            }
                            willDisplayVisibleCell = cell as? FeedTVCell
                            visibleCell = willDisplayVisibleCell
                            visibleCell?.configure(with: url)
                            
                            
                        }
                        //  willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                        
                    }
                    //willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                    // apiViewFeed(feed: feeddData)
                    
                    
                case "TOTM", "TOTW":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                    
                case "ScoreCard":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                    
                case "Text":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                case "AcceptChallenge", "acceptChallenge", "Result":
                    
                    guard let feedData1 = feeddData.activityImage?.first else {return}
                    
                    if ^feedData1.isVideo{
                        
                        //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                        
                        if let url = URL(string: ^feeddData.challengeThumbnail){
                            //                    mediaPlayerView.isAutoReplay = false
                            
                            // }
                            
                            //                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
                            //                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
                            //                                    }
                            
                            
                            if tutorialMenu != nil {
                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                
                                
                                //  if let url = URL(string: ^feedData1.original) {
                                
                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                    oldCell.removePlayer()
                                }
                                willDisplayVisibleCell = cell as? FeedTVCell
                                visibleCell = willDisplayVisibleCell
                                visibleCell?.configure(with: url)
                                
                                visibleCell?.mediaPlayerView?.isAutoReplay = false
                                //  }
                                
                            }else{
                                // if let url = URL(string: ^feedData1.original) {
                                
                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                    oldCell.removePlayer()
                                }
                                willDisplayVisibleCell = cell as? FeedTVCell
                                visibleCell = willDisplayVisibleCell
                                visibleCell?.configure(with: url)
                                
                                
                                // }
                                //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                                willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                            }
                            willDisplayVisibleCell?.imageViewMedia.isHidden = false
                            //  willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                            
                            //  apiViewFeed(feed: feeddData)
                            
                        } else {
                            if let url = URL(string: ^feedData1.original){
                                
                                
                                
                                
                                if tutorialMenu != nil {
                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                    //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                    //if let url = URL(string: ^feedData1.original) {
                                    
                                    if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                        oldCell.removePlayer()
                                    }
                                    willDisplayVisibleCell = cell as? FeedTVCell
                                    visibleCell = willDisplayVisibleCell
                                    visibleCell?.configure(with: url)
                                    
                                    
                                    //  }
                                    
                                }else{
                                    // if let url = URL(string: ^feedData1.original) {
                                    
                                    if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                        oldCell.removePlayer()
                                    }
                                    willDisplayVisibleCell = cell as? FeedTVCell
                                    visibleCell = willDisplayVisibleCell
                                    visibleCell?.configure(with: url)
                                    
                                    //  }
                                    // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
//                                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                }
                                
                                willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                
                                
                                //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                //   apiViewFeed(feed: feeddData)
                                
                                //                        mediaPlayerView.play(for:  url)
                            }
                            
                            
                        }
                        
                        
                        
                    }else{
                        
                        if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                            willDisplayVisibleCell?.mediaPlayerView?.pause()
                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                        }
                        willDisplayVisibleCell?.imageViewMedia.isHidden = false
                        willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    }
                    
                    
                    
                    //need to recomment
                    handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                    
                    
                    
                    //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                    //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                    // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                    
                case "survey":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                case "quiz":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                case "grintafy","club":
                    guard let feedData1 = feeddData.activityImage?.first else {return}
                    
                    if ^feedData1.isVideo {
                        var feedUrl = ^feedData1.original
                        //                if index <= 19 {
                        //                    feedUrl = arrayDummyVideo[index]
                        //                }
                        if let url = URL(string: feedUrl) {
                            
                            if tutorialMenu != nil {
                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                
                                //  if let url = URL(string: ^feedData1.original) {
                                
                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                    oldCell.removePlayer()
                                }
                                willDisplayVisibleCell = cell as? FeedTVCell
                                visibleCell = willDisplayVisibleCell
                                visibleCell?.configure(with: url)
                                
                                
                                //  }
                                
                            }else{
                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                    oldCell.removePlayer()
                                }
                                willDisplayVisibleCell = cell as? FeedTVCell
                                visibleCell = willDisplayVisibleCell
                                visibleCell?.configure(with: url)
                                //  willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
//                                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                            }
                            
                            //  willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                            //  apiViewFeed(feed: feeddData)
                        }
                        
                    }else{
                        
                        if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                            willDisplayVisibleCell?.mediaPlayerView?.pause()
                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                        }
                        willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    }
                    
                case "clubNews":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                case "clubStanding":
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    
                    
                default:
                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                    /*  guard let feedData1 = feeddData.activityImage?.first else {return}
                     
                     if ^feedData1.isVideo{
                     
                     
                     if tutorialMenu != nil {
                     //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                     //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                     //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                     
                     if let url = URL(string: ^feedData1.original) {
                     
                     willDisplayVisibleCell?.configure(with: url)
                     
                     
                     }
                     }else{
                     if let url = URL(string: ^feedData1.original) {
                     
                     willDisplayVisibleCell?.configure(with: url)
                     }
                     // willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                     willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                     willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                     }
                     
                     
                     // willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                     // apiViewFeed(feed: feeddData)
                     
                     }else{
                     willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                     
                     if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                     willDisplayVisibleCell?.mediaPlayerView?.pause()
                     willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                     willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                     }
                     
                     }*/
                    
                }
            return
                
            }
            
            
            
                    if selectedIndex != 0 {
                        if indexPath.row != 0 {
                            if profilePostfeed.count > 0{
                                if selectedIndex + 1 == indexPath.row {
                                      selectedIndex = 0
                                  }
                                if selectedIndex == indexPath.row{
//                                let checkPostValue = UserDefaults.standard.value(forKey: "CheckPostValue") as? Bool
//                                if checkPostValue == nil {
//                                    UserDefaults.standard.setValue(true, forKey: "CheckPostValue")
//                                    UserDefaults.standard.synchronize()
                                willDisplayVisibleCell = cell as? FeedTVCell
                                
                                
                                if willDisplayVisibleCell?.mediaPlayerView != nil{
                                    willDisplayVisibleCell?.removePlayer()
                                }
                                
                            //    let feeddData = profilePostfeed[selectedIndex]
                                    let feeddData = (comeFrom == .clubProfilePost)
                                           ? profilePostfeed[selectedIndex]
                                           : profilePostfeed[indexPath.row]
                              //  if selectedIndex + 1 == indexPath.row {
                                  //  selectedIndex = 0
                                //}
                                willDisplayVisibleCell?.viewChallengeDetails?.isHidden = true
                                switch (feeddData.feedType) {
                                case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                                    
                                    
                                    
                                    
                                    if tutorialMenu != nil {
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        //   }
                                        
                                        
                                        
                                        
                                        if let url = URL(string: ^feedData1.original) {
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)

                                          //  willDisplayVisibleCell?.configure(with: url)
                                            
                                            
//                                            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
//                                                self.willDisplayVisibleCell?.didTapSingleOnScreen()
//                                                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//                                                    //self.willDisplayVisibleCell?.didTapSingleOnScreen()
//                                                }
//                                            }
                                            
                                           
                                            
                                            
                                        }
                                        
                                        
                                    }else{
                                        
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                            
                                            
                                        }
                                        
                                        //willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        
                                    }
                                    //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    // apiViewFeed(feed: feeddData)
                                    
                                    
                                case "Challenge" ,"challenge":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    if tutorialMenu != nil {
                                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                            
                                            
                                        }
                                    }else{
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                            
                                            
                                        }
                                        //  willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        
                                    }
                                    //willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    // apiViewFeed(feed: feeddData)
                                    
                                    
                                case "TOTM", "TOTW":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                    
                                case "ScoreCard":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                    
                                case "Text":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "AcceptChallenge", "acceptChallenge", "Result":
                                    
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo{
                                        
                                        //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                        
                                        if let url = URL(string: ^feeddData.challengeThumbnail){
                                            //                    mediaPlayerView.isAutoReplay = false
                                            
                                            // }
                                            
                                            //                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
                                            //                                    }
                                            
                                            
                                            if tutorialMenu != nil {
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                
                                                
                                                //  if let url = URL(string: ^feedData1.original) {
                                                
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                
                                                
                                                //  }
                                                
                                            }else{
                                                // if let url = URL(string: ^feedData1.original) {
                                                
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                
                                                
                                                // }
                                                //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                                willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                            }
                                            willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                            //  willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                            
                                            //  apiViewFeed(feed: feeddData)
                                            
                                        } else {
                                            if let url = URL(string: ^feedData1.original){
                                                
                                                
                                                
                                                
                                                if tutorialMenu != nil {
                                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                    //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                    
                                                    //if let url = URL(string: ^feedData1.original) {
                                                    
                                                    if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                        oldCell.removePlayer()
                                                    }
                                                    willDisplayVisibleCell = cell as? FeedTVCell
                                                    visibleCell = willDisplayVisibleCell
                                                    visibleCell?.configure(with: url)
                                                    
                                                    
                                                    //  }
                                                    
                                                }else{
                                                    // if let url = URL(string: ^feedData1.original) {
                                                    
                                                    if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                        oldCell.removePlayer()
                                                    }
                                                    willDisplayVisibleCell = cell as? FeedTVCell
                                                    visibleCell = willDisplayVisibleCell
                                                    visibleCell?.configure(with: url)
                                                    
                                                    //  }
                                                    // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
//                                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                                }
                                                
                                                willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                                
                                                
                                                //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                                //   apiViewFeed(feed: feeddData)
                                                
                                                //                        mediaPlayerView.play(for:  url)
                                            }
                                            
                                            
                                        }
                                        
                                        
                                        
                                    }else{
                                        
                                        if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                            willDisplayVisibleCell?.mediaPlayerView?.pause()
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                        }
                                        willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    }
                                    
                                    
                                    
                                    //need to recomment
                                    handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                                    
                                    
                                    
                                    //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                                    //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                    // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                case "survey":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "quiz":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "grintafy","club":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo {
                                        var feedUrl = ^feedData1.original
                                        //                if index <= 19 {
                                        //                    feedUrl = arrayDummyVideo[index]
                                        //                }
                                        if let url = URL(string: feedUrl) {
                                            
                                            if tutorialMenu != nil {
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                
                                                //  if let url = URL(string: ^feedData1.original) {
                                                
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                
                                                
                                                //  }
                                                
                                            }else{
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                //  willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
//                                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                            }
                                            
                                            //  willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                            //  apiViewFeed(feed: feeddData)
                                        }
                                        
                                    }else{
                                        
                                        if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                            willDisplayVisibleCell?.mediaPlayerView?.pause()
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                        }
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    }
                                    
                                case "clubNews":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "clubStanding":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                default:
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    /*  guard let feedData1 = feeddData.activityImage?.first else {return}
                                     
                                     if ^feedData1.isVideo{
                                     
                                     
                                     if tutorialMenu != nil {
                                     //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                     //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                     //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                     
                                     if let url = URL(string: ^feedData1.original) {
                                     
                                     willDisplayVisibleCell?.configure(with: url)
                                     
                                     
                                     }
                                     }else{
                                     if let url = URL(string: ^feedData1.original) {
                                     
                                     willDisplayVisibleCell?.configure(with: url)
                                     }
                                     // willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                     willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                     willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                     }
                                     
                                     
                                     // willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                     // apiViewFeed(feed: feeddData)
                                     
                                     }else{
                                     willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                     
                                     if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                     willDisplayVisibleCell?.mediaPlayerView?.pause()
                                     willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                     willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                     }
                                     
                                     }*/
                                    
                                }
                            }
                            
                        }
                    }
                    }else{
                        
                        if profilePostfeed.count > 0{
                            if indexPath.row != 2{
                                willDisplayVisibleCell = cell as? FeedTVCell
                                
                                if willDisplayVisibleCell?.mediaPlayerView != nil{
                                    willDisplayVisibleCell?.removePlayer()
                                }
                                
                               // let feeddData = profilePostfeed[indexPath.row]
                                let feeddData = (comeFrom == .clubProfilePost)
                                       ? profilePostfeed[selectedIndex]
                                       : profilePostfeed[indexPath.row]
                                willDisplayVisibleCell?.viewChallengeDetails?.isHidden = true
                                switch (feeddData.feedType) {
                                case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                                    
                                    
                                    
                                    
                                    if tutorialMenu != nil {
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                        // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        //   }
                                        
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                         //   willDisplayVisibleCell?.configure(with: url)
                                            
                                            //if firstPlayVideo == true{
                                              //  firstPlayVideo = false
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                          //  }
                                            
                                        }
                                        
                                        
                                    }else{
                                        
                                        if let url = URL(string: ^feedData1.original) {
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                            
                                            
                                        }
                                        
                                        //willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        
                                    }
                                    //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    // apiViewFeed(feed: feeddData)
                                    
                                    
                                case "Challenge" ,"challenge":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    if tutorialMenu != nil {
                                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                        //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                        //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                            
                                            
                                        }
                                    }else{
                                        if let url = URL(string: ^feedData1.original) {
                                            
                                            if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                oldCell.removePlayer()
                                            }
                                            willDisplayVisibleCell = cell as? FeedTVCell
                                            visibleCell = willDisplayVisibleCell
                                            visibleCell?.configure(with: url)
                                            
                                            
                                        }
                                        //  willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                        willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                        
                                    }
                                    //willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                    // apiViewFeed(feed: feeddData)
                                    
                                    
                                case "TOTM", "TOTW":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                    
                                case "ScoreCard":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                    
                                case "Text":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "AcceptChallenge", "acceptChallenge", "Result":
                                    
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo{
                                        
                                        //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                        
                                        if let url = URL(string: ^feeddData.challengeThumbnail){
                                            //                    mediaPlayerView.isAutoReplay = false
                                            
                                            // }
                                            
                                            //                                    if  (cell as? FeedTVCell)?.mediaPlayerView != nil{
                                            //                                        (cell as? FeedTVCell)?.mediaPlayerView = nil
                                            //                                    }
                                            
                                            
                                            if tutorialMenu != nil {
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                
                                                
                                                //  if let url = URL(string: ^feedData1.original) {
                                                
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                
                                                
                                                //  }
                                                
                                            }else{
                                                // if let url = URL(string: ^feedData1.original) {
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                
                                                
                                                // }
                                                //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                                willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                            }
                                            willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                            //  willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                            
                                            //  apiViewFeed(feed: feeddData)
                                            
                                        } else {
                                            if let url = URL(string: ^feedData1.original){
                                                
                                                
                                                
                                                
                                                if tutorialMenu != nil {
                                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                    //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                    //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                    
                                                    //if let url = URL(string: ^feedData1.original) {
                                                    
                                                    if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                        oldCell.removePlayer()
                                                    }
                                                    willDisplayVisibleCell = cell as? FeedTVCell
                                                    visibleCell = willDisplayVisibleCell
                                                    visibleCell?.configure(with: url)
                                                    
                                                    
                                                    //  }
                                                    
                                                }else{
                                                    // if let url = URL(string: ^feedData1.original) {
                                                    
                                                    if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                        oldCell.removePlayer()
                                                    }
                                                    willDisplayVisibleCell = cell as? FeedTVCell
                                                    visibleCell = willDisplayVisibleCell
                                                    visibleCell?.configure(with: url)
                                                    
                                                    
                                                    //  }
                                                    // willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
//                                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                                }
                                                
                                                willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                                
                                                
                                                //   willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                                //   apiViewFeed(feed: feeddData)
                                                
                                                //                        mediaPlayerView.play(for:  url)
                                            }
                                            
                                            
                                        }
                                        
                                        
                                        
                                    }else{
                                        
                                        if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                            willDisplayVisibleCell?.mediaPlayerView?.pause()
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                        }
                                        willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    }
                                    
                                    
                                    
                                    //need to recomment
                                    handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                                    
                                    
                                    
                                    //  (cell as? FeedTVCell)?.incrementViewsCount(feedData: feeddData)
                                    //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                    // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                    
                                case "survey":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "quiz":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "grintafy","club":
                                    guard let feedData1 = feeddData.activityImage?.first else {return}
                                    
                                    if ^feedData1.isVideo {
                                        var feedUrl = ^feedData1.original
                                        //                if index <= 19 {
                                        //                    feedUrl = arrayDummyVideo[index]
                                        //                }
                                        if let url = URL(string: feedUrl) {
                                            
                                            if tutorialMenu != nil {
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                
                                                //  if let url = URL(string: ^feedData1.original) {
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                
                                                
                                                //  }
                                                
                                            }else{
                                                if let oldCell = visibleCell1, oldCell != cell as? FeedTVCell {
                                                    oldCell.removePlayer()
                                                }
                                                willDisplayVisibleCell = cell as? FeedTVCell
                                                visibleCell = willDisplayVisibleCell
                                                visibleCell?.configure(with: url)
                                                //  willDisplayVisibleCell?.mediaPlayerView?.play(for: url )
//                                                willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
//                                                willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                            }
                                            
                                            //  willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                            //  apiViewFeed(feed: feeddData)
                                        }
                                        
                                    }else{
                                        
                                        if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                            willDisplayVisibleCell?.mediaPlayerView?.pause()
                                            willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                            willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                        }
                                        willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    }
                                    
                                case "clubNews":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                case "clubStanding":
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    
                                    
                                default:
                                    willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                    willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                    /*  guard let feedData1 = feeddData.activityImage?.first else {return}
                                     
                                     if ^feedData1.isVideo{
                                     
                                     
                                     if tutorialMenu != nil {
                                     //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                     //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                     //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                     
                                     if let url = URL(string: ^feedData1.original) {
                                     
                                     willDisplayVisibleCell?.configure(with: url)
                                     
                                     
                                     }
                                     }else{
                                     if let url = URL(string: ^feedData1.original) {
                                     
                                     willDisplayVisibleCell?.configure(with: url)
                                     }
                                     // willDisplayVisibleCell?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                     willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .userInteraction)
                                     willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                     }
                                     
                                     
                                     // willDisplayVisibleCell?.incrementViewsCount(feedData: feeddData)
                                     // apiViewFeed(feed: feeddData)
                                     
                                     }else{
                                     willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                     
                                     if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                     willDisplayVisibleCell?.mediaPlayerView?.pause()
                                     willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                     willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                     }
                                     }*/
                                }
                            }
                        }
                    }
                }

        }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UIScreen.main.bounds.height
    }
    
    
    func stopVideoForNotVisible(currentVC:UIViewController) {

    }
    
    
     func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
           // Determine the currently visible cell after scrolling
         
      //   firstPlayVideo = true
         let pageCGFloat = scrollView.contentOffset.y / scrollView.bounds.height
         let pageIndexInt = pageCGFloat.rounded(.toNearestOrAwayFromZero)
         
         print(pageIndexInt)
          if scrollView == profilePostTV {
           if let indexPath = profilePostTV?.indexPathsForVisibleRows?.first {
               willDisplayVisibleCell = profilePostTV?.cellForRow(at: indexPath) as? FeedTVCell
                   
                   print("indexTable",indexPath.row)
                   

               
                   if indexPath.row == 2{
                       
                       
                   if willDisplayVisibleCell != nil {
                       willDisplayVisibleCell?.removePlayer()
                   }
                       
                   let tutorialMenu = UserDefaults.standard.value(forKey: "TutorialMenu") as? Bool
                   
                   
                   
                   // let i = IndexPath(row: indexPath.row-1, section: 0)
                   //     guard let cell = tableView.cellForRow(at: i) as? FeedTVCell else { return }
                   
//                   if scrollView == feedsNewTV {
                      // DispatchQueue.main.asyncAfter(deadline: .now() + 0) { [self] in
                           if profilePostfeed.count > 0{
                               
                               if willDisplayVisibleCell?.mediaPlayerView != nil{
                                   willDisplayVisibleCell?.removePlayer()
                               }
                               
                            //   let feeddData = profilePostfeed[indexPath.row]
                               let feeddData = (comeFrom == .clubProfilePost)
                                      ? profilePostfeed[selectedIndex]
                                      : profilePostfeed[indexPath.row]
                               willDisplayVisibleCell?.viewChallengeDetails?.isHidden = true
                               switch (feeddData.feedType) {
                               case "Media","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   //(cell as? FeedTVCell)?.handleThumbnailBeforeVideo(feedData: feeddData)
                                   
                                   
                                   
                                   
                                   if tutorialMenu != nil {
                                       // (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                       //   DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [self] in
                                       // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                       // (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                       //   }
                                       
                                       if let url = URL(string: ^feedData1.original) {
                                           willDisplayVisibleCell?.removePlayer()
                                           willDisplayVisibleCell?.mediaPlayerView?.removeFromSuperview()
                                           willDisplayVisibleCell?.mediaPlayerView = nil
                                           willDisplayVisibleCell?.configure(with: url)
                                           
                                           
                                       }
                                       
                                       
                                   }else{
                                       
                                       if let url = URL(string: ^feedData1.original) {
                                           
                                           willDisplayVisibleCell?.configure(with: url)
                                           
                                           
                                       }
                                       
                                       //   (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                       willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                       willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                       
                                   }
                                 //  visibleCell?.incrementViewsCount(feedData: feeddData)
                                   //apiViewFeed(feed: feeddData)
                                   
                                   
                               case "Challenge" ,"challenge":
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   if tutorialMenu != nil {
                                       //                            (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                       //                            (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
                                       //                            (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                       if let url = URL(string: ^feedData1.original) {
                                           
                                           willDisplayVisibleCell?.configure(with: url)
                                           
                                           
                                       }
                                   }else{
                                       
                                       if let url = URL(string: ^feedData1.original) {
                                           
                                           willDisplayVisibleCell?.configure(with: url)
                                           
                                           
                                       }
                                       
                                       //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: feedData1.original!)!)
//                                       willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                       willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                       
                                   }
                                 //  visibleCell?.incrementViewsCount(feedData: feeddData)
                                //   apiViewFeed(feed: feeddData)
                                   
                                   
                               case "TOTM", "TOTW":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                                   
                               case "ScoreCard":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                                   
                               case "Text":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "AcceptChallenge", "acceptChallenge", "Result":
                                   
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   if ^feedData1.isVideo{
                                       
                                       //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                                       
                                       if let url = URL(string: ^feeddData.challengeThumbnail){
                                           //                    mediaPlayerView.isAutoReplay = false
                                           
                                           // }
                                           
                                           if willDisplayVisibleCell?.mediaPlayerView != nil{
                                               willDisplayVisibleCell?.mediaPlayerView = nil
                                           }
                                           
                                           
                                           if tutorialMenu != nil {
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                               
                                               
                                               //  if let url = URL(string: ^feedData1.original) {
                                               
                                               willDisplayVisibleCell?.configure(with: url)
                                               
                                               
                                               //  }
                                               
                                           }else{
                                               willDisplayVisibleCell?.configure(with: url)
                                               //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                               willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                               willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                           }
                                           willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                       //    visibleCell?.incrementViewsCount(feedData: feeddData)
                                           
                                        //   apiViewFeed(feed: feeddData)
                                           
                                       } else {
                                           if let url = URL(string: ^feedData1.original){
                                               
                                               
                                               
                                               
                                               if tutorialMenu != nil {
                                                   //                                        (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                                   //                                        (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                                   //                                        (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                                   
                                                   //if let url = URL(string: ^feedData1.original) {
                                                   
                                                   willDisplayVisibleCell?.configure(with: url)
                                                   
                                                   
                                                   //  }
                                                   
                                               }else{
                                                   willDisplayVisibleCell?.configure(with: url)

                                                   // (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
//                                                   willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                               }
                                               
                                               willDisplayVisibleCell?.imageViewMedia.isHidden = true
                                               
                                               
                                            //   visibleCell?.incrementViewsCount(feedData: feeddData)
                                           //    apiViewFeed(feed: feeddData)
                                               
                                               //                        mediaPlayerView.play(for:  url)
                                           }
                                           
                                           
                                       }
                                       
                                       
                                       
                                   }else{
                                       
                                       if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                           willDisplayVisibleCell?.mediaPlayerView?.pause()
                                           willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       willDisplayVisibleCell?.imageViewMedia.isHidden = false
                                       willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   }
                                   
                                   handleDelayTimerChallenge(feed: feeddData, selectedIndexPath: IndexPath(row: indexPath.item, section: 0))
                                   
                               case "survey":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "quiz":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "grintafy","club":
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   if ^feedData1.isVideo {
                                       var feedUrl = ^feedData1.original
                                       //                if index <= 19 {
                                       //                    feedUrl = arrayDummyVideo[index]
                                       //                }
                                       if let url = URL(string: feedUrl) {
                                           
                                           if tutorialMenu != nil {
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                               //                                    (cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               //                                    (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                               
                                               //  if let url = URL(string: ^feedData1.original) {
                                               
                                               willDisplayVisibleCell?.configure(with: url)
                                               
                                               
                                               //  }
                                               
                                           }else{
                                               //(cell as? FeedTVCell)?.mediaPlayerView?.play(for: url )
                                               willDisplayVisibleCell?.configure(with: url)

//                                               willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                               willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                           }
                                           
                                       //    visibleCell?.incrementViewsCount(feedData: feeddData)
                                       //    apiViewFeed(feed: feeddData)
                                       }
                                       
                                   }else{
                                       
                                       if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                           willDisplayVisibleCell?.mediaPlayerView?.pause()
                                           willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   }
                                   
                               case "clubNews":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               case "clubStanding":
                                   willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                   
                                   
                               default:
                                   
                                   guard let feedData1 = feeddData.activityImage?.first else {return}
                                   
                                   if ^feedData1.isVideo{
                                       
                                       
                                       if tutorialMenu != nil {
                                           //                                (cell as? FeedTVCell)?.mediaPlayerView?.pause(reason: .userInteraction)
                                           //                                (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                           //                                (cell as? FeedTVCell)?.viewPlayIcon.isHidden = true
                                           
                                           if let url = URL(string: ^feedData1.original) {
                                               
                                               willDisplayVisibleCell?.configure(with: url)
                                               
                                               
                                           }
                                       }else{
                                           //  (cell as? FeedTVCell)?.mediaPlayerView?.play(for: URL(string: ^feedData1.original)!)
                                           
                                           if let url = URL(string: ^feedData1.original) {
                                               
                                               willDisplayVisibleCell?.configure(with: url)
                                               
                                               
                                           }
                                           
//                                           willDisplayVisibleCell?.mediaPlayerView?.pause()
//                                           willDisplayVisibleCell?.viewPlayIcon.isHidden = false
                                       }
                                       
                                       
                                     //  visibleCell?.incrementViewsCount(feedData: feeddData)
                                     //  apiViewFeed(feed: feeddData)
                                       
                                   }else{
                                       willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                       
                                       if willDisplayVisibleCell?.mediaPlayerView?.state == .playing{
                                           willDisplayVisibleCell?.mediaPlayerView?.pause()
                                           willDisplayVisibleCell?.mediaPlayerView?.pause(reason: .hidden)
                                           willDisplayVisibleCell?.viewPlayIcon.isHidden = true
                                       }
                                       
                                   }
                                   
                               }
                               
                               
                           }
                      // }
                   }
               
           }
         }
       }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        let offsetY = scrollView.contentOffset.y
           let contentHeight = scrollView.contentSize.height

           if offsetY > contentHeight - scrollView.frame.size.height {

               print("loadSaved")
             
               
               // increments the number of the page to request
             //  indexOfPageToRequest += 1

               // call your API for more data
              // loadSaved(indexOfPageToRequest)

               // tell the table view to reload with the new data
              // self.tableView.reloadData()
           }
        
//        let pageNo = scrollView.currentPage
//
//        print(pageNo)
        
        let pageCGFloat = scrollView.contentOffset.y / scrollView.bounds.height
        let pageIndexInt = pageCGFloat.rounded(.toNearestOrAwayFromZero)
       // print("scroll did scroll",pageIndexInt)
    
        
        if scrollView == profilePostTV{
            if let indexPath = profilePostTV.indexPathsForVisibleRows?.first {
                let visibleCell = profilePostTV.cellForRow(at: indexPath) as? FeedTVCell
                
                print("indexTable",indexPath.row)
                
                if selectedIndex != 0 {
                    if indexPath.row != 0{
                        if selectedIndex != indexPath.row{
                            UserDefaults.standard.removeObject(forKey: "CheckPostValue")
                            UserDefaults.standard.synchronize()
                            selectedIndex = 0
                        }
                        
                    }
                }
            }

            if noFeedData == false{
                if pageIndexInt == 6.0 {
                    if feedDataFirst == true{
                        feedDataFirst = false
                        feedPageNo = 6.0
                        self.pageNumberFeed += 1
                        if comeFrom == .discoverPage || comeFrom == .successPage{
                            self.autoScroll = false
                            self.pageNo += 1
                            self.paginationVideo = true
                            self.getDiscoverVideos(comeFrom: comeFrom ?? .discoverPage)
                        }else{
                            self.presenter.updatefetchFeeds(pgNo: self.pageNumberFeed, userId: self.userId ?? "", featuredGoal: isFeaturedGoal, featuredSkills: isFeaturedSkill, challengeId: challenge?._id,categoryId: weekChallengeCategory?._id)
                        }
                    }
                }else{
                    if pageIndexInt == feedPageNo + 10.0{
                        feedPageNo = feedPageNo + 10.0
                        self.pageNumberFeed += 1
                        if comeFrom == .discoverPage || comeFrom == .successPage{
                            self.autoScroll = false
                            self.pageNo += 1
                            self.paginationVideo = true
                            self.getDiscoverVideos(comeFrom: comeFrom ?? .discoverPage)
                        }else{
                            self.presenter.updatefetchFeeds(pgNo: self.pageNumberFeed, userId: self.userId ?? "", featuredGoal: isFeaturedGoal, featuredSkills: isFeaturedSkill, challengeId: challenge?._id,categoryId: weekChallengeCategory?._id)
                        }
                      
                    }
                }
            }
        }
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        print(scrollView)
    }
    
    func scrollViewWillBeginDecelerating(_ scrollView: UIScrollView) {
        print(scrollView)
    }
    
}


extension ItemsViewController{
    
    func getContentType(urlPath: String, completion:@escaping (String)->()) {
        if let url = URL(string: urlPath) {
            
            var request = URLRequest(url: url)
            request.httpMethod = "HEAD"
            
            let task = URLSession.shared.dataTask(with: request) { _, response, error in
                completion(^response?.mimeType)
            }
           
            task.resume()
        }
    }
    
}
