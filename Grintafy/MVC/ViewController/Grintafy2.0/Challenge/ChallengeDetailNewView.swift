//
//  ChallengeDetailNewView.swift
//  Grintafy
//
//  Created by admin on 27/09/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import BottomSheet
import Photos
import EZSwiftExtensions
import GSPlayer
import AVKit

class ChallengeDetailNewView: UIView {
    
    // MARK: - Outlets
    @IBOutlet var viewContent: UIView!
    @IBOutlet weak var tableviewVideoComments: UITableView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var labelSecondTap: UILabel!
    @IBOutlet weak var labelFirstTap: UILabel!
    @IBOutlet weak var tableViewCommentsHC: NSLayoutConstraint!
    @IBOutlet weak var labelComments: UILabel!
    
    @IBOutlet weak var viewPlayerFirst: VideoPlayerView!
    @IBOutlet weak var viewPlayerSecond: VideoPlayerView!
    // @IBOutlet weak var viewPlayerFirst: UIView!
   // @IBOutlet weak var viewPlayerSecond: UIView!

    @IBOutlet weak var imageViewUserPlayerFirst: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewUserPlayerSecond: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var labelVotesFirst: UILabel!
    @IBOutlet weak var labelVotesSecond: UILabel!
    
    @IBOutlet weak var buttonPlayFirst: UIButton!
    @IBOutlet weak var buttonPlaySecond: UIButton!
    
    @IBOutlet weak var viewVoteFirst: UIView!
    @IBOutlet weak var viewVoteSecond: UIView!
    
    @IBOutlet weak var textViewComment: ABCAutoCompleteTextView?
    @IBOutlet weak var labelVoteTime: UILabel!
    @IBOutlet weak var scrollView: TransView!
    @IBOutlet weak var viewSuggestedList: UIView!
    
    @IBOutlet weak var viewTapFirst: UIView!
    @IBOutlet weak var viewGiftFirst: UIView!
    @IBOutlet weak var viewTapSecond: UIView!
    @IBOutlet weak var viewGiftSecond: UIView!
    
    @IBOutlet weak var labelWinnerPerSecond: UILabel!
    @IBOutlet weak var labelWinnerVoteSecond: UILabel!
    @IBOutlet weak var viewWinnerSecond: UIView!
    @IBOutlet weak var imageViewWinnerSecondWC: NSLayoutConstraint!
    @IBOutlet weak var imageViewWinnerSecond: UIImageView!
    
    @IBOutlet weak var labelWinnerPerFirst: UILabel!
    @IBOutlet weak var labelWinnerVoteFirst: UILabel!
    @IBOutlet weak var viewWinnerFirst: UIView!
    @IBOutlet weak var imageViewWinnerFirstWC: NSLayoutConstraint!
    @IBOutlet weak var imageViewWinnerFirst: UIImageView!
    
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var progressViewFirst: UIView!
    @IBOutlet weak var progressViewSecond: UIView!
    
    @IBOutlet weak var progressViewFirstWC: NSLayoutConstraint!
    @IBOutlet weak var progressViewSecondWC: NSLayoutConstraint!
    
    @IBOutlet weak var imageViewStickerGif: UIImageView!
    @IBOutlet weak var buttonSend: UIButton!
    
    @IBOutlet weak var viewEmpty: UIView!
    @IBOutlet weak var viewCoinBattle: UIView!
    @IBOutlet weak var lblCoinBattle: UILabel!
    
    @IBOutlet weak var viewHeaderChallenge: UIView!
    @IBOutlet weak var viewPlayerTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewHeaderChallengeHeightConstraint: NSLayoutConstraint! //56
    
    @IBOutlet weak var viewShieldLeftTopConstraint: NSLayoutConstraint! //15
    
    @IBOutlet weak var viewShieldRightTopConstraint: NSLayoutConstraint! //15
    
    @IBOutlet weak var viewSecondTopConstraint: NSLayoutConstraint! //30
    @IBOutlet weak var viewFirstTopConstraint: NSLayoutConstraint! //30
    
    @IBOutlet weak var viewCommentBottomConstrain: NSLayoutConstraint! //20
    @IBOutlet weak var vsIconTopConstraint: NSLayoutConstraint!//28
    
    @IBOutlet weak var viewPlayerBattleDetailProportionHeightConstraint: NSLayoutConstraint! //0.5
    @IBOutlet weak var viewPlayerBattleFeedDetailProportionalHeight: NSLayoutConstraint! //0.72
    @IBOutlet weak var viewPlayerViewBottomContraint: NSLayoutConstraint! //20
    @IBOutlet weak var viewbelowPlayerMainView: UIView!
    @IBOutlet weak var viewCommentTime: UIView!
    @IBOutlet weak var lblCommentsFeedBattle: UILabel!
    @IBOutlet weak var lblVoteTimeFeedBattle: UILabel!
    
    @IBOutlet weak var btnFeedShare: UIButton!
    @IBOutlet weak var btnFeedShareWidthConstraint: NSLayoutConstraint! //44
    @IBOutlet weak var btnFeedShareTrailingConstraint: NSLayoutConstraint! //10
    
    @IBOutlet weak var imgViewLeftGiff: UIImageView!
    @IBOutlet weak var imgViewRightGif: UIImageView!
    
    @IBOutlet weak var viewTapFirstBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var viewTapSecondBottomConstraint: NSLayoutConstraint!
  //  @IBOutlet weak var btnTapFirstBottomConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewFullScreenFirst: UIView!
    @IBOutlet weak var viewFullScreenSecond: UIView!
    
    // MARK: - Properties
    var checkPlayer = false
    var isFromDeepLink = false
    var feedID: String?
    var index: Int!
    var feed: Feeds?
    var challengeModel: ChallengeDetailModel?
    var arrayComments: [ChallengeDetailCommentsModel]?
    var voteTimer: Timer?
    var selectedIndexPath : IndexPath?
    var delegate: ChallengeDetailDelegate?
    var audioPlayer: AVAudioPlayer?
    var openFromFeedBattle = false
    var selectedTapVote = ""
    
    // First Player
    private let playerLayerFirst: AVPlayerLayer = {
        return AVPlayerLayer()
    }()

    private var playerFirst: AVPlayer? {
        return self.playerLayerFirst.player
    }

    private var isPlayingFirst: Bool {
        guard let player = self.playerFirst else { return false }
        return player.rate != 0 && player.error == nil
    }

    private var urlFirst: URL? {
        didSet {
            if let url = self.urlFirst {
               // self.playerLayerFirst.player = AVPlayer(url: url)
              //  self.playerLayerFirst.frame = self.viewPlayerFirst.bounds
              //  self.playerLayerFirst.videoGravity = .resizeAspectFill
               // VideoPreloadManager.shared.set(waiting:[url])
                viewPlayerFirst?.contentMode = .scaleAspectFill
                viewPlayerFirst?.play(for: url)
                
            }
        }
    }

    private var assetFirst: AVAsset? {
        didSet {
            if let asset = self.assetFirst {
//                self.playerLayerFirst.player = AVPlayer(playerItem: AVPlayerItem(asset: asset))
//                self.playerLayerFirst.frame = self.viewPlayerFirst.bounds
                
            }
        }
    }
    
