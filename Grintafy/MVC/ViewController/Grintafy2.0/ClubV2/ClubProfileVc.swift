//
//  ClubProfileVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import MXSegmentedPager
import ObjectMapper
import EZSwiftExtensions

class ClubProfileVc: MXSegmentedPagerController {
    
    // MARK: - Outlets
    @IBOutlet weak var viewHeaderProfile: UIView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var labelFollowers: UILabel!
    @IBOutlet weak var labelFollowing: UILabel!
    @IBOutlet weak var buttonFollow: UIButton!
    @IBOutlet weak var viewHeaderTC: NSLayoutConstraint!
    
    @IBOutlet weak var imageViewClubCover: UIImageView!
    @IBOutlet weak var imageViewClubLogo: UIImageView!
    @IBOutlet weak var labelUserName: UILabel!
    @IBOutlet weak var labelClubName: UILabel!
    @IBOutlet weak var labelClubDescription: UILabel!
    @IBOutlet weak var labelFollowersCount: UILabel!
    @IBOutlet weak var labelFollowingCount: UILabel!
    @IBOutlet weak var viewParentFollow: UIView!
    
    @IBOutlet weak var buttonSetting: UIButton!
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var buttonEdit: UIButton!
    
    // MARK: - Properties
    var allClubPostVc = StoryboardScene.ClubV2.allClubPostVc.instantiate()
    var allClubTryouts = StoryboardScene.ClubV2.clubProfileTryoutVc.instantiate()
    var allClubCampVc  = StoryboardScene.ClubV2.clubProfileTryoutVc.instantiate()
    var allClubChallenges = StoryboardScene.ClubV2.clubProfileTryoutVc.instantiate()
    var clubId:String?
    var clubProfileModel: ClubProfileModel?
    var comeFrom: Comefrom?
    var arrSegment =  ["string.posts".localized]
    var selectedPreviousIndex = 0
    var clouserUpdateCollection:((Int,Bool) -> ())?
    var clouserUpdateDot:((Int) -> ())?
    var hitOneTime = true
    
    // MARK: - View Life Cycles
    override func viewDidLoad() {
        super.viewDidLoad()
        NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            configureSegmentation()
            handleInitial()
            localizationSetup()
            pagerControllerManage()
            getClubProfile()
            setTabBarIcon()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setTabBarIcon()
    }
    
    //MARK: TabBarIcons Method
    func setTabBarIcon(){
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        if (UserSingleton.isClubAccount || UserSingleton.shared.isShowAchievements == false){
            
            let normalImageName = "profileUnSelectNewTab".localized
            let darkImageName = "profileSelectNewTab".localized
            let lightImageName = "profileSelectNewTab".localized
            self.tabBarItem.image = UIImage(named: normalImageName)
            self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
            let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
            self.tabBarItem.title = ""
            
        }else{
            let normalImageName = "profileUnSelectNewTab".localized
            let darkImageName = "profileSelectNewTab".localized
            let lightImageName = "profileSelectNewTab".localized
//            let normalImageName = "ic_achievement".localized
//            let darkImageName = "ic_achievement_dark".localized
//            let lightImageName = "ic_achievement_light".localized
            self.tabBarItem.image = UIImage(named: normalImageName)
            self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
            let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
            self.tabBarItem.title = ""
            
        }
        
      
    }

}

// MARK: - Custom Methods
extension ClubProfileVc {
    
    func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeaderProfile
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        segmentedPager.pager.backgroundColor = UIColor.black
        
     
        segmentedPager.parallaxHeader.height = CGFloat(UIDevice.current.hasNotch ? 510 : 480)
        segmentedPager.parallaxHeader.mode = .topFill
        segmentedPager.parallaxHeader.minimumHeight = UIScreen.main.safeAreaHeightTop
        segmentedPager.bounces = false
        
