//
//  FeedTVCell.swift
//  testCollectionDemoProduct
//
//  Created by admin on 09/09/24.
//

import UIKit
import GSPlayer
import IBAnimatable
import EZSwiftExtensions
import SDWebImage
import SideMenu
import ObjectMapper
import FirebaseAnalytics

class FeedTVCell: UITableViewCell, CommentViewControllerDelegate {
    func postComment(commentArray: [CommentList], indexPath: IndexPath, commentCount: Int) {
        feed.comments = commentCount
        lblView1CommentCount.text = feed.comments?.toString
    }
    
    @IBOutlet weak var viewbgggg: UIView!
   // @IBOutlet weak var mediaPlayerView: VideoPlayerView!
    
    @IBOutlet weak var mediaViewContainer: UIView!
    
    @IBOutlet weak var viewQuizShare: UIView!
    @IBOutlet weak var btnPlay: UIButton!
    
    @IBOutlet weak var viewMenu: UIView!
    @IBOutlet weak var viewMediaParent: UIView!
    @IBOutlet weak var viewPlayIcon: UIView!
    @IBOutlet weak var imageViewMedia: AnimatableImageView!
    @IBOutlet weak var imageViewBgMedia: UIImageView!
    @IBOutlet weak var loaderGif: UIImageView!
    @IBOutlet weak var view1: UIView!
    @IBOutlet weak var stackViewChallengeType: UIStackView!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var lblChallengeCategoryName: UILabel!
    @IBOutlet weak var viewTOTWM: UIView!

    @IBOutlet weak var imageViewTOTMBg: UIImageView!
    @IBOutlet weak var imageViewTOTMWLogo: UIImageView!
    @IBOutlet weak var imageViewPlayerGroundBg: UIImageView!
    @IBOutlet var imageViewPlayerTOTMW: [GrintafyPlayerCardImageView]!
    @IBOutlet var labelUserNameTOTMW: [UILabel]!
    @IBOutlet var viewPlayerTOTMW: [UIView]!
    @IBOutlet var labelPositionNumberTOTMW: [UILabel]!
    @IBOutlet var viewDotTOTMW: [UIView]!
    @IBOutlet var labelPlayerPositionTOTMW: [UILabel]!
    @IBOutlet weak var vw1StackVw: UIStackView!
    @IBOutlet weak var viewGrintafyIcon: UIView!
    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    
    @IBOutlet weak var viewLike: UIView!
    @IBOutlet weak var btnVw1Like: UIButton!
    @IBOutlet weak var lblView1LikeCount: UILabel!

    @IBOutlet weak var viewComment: UIView!
    @IBOutlet weak var btnVw1Comment: UIButton!
    @IBOutlet weak var lblView1CommentCount: UILabel!

    @IBOutlet weak var viewShare: UIView!
    @IBOutlet weak var btnVw1Share: UIButton!
    
    @IBOutlet weak var viewViewsCount: UIView!
    @IBOutlet weak var btnViewCount: UIButton!
    @IBOutlet weak var lbl1ViewsCount: UILabel!
    
    @IBOutlet weak var viewMore: UIView!
    
    @IBOutlet weak var viewSingleUser: UIStackView!
    @IBOutlet weak var imgVw1CreatedBy: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblVw1CreatedBy: UILabel!
    @IBOutlet weak var grintafyPlusIconAfterName: UIImageView!
    @IBOutlet weak var lblVw1CreatedOn: UILabel!
    @IBOutlet weak var lblVw1PostedTotalImgCount: UILabel!
    
    @IBOutlet weak var viewChallengeUser: UIView!
    @IBOutlet weak var imageViewUserCreated: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewUserAccepted: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelChallengeTitle: UILabel!
    @IBOutlet weak var labelChallengeTimeDiff: UILabel!
    @IBOutlet weak var textViewChallengeDesc: ReadMoreTextView!
    
    @IBOutlet weak var viewBottomClub: UIView!
    @IBOutlet weak var imageViewClubProfile: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelClubTitle: UILabel!
    @IBOutlet weak var labelClubTime: UILabel!
    @IBOutlet weak var textViewClubDesc: ReadMoreTextView!
    @IBOutlet weak var viewParentClubDes: UIView!
    
    @IBOutlet weak var viewTextView: UIView!
    @IBOutlet weak var textViewView1: ReadMoreTextView!
    
    @IBOutlet weak var viewTOTWMDesc: UIView!
    @IBOutlet weak var labelTOTMWTitle: UILabel!
    @IBOutlet weak var textViewTOTMDesc: ReadMoreTextView!
    @IBOutlet weak var labelTOTTime: UILabel!
    
    @IBOutlet weak var viewClubNewsDesc: UIView!
    @IBOutlet weak var imageViewClubNewsShield: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelClubNewsTitle: UILabel!
    @IBOutlet weak var labelClubNewsTime: UILabel!
    @IBOutlet weak var textViewClubNewsDesc: ReadMoreTextView!
    
    @IBOutlet weak var view1ReadMore: UIView!
    @IBOutlet weak var btnVw1ReadMore: UIButton!
    
    @IBOutlet weak var viewVoteTime: UIView!
    @IBOutlet weak var labelVoteTime: UILabel!
    
    @IBOutlet weak var viewAcceptChallenge: UIView!
    @IBOutlet weak var labelAcceptChallenge: UILabel!

    @IBOutlet weak var viewVoteNow: UIView!
    @IBOutlet weak var labelVoteNow: UILabel!

    @IBOutlet weak var btnVoteNow: UIButton!
    
    @IBOutlet weak var viewClubFollow: UIView!
    @IBOutlet weak var labelClubFollow: UILabel!
    
    @IBOutlet weak var viewClubFollowing: UIView!
    @IBOutlet weak var labelClubFollowing: UILabel!
    
    @IBOutlet weak var viewResult: UIView!
    @IBOutlet weak var labelCheckResults: UILabel!

    @IBOutlet weak var viewClubJoin: UIView!
    @IBOutlet weak var labelClubJoin: UILabel!
    
    @IBOutlet weak var labelVotes: UILabel!
    
    @IBOutlet weak var view5: UIView!
    @IBOutlet weak var imgVw5Ad: GrintafyPlayerCardImageView2!
    @IBOutlet weak var lblVw5Ad: UILabel!
    @IBOutlet weak var lblVw5Title: UILabel!
    @IBOutlet weak var lblVw5Subtitle: UILabel!
    @IBOutlet weak var btnVw5ReadMore: UIButton!
    @IBOutlet weak var viewAdLearnMore: UIView!
    @IBOutlet weak var buttonAdLearnMoreHC: NSLayoutConstraint!
    @IBOutlet weak var labelAdLearnMore: UILabel!
    @IBOutlet weak var btnVw5ReadMoreHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewTextFeed: UIView!
    @IBOutlet weak var textViewTextFeed: ReadMoreTextView!
    
    @IBOutlet weak var viewAcceptedChallenge: UIView!
    @IBOutlet weak var imageViewLeftChallenge: UIImageView!
    @IBOutlet weak var imageViewRightChallenge: UIImageView!
    
    
    @IBOutlet weak var viewParentClubNews: UIView!
    @IBOutlet weak var imageViewClubNews: UIImageView!
    
    
    @IBOutlet weak var viewSurvey: UIView!
    @IBOutlet weak var viewSurveyOptionBC: NSLayoutConstraint!
    @IBOutlet var buttonSubmitSurvey: [UIButton]!
    @IBOutlet weak var imageViewSurveyBackground: UIImageView!
    
    // Slider Survey
    @IBOutlet weak var sliderSurvey: RangeSeekSlider!
    @IBOutlet weak var labelSurveyCrazy: UILabel!
    @IBOutlet weak var labelSurveyCalm: UILabel!
    @IBOutlet weak var labelSurveySliderTitle: UILabel!
    @IBOutlet weak var viewSurveySlider: UIView!

    // Description Survey
    @IBOutlet weak var viewSurveyDesc: UIView!
    @IBOutlet weak var labelSurveyDescTitle: UILabel!
    @IBOutlet weak var textViewSurvey: GrowingTextView!
    
    // Multiple Choice Survey
    @IBOutlet weak var viewSurveyChoiceQues: UIView!
    @IBOutlet weak var labelSurveyChoiceTitle: UILabel!
    @IBOutlet weak var viewStackSurveyMultiChoice: UIStackView!
    
    // Yes Or No Survey
    @IBOutlet weak var viewSurveyYesNo: UIView!
    @IBOutlet weak var labelSurveyYesNoTitle: UILabel!
    @IBOutlet weak var viewStackSurveyYesNo: UIStackView!
    
    @IBOutlet weak var viewSurveyThanks: UIView!
    @IBOutlet weak var labelSurveyThanks: UILabel!
    @IBOutlet weak var labelSurveyThanksAppreciation: UILabel!
    @IBOutlet weak var buttonShareSurvey: UIButton!
    
    
    // Quizz
    @IBOutlet weak var viewQuizzOptionBC: NSLayoutConstraint!
    @IBOutlet weak var viewQuiz: UIView!
    @IBOutlet weak var imageViewQuizBackground: UIImageView!
    @IBOutlet weak var viewStackQuiz: UIStackView!
    @IBOutlet weak var labelQuizTitle: UILabel!
    @IBOutlet weak var viewStandingClub: UIView!
    
    @IBOutlet weak var buttonHorizontalView: UIButton!
    @IBOutlet weak var viewOptionTrailingConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewProfileBC: NSLayoutConstraint!
    @IBOutlet weak var viewOptionBC: NSLayoutConstraint!
    
    @IBOutlet weak var buttonPortraitTC: NSLayoutConstraint!
    @IBOutlet weak var buttonPotraitView: UIButton!
    @IBOutlet weak var btnSwicthHorizontalTrainlingConstraint: NSLayoutConstraint!

    @IBOutlet weak var btnMore: UIButton!
    
    @IBOutlet weak var viewChallengeDetails: UIView!
    @IBOutlet weak var viewQuizShareTopConstraint: NSLayoutConstraint! //170
    
    var parentViewController: UIViewController?
    var childViewController: UIViewController?
    var tapGestureTapCount = 0
    var feed:Feeds!
    var arrImages = [INSPhotoViewable]()
    var arrayImg = [ActivityImage]()
    var likeClouser :((String) ->())?
    var selectedIndexPath : IndexPath?
    var shareClouser :((String,String,String,String) ->())?
    var voteNowClouser :((String) ->())?
    var deleteFeedClouser :((String,String,IndexPath,String) ->())?
    var readmoreTapped = false
    var isReadMoreVw1 = false
    var isReadMoreVw2 = false
    var isReadMoreVw3 = false
    var isReadMoreVw4 = false
    var isReadMoreVw5 = false
    var voteTimer: Timer?
    var delayTimer: Timer?
    var selectedSurveyAnswer: SurveyAnswerModel?
    var viewClubStandingXib: ViewStandingClub?
    var viewChallengeDetailNewXib: ChallengeDetailNewView?
    var isScreenRotationPotrait = true
    var horizontalCallBack: ((Bool,Int)->Void)?
    var mediaPlayerView : VideoPlayerView?
    var isPaused = false
    var comeFromPost = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        if UIScreen.main.nativeBounds.height >= 2796 {
            viewQuizShareTopConstraint?.constant = 171
        }
        labelAdLearnMore.text = "LearnMoreAds".localized
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            
            let singleTapGesture = UITapGestureRecognizer(target: self, action: #selector(self?.didTapOnScreen(singleTapGesture:)))
            singleTapGesture.numberOfTapsRequired = 1
            self?.viewbgggg.addGestureRecognizer(singleTapGesture)
            
            //todo feed
            //            let doubleTapGesture = UITapGestureRecognizer(target: self, action: #selector(self?.didDoubleTap))
            //            doubleTapGesture.numberOfTapsRequired = 2
            //            doubleTapGesture.delaysTouchesBegan = true
            //            self?.viewMediaOrAdParent.addGestureRecognizer(doubleTapGesture)
            //            singleTapGesture.require(toFail: doubleTapGesture)
            
        }
        
    }
    
    func configure(with videoURL: URL) {
        // Initialize the player with the video URL
        print(videoURL)
        removePlayer()
//        if mediaPlayerView == nil {
//            mediaPlayerView = VideoPlayerView()
//            //DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
//            mediaPlayerView?.frame = mediaViewContainer.bounds
//            mediaPlayerView?.autoresizingMask = [.flexibleWidth, .flexibleHeight]
//            //  }
//            mediaViewContainer.addSubview(mediaPlayerView ?? VideoPlayerView())
//        }
        
        guard let model = feed.activityImage?.first else {return}
        mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        imageViewMedia?.image = nil
        imageViewBgMedia?.image = nil
        imageViewMedia?.sd_imageTransition = .fade
        
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            
            //Image Media Setting
            imageViewMedia?.image = nil
            imageViewBgMedia?.image = nil
            imageViewMedia?.sd_imageTransition = .fade
            
            imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
            
        }
        
        imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        
        
        
        mediaPlayerView?.isAutoReplay = true
        
        mediaPlayerView?.play(for: videoURL) // Start playing the video
        viewPlayIcon?.isHidden = true
        