    // Second Player
    private let playerLayerSecond: AVPlayerLayer = {
        return AVPlayerLayer()
    }()

    private var playerSecond: AVPlayer? {
        return self.playerLayerSecond.player
    }

    private var isPlayingSecond: Bool {
        guard let player = self.playerSecond else { return false }
        return player.rate != 0 && player.error == nil
    }

    private var urlSecond: URL? {
        didSet {
            if let url = self.urlSecond {
               // VideoPreloadManager.shared.set(waiting:[url])
                viewPlayerSecond?.contentMode = .scaleAspectFill
                viewPlayerSecond?.play(for: url)
                
//                self.playerLayerSecond.player = AVPlayer(url: url)
//                self.playerLayerSecond.frame = self.viewPlayerSecond.bounds
//                self.playerLayerSecond.videoGravity = .resizeAspectFill
                
            }
        }
    }

    private var assetSecond: AVAsset? {
        didSet {
            if let asset = self.assetSecond {
//                self.playerLayerSecond.player = AVPlayer(playerItem: AVPlayerItem(asset: asset))
//                self.playerLayerSecond.frame = self.viewPlayerSecond.bounds
                
            }
        }
    }
    private var originalPullUpControllerViewSize: CGSize = .zero
    
    
    
    static func instantiateBattle(feed: Feeds?, andIndex index: Int, isPlaying: Bool = false,type:ENUM_FEED_TAB,isFromChallenge:Bool = false,isFromChallengeCategorySubmissions:Bool = false) -> UIViewController {
        
//        vc.feed = feed
      //  vc.selectedIndexPath = selectedIndexPath
      // vc.delegate = self
    
        let viewController = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
        viewController.feed = feed
       // viewController.feedID = "6654904f71cf4dbc938173fb"
        viewController.openFromFeedBattle = true
       //viewController.selectedIndexPath = selectedIndexPath
    //    viewController.isPlaying = isPlaying
      //  viewController.pageType = type
        //        viewController.shouldBackBtnHide = !isPlaying
       // viewController.isFromChallenge = isFromChallenge
        //viewController.isFromChallengeCategorySubmissions = isFromChallengeCategorySubmissions
        return viewController
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib () {
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commitInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commitInit()
    }
    
    func viewDidLoad(){
        NotificationCenter.default.addObserver(self, selector: #selector(screenCaptureDidChange),
                                               name: UIScreen.capturedDidChangeNotification,
                                               object: nil)
    }
    
    @objc func screenCaptureDidChange() {
        debugPrint("screenCaptureDidChange.. isCapturing: \(UIScreen.main.isCaptured)")
        if openFromFeedBattle == true{
           // DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.viewTapFirstBottomConstraint?.constant = -185
                self.viewTapSecondBottomConstraint?.constant = -185
                self.viewPlayerBattleDetailProportionHeightConstraint?.isActive = false
                self.viewPlayerBattleFeedDetailProportionalHeight?.isActive = true
                self.viewPlayerViewBottomContraint?.isActive = true
                self.setNeedsLayout()
                self.layoutIfNeeded()
                self.setNeedsDisplay()
         //   }
            
            let button = UIButton(frame: CGRect(x: viewTapFirst.frame.origin.x, y: viewTapFirst.frame.origin.y - 195, width: viewTapFirst.frame.width, height: viewTapFirst.frame.height))
             button.backgroundColor = .clear
           //  button.setTitle("Test Button", forState: .Normal)
            button.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)

             self.addSubview(button)
            
            let buttonGift = UIButton(frame: CGRect(x: viewGiftFirst.frame.origin.x, y: viewGiftFirst.frame.origin.y - 195, width: viewGiftFirst.frame.width, height: viewGiftFirst.frame.height))
            buttonGift.backgroundColor = .clear
           //  button.setTitle("Test Button", forState: .Normal)
            buttonGift.addTarget(self, action: #selector(buttonGiftAction), for: .touchUpInside)

             self.addSubview(buttonGift)
            
            
            
            let button1 = UIButton(frame: CGRect(x: viewTapSecond.frame.origin.x + 200, y: viewTapSecond.frame.origin.y - 195, width: viewTapSecond.frame.width, height: viewTapSecond.frame.height))
             button1.backgroundColor = .clear
           //  button.setTitle("Test Button", forState: .Normal)
            button1.addTarget(self, action: #selector(button1Action), for: .touchUpInside)

             self.addSubview(button1)
            
            
            
            let buttonGift1 = UIButton(frame: CGRect(x: viewGiftSecond.frame.origin.x + 200, y: viewGiftSecond.frame.origin.y - 195, width: viewGiftSecond.frame.width, height: viewGiftSecond.frame.height))
            buttonGift1.backgroundColor = .clear
           //  button.setTitle("Test Button", forState: .Normal)
            buttonGift1.addTarget(self, action: #selector(buttonGift1Action), for: .touchUpInside)

             self.addSubview(buttonGift1)
            
            
            let buttonPlayer = UIButton(frame: CGRect(x: viewFullScreenFirst.frame.origin.x, y: viewFullScreenFirst.frame.origin.y - 195, width: viewFullScreenFirst.frame.width, height: viewFullScreenFirst.frame.height))
            buttonPlayer.backgroundColor = .clear
           //  button.setTitle("Test Button", forState: .Normal)
            buttonPlayer.addTarget(self, action: #selector(buttonPlayerAction), for: .touchUpInside)

             self.addSubview(buttonPlayer)
            
            
            let buttonPlayer1 = UIButton(frame: CGRect(x: viewFullScreenSecond.frame.origin.x + 200, y: viewFullScreenSecond.frame.origin.y - 195, width: viewFullScreenSecond.frame.width, height: viewFullScreenSecond.frame.height))
            buttonPlayer1.backgroundColor = .clear
           //  button.setTitle("Test Button", forState: .Normal)
            buttonPlayer1.addTarget(self, action: #selector(buttonPlayer1Action), for: .touchUpInside)

             self.addSubview(buttonPlayer1)
            
         
         //   btnTapFirstBottomConstraint?.constant = -185
            
      
        }
        if !UIScreen.main.isCaptured {
            //TODO: They stopped capturing..
        } else {
            //TODO: They started capturing..
            debugPrint("screenCaptureDidChange - is recording screen")
        }
    }
    
    
    @objc func buttonPlayerAction(sender: UIButton!) {
        checkPlayer = true
        UserDefaults.standard.set(true, forKey: "checkPlayerBattle")
        UserDefaults.standard.synchronize()
     /*   let controller = StoryboardScene.ChallengeV2.challengeDetailVideoPlayerVC.instantiate()
       // controller.modalPresentationStyle = .fullScreen
        controller.identifier = urlFirst?.absoluteString ?? ""
        self.pushVC(controller)*/
      //  playVideo(identifier: urlFirst?.absoluteString ?? "")
        
        if openFromFeedBattle == true{
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            
            let vc = StoryboardScene.ChallengeV2.challengeDetailVideoPlayerVC.instantiate()
            navigationController.modalPresentationStyle = .custom
            vc.identifier = urlFirst?.absoluteString ?? ""
            
            navigationController.viewControllers = [vc]
            ez.topMostVC?.presentVC(navigationController)
        }else{
            playVideo(identifier: urlFirst?.absoluteString ?? "")
        }
        
        
    }
    
    @objc func buttonPlayer1Action(sender: UIButton!) {
        checkPlayer = true
        UserDefaults.standard.set(true, forKey: "checkPlayerBattle")
        UserDefaults.standard.synchronize()
        if openFromFeedBattle == true{
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            
            let vc = StoryboardScene.ChallengeV2.challengeDetailVideoPlayerVC.instantiate()
            navigationController.modalPresentationStyle = .custom
            vc.identifier = urlSecond?.absoluteString ?? ""
            
            navigationController.viewControllers = [vc]
            ez.topMostVC?.presentVC(navigationController)
        }else{
            
             playVideo(identifier: urlSecond?.absoluteString ?? "")
        }
    }
    
    @objc func buttonAction(sender: UIButton!) {
        if feed?.createdById == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot vote in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        selectedTapVote = "1"
        viewTapFirst.isUserInteractionEnabled = false
        viewTapSecond.isUserInteractionEnabled = false
        voteChallenge(isChallenger: true)
    }
    
    @objc func buttonGiftAction(sender: UIButton!) {
        if feed?.createdById == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot send gift in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        self.addChallangeGiftPullUpController(animated: true,playerId:feed?.createdById ?? "",isChallenger: true)
    }
    
    @objc func buttonGift1Action(sender: UIButton!) {
        if feed?.challengeUser?[0] == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                  Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot send gift in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        self.addChallangeGiftPullUpController(animated: true,playerId:feed?.challengeUser?.first ?? "",isChallenger: false)
    }
    
    @objc func button1Action(sender: UIButton!) {
        if feed?.challengeUser?[0] == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot vote in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        selectedTapVote = "2"
        viewTapFirst.isUserInteractionEnabled = false
        viewTapSecond.isUserInteractionEnabled = false
        voteChallenge(isChallenger:false)
    }
    
    func initialiseDataa(){
       // self.challengeModel?.feed = feed
        // if isFirstTimeFeedFetch {
       // self.feed = self.challengeModel?.feed
        self.playerSetup()
        //  }
        self.arrayComments = challengeModel?.comments
        
        let loginUserId = UserSingleton.shared.loggedInUser?.data?._id ?? ""
        let feedUserID = feed?.createdById ?? ""
        let containUserId =  (feed?.challengeUser?.count ?? 0) == 0 ? false : feed?.challengeUser?.contains(loginUserId) ?? false
        print(UserSingleton.shared.loggedInUser?.data?._id ?? "")
        
        self.voteCountAndPerSetup()
        self.tableviewVideoComments?.reloadData()
        self.setNeedsLayout()
        self.layoutIfNeeded()
        self.tableViewCommentsHC?.constant = self.tableviewVideoComments?.contentSize.height ?? 0
        
        self.viewEmpty?.isHidden = true
    }

    deinit {
//        playerLayerFirst.player = nil
//        playerLayerSecond.player = nil
        voteTimer?.invalidate()
    }
  
}

// MARK: - Custom Methods
extension ChallengeDetailNewView {
    
    func commitInit() {
        Bundle.main.loadNibNamed("ChallengeDetailNewView", owner: self, options: nil)
        addSubview(viewContent)
        viewContent.frame = self.bounds
        viewContent.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        //configureXib()
    }
    
    func configureXib() {
//            tableViewStandingClub.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
//            tableViewStandingClub.register(UINib(nibName: headerIdentifier, bundle: nil), forHeaderFooterViewReuseIdentifier: headerIdentifier)
//            tableViewStandingClub.estimatedRowHeight = 100
//            tableViewStandingClub.rowHeight = UITableView.automaticDimension
        
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            textViewComment?.tableView.frame = viewSuggestedList.frame
            textViewComment?.updatePlaceholderFrameForFont16()
        }

        if openFromFeedBattle != true{
            UserDefaults.standard.removeObject(forKey: "checkPlayerBattle")
            UserDefaults.standard.synchronize()
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(screenCaptureDidChange),
                                               name: UIScreen.capturedDidChangeNotification,
                                               object: nil)
        
        localizationSetup()
        registerNib()
//        playerSetup()
        
        viewCoinBattle.addTapGesture { [weak self] (gesture) in
            let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
            ez.topMostVC?.pushVC(vc)
        }
        
        
        viewTapFirst.addTapGesture { [weak self] (gesture) in
          print("Tappedd")
        }
        
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let numberValue = formatPoints(num: coinsValue ?? 0)
        
        let sepearteValue = coinsValue?.delimiter
        self.lblCoinBattle?.text = "\(sepearteValue ?? "0")" //numberValue
//        self.lblCoinBattle?.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")" //numberValue
        if openFromFeedBattle == true{
//            self.challengeModel?.feed = feed
//            // if isFirstTimeFeedFetch {
//            self.feed = self.challengeModel?.feed
            self.playerSetup()
            //  }
            self.arrayComments = challengeModel?.comments
            self.voteCountAndPerSetup()
            self.tableviewVideoComments.reloadData()
            self.setNeedsLayout()
            self.layoutIfNeeded()
            self.tableViewCommentsHC.constant = self.tableviewVideoComments.contentSize.height
            
            self.viewEmpty?.isHidden = true
            self.viewbelowPlayerMainView?.isHidden = true
            self.scrollView?.isHidden = true
            self.viewSuggestedList?.isHidden = true
            self.viewCommentTime?.isHidden = false
            self.viewPlayerBattleDetailProportionHeightConstraint?.isActive = false
            self.viewPlayerBattleFeedDetailProportionalHeight?.isActive = true
            self.viewPlayerViewBottomContraint?.isActive = true
            
            
            self.btnFeedShare?.isHidden = false
            self.btnFeedShareWidthConstraint?.constant = 44
            self.btnFeedShareTrailingConstraint?.constant = 10
            
        }else{
            getChallengeData(isFirstTimeFeedFetch: true)
        }
        handleAudioFile()
        
        initialiseDataa()
    }
    
    func reloadData() {
        labelHeaderTitle.text = feed?.league ?? ""
//            arrayTeams = feed?.teams
//            tableViewStandingClub.reloadData()
    }

}

// MARK: - AudioPlayer Delegate
extension ChallengeDetailNewView:AVAudioPlayerDelegate {
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        handleCoinsAnimation()
    }
    
}


// MARK: - Custom Methods
extension ChallengeDetailNewView {
    
    func handleCoinsAnimation(isAnimation:Bool=false,urlGif:String="") {
        if isAnimation {
         /*   guard let gifPath = Bundle.main.path(forResource: "tap_to_vote", ofType: "gif") else {
                print("Failed to find the GIF image.")
                return
            }
            
            guard let gifData = try? Data(contentsOf: URL(fileURLWithPath: gifPath)) else {
                print("Failed to load the GIF image data.")
                return
            }

            guard let gifImage = UIImage.gifImageWithData(gifData) else {
                print("Failed to create the GIF image.")
                return
            }*/
            
            if selectedTapVote == "1"{
                imgViewLeftGiff?.isHidden = false
            }else if selectedTapVote == "2"{
                imgViewRightGif?.isHidden = false
            }else{
                imageViewStickerGif?.isHidden = false
            }
            
            if urlGif == ""{
                imageViewStickerGif?.image = UIImage.gifImageWithURL("https://cdn-assets.grintafy.com/assets/battle/coinVote.gif")
                imgViewLeftGiff?.image = UIImage.gifImageWithURL("https://cdn-assets.grintafy.com/assets/battle/coinVote.gif")
                imgViewRightGif?.image = UIImage.gifImageWithURL("https://cdn-assets.grintafy.com/assets/battle/coinVote.gif")
            }else{
                imageViewStickerGif?.image = UIImage.gifImageWithURL(urlGif)
                imgViewLeftGiff?.image = UIImage.gifImageWithURL(urlGif)
                imgViewRightGif?.image = UIImage.gifImageWithURL(urlGif)
            }
            audioPlayer?.play()
        } else {
            imageViewStickerGif?.isHidden = true
            imgViewLeftGiff?.isHidden = true
            imgViewRightGif?.isHidden = true
            imageViewStickerGif?.image = nil
            audioPlayer?.stop()
        }
    }
    
    func handleAudioFile() {
        
        guard let path = Bundle.main.path(forResource: "STICKERSNOTIFICATIONSOUND", ofType:"wav") else {
            return }
        let url = URL(fileURLWithPath: path)
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            
        } catch let error {
            print(error.localizedDescription)
        }
    }
    
    func localizationSetup() {
        labelHeaderTitle?.text = "challenge.challengedetail".localized
        labelFirstTap?.text = "challenge.taptovote".localized
        labelSecondTap?.text = "challenge.taptovote".localized
        labelComments?.text = "Comments".localized
        lblCommentsFeedBattle?.text = "Comments".localized
    
        if L102Language.isRTL{
            buttonBack?.transform = CGAffineTransform(scaleX: -1, y: 1)
            buttonSend?.transform = CGAffineTransform(scaleX: -1, y: 1)
            labelWinnerPerSecond?.textAlignment = .left
            labelWinnerVoteSecond?.textAlignment = .left
            labelWinnerPerFirst?.textAlignment = .right
            labelWinnerVoteFirst?.textAlignment = .right
        }
        
        if openFromFeedBattle == true{
            self.viewHeaderChallenge?.isHidden = true
            self.viewHeaderChallengeHeightConstraint?.constant = 0
            self.viewPlayerTopConstraint?.constant = 0
            self.viewShieldLeftTopConstraint?.constant = 45 + 60
            self.viewShieldRightTopConstraint?.constant = 45 + 60
            self.viewFirstTopConstraint?.constant = 60 + 60
            self.viewSecondTopConstraint?.constant = 60 + 60
            self.vsIconTopConstraint?.constant = 28 + 90
            self.viewCommentBottomConstrain?.constant = 100
            
            let loginUserId = UserSingleton.shared.loggedInUser?.data?._id ?? ""
            let feedUserID = feed?.createdById ?? ""
            let containUserId =  (feed?.challengeUser?.count ?? 0) == 0 ? false : feed?.challengeUser?.contains(loginUserId) ?? false
            print(UserSingleton.shared.loggedInUser?.data?._id ?? "")
            
            
        }
        
        //        progressViewFirst.transform = progressViewFirst.transform.scaledBy(x: 1, y: 2)
        
    }
    
    func registerNib() {
        tableviewVideoComments?.registerCell("ChallengeDetailCommentsCell")
        tableviewVideoComments?.estimatedRowHeight = 100
        tableviewVideoComments?.rowHeight = UITableView.automaticDimension
    }
    
    func playerSetup() {
        DispatchQueue.main.async {
//            self.viewPlayerFirst?.layer.addSublayer(self.playerLayerFirst)
//            self.playerLayerFirst.frame = self.viewPlayerFirst.bounds
//            self.viewPlayerSecond?.layer.addSublayer(self.playerLayerSecond)
//            self.playerLayerSecond.frame = self.viewPlayerSecond.bounds
            
            if (self.feed?.activityImage?.count ?? 0) > 0, let url = self.feed?.activityImage?[0].original {
                self.urlFirst = URL(string: url)
            }
            
            if (self.feed?.acceptedVideo?.count ?? 0) > 0, let url = self.feed?.acceptedVideo?[0].original {
                self.urlSecond = URL(string: url)
            }
            
           /* NotificationCenter.default.addObserver(forName: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: self.playerFirst?.currentItem, queue: nil) { noti in
                self.playerFirst?.seek(to: CMTime.zero)
//                self.buttonPlayFirst.isSelected = false
                self.playFirst()
                
                
            }*/
            
         /*   NotificationCenter.default.addObserver(forName: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: self.playerSecond?.currentItem, queue: nil) { noti in
                self.playerSecond?.seek(to: CMTime.zero)
//                self.buttonPlaySecond.isSelected = false
                self.playSecond()
            }*/
            self.playFirst()
            self.viewPlayerFirst.isMuted = true
           // self.playerLayerFirst.player?.isMuted = true
            self.playSecond()
            self.viewPlayerSecond.isMuted = true
           // self.playerLayerSecond.player?.isMuted = true
        }
        guard let newFeed = feed else {return}
        
        var original = ""
        if let mOriginal = newFeed.createdByimage?.original {
            original = mOriginal
        }
        
        // Accepted challenge Profile Image Setting
        var acceptOriginal = ""
        if let mOriginal = newFeed.acceptedByImage?.original {
            acceptOriginal = mOriginal
        }
        
        imageViewUserPlayerFirst?.data = newFeed
        imageViewUserPlayerSecond?.isChallengeAccept = true
        imageViewUserPlayerSecond?.data = newFeed
        
        if !(original.contains(".mp4")) {
            if let ownerImage = newFeed.createdByimage?.thumbnail {
                imageViewUserPlayerFirst?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserPlayerFirst?.image = newFeed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserPlayerFirst?.shield = ^newFeed.shield
            imageViewUserPlayerFirst?.isFemale = ^newFeed.isFemale
            
        } else {
            
            if let ownerImage = newFeed.createdByimage?.original {
                imageViewUserPlayerFirst?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserPlayerFirst?.image = newFeed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserPlayerFirst?.shield = ^newFeed.shield
            imageViewUserPlayerFirst?.isFemale = ^newFeed.isFemale
            
        }
        
        if !(acceptOriginal.contains(".mp4")) {
            if let ownerImage = newFeed.acceptedByImage?.thumbnail {
                imageViewUserPlayerSecond?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserPlayerSecond?.image = newFeed.isChallengerFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserPlayerSecond?.shield = ^newFeed.shield
            imageViewUserPlayerSecond?.isFemale = ^newFeed.isChallengerFemale
            
        } else {
            
            if let ownerImage = newFeed.acceptedByImage?.original {
                imageViewUserPlayerSecond?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserPlayerSecond?.image = newFeed.isChallengerFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserPlayerSecond?.shield = ^newFeed.shield
            imageViewUserPlayerSecond?.isFemale = ^newFeed.isChallengerFemale
            
        }
        textViewComment?.textColor = AppMode.isDarkMode ? .white : .black
        textViewComment?.delegatenew = self
        textViewComment?.textAlignment = L102Language.isRTL ? .right : .left
        textViewComment?.tableView?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        self.textViewComment?.delegate = self
        self.textViewComment?.setPlaceholder(str : "AddAComment".localized , fontSize : 16.0)
        
        if let tableViewTags = textViewComment?.tableView {
            self.addSubview(tableViewTags)
        }
        
        voteViewHideShow(isHide: feed?.feedType == "Result" ? true : false)
        
        let timeChallengeVote = feed?.voteTime
        guard let challengeVoteTime = timeChallengeVote?.stringToFullDateFormatForChat() else {return}
        voteTimer?.invalidate()
        let currentDatefirst = Date()
        let timeTitle = "feed.timeleftvote".localized
        if challengeVoteTime < currentDatefirst || timeChallengeVote ?? "" == ""  {
            self.labelVoteTime?.text = "challengeDetail.voteEnded".localized
            self.lblVoteTimeFeedBattle?.text = "challengeDetail.voteEnded".localized
            print("date1 is earlier than date2")
            return
        }
        
        voteTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: {[weak self] timer in
            let currentDate = Date()
            let calendar = Calendar.current
            let diffDateComponents = calendar.dateComponents([.hour, .minute, .second], from: currentDate, to: challengeVoteTime)
            let countdown = "\(diffDateComponents.hour ?? 0):\(diffDateComponents.minute ?? 0):\(diffDateComponents.second ?? 0)"
            self?.labelVoteTime?.text = "\(timeTitle):\(countdown) \("string.hrs".localized)"
            self?.lblVoteTimeFeedBattle?.text = "\(timeTitle):\(countdown) \("string.hrs".localized)"
        })
       
    }
    
    func voteViewHideShow(isHide:Bool) {
        viewTapFirst?.isHidden = isHide
        viewTapSecond?.isHidden = isHide
        viewGiftFirst?.isHidden = isHide
        viewGiftSecond?.isHidden = isHide
        viewWinnerFirst?.isHidden = !isHide
        viewWinnerSecond?.isHidden = !isHide
    }
    
    
    private func playFirst() {
//        guard let player = self.playerLayerFirst.player else { return }
//        player.play()
        self.buttonPlayFirst.isSelected = true
    }

    private func pauseFirst() {
//        guard let player = self.playerLayerFirst.player else { return }
//        player.pause()
        self.viewPlayerFirst.pause(reason: .userInteraction)
        self.buttonPlayFirst.isSelected = false
    }
    
    private func playSecond() {
//        guard let player = self.playerLayerSecond.player else { return }
//        player.play()
        self.buttonPlaySecond.isSelected = true
    }

    private func pauseSecond() {
//        guard let player = self.playerLayerSecond.player else { return }
//        player.pause()
        self.viewPlayerSecond.pause(reason: .userInteraction)
        self.buttonPlaySecond.isSelected = false
    }
    
    func voteCountAndPerSetup() {
        
        if openFromFeedBattle == true{
            
            
            let createChallengeVote = Double("\(feed?.challengerVotes as? CVarArg ?? "0")") ?? 0.0
            let acceptChallengeVote = Double("\(feed?.receipientVotes as? CVarArg ?? "0")") ?? 0.0
            let createChallengePer = Double("\(feed?.challengerPercentage as? CVarArg ?? "0")") ?? 0.0
            let acceptChallengePer = Double("\(feed?.receipientPercentage as? CVarArg ?? "0")") ?? 0.0
            
            labelVotesFirst?.text = "\(createChallengeVote.toInt) \("coinDetail.gCoins".localized)"
            labelVotesSecond?.text = "\(acceptChallengeVote.toInt) \("coinDetail.gCoins".localized)"
            
            labelWinnerVoteFirst?.text = labelVotesFirst.text
            labelWinnerVoteSecond?.text = labelVotesSecond.text
            //        labelWinnerPerFirst.text = createChallengeVote < acceptChallengeVote ? String(format: "%.0f", createChallengePer) + "%" :  "challenge.winner".localized
            labelWinnerPerFirst?.text = createChallengeVote < acceptChallengeVote ? "" :  "challenge.winner".localized
            //        labelWinnerPerSecond.text = acceptChallengeVote < createChallengeVote ? String(format: "%.0f", acceptChallengePer) + "%" :  "challenge.winner".localized
            labelWinnerPerSecond?.text = acceptChallengeVote < createChallengeVote ? "" :  "challenge.winner".localized
            imageViewWinnerFirst?.isHidden = createChallengeVote < acceptChallengeVote ? true : false
            imageViewWinnerSecond?.isHidden = acceptChallengeVote < createChallengeVote ? true : false
            imageViewWinnerFirstWC?.constant = createChallengeVote < acceptChallengeVote ? 0 : 20
            imageViewWinnerSecondWC?.constant = acceptChallengeVote < createChallengeVote ? 0 : 20
            
            labelVotesFirst?.isHidden = feed?.feedType == "Result"
            labelVotesSecond?.isHidden = feed?.feedType == "Result"
            
            
    
            
            // progressViewFirst.backgroundColor = .red//createChallengeVote < acceptChallengeVote ? UIColor.colorRed : createChallengeVote == acceptChallengeVote ? UIColor.appColorE0BC55 : UIColor.colorLightGreen
            //  progressViewSecond.backgroundColor = .green //acceptChallengeVote < createChallengeVote ? UIColor.colorRed : createChallengeVote == acceptChallengeVote ? UIColor.appColorE0BC55 : UIColor.colorLightGreen
            viewVoteFirst?.backgroundColor  = .clear //UIColor(hexString: "333333") //createChallengeVote == acceptChallengeVote ? UIColor.appColorE0BC55 : UIColor.colorLightGreen
            viewVoteSecond?.backgroundColor = .clear //UIColor(hexString: "333333") //.darkGray //viewVoteFirst.backgroundColor
            
            
            
            
            
            let totalll = createChallengePer + acceptChallengePer
            
            
            let progressPerFirst = (createChallengePer / totalll) * UIScreen.main.bounds.width//(viewVoteFirst?.frame.size.width ?? 0.0)  //(createChallengePer / viewVoteFirst.frame.size.width) * 100  //(viewVoteFirst.frame.size.width * (createChallengePer/100))
            let progressPerSecond = (acceptChallengePer / totalll) * UIScreen.main.bounds.width//(viewVoteFirst?.frame.size.width ?? 0.0)//(viewVoteSecond.frame.size.width * (acceptChallengePer/100))
            
            //        if progressPerFirst == 0 && progressPerSecond == 0 {
            //            viewVoteFirst.backgroundColor  = UIColor(hexString: "333333")
            //            viewVoteSecond.backgroundColor  = UIColor(hexString: "333333")
            //        }
            //
            
            
            progressViewFirst?.isHidden = false
            progressViewSecond?.isHidden = false
            if progressPerFirst >= 0 && progressPerSecond >= 0 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.progressViewFirstWC?.constant = progressPerFirst //-(viewVoteFirst.frame.size.width - progressPerFirst)
                    self.progressViewSecondWC?.constant = progressPerSecond //-(viewVoteSecond.frame.size.width - progressPerSecond)
                }
            }
            
            if createChallengePer == acceptChallengePer{
                progressViewFirst?.backgroundColor = UIColor.appColorE0BC55
                progressViewSecond?.backgroundColor = UIColor.appColorE0BC55
            }
            
            if createChallengePer > acceptChallengePer{
                progressViewFirst?.backgroundColor = UIColor.colorLightGreen
                progressViewSecond?.backgroundColor = UIColor.colorRed
                
            }
            
            
            if acceptChallengePer > createChallengePer{
                progressViewFirst?.backgroundColor = UIColor.colorRed
                progressViewSecond?.backgroundColor = UIColor.colorLightGreen
                
            }
            
            
            
            if createChallengeVote > 0 && acceptChallengeVote == 0 {
                //            viewVoteFirst.backgroundColor  = UIColor.colorLightGreen
                //            viewVoteSecond.backgroundColor = UIColor.colorRed
            }
            
            if createChallengeVote == 0 && acceptChallengeVote > 0 {
                //            viewVoteSecond.backgroundColor  = UIColor.colorLightGreen
                //            viewVoteFirst.backgroundColor = UIColor.colorRed
            }
            
            if createChallengeVote == 0 && acceptChallengeVote == 0 {
                viewWinnerFirst?.isHidden = true
                viewWinnerSecond?.isHidden = true
                progressViewFirst?.isHidden = true
                progressViewSecond?.isHidden = true
                viewVoteFirst?.backgroundColor = UIColor.appColor333333
                viewVoteSecond?.backgroundColor =  UIColor.appColor333333
                labelVotesFirst?.text = "\(0) \("coinDetail.gCoins".localized)"
                labelVotesSecond?.text = "\(0) \("coinDetail.gCoins".localized)"
                labelVotesFirst?.isHidden = false
                labelVotesSecond?.isHidden = false
            }
            
        }else{
            
            
            let createChallengeVote = Double("\(challengeModel?.challengerVotes as? CVarArg ?? "0")") ?? 0.0
            let acceptChallengeVote = Double("\(challengeModel?.receipientVotes as? CVarArg ?? "0")") ?? 0.0
            let createChallengePer = Double("\(challengeModel?.challengerPercentage as? CVarArg ?? "0")") ?? 0.0
            let acceptChallengePer = Double("\(challengeModel?.receipientPercentage as? CVarArg ?? "0")") ?? 0.0
            
            labelVotesFirst?.text = "\(createChallengeVote.toInt) \("coinDetail.gCoins".localized)"
            labelVotesSecond?.text = "\(acceptChallengeVote.toInt) \("coinDetail.gCoins".localized)"
            
            labelWinnerVoteFirst?.text = labelVotesFirst.text
            labelWinnerVoteSecond?.text = labelVotesSecond.text
            //        labelWinnerPerFirst.text = createChallengeVote < acceptChallengeVote ? String(format: "%.0f", createChallengePer) + "%" :  "challenge.winner".localized
            labelWinnerPerFirst.text = createChallengeVote < acceptChallengeVote ? "" :  "challenge.winner".localized
            //        labelWinnerPerSecond.text = acceptChallengeVote < createChallengeVote ? String(format: "%.0f", acceptChallengePer) + "%" :  "challenge.winner".localized
            labelWinnerPerSecond.text = acceptChallengeVote < createChallengeVote ? "" :  "challenge.winner".localized
            imageViewWinnerFirst.isHidden = createChallengeVote < acceptChallengeVote ? true : false
            imageViewWinnerSecond.isHidden = acceptChallengeVote < createChallengeVote ? true : false
            imageViewWinnerFirstWC.constant = createChallengeVote < acceptChallengeVote ? 0 : 20
            imageViewWinnerSecondWC.constant = acceptChallengeVote < createChallengeVote ? 0 : 20
            
            
           labelVotesFirst.isHidden = feed?.feedType == "Result"
           labelVotesSecond.isHidden = feed?.feedType == "Result"
            
            
            // progressViewFirst.backgroundColor = .red//createChallengeVote < acceptChallengeVote ? UIColor.colorRed : createChallengeVote == acceptChallengeVote ? UIColor.appColorE0BC55 : UIColor.colorLightGreen
            //  progressViewSecond.backgroundColor = .green //acceptChallengeVote < createChallengeVote ? UIColor.colorRed : createChallengeVote == acceptChallengeVote ? UIColor.appColorE0BC55 : UIColor.colorLightGreen
            viewVoteFirst.backgroundColor  = .clear //UIColor(hexString: "333333") //createChallengeVote == acceptChallengeVote ? UIColor.appColorE0BC55 : UIColor.colorLightGreen
            viewVoteSecond.backgroundColor = .clear //UIColor(hexString: "333333") //.darkGray //viewVoteFirst.backgroundColor
            
            
            
            
            
            let totalll = createChallengePer + acceptChallengePer
            
            let progressPerFirst = (createChallengePer / totalll) * viewVoteFirst.frame.size.width  //(createChallengePer / viewVoteFirst.frame.size.width) * 100  //(viewVoteFirst.frame.size.width * (createChallengePer/100))
            let progressPerSecond = (acceptChallengePer / totalll) * viewVoteFirst.frame.size.width//(viewVoteSecond.frame.size.width * (acceptChallengePer/100))
            
            //        if progressPerFirst == 0 && progressPerSecond == 0 {
            //            viewVoteFirst.backgroundColor  = UIColor(hexString: "333333")
            //            viewVoteSecond.backgroundColor  = UIColor(hexString: "333333")
            //        }
            //
            
            
            progressViewFirst.isHidden = false
            progressViewSecond.isHidden = false
            if progressPerFirst >= 0 && progressPerSecond >= 0 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    self.progressViewFirstWC.constant = progressPerFirst //-(viewVoteFirst.frame.size.width - progressPerFirst)
                    self.progressViewSecondWC.constant = progressPerSecond //-(viewVoteSecond.frame.size.width - progressPerSecond)
                }
            }
            
            if createChallengePer == acceptChallengePer{
                progressViewFirst.backgroundColor = UIColor.appColorE0BC55
                progressViewSecond.backgroundColor = UIColor.appColorE0BC55
            }
            
            if createChallengePer > acceptChallengePer{
                progressViewFirst.backgroundColor = UIColor.colorLightGreen
                progressViewSecond.backgroundColor = UIColor.colorRed
                
            }
            
            
            if acceptChallengePer > createChallengePer{
                progressViewFirst.backgroundColor = UIColor.colorRed
                progressViewSecond.backgroundColor = UIColor.colorLightGreen
                
            }
            
            
            
            if createChallengeVote > 0 && acceptChallengeVote == 0 {
                //            viewVoteFirst.backgroundColor  = UIColor.colorLightGreen
                //            viewVoteSecond.backgroundColor = UIColor.colorRed
            }
            
            if createChallengeVote == 0 && acceptChallengeVote > 0 {
                //            viewVoteSecond.backgroundColor  = UIColor.colorLightGreen
                //            viewVoteFirst.backgroundColor = UIColor.colorRed
            }
            
            if createChallengeVote == 0 && acceptChallengeVote == 0 {
                viewWinnerFirst.isHidden = true
                viewWinnerSecond.isHidden = true
                progressViewFirst.isHidden = true
                progressViewSecond.isHidden = true
                viewVoteFirst.backgroundColor = UIColor.appColor333333
                viewVoteSecond.backgroundColor =  UIColor.appColor333333
                labelVotesFirst?.text = "\(0) \("coinDetail.gCoins".localized)"
                labelVotesSecond?.text = "\(0) \("coinDetail.gCoins".localized)"
                labelVotesFirst.isHidden = false
                labelVotesSecond.isHidden = false
            }
            
        }
    }
    
    func getTaggedUsers() -> Any? {
        var taggedUser = [Any]()
        
        if  let tagUser = self.textViewComment?.usernamesRemoved as? [FollowerFollowingData] {
            
            for model in tagUser {
                
                var dict = [String : Any]()
                dict["tagedId"]  = model._id
                dict["tagedUserName"] = model.userName
                
                taggedUser.append(dict)
            }
        }
        
        return (taggedUser.count == 0) ?  nil : self.convertArrayIntoJson(array: taggedUser)
    }
    
    func convertArrayIntoJson(array: [Any]?) -> Any? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            //            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
    
    private func addChallangeGiftPullUpController(animated: Bool,playerId:String,isChallenger:Bool) {
        let pullUpController = makeChallangeViewControllerIfNeeded()
        pullUpController.playerId = playerId
        pullUpController.feed = feed
        pullUpController.isChallenger = isChallenger
        pullUpController.updateCoins = { [self] value in
            self.lblCoinBattle?.text = value
         
        }
        pullUpController.updateVote = { [weak self] selectedGiftObject in
            guard let weakSelf = self else {return}
           // if weakSelf.openFromFeedBattle != true{
                weakSelf.getChallengeData(isloader: false)
         //   }
            weakSelf.handleCoinsAnimation(isAnimation: true, urlGif: selectedGiftObject?.thumbnail ?? "")
            weakSelf.delegate?.voteCoinUpdate()
        }
        _ = pullUpController.view
        ez.topMostVC?.addPullUpController(pullUpController,
                                 initialStickyPointOffset: pullUpController.initialPointOffset,
                                 animated: animated)
    }
    
    private func makeChallangeViewControllerIfNeeded() -> ChallangeGiftVC {
        let pullUpController: ChallangeGiftVC = StoryboardScene.Coins.ChallangeGiftVC.instantiate()
        if openFromFeedBattle == true{
            pullUpController.openFromFeeds = true
        }
        if self.originalPullUpControllerViewSize == .zero {
            self.originalPullUpControllerViewSize = pullUpController.view.bounds.size
        }
        
        return pullUpController
    }
}

// MARK: - Action
extension ChallengeDetailNewView {
    