        segmentedPager.segmentedControl.selectionIndicatorHeight = 1.0
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = UIColor.appColor1A1A1A

        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
        segmentedPager.segmentedControl.selectionIndicatorColor = UIColor.colorLightGreen
        segmentedPager.segmentedControl.segmentWidthStyle = .dynamic
        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 20, bottom: 0, right: 20)
        if comeFrom == .tabProfile{
            viewHeaderTC.constant = UIDevice.current.hasNotch ? 20 : 20

        }else{
            viewHeaderTC.constant = UIDevice.current.hasNotch ? 50 : 20

        }
    }
    
    func localizationSetup() {
        labelHeaderTitle.text = "club.clubdetailpage".localized
        labelFollowers.text = "string.followers".localized
        labelFollowing.text = "string.following".localized
        buttonFollow.setTitle("string.follow".localized, for: .normal)
    }
    
    func pagerControllerManage() {
        allClubPostVc.clubId = clubId
        allClubPostVc.comeFrom = .clubProfilePost
        
        allClubTryouts.comeFrom = .clubProfileTryout
        allClubTryouts.clubId = clubId
        
        allClubCampVc.comeFrom = .clubProfileCamp
        allClubCampVc.clubId = clubId
        
        allClubChallenges.comeFrom = .clubProfileChallenge
        allClubChallenges.clubId = clubId
        
    }
    
    func handleInitial() {
        viewParentFollow.isHidden = comeFrom == .tabProfile
        buttonBack.isHidden = viewParentFollow.isHidden
        buttonEdit.isHidden = !viewParentFollow.isHidden
        buttonSetting.isHidden = !viewParentFollow.isHidden
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func handleHeaderData() {
        labelUserName.text = clubProfileModel?.userName ?? ""
        labelClubName.text = clubProfileModel?.clubName ?? ""
        labelClubDescription.text = clubProfileModel?.description ?? ""
        imageViewClubLogo.loadImageWithUrl(with: URL(string: clubProfileModel?.profilePicURL?.original ?? ""))
        imageViewClubCover.loadImageWithUrl(with: URL(string: clubProfileModel?.coverPic?.original ?? ""),placeholderImage: UIImage(named: "ic_clubProfileDummy_v2"))
        handleFollowFollowing()
        allClubPostVc.reloadPost()
    }
    
    func handleFollowFollowing() {
        labelFollowersCount.text = "\(clubProfileModel?.followers as? CVarArg ?? "0")"
        labelFollowingCount.text = "\(clubProfileModel?.following as? CVarArg ?? "0")"
        let buttonTitle = clubProfileModel?.isfollowing ?? false ? "string.following".localized : "string.follow".localized
        let buttonTitleColor = clubProfileModel?.isfollowing ?? false ? UIColor.colorLightGreen : UIColor.white
        let buttonBackgroundColor = clubProfileModel?.isfollowing ?? false ? UIColor.clear : UIColor.colorLightGreen
        buttonFollow.setTitle(buttonTitle, for: .normal)
        buttonFollow.setTitleColor(buttonTitleColor, for: .normal)
        buttonFollow.backgroundColor = buttonBackgroundColor
    }
    
    func showFollowFollowersList(isfollowing : Bool , listCount : Int) {
 
        let vc =  StoryboardScene.SideMenu.followersListViewController.instantiate()
        vc.isFollowing = isfollowing
        vc.profileData = (anotherProfile : true , userId : clubId)
        vc.listCount = listCount

        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .fullScreen
        ez.topMostVC?.presentVC(navigationController)

    }
}

// MARK: - Action
extension ClubProfileVc {
    @IBAction func actionShare(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        self.CreateBranchIOLink(type: DeeplinkType.BRANCH_CLUB_PROFILE.rawValue , id : clubId ?? "", txt: getClubProfileShareText())
    }
    
    @IBAction func actionFollower(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        showFollowFollowersList(isfollowing: false, listCount: Int("\(clubProfileModel?.followers as? CVarArg ?? "0")") ?? 0)
    }
    
    @IBAction func actionFollowing(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        showFollowFollowersList(isfollowing: true, listCount: Int("\(clubProfileModel?.following as? CVarArg ?? "0")") ?? 0)
    }
    
    @IBAction func actionEditProfile(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.SideMenu.editProfileViewController.instantiate()
        vc.delegate = self
        self.pushVC(vc)
    }
    