//        mediaPlayerView?.pause(reason: .userInteraction)
//        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
//            self.didTapSingleOnScreen()
//        }
    }
    
    func configureAds(with videoURL: URL) {
        // Initialize the player with the video URL
        print(videoURL)
        removePlayer()
        if mediaPlayerView == nil {
            mediaPlayerView = VideoPlayerView()
            //DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
            mediaPlayerView?.frame = mediaViewContainer.bounds
            mediaPlayerView?.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            //  }
            mediaViewContainer.addSubview(mediaPlayerView ?? VideoPlayerView())
        }
        
        guard let model = feed.advertisementData?.media?.first else {return}
        mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        imageViewMedia?.image = nil
        imageViewBgMedia?.image = nil
        imageViewMedia?.sd_imageTransition = .fade
        
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            
            //Image Media Setting
            imageViewMedia?.image = nil
            imageViewBgMedia?.image = nil
            imageViewMedia?.sd_imageTransition = .fade
            
            imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
            
        }
        
        imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        
        
        
        mediaPlayerView?.isAutoReplay = true
        
        mediaPlayerView?.play(for: videoURL) // Start playing the video
        viewPlayIcon?.isHidden = true
        
//        mediaPlayerView?.pause(reason: .userInteraction)
//        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
//            self.didTapSingleOnScreen()
//        }
    }
    
    func removePlayer(){
        mediaPlayerView?.pause()
        mediaPlayerView?.pause(reason: .userInteraction)
      //  viewPlayIcon?.isHidden = false
//        mediaPlayerView?.removeFromSuperview()
//        mediaPlayerView = nil
    }
    
    func handleClubFollowFollowing() {
        let followingList = UserSingleton.shared.loggedInUserWithFollowing?.data?.followingList ?? []
        
        if feed.clubAccount ?? false {
            let createdby = feed.createdById ?? ""
            viewClubFollow?.isHidden = followingList.contains(createdby) ? true : false
            viewClubFollowing?.isHidden =  followingList.contains(createdby) ? false : true
        }
        
    }
    
    func handleThumbnailBeforeVideo(feedData :Feeds) {
        guard let model = feedData.activityImage?.first else {return}
        
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            if feed.feedType == "featuredGoals" || feed.feedType == "featuredSkill" || feed.feedType == "successStory" || feed.feedType == "ambassadorVideo" || feed.feedType == "Challenge" || feed.feedType == "challenge"  {
                if feed.challengeBackground ?? "" != "" {
                    imageViewMedia?.loadImageWithUrl(with: URL(string: ^feed.challengeBackground))
                    
                    UIImage.gifImageWithURL(^feed.challengeThumbnail,completionHandler: { image in
                        DispatchQueue.main.async {
                            self.imageViewBgMedia.image = image
                            
                            //DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
//                                self.imageViewBgMedia.image = nil
//                                self.imageViewMedia?.loadImageWithUrl(with: URL(string:model.isVideo ? thumb : originalImageOrVideoLink))
                          //  }
                        }
                    })
                    
                } else {
                  //  imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
                }
            }
        }
    }
    
    func grintafyAndClubChallenge() {
        guard let model = feed.activityImage?.first else {return}
        
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            textViewClubDesc?.text = feed.adDescription
            setupTextView(textView: textViewClubDesc)
            self.getTimeDifference(model : feed)
            self.view1ReadMore?.isHidden = !self.textViewClubDesc.showReadmore
            labelClubTitle?.text = feed.title
            imageViewClubProfile?.addTapGesture { [weak self] (gesture) in
                self?.mediaPlayerView?.pause(reason: .userInteraction)
                self?.viewPlayIcon?.isHidden = false
                self?.openOtherUserProfile2(userId: self?.feed.clubId?._id)
            }
            imageViewClubProfile?.data = feed.clubId?.profilePicURL?.thumbnail
//            imageViewClubBg.loadImageWithUrl(with: URL(string: feed.sample ?? ""))
            //Image Media Setting
            imageViewMedia?.image = nil
            imageViewBgMedia?.image = nil
            imageViewMedia?.sd_imageTransition = .fade
            
            imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
            
            viewParentClubDes?.isHidden = textViewClubDesc.text == ""
            
            var seconds = CLong((feed?.timer ?? 0)) / 1000
            
            voteTimer?.invalidate()
            viewVoteTime?.isHidden = false

           
            
            voteTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: {[weak self] timer in
                guard let weakSelf = self else{return}
                if seconds < 1 {
                    weakSelf.voteTimer?.invalidate()
                    weakSelf.viewVoteTime?.isHidden = true
                } else {
                    seconds -= 1
                    let text = "feed.timeleftJoin".localized
                    weakSelf.labelVoteTime?.text = text + " " + Utility.shared.timeString(time: TimeInterval(seconds))
                }
                
            })
        }
    }
    
    func incrementViewMediaFeedCount (router : Router) {
        
        if self.feed.viewsNo != nil{
            
            self.feed.viewsNo! += 1
        }
        
        self.lbl1ViewsCount.text = ^self.feed.viewsNo?.roundedWithAbbreviations
        
        APIManager.shared.request(with: router , completion: {[weak self] (response) in
            guard let _ = self else{return}
            switch response {
                
            case .success(_):
                
                break
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: false)
    }
    
    func incrementViewsCount(feedData : Feeds){
        
        if feedData.activityImage?.first?.isVideo == true {
            
            incrementViewMediaFeedCount(router: HomeEndPoint.incFeedViewCount(feedId:feedData._id))
            
        }
    }
    
    func initialiseFeeds(){
       // incrementViewMediaFeedCount(router: HomeEndPoint.incFeedViewCount(feedId:self.feed._id))
        btnVw1Like?.imageView?.contentMode = .scaleAspectFill
        btnVw1Share?.imageView?.contentMode = .scaleAspectFill
        btnVw1Comment?.imageView?.contentMode = .scaleAspectFill
        btnViewCount?.imageView?.contentMode = .scaleAspectFill
        textViewChallengeDesc.delegate = self
        textViewChallengeDesc.textColor = UIColor.white
        btnViewCount?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_view_v2") : #imageLiteral(resourceName: "ic_view_v2"), for: .normal)
        
        btnVw1Like?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_unselected_white") : #imageLiteral(resourceName: "ic_like_unselected_white"), for: .normal)
        btnVw1Like?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_unselected 1") : #imageLiteral(resourceName: "ic_like_unselected 1"), for: .selected)
        
        btnVw1Comment?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_comment_v2") : #imageLiteral(resourceName: "ic_comment_v2"), for: .normal)
        btnVw1Share?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_share_v2") : #imageLiteral(resourceName: "ic_share_v2"), for: .normal)
        labelVoteTime?.text = "\("feed.timeleftchallenge".localized): 00:00:00 \("string.hrs".localized)"
        labelVoteNow?.text = "feed.votenow".localized
        labelCheckResults?.text = "feed.checkresults".localized
        labelClubFollow?.text = "string.follow".localized
        labelClubFollowing?.text = "string.following".localized
        textViewSurvey?.placeholder = "feed.writeyouranswersubmit".localized
        labelSurveyThanks?.text = "survey.thankyou".localized
        labelSurveyThanksAppreciation?.text = "survey.thankyouappreciation".localized
        buttonShareSurvey?.setTitle("survey.share".localized, for: .normal)
        labelClubJoin?.text = "Join".localized
        viewGrintafyIcon?.isHidden = ^feed.premium == false
        imgVw1CreatedBy?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        grintafyPlusIconAfterName?.isHidden = ^feed.grintafyPlus == false
        textViewView1?.delegate = self
        textViewChallengeDesc.delegate = self
        textViewTOTMDesc.delegate = self
        textViewTextFeed.delegate = self
        textViewClubNewsDesc.delegate = self
        textViewClubNewsDesc.textColor =  UIColor.white
        textViewChallengeDesc.textColor = UIColor.white
        textViewTOTMDesc.textColor = UIColor.white
        textViewClubNewsDesc.textColor =  UIColor.white
        labelVoteTime?.text = feed.feedType == "acceptChallenge" ? "\("feed.timeleftvote".localized): 00:00:00" : "\("feed.timeleftchallenge".localized): 00:00:00 \("string.hrs".localized)"
        
        btnVw1ReadMore?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
        btnVw1ReadMore?.setTitle("readMore".localized, for: .normal)

        
        viewSurveyOptionBC?.constant = UIDevice.current.hasNotch ? 100 : 50
        viewQuizzOptionBC?.constant = UIDevice.current.hasNotch ? 100 : 50
        
        buttonSubmitSurvey?.forEach { button in
            button.setTitle("buttonTitle.submit".localized, for: .normal)
        }
        
        grintafyPlusIcon?.addTapGesture { _ in
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            
            if (UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.isGrintafyPlusAvail){
                
                //                let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
                //                vc.modalPresentationStyle = .overFullScreen
                //                ez.topMostVC?.presentVC(vc)
                EventsManager.logEvent(withNameString: "feed_g_plus_video", infoDictionary: nil)
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.feedPage
                ez.topMostVC?.present(vc, animated: false)
                
            }
        }
        
        
        imgVw5Ad?.addTapGesture(action: { [weak self] (gesture) in
            self?.mediaPlayerView?.pause(reason: .userInteraction)
            self?.viewPlayIcon?.isHidden = false
            self?.openOtherUserProfileInFeed()
        })
        
        imgVw1CreatedBy?.addTapGesture(action: { [weak self] (gesture) in
            self?.mediaPlayerView?.pause(reason: .userInteraction)
            self?.viewPlayIcon?.isHidden = false
            self?.openOtherUserProfileInFeed()
        })
        
        lblVw1CreatedBy?.addTapGesture(action: { [weak self] (gesture) in
            self?.mediaPlayerView?.pause(reason: .userInteraction)
            self?.viewPlayIcon?.isHidden = false
            self?.openOtherUserProfileInFeed()
        })
        handleBottomView()
        lblVw1PostedTotalImgCount?.addTapGesture(action: {[weak self] (gesture) in
            
            switch (^self?.feed.feedType){
            case "Media","Challenge" ,"challenge","featuredGoals","featuredSkill","successStory","ambassadorVideo":
                self?.openGoogleMap()
            default:
                break
            }
        })
        
        lblVw1PostedTotalImgCount?.textAlignment = L102Language.isRTL ? .right : .left
        
        if feed.feedType == "clubStanding"{
            configureClubStandingView()
        }

        if feed.feedType == "AcceptChallenge" || feed.feedType == "acceptChallenge" || feed.feedType == "Result" {
            configureChallengeDetailsView()
        }
        
    }
    
    func setLblPostTypeAndLocation ( locationPrefix : String , model : Feeds ) {
        
        if model.location != "" {
            
            if  var location = model.location  {
                location = "@" + location
                var arrColors:[UIColor]
                arrColors = [#colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.7043153165) , #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.7043153165)]
                
                lblVw1PostedTotalImgCount.attributedText = UtilityFunctions.GetAttributedString(arrStrings: [location], arrColor: arrColors, arrFont: [AppFontName.normal.get() , AppFontName.meduim.get()] , arrSize: [12.0 ,12.0], arrNextLineCheck: [false , false])
                
            }
            
        } else {
//            let color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 0.7043153165)
            lblVw1PostedTotalImgCount.text = ""
//            lblVw1PostedTotalImgCount.attributedText = UtilityFunctions.GetAttributedString(arrStrings: [locationPrefix], arrColor: [color], arrFont: [AppFontName.normal.get()] , arrSize: [12.0], arrNextLineCheck: [false])
        }
    }
    
    func hideAllSurveyView() {
        viewSurveySlider.isHidden = true
        viewSurveyDesc.isHidden = true
        viewSurveyChoiceQues.isHidden = true
        viewSurveyYesNo.isHidden = true
        viewSurveyThanks.isHidden = true
    }
    
  /*  func quizFeedSetup() {
        
        let quesTitle = L102Language.isRTL ? feed.name?.ar ?? ""  : feed.name?.en ?? ""
        let anwswer = feed.answer
        labelQuizTitle?.text = quesTitle
        imageViewQuizBackground?.loadImageWithUrl(with: URL(string: feed.activityImage?.first?.original ?? ""))
        
        for sub in viewStackQuiz.arrangedSubviews {
            sub.removeFromSuperview()
        }
        
        for i in 0..<(anwswer?.count ?? 0) {
            let answerObject = anwswer?[i]
            let answerTitle = L102Language.isRTL ? answerObject?.text?.ar ?? ""  : answerObject?.text?.en ?? ""
            let answerButton = SurveyOptionsView.instanceFromNib()
            answerButton.tag = i + 30
            answerButton.buttonOption.setTitle(answerTitle, for: .normal)
            answerButton.selectOption = { [weak self] tagView in
                
                self?.quizSubmitApi(answerId: answerObject?._id ?? "", completion: { [weak self] resp in
                    let object = Mapper<QuizDataModel>().map(JSONObject: resp)
                   
                    self?.viewStackQuiz.arrangedSubviews.forEach { view in
                        if let vw = view as? SurveyOptionsView? {
                            vw?.viewOption.borderColor = UIColor.appColor333333
                            vw?.imageViewTickCros.isHidden = true
                            vw?.buttonOption.isUserInteractionEnabled = false
                        }
                        
                    }
                    if let selectedView = self?.viewStackQuiz.viewWithTag(tagView) as? SurveyOptionsView {
                        var correctId = ""
                        var incorrectId = ""
                        selectedView.imageViewTickCros.isHidden = false
                        if object?.data?.correct?.count ?? 0 > 0 {
                            correctId = object?.data?.correct?[0]._id ?? ""
                        }
                        
                        if object?.data?.incorrect?.count ?? 0 > 0 {
                            incorrectId = object?.data?.incorrect?[0]._id ?? ""
                        }
                        
                        selectedView.viewOption.borderColor = correctId == (answerObject?._id ?? "") ? UIColor.colorLightGreen : UIColor.appColorC54242
                        selectedView.imageViewTickCros.image =  correctId == (answerObject?._id ?? "") ? UIImage(systemName: "checkmark.circle.fill") : UIImage(systemName: "multiply.circle.fill")
                        selectedView.imageViewTickCros.tintColor =  correctId == (answerObject?._id ?? "") ? UIColor.colorLightGreen : UIColor.appColorC54242
                        
                        if incorrectId == (answerObject?._id ?? "") {
                            for i in 0..<(anwswer?.count ?? 0) {
                                let checkCorrectObject = anwswer?[i]
                                if correctId == (checkCorrectObject?._id ?? "") {
                                    if let correctView = self?.viewStackQuiz.viewWithTag(i+30) as? SurveyOptionsView {
                                        correctView.imageViewTickCros.isHidden = false
                                        correctView.viewOption.borderColor = UIColor.colorLightGreen
                                        correctView.imageViewTickCros.image = UIImage(systemName: "checkmark.circle.fill")
                                        correctView.imageViewTickCros.tintColor = UIColor.colorLightGreen
                                        break
                                    }
                                }
                            }
                        }
                    }
                })
              
            }
            viewStackQuiz.addArrangedSubview(answerButton)
        }
    }*/
    
    func quizFeedSetup() {

        let quesTitle = L102Language.isRTL ? feed.name?.ar ?? "" : feed.name?.en ?? ""
        let anwswer = feed.answer
        labelQuizTitle?.text = quesTitle
        imageViewQuizBackground?.loadImageWithUrl(
            with: URL(string: feed.activityImage?.first?.original ?? "")
        )

        // clear stack
        for sub in viewStackQuiz.arrangedSubviews {
            sub.removeFromSuperview()
        }

        for i in 0..<(anwswer?.count ?? 0) {

            let answerObject = anwswer?[i]
            let answerId = answerObject?._id ?? ""
            let answerTitle = L102Language.isRTL
                ? answerObject?.text?.ar ?? ""
                : answerObject?.text?.en ?? ""

            let answerButton = SurveyOptionsView.instanceFromNib()
            answerButton.tag = i + 30
            answerButton.buttonOption.setTitle(answerTitle, for: .normal)

            // -----------------------------
            // RESTORE UI (GET API SUPPORT)
            // -----------------------------
            if feed.isAnswered {

                answerButton.buttonOption.isUserInteractionEnabled = false

                if answerId == feed.correctAnswerId {
                    answerButton.viewOption.borderColor = .colorLightGreen
                    answerButton.imageViewTickCros.isHidden = false
                    answerButton.imageViewTickCros.image = UIImage(systemName: "checkmark.circle.fill")
                    answerButton.imageViewTickCros.tintColor = .colorLightGreen
                }
                else if answerId == feed.selectedAnswerId {
                    answerButton.viewOption.borderColor = .appColorC54242
                    answerButton.imageViewTickCros.isHidden = false
                    answerButton.imageViewTickCros.image = UIImage(systemName: "multiply.circle.fill")
                    answerButton.imageViewTickCros.tintColor = .appColorC54242
                }
                else {
                    answerButton.viewOption.borderColor = .appColor333333
                    answerButton.imageViewTickCros.isHidden = true
                }
            }

            // -----------------------------
            // ON SELECT (SUBMIT API)
            // -----------------------------
            answerButton.selectOption = { [weak self] tagView in
                guard let self = self else { return }

                // already answered → do nothing
                guard self.feed.isAnswered == false else { return }

                self.quizSubmitApi(answerId: answerId) { [weak self] resp in
                    guard let self = self else { return }

                    let object = Mapper<QuizDataModel>().map(JSONObject: resp)

                    // 🔥 unified logic (submit + get)
                    let correctId =
                        object?.data?.correct?.first?._id ??
                        self.feed.correctAnswerId ??
                        ""

                    let selectedId = answerId
                    let isCorrect = selectedId == correctId

                    // SAVE STATE
                    self.feed.selectedAnswerId = selectedId
                    self.feed.correctAnswerId = correctId
                    self.feed.isAnswered = true

                    // reset all views
                    self.viewStackQuiz.arrangedSubviews.forEach { view in
                        if let vw = view as? SurveyOptionsView {
                            vw.viewOption.borderColor = .appColor333333
                            vw.imageViewTickCros.isHidden = true
                            vw.buttonOption.isUserInteractionEnabled = false
                        }
                    }

                    // selected view
                    if let selectedView = self.viewStackQuiz.viewWithTag(tagView) as? SurveyOptionsView {

                        selectedView.imageViewTickCros.isHidden = false
                        selectedView.viewOption.borderColor =
                            isCorrect ? .colorLightGreen : .appColorC54242

                        selectedView.imageViewTickCros.image = UIImage(
                            systemName: isCorrect
                            ? "checkmark.circle.fill"
                            : "multiply.circle.fill"
                        )

                        selectedView.imageViewTickCros.tintColor =
                            isCorrect ? .colorLightGreen : .appColorC54242
                    }

                    // show correct answer if wrong
                    if !isCorrect {
                        for i in 0..<(anwswer?.count ?? 0) {
                            let obj = anwswer?[i]
                            if obj?._id == correctId,
                               let correctView =
                                self.viewStackQuiz.viewWithTag(i + 30) as? SurveyOptionsView {

                                correctView.imageViewTickCros.isHidden = false
                                correctView.viewOption.borderColor = .colorLightGreen
                                correctView.imageViewTickCros.image =
                                    UIImage(systemName: "checkmark.circle.fill")
                                correctView.imageViewTickCros.tintColor = .colorLightGreen
                                break
                            }
                        }
                    }
                }
            }

            viewStackQuiz.addArrangedSubview(answerButton)
        }
    }
    
    func surveyFeedSetup() {
        let surveyType = feed.question?.type ?? ""
        let quesTitle = L102Language.isRTL ? feed.question?.name?.ar ?? ""  : feed.question?.name?.en ?? ""
        let question = feed.question
        let anwswer = question?.answers
        
        imageViewSurveyBackground.loadImageWithUrl(with: URL(string: feed.activityImage?.first?.original ?? ""))
        hideAllSurveyView()
        
        switch surveyType {
        case "slider":
            viewSurveySlider?.isHidden = false
            labelSurveySliderTitle?.text = quesTitle
            labelSurveyCalm?.text =  "\(question?.startEmoji?.emojiUrl ?? "") \(question?.startEmoji?.text ?? "")"
            labelSurveyCrazy?.text =  "\(question?.endEmoji?.text ?? "") \(question?.endEmoji?.emojiUrl ?? "")"
            sliderSurvey?.maxValue = CGFloat(question?.answers?.count ?? 0) - 1
            sliderSurvey?.minValue = 0
            sliderSurvey?.delegate = self
        case "short":
            viewSurveyDesc?.isHidden = false
            labelSurveyDescTitle?.text = quesTitle
        case "choices":
            viewSurveyChoiceQues?.isHidden = false
            labelSurveyChoiceTitle?.text = quesTitle
            for sub in viewStackSurveyMultiChoice.arrangedSubviews {
                sub.removeFromSuperview()
            }
            for i in 0..<(anwswer?.count ?? 0) {
                let answerObject = anwswer?[i]
                let answerTitle = L102Language.isRTL ? answerObject?.name?.ar ?? ""  : answerObject?.name?.en ?? ""
                let answerButton = SurveyOptionsView.instanceFromNib()
                answerButton.tag = i + 10
                answerButton.buttonOption.setTitle(answerTitle, for: .normal)
                answerButton.selectOption = { [weak self] tagView in
                    self?.selectedSurveyAnswer = anwswer?[tagView - 10]
                    self?.viewStackSurveyMultiChoice.arrangedSubviews.forEach { view in
                        if let vw = view as? SurveyOptionsView? {
                            vw?.viewOption.borderColor = UIColor.appColor333333
                        }
                       
                    }
                    if let selectedView = self?.viewStackSurveyMultiChoice.viewWithTag(tagView) as? SurveyOptionsView {
                        selectedView.viewOption.borderColor = UIColor.colorLightGreen
                    }
                }
                viewStackSurveyMultiChoice.addArrangedSubview(answerButton)
            }
            
        case "closed":
            viewSurveyYesNo?.isHidden = false
            labelSurveyYesNoTitle?.text = quesTitle
            for sub in viewStackSurveyYesNo.arrangedSubviews {
                sub.removeFromSuperview()
            }
            
            for i in 0..<(anwswer?.count ?? 0) {
                let answerObject = anwswer?[i]
                let answerTitle = L102Language.isRTL ? answerObject?.name?.ar ?? ""  : answerObject?.name?.en ?? ""
                let answerButton = SurveyOptionsView.instanceFromNib()
                answerButton.tag = i + 20
                answerButton.buttonOption.setTitle(answerTitle, for: .normal)
                answerButton.selectOption = { [weak self] tagView in
                    self?.selectedSurveyAnswer = anwswer?[tagView - 20]
                    self?.viewStackSurveyYesNo.arrangedSubviews.forEach { view in
                        if let vw = view as? SurveyOptionsView? {
                            vw?.viewOption.borderColor = UIColor.appColor333333
                        }
                       
                    }
                    if let selectedView = self?.viewStackSurveyYesNo.viewWithTag(tagView) as? SurveyOptionsView {
                        selectedView.viewOption.borderColor = UIColor.colorLightGreen
                    }
                }
                viewStackSurveyYesNo.addArrangedSubview(answerButton)
            }
        
            
        default: break
            
        }
    }
    
    func configureAdsView() {
        
        lblVw5Title?.textAlignment = L102Language.isRTL ? .right : .left
        lblVw5Subtitle?.textAlignment = L102Language.isRTL ? .right : .left
        viewAdLearnMore?.isHidden = ^feed.advertisementData?.url == ""
        if L102Language.isRTL{
            //            pageControlVw5Images.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblVw5Title?.text = feed.advertisementData?.title
            lblVw5Subtitle?.text = feed.advertisementData?.desc
            lblVw5Ad?.text = "إعلان"
        } else {
            lblVw5Title?.text = feed.advertisementData?.title
            lblVw5Subtitle?.text = feed.advertisementData?.desc
        }
        buttonAdLearnMoreHC?.constant = viewAdLearnMore.isHidden ? 0 : 40
        imgVw5Ad?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        imgVw5Ad?.loadImageWithUrl(with: URL(string: feed.advertisementData?.ownerImage?.original ?? ""))
        
        //        imgVw5Ad.shield = feed.shield
        imgVw5Ad?.isFemale = feed.isFemale
        
        let descHeight = getLabelHeight(text: feed.advertisementData?.desc ?? "", width: UIScreen.main.bounds.size.width - 120, font: lblVw5Subtitle.font)
        
        if lblVw5Subtitle.calculateMaxLines() > 3{
            btnVw5ReadMore?.isHidden = false
            btnVw5ReadMoreHeightConstraint?.constant = 25
        }else if descHeight > 15.0 && descHeight < 20.0{
            //            btnVw1ReadMoreHeightConstraint?.constant = 20//todo feed
            view1ReadMore?.isHidden = true
            btnVw5ReadMore?.isHidden = true
        }else{
            btnVw5ReadMoreHeightConstraint?.constant = 20
            btnVw5ReadMore?.isHidden = true
        }
        
        guard let model = feed.advertisementData?.media?.first else {return}
        buttonHorizontalView?.isHidden = true
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            
            //Image Media Setting
            imageViewMedia?.image = nil
            imageViewBgMedia?.image = nil
            imageViewMedia?.sd_imageTransition = .fade
            
            imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
            
        }
    }
    
    
    func getLabelHeight(text: String, width: CGFloat, font: UIFont) -> CGFloat {
        let lbl = UILabel(frame: .zero)
        lbl.frame.size.width = width
        lbl.font = font
        lbl.numberOfLines = 0
        lbl.text = text
        lbl.sizeToFit()
        
        return lbl.frame.size.height
    }
    
    func challengeAndVoteSetup() {
        let loginUserId = UserSingleton.shared.loggedInUser?.data?._id ?? ""
        let feedUserID = feed.createdById ?? ""
        let containUserId =  (feed.challengeUser?.count ?? 0) == 0 ? false : feed.challengeUser?.contains(loginUserId) ?? false
        print(UserSingleton.shared.loggedInUser?.data?._id ?? "")
        
        if feed.feedType == "challenge" || feed.feedType == "Challenge" {
            if  feed.challengeType == "tagPlayer" || feed.challengeType == "allPlayer" {
                
                if feed.challengeType == "tagPlayer", !containUserId {
                    return
                }
                
                if feed.challengeType == "allPlayer", loginUserId == feedUserID {
                    return
                }
               
                let timeChallengeVote = feed.challengeTime
                guard let challengeVoteTime = timeChallengeVote?.stringToFullDateFormatForChat() else {return}
                voteTimer?.invalidate()
                viewAcceptChallenge?.isHidden = false
                viewVoteTime?.isHidden = false
                let currentDatefirst = Date()
                let timeTitle = "feed.timeleftchallenge".localized
                if challengeVoteTime < currentDatefirst || timeChallengeVote ?? "" == ""  {
                    self.labelVoteTime?.text = "\(timeTitle): 00:00:00 \("string.hrs".localized)"
                    self.viewAcceptChallenge?.isHidden = true
                    self.viewVoteTime?.isHidden = true
                    print("date1 is earlier than date2")
                    return
                }
                
                voteTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: {[weak self] timer in
                    let currentDate = Date()
                    let calendar = Calendar.current
                    let diffDateComponents = calendar.dateComponents([.hour, .minute, .second], from: currentDate, to: challengeVoteTime)
                    if diffDateComponents.second ?? 0 < 0 {
                        self?.voteTimer?.invalidate()
                        self?.labelVoteTime?.text = "\(timeTitle): 00:00:00 \("string.hrs".localized)"
                        self?.viewAcceptChallenge?.isHidden = true
                        self?.viewVoteTime?.isHidden = true
                    }
                    let countdown = "\(diffDateComponents.hour ?? 0):\(diffDateComponents.minute ?? 0):\(diffDateComponents.second ?? 0)"
                    self?.labelVoteTime?.text = "\(timeTitle):\(countdown) \("string.hrs".localized)"
                })
            }
        } else if feed.feedType == "acceptChallenge" {
           
          
            let timeChallengeVote = feed.voteTime
            guard let challengeVoteTime = timeChallengeVote?.stringToFullDateFormatForChat() else {return}
            voteTimer?.invalidate()
            viewVoteTime?.isHidden = true //false
            viewVoteNow?.isHidden = false
            let currentDatefirst = Date()
            let timeTitle = "feed.timeleftvote".localized
            if challengeVoteTime < currentDatefirst || timeChallengeVote ?? "" == "" {
                self.labelVoteTime?.text = "\(timeTitle): 00:00:00 \("string.hrs".localized)"
                self.viewVoteNow?.isHidden = true
                self.viewVoteTime?.isHidden = true
                print("date1 is earlier than date2")
                return
            }

//            voteTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: {[weak self] timer in
//                let currentDate = Date()
//                let calendar = Calendar.current
//                let diffDateComponents = calendar.dateComponents([.hour, .minute, .second], from: currentDate, to: challengeVoteTime)
//                if diffDateComponents.second ?? 0 < 0 {
//                    self?.voteTimer?.invalidate()
//                    self?.labelVoteTime.text = "\(timeTitle): 00:00:00"
//                    self?.viewVoteNow.isHidden = true
//                    self?.viewVoteTime.isHidden = true
//                }
//                let countdown = "\(diffDateComponents.hour ?? 0):\(diffDateComponents.minute ?? 0):\(diffDateComponents.second ?? 0)"
//                self?.labelVoteTime.text = "\(timeTitle):\(countdown)"
//            })
            
        } else if feed.feedType == "Result" {
            self.viewVoteNow?.isHidden = true
            self.viewVoteTime?.isHidden = true
            self.viewAcceptChallenge?.isHidden = true
            self.viewResult?.isHidden = false
        }
    }
    
    func openOtherUserProfileInFeed() {
        
        guard let id = self.feed.createdById else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .fullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    func handleSingleShield() {
//        textViewView1?.text = feed.textFeed
//        viewTextView?.isHidden = feed.textFeed ?? "" == "" ? true : false
//        setupTextView(textView: textViewView1)
        self.view1ReadMore?.isHidden = !self.textViewView1.showReadmore
        lblVw1CreatedBy?.text = feed.createdByUserName
        self.getTimeDifference(model : feed) // Get Post Time Since
        
        //Profile Image Setting
        var original = ""
        if let mOriginal = feed.createdByimage?.original{
            original = mOriginal
        }
        
        imgVw1CreatedBy?.data = feed
        
        if !(original.contains(".mp4")) {
            if let ownerImage = feed.createdByimage?.thumbnail {
                imgVw1CreatedBy?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imgVw1CreatedBy?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imgVw1CreatedBy?.shield = ^feed.shield
            imgVw1CreatedBy?.isFemale = ^feed.isFemale
            
        }else {
            
            if let ownerImage = feed.createdByimage?.original {
                imgVw1CreatedBy?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imgVw1CreatedBy?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imgVw1CreatedBy?.shield = ^feed.shield
            imgVw1CreatedBy?.isFemale = ^feed.isFemale
            
        }
    }
    
    func handleDoubleShieldChallenge() {
        textViewChallengeDesc?.text = feed.textFeed
        setupTextView(textView: textViewChallengeDesc)
        
        self.view1ReadMore?.isHidden = !self.textViewChallengeDesc.showReadmore
      
        
        labelChallengeTitle?.text = feed.createdByUserName
        
        self.getTimeDifference(model : feed) // Get Post Time Since
        
        // Created challenge Profile Image Setting
        var original = ""
        if let mOriginal = feed.createdByimage?.original {
            original = mOriginal
        }
        
        // Accepted challenge Profile Image Setting
        var acceptOriginal = ""
        if let mOriginal = feed.acceptedByImage?.original {
            acceptOriginal = mOriginal
        }
        
        imageViewUserCreated?.data = feed
        imageViewUserAccepted?.isChallengeAccept = true
        imageViewUserAccepted?.data = feed
    
        if !(original.contains(".mp4")) {
            if let ownerImage = feed.createdByimage?.thumbnail {
                imageViewUserCreated?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserCreated?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserCreated?.shield = ^feed.shield
            imageViewUserCreated?.isFemale = ^feed.isFemale
            
        }else {
            
            if let ownerImage = feed.createdByimage?.original {
                imageViewUserCreated?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserCreated?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserCreated?.shield = ^feed.shield
            imageViewUserCreated?.isFemale = ^feed.isFemale
            
        }
        
        if !(acceptOriginal.contains(".mp4")) {
            if let ownerImage = feed.acceptedByImage?.thumbnail {
                imageViewUserAccepted?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserAccepted?.image = feed.isChallengerFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserAccepted?.shield = ^feed.shield
            imageViewUserAccepted?.isFemale = ^feed.isChallengerFemale
            
        }else {
            
            if let ownerImage = feed.acceptedByImage?.original {
                imageViewUserAccepted?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewUserAccepted?.image = feed.isChallengerFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewUserAccepted?.shield = ^feed.shield
            imageViewUserAccepted?.isFemale = ^feed.isChallengerFemale
            
        }
    }
    
    func configureMediaView() {
        
        guard let model = feed.activityImage?.first else {return}
        
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            
            btnVw1Like?.isSelected = feed.isLikedPost ?? false ? true : false
            viewViewsCount?.isHidden = ^self.feed.activityImage?.first?.mediaType?.lowercased() != "video"
            lbl1ViewsCount?.text = feed.viewsNo?.roundedWithAbbreviations
            lblView1LikeCount?.text = feed.likes?.toString
            lblView1CommentCount?.text = feed.comments?.toString
            lblView1LikeCount?.textColor = feed.isLikedPost ?? false ? UIColor.colorLightGreen  : UIColor.white
            
           if (feed.feedType == "Challenge" ||  feed.feedType == "challenge") {
               handleDoubleShieldChallenge()
           } else {
                handleSingleShield()
           }
            
          
            
            //Image Media Setting
            imageViewMedia?.image = nil
            imageViewBgMedia?.image = nil
            imageViewMedia?.sd_imageTransition = .fade
            
            imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            buttonHorizontalView?.isHidden = model.type == "vertical" ? true : false
           
            self.configureLocationData(model : feed)
            if !UserSingleton.isClubAccount {
                handleClubFollowFollowing()
            }
            
           // vw1StackVw?.isHidden =  comeFrom == .clubChallengeDetail
          //  labelVotes?.isHidden =  !(comeFrom == .clubChallengeDetail)
         //   labelVotes?.text = screen == "voting" ? "\(feed.challenge?.votes ?? 0) \("Votes".localized)" : ""
            
            if feed.feedType == "featuredGoals" || feed.feedType == "featuredSkill" || feed.feedType == "successStory" || feed.feedType == "ambassadorVideo"  {
                viewViewsCount?.isHidden = false
            }
            
            if feed.feedType == "Media" {
                imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
            }
            
            if feed.feedType != "Media" && feed.feedType != "featuredGoals" && feed.feedType != "featuredSkill" && feed.feedType != "successStory" && feed.feedType != "ambassadorVideo" {
                challengeAndVoteSetup()
            }

        }
        
    }
    
    func configureScoreCardView() {
        
        btnVw1Like?.isSelected = feed.isLikedPost ?? false ? true : false
        
      /*  lblLeftTeamScore?.text  = feed.scoreCard?.myTeam?.toString
        lblRightTeamScore?.text = feed.scoreCard?.opponent?.toString
        
        lblGoalCount?.text    = feed.scoreCard?.goals?.toString
        lblAssistCount?.text  = feed.scoreCard?.assists?.toString
        lblNutmegsCount?.text = feed.scoreCard?.nutmegs?.toString*/
        
        lblView1LikeCount?.text = feed.likes?.toString
        lblView1CommentCount?.text = feed.comments?.toString
        lblView1LikeCount?.textColor = feed.isLikedPost ?? false ? UIColor.colorLightGreen  : UIColor.white
        textViewView1?.text = ^feed.textFeed
        setupTextView(textView: textViewView1)
        
        self.view1ReadMore?.isHidden = !self.textViewView1.showReadmore

        
        lblVw1CreatedBy?.text = feed.createdByUserName
        
        self.getTimeDifference(model : feed) // Get Post Time Since
        
        imgVw1CreatedBy.data = feed
        
        if let ownerImage = feed.createdByimage?.original {
            
            imgVw1CreatedBy?.loadImageWithUrl(with: URL(string: ownerImage))
            
        } else {
            
            imgVw1CreatedBy?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            
        }
        
        imgVw1CreatedBy?.shield = ^feed.shield
        imgVw1CreatedBy?.isFemale = ^feed.isFemale
        
        //Image Media Setting
        imageViewMedia?.image = nil
        imageViewBgMedia?.image = nil
        imageViewMedia?.sd_imageTransition = .fade
        imageViewMedia?.contentMode = .scaleAspectFill//^feed.activityImage?.first?.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        imageViewMedia?.loadImageWithUrl(with: URL(string: ^feed.activityImage?.first?.original))
        
        lblVw1PostedTotalImgCount?.text = ^feed.userName
    }
    
    func configureTextFeedView(){
        
        btnVw1Like?.isSelected = feed.isLikedPost ?? false ? true : false
        viewViewsCount?.isHidden = ^self.feed.activityImage?.first?.mediaType?.lowercased() != "video"
        lbl1ViewsCount?.text = feed.viewsNo?.roundedWithAbbreviations
        lblView1LikeCount?.text = feed.likes?.toString
        lblView1CommentCount?.text = feed.comments?.toString
        lblView1LikeCount?.textColor = feed.isLikedPost ?? false ? UIColor.colorLightGreen  : UIColor.white
        textViewTextFeed?.text = feed.textFeed
        setupTextView(textView: textViewTextFeed)
        
        self.view1ReadMore?.isHidden = !self.textViewView1.showReadmore

        
        lblVw1CreatedBy?.text = feed.createdByUserName
        
        self.getTimeDifference(model : feed) // Get Post Time Since
        
        //Profile Image Setting
        var original = ""
        if let mOriginal = feed.createdByimage?.original{
            original = mOriginal
        }
        imgVw1CreatedBy.data = feed
        if !(original.contains(".mp4")) {
            if let ownerImage = feed.createdByimage?.thumbnail {
                imgVw1CreatedBy?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imgVw1CreatedBy?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imgVw1CreatedBy?.shield = ^feed.shield
            imgVw1CreatedBy?.isFemale = ^feed.isFemale
            
        }else {
            
            if let ownerImage = feed.createdByimage?.original {
                imgVw1CreatedBy?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imgVw1CreatedBy?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imgVw1CreatedBy?.shield = ^feed.shield
            imgVw1CreatedBy?.isFemale = ^feed.isFemale
            
        }
        
        //        grintafyPlusIcon?.isHidden = ^feed.grintafyPlus == false
        viewGrintafyIcon?.isHidden = ^feed.grintafyPlus == false
 
        self.configureTextPost(model: feed)
        
    }
    
    func configureTextPost (model : Feeds) {
        setLblPostTypeAndLocation(locationPrefix : "posted".localized , model : model)
    }
    
    func configureLocationData (model : Feeds) {
        
        guard let arrImg = feed.activityImage else {return}
        
        self.arrayImg = []
        
        for items in arrImg {
            
            guard let original = items.original else {return}
            
            if !(original.contains(".mp4")) {
                self.arrayImg.append(items)
            }
        }
        
        /* because no multiple images and videos
         pageControlVw1Images?.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
         pageControlVw1Images?.contentHorizontalAlignment = .left
         
         pageControlVw1Images?.numberOfPages = model.activityImage?.count ?? 0 > 0 ? model.activityImage?.count ?? 0 : 0
         pageControlVw1Images?.currentPage = 0
         
         pageControlVw1Images?.hidesForSinglePage = true
         */
        
        if model.activityImage?.count == 1 {
            setLblPostTypeAndLocation(locationPrefix : "posted_a_media".localized , model : model)
            
        }else if model.activityImage?.first?.mediaType?.lowercased() == "video" {
            
            let locationPrefix = "posted".localized + " " + "\(^model.activityImage?.count)" + " " + "videos".localized
            setLblPostTypeAndLocation(locationPrefix : locationPrefix , model : model)
            
        }else {
            let locationPrefix = "posted".localized + " " + "\(^model.activityImage?.count)" + " " + "images".localized
            setLblPostTypeAndLocation(locationPrefix : locationPrefix , model : model)
        }
    }
    
    func handleClubNews() {
        
        textViewClubNewsDesc?.text = feed.adDescription
        setupTextView(textView: textViewClubNewsDesc)
        self.getTimeDifference(model : feed)
        self.view1ReadMore?.isHidden = !self.textViewClubNewsDesc.showReadmore
        labelClubNewsTitle?.text = feed.title
//        guard let model = feed.activityImage?.first else {return}
       
//        imageViewClubNewsShield?.addTapGesture { [weak self] (gesture) in
//            self?.openOtherClubProfile2(userId: self?.feed.clubId?._id)
//        }
        var original = ""
        if let mOriginal = feed.createdByimage?.original{
            original = mOriginal
        }
        
        imageViewClubNewsShield?.data = feed
        
        if !(original.contains(".mp4")) {
            if let ownerImage = feed.createdByimage?.thumbnail {
                imageViewClubNewsShield?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewClubNewsShield?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewClubNewsShield?.shield = ^feed.shield
            imageViewClubNewsShield?.isFemale = ^feed.isFemale
            
        }else {
            
            if let ownerImage = feed.createdByimage?.original {
                imageViewClubNewsShield?.loadImageWithUrl(with: URL(string: ownerImage))
                
            } else {
                imageViewClubNewsShield?.image = feed.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            imageViewClubNewsShield?.shield = ^feed.shield
            imageViewClubNewsShield?.isFemale = ^feed.isFemale
            
        }
        
        if feed.activityImage?.count ?? 0 > 0, let object = feed.activityImage?[0] {
           
            imageViewClubNews.loadImageWithUrl(with: URL(string: object.thumbnail ?? ""))
        }
        
        btnVw1Like?.isSelected = feed.isLikedPost ?? false ? true : false
        lblView1LikeCount?.text = feed.likes?.toString
        lblView1LikeCount?.textColor = feed.isLikedPost ?? false ? UIColor.colorLightGreen  : UIColor.white
        lblView1CommentCount?.text = feed.comments?.toString
    }
    
    func acceptChallengeViewSetup() {
        let selectedFeedTap = UserDefaults.standard.value(forKey: "SelectedFeedTap") as? Int
        if selectedFeedTap == 0 {
           // configureBattleChallengeDetail()
         //   handleChallengeDetails()
        }else{
            guard let model = feed.activityImage?.first else {return}
            //        guard let modelAccepted = feed.acceptedVideo?.first else {return}
            
            if let _ = model.thumbnail {
                lbl1ViewsCount?.text = feed.viewsNo?.roundedWithAbbreviations
                btnVw1Like?.isSelected = feed.isLikedPost ?? false ? true : false
                viewViewsCount?.isHidden = ^self.feed.activityImage?.first?.mediaType?.lowercased() != "video"
                lbl1ViewsCount?.text = feed.viewsNo?.roundedWithAbbreviations
                lblView1LikeCount?.text = feed.likes?.toString
                lblView1LikeCount?.textColor = feed.isLikedPost ?? false ? UIColor.colorLightGreen  : UIColor.white
                lblView1CommentCount?.text = feed.comments?.toString
                
                handleDoubleShieldChallenge()
                //            let pathLeft = UIBezierPath()
                //            pathLeft.move(to: CGPoint(x: 0, y: 0))
                //            pathLeft.addLine(to: CGPoint(x: imageViewLeftChallenge.bounds.width*0.75, y: 0))
                //            pathLeft.addLine(to: CGPoint(x: imageViewLeftChallenge.bounds.width*0.25, y: imageViewLeftChallenge.bounds.height))
                //            pathLeft.addLine(to: CGPoint(x: 0, y: imageViewLeftChallenge.bounds.height))
                //            pathLeft.close()
                
                // Create a shape layer
                //            let shapeLayerLeft = CAShapeLayer()
                //            shapeLayerLeft.path = pathLeft.cgPath
                
                // Apply the shape layer as the mask for the image view
                //            imageViewLeftChallenge.layer.mask = shapeLayerLeft
                //            imageViewLeftChallenge?.loadImageWithUrl(with: URL(string:thumb), placeholderImage: nil, options: .highPriority)
                //            imageViewLeftChallenge.image = UIImage(named: "vs_thumbnail_left_v2")
                
                //            let pathRight = UIBezierPath()
                //            pathRight.move(to: CGPoint(x: imageViewRightChallenge.bounds.width, y: 0))
                //            pathRight.addLine(to: CGPoint(x: imageViewRightChallenge.bounds.width*0.75, y: 0))
                //            pathRight.addLine(to: CGPoint(x: imageViewRightChallenge.bounds.width*0.25, y: imageViewLeftChallenge.bounds.height))
                //            pathRight.addLine(to: CGPoint(x: imageViewRightChallenge.bounds.width, y: imageViewRightChallenge.bounds.height))
                //            pathRight.close()
                
                // Create a shape layer
                //            let shapeLayerRight = CAShapeLayer()
                //            shapeLayerRight.path = pathRight.cgPath
                
                // Apply the shape layer as the mask for the image view
                //            imageViewRightChallenge.layer.mask = shapeLayerRight
                
                //            imageViewRightChallenge?.loadImageWithUrl(with: URL(string:modelAccepted.thumbnail ?? ""), placeholderImage: nil, options: .highPriority)
                //            imageViewRightChallenge.image = UIImage(named: "ic_vs_challenge_thumbail_v2")
                //Image Media Setting
                imageViewMedia?.image = nil
                imageViewBgMedia?.image = nil
                imageViewMedia?.sd_imageTransition = .fade
                
                imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFit : .scaleAspectFit
                mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
                //            imageViewMedia?.image = UIImage(named: "ic_vs_challenge_thumbail_v2")
                //nitin check with backend
                imageViewMedia?.loadImageWithUrl(with: URL(string: ^feed.challengeBackground))
                challengeAndVoteSetup()
                
            }
        }
    }
    
    func handleChallengeDetails(feedData :Feeds) {
        
      //  viewChallengeDetails?.isHidden = false
      //  mediaPlayerView?.isMuted = true
        mediaPlayerView?.pause(reason: .userInteraction)
        
           // childVC.feedID =
            
        viewChallengeDetailNewXib?.feed = feedData//self.feed
            
        viewChallengeDetailNewXib?.challengeModel?.feed = feedData//self.feed
        viewChallengeDetailNewXib?.openFromFeedBattle = true
        viewChallengeDetailNewXib?.configureXib()
       // viewChallengeDetailNewXib?.initialiseDataa()
    }
    
    func configureChallengeDetailsView(){
       if viewChallengeDetailNewXib == nil{
            viewChallengeDetailNewXib = ChallengeDetailNewView(frame: self.bounds)
            viewChallengeDetails?.addSubview(viewChallengeDetailNewXib ?? UIView())
            viewChallengeDetailNewXib?.viewDidLoad()
        }
    }
    
    func handleStandingClub(feedData :Feeds) {
        viewClubStandingXib?.feed = feedData
        viewClubStandingXib?.reloadData()
    }
    
    func configureClubStandingView() {
        if viewClubStandingXib == nil{
            viewClubStandingXib = ViewStandingClub(frame: self.bounds)
            viewStandingClub?.addSubview(viewClubStandingXib ?? UIView())
        }
    }
    
    func teamWMSetup() {
        let imageLogo = feed.feedType == "TOTM" ? "ic_TOTM_logo_v2" : "ic_TOTW_logo_v2"
        let imageBg = feed.feedType == "TOTM" ? "ic_TOTMW_bg_v2" : "ic_TOTMWRed_bg_v2"
        let imageGroundBg = feed.feedType == "TOTM" ? "ic_TOTMGround_bg_v2" : "ic_TOTMGroundRed_bg_v2"
        let playerTitle = feed.feedType == "TOTM" ? "feed.teamofthemonth".localized : "feed.teamoftheweek".localized
        imageViewTOTMBg?.image = UIImage(named: imageBg)
        imageViewTOTMWLogo?.image = UIImage(named: imageLogo)
        imageViewPlayerGroundBg?.image = UIImage(named: imageGroundBg)
        
        let arrayteamPlayer = feed.team ?? []
        for i in 0..<arrayteamPlayer.count {
            let object = arrayteamPlayer[i]
            imageViewPlayerTOTMW[i].data = object
            viewPlayerTOTMW[i].backgroundColor = feed.feedType == "TOTM" ? UIColor.appColor1A4F24 : UIColor.appColorC54242
            viewDotTOTMW[i].backgroundColor = feed.feedType == "TOTM" ? UIColor.colorLightGreen : UIColor.appColorC54242
            labelPlayerPositionTOTMW[i].textColor = feed.feedType == "TOTM" ? UIColor.appColorB3E8BD : UIColor.white
            labelPositionNumberTOTMW[i].textColor = feed.feedType == "TOTM" ? UIColor.appColorB3E8BD : UIColor.white
            labelPlayerPositionTOTMW[i].text = object.position?.primary?.codeEn ?? ""
            labelUserNameTOTMW[i].text = object.userName ?? ""
            let avgRatingFloat = object.avgRating?.toInt() ?? 0
            labelPositionNumberTOTMW[i].text = "\(avgRatingFloat*20)"
        }
        
    }
    
    @objc func didTapOnScreen(singleTapGesture:UITapGestureRecognizer){
        
        if (tapGestureTapCount == 0){
            
            ez.runThisAfterDelay(seconds: 0.2) { [weak self] in
                
                if (^self?.tapGestureTapCount > 1){
                    debugPrint("double tap")
                    self?.didTapDoubleOnScreen()
                }else{
                    debugPrint("single tap")
                    self?.didTapSingleOnScreen()
                }
                
                self?.tapGestureTapCount = 0
            }
            
        }
        
        tapGestureTapCount += 1
        
        
        
    }
    
    @objc func didTapDoubleOnScreen() {
        
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let isLikeEnabled = btnVw1Like.isUserInteractionEnabled
        
        if (feed.isLikedPost == true || isLikeEnabled == false) { return }
        
        let isLiked = feed.isLikedPost == true ? "false" : "true"
        feed.isLikedPost = isLiked.toBool()
        
        if var countLike = feed.likes {
            countLike += (isLiked == "true") ? 1 : -1
            feed.likes = countLike
        }
        likeCountUpdate(selected: isLiked == "true")
        likeClouser?(isLiked)
       // likeCountUpdate(selected: isLiked == "true")
        //apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: feed._id, isLike: isLiked))
       // delegate?.feedViewControllerLikeFeed(feedId: /feed._id, liked: isLiked == "true" ? true : false)
        //        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UPDATE_POST_LIKE"), object: nil, userInfo: ["postId":/feed._id,"isLiked":isLiked])
        
        btnVw1Like.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_unselected_white") : #imageLiteral(resourceName: "ic_like_unselected_white"), for: .normal)
        btnVw1Like.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_unselected 1") : #imageLiteral(resourceName: "ic_like_unselected 1"), for: .selected)
        btnVw1Like.isSelected = feed.isLikedPost ?? false ? true : false
    }
    
    @objc func didTapSingleOnScreen() {
        
        switch (feed.feedType) {
            
        case "Media","Challenge" ,"challenge","featuredGoals","featuredSkill","successStory","ambassadorVideo","grintafy","club","AcceptChallenge", "acceptChallenge", "Result":
            
            //handling for only single image and video
            if (^feed.activityImage?.first?.isVideo) {
                
                if isPaused {
                    FeedVideoManager.shared.resume()
                    viewPlayIcon.isHidden = true
                    isPaused = false
                    
                } else {
                    
                    FeedVideoManager.shared.pause()
                    viewPlayIcon.isHidden = false
                    isPaused = true
                }
                
           //     DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                if comeFromPost == true{
                    if (mediaPlayerView?.state == .playing) {
                        //                        mediaPlayerView?.pause()
                        mediaPlayerView?.pause(reason: .userInteraction)
                        // mediaPlayerView?.player?.pause()
                        //  mediaPlayerView?.pause(reason: .waitingKeepUp)
                        viewPlayIcon.isHidden = false
                    }else{
                        //  mediaPlayerView?.player?.play()
                        mediaPlayerView?.resume()
                        //    mediaPlayerView?.player?.play
                        viewPlayIcon.isHidden = true
                    }
                }
             //   }
              
                
            }else{
                
                self.showImageViewer(indexPath: IndexPath.init(row: 0, section: 0), refernceView: viewbgggg, thumbnailImg: imageViewMedia.image)
                
            }
            
            
        case "Ads":
            
            if feed.advertisementData == nil{
                
                let url  = URL(string: feed.webUrl ?? "www.google.com")
                
                if let URL = url,UIApplication.shared.canOpenURL(URL) {
                    
                    if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                        
                        _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                        
                    }else{
                        
                        UIApplication.shared.open(url!, options: [:], completionHandler: nil)
                    }
                } else {
                    Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
                }
                
            }
            
            break
            
        default:
            break
        }
        
    }
    
    
    @IBAction func btnPlayClicked(_ sender: UIButton) {
        
        

        
        
        
    }
    
    @IBAction func btnActionLike(_ sender: UIButton) {
        
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch(delay: 0.1)
        
        let isLiked = feed.isLikedPost == true ? "false" : "true"
        feed.isLikedPost = isLiked.toBool()
        
        if var countLike = feed.likes {
            countLike += (isLiked == "true") ? 1 : -1
            feed.likes = countLike
        }
        likeCountUpdate(selected: isLiked == "true")
        likeClouser?(isLiked)
       // apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: feed._id, isLike: isLiked,clubNews: feed.feedType == "clubNews"))
      //  delegate?.feedViewControllerLikeFeed(feedId: /feed._id, liked: isLiked == "true" ? true : false)
        //        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UPDATE_POST_LIKE"), object: nil, userInfo: ["postId":^feed._id,"isLiked":isLiked])
        
        btnVw1Like.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_unselected_white") : #imageLiteral(resourceName: "ic_like_unselected_white"), for: .normal)
        btnVw1Like.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_like_unselected 1") : #imageLiteral(resourceName: "ic_like_unselected 1"), for: .selected)
        btnVw1Like.isSelected = feed.isLikedPost ?? false ? true : false
    }
    
    func likeCountUpdate(selected: Bool) {
        let count = feed.likes?.toString
        lblView1LikeCount.textColor = selected ? UIColor.colorLightGreen  : UIColor.white
        lblView1LikeCount.text = count
    }
    
    
    @IBAction func btnActionCommentVw1(_ sender: UIButton) {
        
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        mediaPlayerView?.pause(reason: .userInteraction)
        viewPlayIcon?.isHidden = false
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        selectedIndexPath = IndexPath(row: sender.tag, section: 0)
        let vc = StoryboardScene.Home2.commentsViewController.instantiate()
        vc.feedStatus = feed.feedType == "clubNews" ? false : true
        vc.postId = feed._id
        vc.delegate = self
        vc.indexPath = self.selectedIndexPath
        navigationController.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        ez.topMostVC?.presentVC(navigationController)
        
    }
    
    @IBAction func btnShare(_ sender: UIButton) {
        
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        guard let postId = feed._id else  {return}
        
        sender.ownExclusiveTouch()
        
        GIFLoader.shared.showGIFLoaderXib()
        EventsManager.logEvent(withNameString: "SharingFeed", infoDictionary: nil)
        
        
       /* if isTDCChallengePosts {
            
            EventsManager.logEvent(withNameString: "grinta_video_share", infoDictionary: nil)
            
            var textMsg = ""
            if (L102Language.isRTL) {
                
                textMsg = """
                    اتحداااااااك !!
                    
                    شيكت على فيديو قرنتادور؟ اتحداك تسوي نفس اللاعب وتحملوا في التطبيق
                    أرسلها ل3 من اصحابك و اتحداكم تسوا نفسو
                    
                    """
                
            } else {
                
                textMsg = "I CHALLENGE YOU!!\nCheck out this Grinta D’or challenge video!\nI dare you to do the same and upload it Share it to 3 of your friends and dare them to do it\n"
                
                textMsg += ^feed.textFeed
                
            }
            
            let type = DeeplinkType.postShared.rawValue
            let mediaType = ^feed.activityImage?.first?.mediaType
            
            self.CreateBranchIOLink(type: type , id : postId, txt: textMsg, mediaType: mediaType)
            
        }else{ */
            
            let type = DeeplinkType.postShared.rawValue
            let textMsg = ^feed.textFeed
            let mediaType = ^feed.activityImage?.first?.mediaType
            
            if feed.type == "AcceptChallenge" || feed.type ==  "acceptChallenge" || feed.type == "Result" {
                shareClouser?(type,postId,getAcceptedFeedBattleShareText(),mediaType)
               // self.CreateBranchIOLink(type: type , id : postId, txt: getAcceptedFeedBattleShareText(), mediaType: mediaType)
            } else {
                shareClouser?(type,postId,getNormalFeedShareText(),mediaType)
               // self.CreateBranchIOLink(type: type , id : postId, txt: getNormalFeedShareText(), mediaType: mediaType)
            }
            
       // }
        
        
    }
    
    @IBAction func btnQuizShareClicked(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        guard let postId = feed._id else  {return}
        self.CreateBranchIOLink(type: DeeplinkType.Quiz_Data.rawValue , id : postId, txt: "")
    }
    
    @IBAction func actionMoreButton(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let currentLoggedInUserName = ^UserSingleton.shared.loggedInUser?.data?.userName
        let arrayShowOptions = UserSingleton.shared.arrayEligibleAccounts.contains(currentLoggedInUserName) ?  ["DeletePost","Report"] : ["Report"]
        
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: UserSingleton.shared.loggedInUser?.data?._id == feed.createdById ? ["DeletePost"] : arrayShowOptions) {[weak self] (str) in
            
            if str == "DeletePost" {
                if let index = self?.selectedIndexPath{
                    self?.deleteFeedClouser?(L102Language.isRTL ? "هل أنت متاكد أنك تريد حذف هذا المحتوى ؟" : "Are you sure you want to delete this post?".localized,"0",index,self?.feed._id ?? "")
                }
             //   self?.showReportOrDeleteAlert(str: L102Language.isRTL ? "هل أنت متاكد أنك تريد حذف هذا المحتوى ؟" : "Are you sure you want to delete this post?".localized , type: "0")
                
            } else {
                if let index = self?.selectedIndexPath{
                    self?.deleteFeedClouser?(L102Language.isRTL ? "هل أنت متأكد من الابلاغ عن هذه المشاركة؟" : "Are you sure you want to report this post?".localized,"1",index,self?.feed._id ?? "")
                 
                }
             //   self?.showReportOrDeleteAlert(str: L102Language.isRTL ? "متاكد من الابلاغ عن هذه المشاركة" : "Are you sure you want to report this post?".localized , type: "1")
            }
        }
    }
    
    @IBAction func btnActionReadMore(_ sender: Any) {
        
        isReadMoreVw1 = !isReadMoreVw1
        
        btnVw1ReadMore?.setTitle(isReadMoreVw1 ? "readLess".localized : "readMore".localized, for: .normal)
        
        if feed.feedType == "AcceptChallenge" || feed.feedType == "acceptChallenge" || feed.feedType == "Result" {
            isReadMoreVw1 ? textViewChallengeDesc.showMoreText() : textViewChallengeDesc.showLessText()
        } else if feed.feedType == "TOTM" || feed.feedType == "TOTW" {
            isReadMoreVw1 ? textViewTOTMDesc.showMoreText() : textViewTOTMDesc.showLessText()
        } else if feed.feedType == "clubNews" {
            isReadMoreVw1 ? textViewClubNewsDesc.showMoreText() : textViewClubNewsDesc.showLessText()
        } else {
            isReadMoreVw1 ? textViewView1.showMoreText() : textViewView1.showLessText()
        }
    }
    
    @IBAction func btnActionReadMore5(_ sender: Any) {
        isReadMoreVw5 = !isReadMoreVw5
        if isReadMoreVw5 {
            btnVw5ReadMore.setTitle("readLess".localized, for: .normal)
            lblVw5Subtitle.numberOfLines = 0
        }
        else {
            btnVw5ReadMore.setTitle("readMore".localized, for: .normal)
            lblVw5Subtitle.numberOfLines = 3
            
        }
    }
    
    @IBAction func btnActionLearnMore(_ sender: UIButton) {
        let url  = URL(string: feed.advertisementData?.url ?? "" )
        
        if let URL = url,UIApplication.shared.canOpenURL(URL) {

            self.apiNewAdsClick(modelAds: feed.advertisementData)
            
            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase) {
                
                _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                
            }else{
                UIApplication.shared.open(url!, options: [:], completionHandler: nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
        }
        
    }
    
    @IBAction func actionAcceptChallenge(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        mediaPlayerView?.pause(reason: .userInteraction)
        viewPlayIcon?.isHidden = false
        if let alreadyJoin = feed.alreadyJoined, alreadyJoin {
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: feed.alreadyJoinedMessage ?? "", type: .info)
            return
        }
        
        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
        vc.blockPostCreated = { (isVideoUploaded) in
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
        }
        vc.isFromCreatePost = true
        vc.comeFrom = .acceptChallenge
        vc.feed = self.feed
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func actionVoteNow(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        handleDelayTimerInvalidate()
        
        voteNowClouser?(feed._id ?? "")
        
//        let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
//        vc.feedID = feed._id
////        vc.feed = feed
//        vc.selectedIndexPath = selectedIndexPath
//        vc.openFromFeedBattle = false
//        //vc.delegate = self
//        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func actionClubFollow(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        followFollowingApi(isFollow: "1", otherUserId: feed.createdById ?? "")
    }
    
    @IBAction func actionClubFollowing(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        followFollowingApi(isFollow: "0", otherUserId: feed.createdById ?? "")
    }
    
    @IBAction func actionResults(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        handleDelayTimerInvalidate()
        
        voteNowClouser?(feed._id ?? "")
        
     /*   let vc = StoryboardScene.ChallengeV2.challengeDetail.instantiate()
        vc.feedID = feed._id
//        vc.feed = feed
        vc.selectedIndexPath = selectedIndexPath
        vc.openFromFeedBattle = false
        vc.delegate = self
        ez.topMostVC?.pushVC(vc)*/
    }
    
    @IBAction func actionClubJoin(_ sender: UIButton) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
        vc.feed = feed
        vc.comeFrom = .feedClubChallengeDetail
        vc.blockPostCreated = { [weak self] (isVideoUploaded) in
//            guard let weakSelf = self else {return}
            NotificationCenter.default.post(name: Notification.Name("feedForYouSelected"),object:nil)
        }
    
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func actionSurveySubmit(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        submitRequest()
    }
    
    @IBAction func actionShareSurvey(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch()
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.SHARE_SURVEY_FEED.rawValue , id : ^self.feed?._id, txt: getShareSurveyText())
    }
    
    @IBAction func actionHorizontalView(_ sender: UIButton) {
        
        if isScreenRotationPotrait {
            isScreenRotationPotrait = false
            (UIApplication.shared.delegate as? AppDelegate)?.orientation = .landscape
            //            let value = UIInterfaceOrientation.landscapeRight.rawValue
            //               UIDevice.current.setValue(value, forKey: "orientation")
            if UIDevice.current.hasNotch {
                viewOptionTrailingConstraint?.constant = 80
                btnSwicthHorizontalTrainlingConstraint?.constant = 83
                viewOptionBC.constant = 50
                viewProfileBC.constant = 50
                buttonPortraitTC?.constant = 5
            }
        } else {
            isScreenRotationPotrait = true
//            let value = UIInterfaceOrientation.portrait.rawValue
//               UIDevice.current.setValue(value, forKey: "orientation")
            (UIApplication.shared.delegate as? AppDelegate)?.orientation = .portrait
            if UIDevice.current.hasNotch {
                viewOptionTrailingConstraint?.constant = 20
                btnSwicthHorizontalTrainlingConstraint?.constant = 20
                buttonPortraitTC?.constant = 20
                viewOptionBC.constant = 120
                viewProfileBC.constant = 120
            }else{
                
                   handleBottomView()
            }
        }
      //  handleBottomView()
        viewViewsCount.isHidden = !isScreenRotationPotrait
        buttonHorizontalView.isHidden = !isScreenRotationPotrait
        buttonPotraitView.isHidden = isScreenRotationPotrait
        
        horizontalCallBack?(isScreenRotationPotrait,sender.tag)
        
        let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene
        if #available(iOS 16.0, *) {
            windowScene?.requestGeometryUpdate(.iOS(interfaceOrientations: .landscape))
        } else {
            // Fallback on earlier versions
        }
        
        if #available(iOS 16.0, *) {
            UIApplication.navigationTopViewController()?.setNeedsUpdateOfSupportedInterfaceOrientations()
        } else {
            // Fallback on earlier versions
        }
        UIViewController.attemptRotationToDeviceOrientation()
        self.layoutIfNeeded()
        self.setNeedsDisplay()
    }
    
    func handleBottomView() {
        viewOptionBC?.constant = UIDevice.current.hasNotch ? 100 : 50
        viewProfileBC?.constant = UIDevice.current.hasNotch ? 100 : 50
    }
    
    func submitRequest() {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        var arrayOfSubmit:[SurveySubmit] = []
        let answer = L102Language.isRTL ? selectedSurveyAnswer?.name?.ar ?? ""  : selectedSurveyAnswer?.name?.en ?? ""
        let question = feed.question
        switch ENUM_SURVEY_TYPE.init(rawValue:question?.type ?? "") ?? .choices {
            
        case .choices,.closed:
            if selectedSurveyAnswer?._id ?? "" == "" {
                return
            }
            
            let answerObj = SurveySubmit(questionId: question?._id ?? "", answer: answer, type: question?.type ?? "", answerId: selectedSurveyAnswer?._id ?? "")
            arrayOfSubmit.append(answerObj)
            
            break
            
        case .slider:
            let answerObj = SurveySubmit(questionId: question?._id ?? "", answer: "\(sliderSurvey.selectedMaxValue)", type: question?.type ?? "", answerId: nil)
            arrayOfSubmit.append(answerObj)
            break
        case .short:
            if textViewSurvey.text == "" {
                return
            }
            
            let answerObj = SurveySubmit(questionId: question?._id ?? "", answer: textViewSurvey.text, type: question?.type ?? "", answerId: nil)
            arrayOfSubmit.append(answerObj)
            break
        }

                
        var json:String?
        do {
            let encodedData = try JSONEncoder().encode(arrayOfSubmit)
            json = String(data: encodedData,
                                 encoding: .utf8)
                
        }catch let error{
            debugPrint(error)
        }
        
        guard let jsonRequest =  json else {return}
        
        debugPrint(jsonRequest)
        
        let router = DiscoverPlayerEndPoint.surveySubmit(surveyId:  feed?._id ?? "", submits: jsonRequest)
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            guard let weakSelf = self else{return}

            switch response {

            case .success(_):

                weakSelf.hideAllSurveyView()
                weakSelf.viewSurveyThanks.isHidden = false

              break

            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        }, loader: true)
        
    }
    
    func quizSubmitApi(answerId:String,completion:((AnyObject?) -> Void)?) {
   
        let router = DiscoverPlayerEndPoint.quizSubmit(quizId:  feed?._id ?? "", answerId: answerId)
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            guard let _ = self else{return}

            switch response {

            case .success(let responseQuiz):

                completion?(responseQuiz)

              break

            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        }, loader: true)
        
    }
    
    func apiNewAdsClick(modelAds : Advertisement?) {
        
        Analytics.logEvent("feed_ad_click", parameters: nil)
        
        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds?._id ?? "", viewId: modelAds?.viewId ?? ""), completion: { [weak self]
            (response) in
            guard let _ = self else{return}
            switch response {
            case .success(_):
                print("success")
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func followFollowingApi(isFollow : String? , otherUserId : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? [String:AnyObject] else {return}
                let objectFollowing = Mapper<UserFollowingDataModel>().map(JSONObject: responses)
                UserSingleton.shared.loggedInUserWithFollowing = objectFollowing
                self?.handleClubFollowFollowing()
                
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    func handleDelayTimerInvalidate() {
        delayTimer?.invalidate()
    }
    
    func alignAccToDevice() {
        
        let sts = UserDefaults.standard.object(forKey: "isGLiveEnabled") as! Bool
       
       // self.vw5BttmTxtDescConstraint?.constant = 120
        
        
        if UIDevice().userInterfaceIdiom == .phone {
            
            switch UIScreen.main.nativeBounds.height {
                
            case 1136:
                
                print("iPhone 5 or 5S or 5C or SE")
//                self.vwScoreAlignCenterConstraint?.constant = sts ? -80 : -165
//                self.stckVwGoalsAlignCenterConstraint?.constant = sts ? 10 : 30
//                self.stackVwGoals?.axis = sts ? .horizontal : .vertical
//                self.stackVwGoals?.spacing = sts ? -26 : 26
//                
//                self.vw5BttmTxtDescConstraint?.constant = 55
//                
//                self.vw3ScoredHeightConstraint?.constant = sts ? 60 : 60
                
                self.vw1StackVw?.spacing = sts ? 10 : 20
//                self.vw3ScoreCardLeadingConstraint?.constant = sts ? 44 : 44
//                self.vw3ScoreCardTrailingConstraint?.constant = sts ? 44 : 44
                                
                
            case 1334:
                
                print("iPhone 6/6S/7/8")
               /* self.vwScoreAlignCenterConstraint?.constant = sts ? -90 : -175
                self.stckVwGoalsAlignCenterConstraint?.constant = sts ? 10 : 20
                self.stackVwGoals?.axis = sts ? .horizontal : .vertical
                self.stackVwGoals?.spacing = sts ? -26 : 26
                self.vw5BttmTxtDescConstraint?.constant = 55
                self.vw3ScoredHeightConstraint?.constant = sts ? 60 : 60
                self.vw3ScoreCardLeadingConstraint?.constant = sts ? 55 : 34
                self.vw3ScoreCardTrailingConstraint?.constant = sts ? 55 : 34*/
                
                
            case 1920, 2208:
                
                print("iPhone 6+/6S+/7+/8+")
               /* self.vwScoreAlignCenterConstraint?.constant = sts ? -115 : -210
                self.stackVwGoals?.axis = sts ? .horizontal : .vertical
                self.stackVwGoals?.spacing = sts ? -26 : 26
                self.vw3ScoreCardLeadingConstraint?.constant = sts ? 55 : 44
                self.vw3ScoreCardTrailingConstraint?.constant = sts ? 55 : 44*/
                
            case 2436:
                
                print("iPhone X, XS, 11 Pro")
            /*    self.vwScoreAlignCenterConstraint?.constant = sts ? -140 : -210
                self.stackVwGoals?.axis = sts ? .horizontal : .vertical
                self.stackVwGoals?.spacing = sts ? -26 : 26
                self.vw3ScoreCardLeadingConstraint?.constant = sts ? 50 : 44
                self.vw3ScoreCardTrailingConstraint?.constant = sts ? 50 : 44*/
                
            case 2688:
                
                print("iPhone XS Max, 11 Pro Max")
            /*    self.vwScoreAlignCenterConstraint?.constant = sts ? -190 : -235
                self.stackVwGoals?.axis = sts ? .horizontal : .vertical
                self.stackVwGoals?.spacing = sts ? -26 : 26*/
                
            case 1792:
                
                print("iPhone XR, 11")
              /*  self.vwScoreAlignCenterConstraint?.constant = sts ? -190 : -210
                self.stackVwGoals?.axis = sts ? .horizontal : .vertical
                self.stackVwGoals?.spacing = sts ? -26 : 26*/
                
            default:
                
                print("Unknown")
            }
        }
      //  self.bottomConstraintStackFeedOptions?.constant = 100
    }
    
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        //mediaPlayerView?.pause()
     //   mediaPlayerView = nil
        if mediaPlayerView != nil{
            mediaPlayerView?.frame = mediaViewContainer.bounds
            mediaPlayerView?.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setContentViewController(controller: UIViewController?) {
            guard let parentViewController = parentViewController else {
                print("No parent controller set!")
                return
            }

            removeContentViewController()
            childViewController = controller
            if let controller = controller {
                controller.willMove(toParent: parentViewController)
                parentViewController.addChild(controller)
                contentView.addSubview(controller.view)

                NSLayoutConstraint.activate([
                    controller.view.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
                    controller.view.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
                    //controller.view.topAnchor.constraint(equalTo: contentView.topAnchor),
                    controller.view.topAnchor.constraint(equalTo: self.topAnchor, constant:0),
                    controller.view.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
                    ])

                controller.didMove(toParent: parentViewController)
            }
        }

        func removeContentViewController() {
            guard let childViewController = childViewController else { return }
            childViewController.willMove(toParent: nil)
            childViewController.view.removeFromSuperview()
            childViewController.removeFromParent()
        }
    
    func playVideo(feed :Feeds) {
       //mediaPlayerView.isAutoReplay = true
       // mediaPlayerView?.seek(to: .zero)
         // mediaPlayerView?.pause()
        viewPlayIcon?.isHidden = true
        guard let model = feed.activityImage?.first else {return}
        mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        imageViewMedia?.image = nil
        imageViewBgMedia?.image = nil
        imageViewMedia?.sd_imageTransition = .fade
        
        if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
            
            //Image Media Setting
            imageViewMedia?.image = nil
            imageViewBgMedia?.image = nil
            imageViewMedia?.sd_imageTransition = .fade
            
            imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            mediaPlayerView?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
            imageViewMedia?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : originalImageOrVideoLink))
            
        }
        
        imageViewMedia?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit

        switch (feed.feedType) {

        case "Media","Challenge" ,"challenge","featuredGoals","featuredSkill","successStory","ambassadorVideo":
            guard let feedData = feed.activityImage?.first else {return}
          
            if ^feedData.isVideo {
//                handleThumbnailBeforeVideo()
            
//                mediaPlayerView?.play(for: URL(string: ^feedData.original)!)
                var feedUrl = ^feedData.original
//                if index <= 19 {
//                    feedUrl = arrayDummyVideo[index]
//                }
                if let url = URL(string: feedUrl) {
                    //mediaPlayerView?.play(for: url)
                  //  mediaPlayerView?.isMuted = true
                }
                
                loaderGif?.isHidden = true //mediaPlayerView.player?.status == .readyToPlay
//                if mediaPlayerView.player?.status == .readyToPlay {
//                    imageViewMedia.image = nil
//                }
                
            }else{
                
                loaderGif.isHidden = true
                if mediaPlayerView?.state == .playing{
                    mediaPlayerView?.pause(reason: .hidden)
                    mediaPlayerView?.isHidden = true
                }
            }
        case "grintafy","club":
            guard let feedData = feed.activityImage?.first else {return}
            
            if ^feedData.isVideo {
                var feedUrl = ^feedData.original
//                if index <= 19 {
//                    feedUrl = arrayDummyVideo[index]
//                }
                if let url = URL(string: feedUrl) {
                //    mediaPlayerView?.play(for: url)
                }
                loaderGif?.isHidden = true //mediaPlayerView.player?.status == .readyToPlay
                
            }else{
                
                loaderGif?.isHidden = true
                if mediaPlayerView?.state == .playing{
                    mediaPlayerView?.pause(reason: .hidden)
                    mediaPlayerView?.isHidden = true
                }
            }
            
        case "AcceptChallenge", "acceptChallenge", "Result":
            guard let feedData = feed.activityImage?.first else {return}
            let selectedFeedTap = UserDefaults.standard.value(forKey: "SelectedFeedTap") as? Int

            if ^feedData.isVideo{
                
                //  mediaPlayerView?.play(for: URL(string: ^feed.challengeThumbnail)!)
                
                if let url = URL(string: ^feed.challengeThumbnail){
//                    mediaPlayerView.isAutoReplay = false
                    if selectedFeedTap == 0 {
                        mediaPlayerView?.pause()
                    }else{
                   //     mediaPlayerView?.play(for: url )
                    }
                    print("result duration")
                  //  print(mediaPlayerView.totalDuration)
                    
                } else {
                    if let url = URL(string: ^feedData.original){
                        if selectedFeedTap == 0 {
                            mediaPlayerView?.pause()
                        }else{
                         //   mediaPlayerView?.play(for: url )
                        }
//                        mediaPlayerView.play(for:  url)
                    }
                }
                

                loaderGif?.isHidden = true //mediaPlayerView.player?.status == .readyToPlay
                
            }else{
                
                loaderGif?.isHidden = true
                if mediaPlayerView?.state == .playing{
                    mediaPlayerView?.pause(reason: .hidden)
                    mediaPlayerView?.isHidden = true
                }
            }
            
        default: //ads
            
            guard let feedData = feed.advertisementData?.media?.first else {return}
            
            if ^feedData.isVideo{
                
              //  mediaPlayerView?.play(for: URL(string: ^feedData.original)!)
                loaderGif?.isHidden = true//mediaPlayerView.player?.status == .readyToPlay
                
             //   isPlaying = true
                
            }else{
                
                loaderGif?.isHidden = true
                if mediaPlayerView?.state == .playing{
                    mediaPlayerView?.pause(reason: .hidden)
                    mediaPlayerView?.isHidden = true
                }
            }
        }
        
    }
    
    func showImageViewer(indexPath : IndexPath , refernceView : UIView, thumbnailImg: UIImage?) {
        
        if (^self.feed.activityImage?.count <= 0) {
            return
        }
        
        guard let modal = self.feed.activityImage else { return }
        
        //MARK:- Enlarge Image
        self.arrImages = []
        
        
        for index in 0..<self.arrayImg.count {
            //imageActivities in self.arrayImg {
            
            if let img =  self.arrayImg[index].original {
                
                let imgUrl = URL(string : img)
                let thmbUrl = URL(string: ^self.arrayImg[index].thumbnail)
                
                let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
                let thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
                img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
                self.arrImages.append(img)
            }
        }
        
        let index = self.getIndex(^modal[indexPath.row]._id)
        if self.arrImages.count > 0 {
            let currentPhoto = self.arrImages[(index as NSIndexPath).row]
            
            let galleryPreview = INSPhotosViewController(photos: self.arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
            
            if let controller = ez.topMostVC  {
                controller.present(galleryPreview, animated: true, completion: nil)
            }
        }
    }
    
    func getIndex(_ id : String) -> IndexPath{
        
        var indexPath = IndexPath.init(row: 0, section: 0)
        
        for i in 0..<arrayImg.count {
            
            if(id == arrayImg[i]._id) {
                
                indexPath =  IndexPath.init(row: i, section: 0)
                break
                
            }else {
                indexPath = IndexPath.init(row: 0, section: 0)
            }
        }
        return indexPath
    }
    
    func pause(feed :Feeds){
        
        if (^feed.activityImage?.first?.isVideo){
            
            mediaPlayerView?.pause(reason: .userInteraction)
            viewPlayIcon?.isHidden = false
        }
        
    }
    
    func resume(feed :Feeds){
        
        if (^feed.activityImage?.first?.isVideo){
            
            mediaPlayerView?.resume()
            viewPlayIcon?.isHidden = true
        }
        
    }
    
    func stopVideo(feed :Feeds){
        
        viewPlayIcon?.isHidden = true
        
        switch (feed.feedType) {
            
        case "Media","Challenge" ,"challenge","featuredGoals","featuredSkill","successStory","ambassadorVideo","grintafy","club","AcceptChallenge", "acceptChallenge", "Result":
            
            guard let feedData = feed.activityImage?.first else {return}
            
            if ^feedData.isVideo{
                mediaPlayerView?.pause(reason: .hidden)
                mediaPlayerView?.isHidden = true
            }
            
        default: //ads
            
            guard let feedData = feed.advertisementData?.media?.first else {return}
            
            if ^feedData.isVideo{
                mediaPlayerView?.pause(reason: .hidden)
                mediaPlayerView?.isHidden = true
            }
        }
        
    }
    
    // MARK: - getTimeDifference
    
    func getTimeDifference(model : Feeds?) {
        
        let date = model?.createdOn?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        let now  = Date().millisecondsSince1970
        lblVw1CreatedOn?.text = ""
        labelChallengeTimeDiff?.text = ""
       // labelTOTTime?.text = ""
        labelClubTime?.text = ""
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    func offsetTimeCalculation (offset : Double , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            //
            //        case .month:
            //            self.timeSet(time: Int(offset).toString + " " + "LabelTitle.Month".localized)
            //        }
            
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
    }
    
    func timeSet(time : String?) {
        
       /*lblVw1CreatedOn.text = time*/
        labelChallengeTimeDiff.text = time
       // labelTOTTime.text = time
        labelClubTime.text = time
        labelClubNewsTime.text = time
    }
    
    //MARK: - Open Google Maps
    func openGoogleMap() {
        
        guard let lat = self.feed.lat else {return}
        guard let long = self.feed.long else {return}
        
        let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as! String
        
        guard let url = URL(string:"http://maps.google.com/maps?q=loc:\(lat),\(long)%20(\(appName))") else {return}
        
        if (UIApplication.shared.canOpenURL(url)) {
          //  UIApplication.shared.openURL(url)
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
            
        } else {
            let msg = L102Language.isRTL ? "لا يحتوي جهازك على خدمة خرائط Google" : "Your device doesn't have Google Maps Service".localized
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: msg, type: .info)
        }
    }
    
    func openOtherUserProfile(userId : String?){
        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
    }
    
}

extension FeedTVCell:UITextViewDelegate{
    
    func setupTextView(textView:ReadMoreTextView) {
        
        textView.delegate = self
        textView.resolveHashTags2(forceDarkMode: true)
        
        if let constraint = (textView.constraints.filter{$0.firstAttribute == .height}.first) {
            constraint.constant = ^textView.contentSize.height
        }
        
        textView.isScrollEnabled = false
      
        textView.font = UIFont(name: AppFontName.normal.get(), size: 14.0)

        textView.attributedReadMoreText = NSAttributedString(string: "", attributes: [NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) ,NSAttributedString.Key.font:UIFont(name: AppFontName.bold.get(), size: 14.0)!])
        textView.attributedReadLessText = NSAttributedString(string: "", attributes: [NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) ,NSAttributedString.Key.font:UIFont(name: AppFontName.bold.get(), size: 14.0)!])

        textView.textAlignment = L102Language.isRTL ? .right : .left
        
        textView.isSelectable = true
        
        textView.onSizeChange = { [weak self] (size) in

            debugPrint("size changed")
            self?.readmoreTapped = true

            ez.runThisAfterDelay(seconds: 2) {
                self?.readmoreTapped = false
            }

        }
       
        
        self.layoutIfNeeded()
        
    }
    
    func detectHashMentionAlert(tagType:String,tag:String){
        
        debugPrint("******** \(tagType)-\(tag)")
      /*  let tagtype1 = ENUM_TAG_TYPE(rawValue: ^tagType)
        let vc = StoryboardScene.Home2.searchViewController.instantiate()
        vc.searchText = tagtype1 == .mention ? tag : tagType + tag
        vc.fromTag = tagtype1
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)
        
        (SideMenuManager.default.leftMenuNavigationController)?.enableSwipeToDismissGesture = false*/

    }
    
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        // check for our fake URL scheme hash:helloWorld
        
        if readmoreTapped{
            readmoreTapped = false
            return true
        }
        
        
        switch URL.scheme {
            
        case "hash" :
            
            if let tag = URL.absoluteString.replacingOccurrences(of: "\(^URL.scheme):", with: "").removingPercentEncoding{
                
              //  detectHashMentionAlert(tagType: "#", tag: tag)
            }
            
        case "mention" :
            
            if let tag = URL.absoluteString.replacingOccurrences(of: "\(^URL.scheme):", with: "").removingPercentEncoding{
                
                
                if let arrTaggUser = self.feed?.tagList{
                    print(arrTaggUser)
                    
                    for model in arrTaggUser {
                        
                      //  let str = handle.replacingOccurrences(of: "@", with: "")
                        
                        if tag == model.tagedUserName {
                            
                            self.openOtherUserProfile(userId : model.tagedId)
                        }
                    }
                    
                }
                
             //   detectHashMentionAlert(tagType: "@", tag: tag)
            }
            
        default:
            
            print("just a regular url")
            
        }
        
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
            
            _ = appDelegate.application(UIApplication.shared, open: URL, options: [:])
            
            return false
            
        }
        
        return true
        
    }
    
    func textView(_ textView: UITextView, shouldInteractWith textAttachment: NSTextAttachment, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        
        return false
    }
    
}

// MARK: - Range Slider Delegate
extension FeedTVCell: RangeSeekSliderDelegate {
    func didEndTouches(in slider: RangeSeekSlider) {
        print("\(slider.selectedMaxValue) end touhes")
        
    }
    
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        print("\(slider.selectedMaxValue) didChange")
    }
}