    @IBAction func actionBack(_ sender: UIButton) {
        if isFromDeepLink {
        //    dismissVC(completion: nil)
        } else {
          //  popVC()
        }
    }
    
    @IBAction func actionCommentsRedirection(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.Home2.commentsViewController.instantiate()
        vc.postId = feed?._id
        vc.delegate = self
        vc.indexPath = self.selectedIndexPath
        if openFromFeedBattle == true{
            navigationController.modalPresentationStyle = .custom
            vc.openFeedBattleScreennn = true
        }else{
            navigationController.modalPresentationStyle = .overFullScreen

        }
        navigationController.viewControllers = [vc]
        ez.topMostVC?.presentVC(navigationController)
    }
    
    @IBAction func actionFirstFullScreen(_ sender: UIButton) {
        checkPlayer = true
        UserDefaults.standard.set(true, forKey: "checkPlayerBattle")
        UserDefaults.standard.synchronize()
     /*   let controller = StoryboardScene.ChallengeV2.challengeDetailVideoPlayerVC.instantiate()
       // controller.modalPresentationStyle = .fullScreen
        controller.identifier = urlFirst?.absoluteString ?? ""
        self.pushVC(controller)*/
      //  playVideo(identifier: urlFirst?.absoluteString ?? "")
        
        if openFromFeedBattle == true{
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            
            let vc = StoryboardScene.ChallengeV2.challengeDetailVideoPlayerVC.instantiate()
            navigationController.modalPresentationStyle = .custom
            vc.identifier = urlFirst?.absoluteString ?? ""
            
            navigationController.viewControllers = [vc]
            ez.topMostVC?.presentVC(navigationController)
        }else{
            playVideo(identifier: urlFirst?.absoluteString ?? "")
        }
        
        
    }
    