    @IBAction func actionSetting(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.SideMenu.settingsViewController.instantiate()
        self.pushVC(vc)
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        clouserUpdateDot?(selectedPreviousIndex)
        popVC()
    }
    
    @IBAction func actionChat(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : clubProfileModel?._id , name : clubProfileModel?.clubName, profilePicURL : clubProfileModel?.profilePicURL?.original)
        pushVC(vc)
    }
    
    @IBAction func actionFollow(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let followAction = clubProfileModel?.isfollowing ?? false ? "0" : "1"
        followFollowingApi(isFollow: followAction, otherUserId: clubProfileModel?._id ?? "")
    }
}

// MARK: - Edit Profile Delegate
extension ClubProfileVc:EditProfileViewControllerDelegate{
    
    func editProfileViewControllerDidSave() {
        getClubProfile()
    }
    
}


// MARK: - Segment Delegate
extension ClubProfileVc {
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {

       return L102Language.isRTL ? arrSegment.reversed()[index] : arrSegment[index]
     //   return arrSegment[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {
        
    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        if self.clubProfileModel?.tryouts == true{
            if index == 1{
                if hitOneTime == true{
                    hitOneTime = false
                    allClubTryouts.getAllTryoutsWithSection(isLoader: false)//tableViewTryout.reloadData()
                }
            }
        }

    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        
        return arrSegment.count
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {
        
        var controllers: [UIViewController] = [allClubPostVc]
        
        if ^clubProfileModel?.tryouts {
            controllers.append(allClubTryouts)
        }
        
        if ^clubProfileModel?.camps {
            controllers.append(allClubCampVc)
        }
        
        if ^clubProfileModel?.challenges {
            controllers.append(allClubChallenges)
        }
        
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
      //  return controllers[index]
    }
    
}

// MARK: - Service Implementation
extension ClubProfileVc {
    func getClubProfile(isLoader:Bool=true) {

        APIManager.shared.request(with: ClubEndPoint.getClubProfile(userId: clubId ?? ""), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let object = responseValue as? ClubHomeDataModel {
                    weakSelf.clubProfileModel = object.data?.club
                    
                    weakSelf.arrSegment =  ["string.posts".localized]
                    
                    if ^weakSelf.clubProfileModel?.tryouts {
                        weakSelf.arrSegment.append("club.tryouts".localized)
                    }
                    let id = UserSingleton.shared.loggedInUser?.data?._id
                    if ^weakSelf.clubProfileModel?.camps {
                        if let idMatchArr = gamePlayData?.campsEnabled{
                            if idMatchArr.contains(id ?? ""){
                                weakSelf.arrSegment.append("club.camps".localized)
                            }else{
                            }
                        }else{
                     
                        }
                       // weakSelf.arrSegment.append("club.camps".localized)
                    }
                    
                    if ^weakSelf.clubProfileModel?.challenges {
                        weakSelf.arrSegment.append("club.challenges".localized)
                    }
                    
                    weakSelf.allClubPostVc.arrayPostVideos = object.data?.videos
                    weakSelf.handleHeaderData()
                    //   weakSelf.segmentedPager.pager.showPage(at: 3, animated: false)
                    weakSelf.segmentedPager.reloadData()
                    if L102Language.isRTL {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        //    weakSelf.segmentedPager.segmentedControl.selectedSegmentIndex = 3
                        weakSelf.segmentedPager.pager.showPage(at: 3, animated: false)
                        //   weakSelf.segmentedPager.controller
                    }
                }
            }
            
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
    
    func followFollowingApi(isFollow : String? , otherUserId : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? [String:AnyObject] else {return}
                _ = Mapper<UserFollowingDataModel>().map(JSONObject: responses)
                var followers =  Int("\(self?.clubProfileModel?.followers as? CVarArg ?? "0")") ?? 0
                followers = isFollow == "1" ? followers + 1 : followers - 1
                self?.clubProfileModel?.followers = followers as AnyObject
                self?.clubProfileModel?.isfollowing = isFollow == "1" ? true : false
                self?.handleFollowFollowing()
                self?.clouserUpdateCollection?(self?.selectedPreviousIndex ?? 0,self?.clubProfileModel?.isfollowing ?? false)
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
}