    func playVideo(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        UserDefaults.standard.setValue(true, forKey: "playerScreenshowww")
        UserDefaults.standard.synchronize()
        let videoURL = URL(string: identifier)
        guard let video = videoURL else {return}
        let player = AVPlayer(url: video)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        ez.topMostVC?.present(playerViewController, animated: true) {
            playerViewController.player?.play()
        }
       /* self.present(playerViewController, animated: true) {
            playerViewController.player?.play()
        }*/
        
    }
    
    
    @IBAction func actionecondFullScreen(_ sender: UIButton) {
        checkPlayer = true
        UserDefaults.standard.set(true, forKey: "checkPlayerBattle")
        UserDefaults.standard.synchronize()
        if openFromFeedBattle == true{
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            
            let vc = StoryboardScene.ChallengeV2.challengeDetailVideoPlayerVC.instantiate()
            navigationController.modalPresentationStyle = .custom
            vc.identifier = urlSecond?.absoluteString ?? ""
            
            navigationController.viewControllers = [vc]
            ez.topMostVC?.presentVC(navigationController)
        }else{
            
             playVideo(identifier: urlSecond?.absoluteString ?? "")
        }
    }
    
    
    @IBAction func actionSecondGift(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if feed?.challengeUser?[0] == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                  Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot send gift in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        self.addChallangeGiftPullUpController(animated: true,playerId:feed?.challengeUser?.first ?? "",isChallenger: false)
    }
    
    @IBAction func actionFirstGift(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if feed?.createdById == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot send gift in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        self.addChallangeGiftPullUpController(animated: true,playerId:feed?.createdById ?? "",isChallenger: true)
    }
    
    @IBAction func actionSecondVoteTap(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if feed?.challengeUser?[0] == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot vote in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        selectedTapVote = "2"
        viewTapFirst.isUserInteractionEnabled = false
        viewTapSecond.isUserInteractionEnabled = false
        voteChallenge(isChallenger:false)
    }
    
    @IBAction func actionFirstTap(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if feed?.createdById == UserSingleton.shared.loggedInUser?.data?._id{
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Sorry but you cannot vote in your battle.".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            return
        }
        selectedTapVote = "1"
        viewTapFirst.isUserInteractionEnabled = false
        viewTapSecond.isUserInteractionEnabled = false
        voteChallenge(isChallenger: true)
        
    }
    

    
    @IBAction func actionPlayFirst(_ sender: UIButton) {
        if self.isPlayingFirst {
            self.pauseFirst()
        } else {
            self.playFirst()
        }
    }
    
    @IBAction func actionPlaySecond(_ sender: UIButton) {
        if self.isPlayingSecond {
            self.pauseSecond()
        } else {
            self.playSecond()
        }
        
    }
    
    @IBAction func actionShare(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch()
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.SHARE_BATTLE_FEED.rawValue , id : ^self.feed?._id, txt: getBattleShareText())
    }
    
    @IBAction func actionSend(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        textViewComment?.text = textViewComment?.text.trim()
   
        if textViewComment?.text != "" {
            apiPostComment()
        }
    }
}

// MARK: - Comments Delegate
extension ChallengeDetailNewView : CommentViewControllerDelegate {
    
    func postComment(commentArray: [CommentList], indexPath: IndexPath , commentCount : Int) {
         getChallengeData(isloader: false)
        
    }
    
}

// MARK: - Scrollview Delegate
extension ChallengeDetailNewView: UIScrollViewDelegate {
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
    }
}

// MARK: - Tableview Delegate and Datasource
extension ChallengeDetailNewView: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayComments?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ChallengeDetailCommentsCell", for: indexPath) as? ChallengeDetailCommentsCell else {return UITableViewCell()}
        cell.object = arrayComments?[indexPath.row]
        return cell
    }
}

// MARK: - Service Implementation
extension ChallengeDetailNewView {
    func getChallengeData(isloader:Bool=true,isFirstTimeFeedFetch:Bool=false) {
        
        if feedID == nil{
            feedID = self.feed?._id
        }
        
        APIManager.shared.request(with: HomeEndPoint.getChallengeData(feedId: feedID ?? "",page: "1"), completion: { [weak self] (response) in
            
            switch response {
            case .success(let responseValue):
               
                if let data =  responseValue as? ChallengeDetailDataModel {
                    self?.challengeModel = data.data
                    
                    
                    if self?.openFromFeedBattle == true{
                        
                        self?.feed?.challengerVotes = self?.challengeModel?.challengerVotes
                        self?.feed?.receipientVotes = self?.challengeModel?.receipientVotes
                        
                        self?.feed?.challengerPercentage = self?.challengeModel?.challengerPercentage
                        self?.feed?.receipientPercentage = self?.challengeModel?.receipientPercentage
                        
                        self?.voteCountAndPerSetup()
                        
                    }
                    
                    
                    
                    if isFirstTimeFeedFetch {
                        self?.feed = self?.challengeModel?.feed
                        self?.playerSetup()
                    }
                    self?.arrayComments = data.data?.comments
                    self?.voteCountAndPerSetup()
                    self?.tableviewVideoComments.reloadData()
                    self?.setNeedsLayout()
                    self?.layoutIfNeeded()
                    self?.tableViewCommentsHC.constant = self?.tableviewVideoComments.contentSize.height ?? 0
                }
                self?.viewEmpty.isHidden = true
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                self?.viewEmpty.isHidden = true
            }
        }, loader: isloader)
        
    }
    
    func voteChallenge(isChallenger:Bool) {
        let coinsValue = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")".toInt() ?? 0
        if coinsValue <= 0 {
            if let vc = ez.topMostVC{
                Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
            }
            self.viewTapFirst.isUserInteractionEnabled = true
            self.viewTapSecond.isUserInteractionEnabled = true
            return
        }

        APIManager.shared.request(with: HomeEndPoint.voteChallenge(feedId: feed?._id ?? "", challengerVote: isChallenger), completion: { [weak self] (response) in
            self?.viewTapFirst.isUserInteractionEnabled = true
            self?.viewTapSecond.isUserInteractionEnabled = true
            switch response {
            case .success(let responseValue):
            
                if let data =  responseValue as? ChallengeDetailDataModel {
                    if data.data ?? nil == nil {
                        if let vc = ez.topMostVC{
                            Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: data.message ?? "", buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
                        }
                        
                       // Alerts.shared.show(alert: Alert.alert.getLocalised(), message: data.message ?? "", type: .info)
                    } else {
                        self?.challengeModel = data.data
                        
                        
                        if self?.openFromFeedBattle == true{
                            
                            self?.feed?.challengerVotes = self?.challengeModel?.challengerVotes
                            self?.feed?.receipientVotes = self?.challengeModel?.receipientVotes
                            
                            self?.feed?.challengerPercentage = self?.challengeModel?.challengerPercentage
                            self?.feed?.receipientPercentage = self?.challengeModel?.receipientPercentage
                            
                        }
                        
                        if let user = UserSingleton.shared.loggedInUser {
                            user.data?.coins = data.data?.coins
                           // UserSingleton.shared.loggedInUser = user
                            self?.delegate?.voteCoinUpdate()
                        }
                        self?.handleCoinsAnimation(isAnimation: true)
                        self?.voteCountAndPerSetup()
                        
                        let coinsValue = Int("\(data.data?.coins as? CVarArg ?? "0")")
                        let numberValue = formatPoints(num: coinsValue ?? 0)
                        let sepearteValue = coinsValue?.delimiter
                        self?.lblCoinBattle?.text = "\(sepearteValue ?? "0")" //numberValue
                        //self?.lblCoinBattle?.text = "\(data.data?.coins as? CVarArg ?? "0")"//numberValue
                    }
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    func apiPostComment () {
        
        let jsonTagUser = getTaggedUsers()
    
        APIManager.shared.request(with:HomeEndPoint.postComments(feedId : feed?._id ?? "", comment : textViewComment?.text ,tagedUsers : jsonTagUser,commentMedia: nil,feed: true,clubNewsId: nil) , completion: { [weak self] (response) in
            self?.textViewComment?.text = ""
            switch response {
                
            case .success(let responses):
               
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    
                    if let _ = dict["data"] as? String {
                        self?.getChallengeData()
//                        self?.addComment(text : self?.textViewComments?.text , commentId : id)
                    }
                }
                self?.textViewComment?.usernamesRemoved.removeAllObjects()
                self?.textViewComment?.usernamesArrayMutable.removeAllObjects()
                
            case.failure(let str, _):
              
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
             }
            }, loader: true)
    }
    
    func apiFollowingListSearch(search:String?) {
        
        if (search == "@" || search?.trimmed() == ""){
            return
        }
        let search2 = search?.replacingOccurrences(of: "@", with: "")

        
        APIManager.shared.request(with: HomeEndPoint.searchForTagging(search: search2), completion:  {[weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    
                    self?.textViewComment?.hashtagsArray  = playerList
                    self?.textViewComment?.usernamesArray = playerList
                    self?.textViewComment?.refreshSearchResults(withUsername: search)
                    
                }
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
}

// MARK: - Textview Delegate
extension ChallengeDetailNewView:UITextViewDelegate, ABCAutoCompleteTextViewDelegate {
    
    func didChangeMentionText(_ mention: String!) {
        
        apiFollowingListSearch(search: mention)
        
    }
    
    func textViewDidChange(_ textView: UITextView) {
        textView.checkPlaceholder()
        textView.resolveHashTags2()
    }
    
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        
        if text == "" && range.length > 0 { //Backspace
        } else if text == "" {
            let results = textView.text.components(separatedBy: .whitespacesAndNewlines)
            textView.selectedRange = range
            let str = textView.text(in: textView.selectedTextRange!)
            
            for (index, obj) in results.enumerated() {
                let secondLastIndex = index - 1
                if results.count > secondLastIndex  && secondLastIndex >= 0{
                    let objStr = results[secondLastIndex]
                    if (obj == str || (obj == "" && str == " ")) && objStr.contains("@") {
                        self.textViewComment?.shouldHide = false
                    }
                }
            }
            
            self.textViewComment?.check(forRemovedUser: self.textViewComment?.text.components(separatedBy: CharacterSet.whitespacesAndNewlines))
            
        } else if text == " " {
            self.textViewComment?.shouldHide = true
            self.textViewComment?.hideTableView()
        } else if text == "@" {
            self.textViewComment?.shouldHide = false
        }
        return true
    }
}



