//
//  AchievementsSubCatTableCell.swift
//  Grintafy
//
//  Created by admin on 26/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit
import EZSwiftExtensions

class AchievementsSubCatTableCell: UITableViewCell {

    enum ENUM_ACHIEVEMENT_SEGMENT_TYPE:String {
        
        case confident = "confident"
        case addedTeam = "addedTeam"
        case cashGamePlayed = "cashGamePlayed"
        case onlineGamePlayed = "onlineGamePlayed"
        case onlineGameCreated = "onlineGameCreated"
        case cashGameCreated = "cashGameCreated"
        case video = "video"
        case like = "like"
        case comment = "comment"
        case feedShare = "feedShare"
        case image = "image"
        case voting = "voting"
        case rating = "rating"
        case goals = "goals"
        case assists = "assists"
        case nutmegs = "nutmegs"
        case bookings = "bookings"
        case follow = "follow"
        case following = "following"
        case gameShare = "gameShare"
        case appShare = "appShare"
        
    }
    
    var mainData:AchievementsData?
    
    var item : AchievementSubCategory?{
        didSet {
            self.collectionView.reloadData()
        }
    }
    
    var isMyProfile = false
    var isWaitingDelay = false
    
    @IBOutlet weak var collectionView: UICollectionView!{
        didSet{
            collectionView.dataSource = self
            collectionView.delegate = self
            self.collectionView?.register(UINib(nibName: CellIdentifiers.AchivementSubCatCVCell.rawValue, bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.AchivementSubCatCVCell.rawValue)
        }
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
extension AchievementsSubCatTableCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.item?.achievements?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.AchivementSubCatCVCell.rawValue, for: indexPath) as! AchivementSubCatCVCell
        
        let data = self.item?.achievements?[indexPath.row]
        
        cell.lblTitle.text = data?.title
        cell.lblDescription.text = data?.description
        
        let xpPoints = (^data?.points >= 1000) ? "\(^data?.points / 1000)" + "k".localized + "XP" : "\(^data?.points)XP"
        cell.lblPendingXP.text = "+\(xpPoints)"
        cell.lblXP.text = "+\(xpPoints)"
        
        cell.lblLevel.text = "\(^data?.achieved)/\(^data?.target)"
        
//        cell.progressView.progress = 10
        
        if ^data?.target > 0 {
            let prg = Double(^data?.achieved) / Double(^data?.target) // Double(/data?.percent) / 100
            cell.progressView.progress = CGFloat(prg)
        }
        
        if L102Language.isRTL {
            cell.progressView.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
                
        if let img = data?.logo {
            let imgUrl = URL(string : img)
            cell.imageView.loadImageWithUrl(with: imgUrl)
        }
        
        if (^data?.achieved >= ^data?.target) && ^data?.target > 0 {
            cell.viewXP.isHidden = false
            cell.lblPendingXP.isHidden = true
            cell.lblLevel.isHidden = true
            cell.progressView.color = #colorLiteral(red: 0.2588235294, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
            
            cell.viewXP.layer.masksToBounds = false

        } else {
            cell.viewXP.isHidden = true
            cell.lblPendingXP.isHidden = false
            cell.lblLevel.isHidden = false
            if ^data?.target > 0 {
                cell.progressView.color = .colorRed
            }
        }
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        debugPrint("Hello")
        
        if (isWaitingDelay){
            return
        }
        
        isWaitingDelay = true
        
        let data = self.item?.achievements?[indexPath.row]
        let categorySelected = ^data?.subCategory == "" || ^data?.subCategory == "default" ? ^data?.type : ^data?.subCategory
        
        if let selectedType = ENUM_ACHIEVEMENT_SEGMENT_TYPE.init(rawValue: categorySelected),isMyProfile{
            
            self.handleAchievemntsClickOperation(type: selectedType, achievement: data)
            
        }
        
        ez.runThisAfterDelay(seconds: 1) {
            self.isWaitingDelay = false
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: 136.0, height: 200.0)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
        return UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
                
        return 8
    }
    
    
    func handleAchievemntsClickOperation(type:ENUM_ACHIEVEMENT_SEGMENT_TYPE,achievement:Achievements?){
        
        switch type {
     
        case .confident:
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "SWITCH_TO_INFO"), object: nil, userInfo: nil)
            
            break
            
        case .addedTeam:
            
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "ADD_TEAM"), object: nil, userInfo: nil)
            
            break
        case .cashGamePlayed:
            
            
            
//            DiscoverGamesViewController.isDoNotInitialHitApi = true

            if (^achievement?.percent == 100){
                
                showGamesVC(.Played ,"Played".localized, gameType: "My Games")
                
            }else{
                
                let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
                vc.isGames = true
                vc.isWorkoutEnabled = false
                vc.isHaveAnyGliveGame = (^UserSingleton.shared.discoverhomeData?.gliveGames)
                vc.isOpenNearbyCashGames = true
                vc.selectedIndex = 0
                ez.topMostVC?.pushVC(vc)
            }
            
            break
        case .onlineGamePlayed:
            
            if (^achievement?.percent == 100){
                
                showGamesVC(.Played ,"Played".localized, gameType: "My Games")
                
            }else{
                //            DiscoverGamesViewController.isDoNotInitialHitApi = true
                let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
                vc.isGames = true
                vc.isWorkoutEnabled = false
                vc.isHaveAnyGliveGame = (^UserSingleton.shared.discoverhomeData?.gliveGames)
                vc.isOpenNearbyOnlineGames = true
                vc.selectedIndex = 0
                ez.topMostVC?.pushVC(vc)
                
            }
            
            break
        case .onlineGameCreated:
            
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .fullScreen
                vc.block = { [weak self] in
                    
                    let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
                    vc.isDefaultOnlineGame = true
                    ez.topMostVC?.pushVC(vc)
                    
                }
                self.topMostController()?.present(vc, animated: false)
                
            }else{
                
                let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
                vc.isDefaultOnlineGame = true
                ez.topMostVC?.pushVC(vc)
                
            }
            
            
            
            break
        case .cashGameCreated:
            
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .fullScreen
                vc.block = { [weak self] in
                    self?.openCreateGame()
                }
                self.topMostController()?.present(vc, animated: false)
                
            }else{
                openCreateGame()
            }
            
            break
        case .video,.image:
            
            let vc = StoryboardScene.Feed.galleryMainViewController.instantiate()
            vc.isFromFav = true
            ez.topMostVC?.pushVC(vc)

            break
        case .like,.comment,.feedShare:
            
            UserSingleton.shared.defaultHomeSelectedIndex = 0
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "SWITCH_TO_HOME"), object: nil, userInfo: nil)

            break

        case .voting:
            
            if (mainData?.gameForVote != nil){

                apiGetGameDetails(gameId: mainData?.gameForVote, gameType: .Played, isCreator: nil, type: .voting)

                
            }else {
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)

            }
            
            break
        case .rating:
            
            if (mainData?.gameForRate != nil){

                apiGetGameDetails(gameId: mainData?.gameForRate, gameType: .Played, isCreator: nil, type: .rating)


            }else{
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)

            }
            
            break
        case .goals,.assists,.nutmegs:
          
            
            if (mainData?.gameForScoreCard != nil){
                
                let vc = StoryboardScene.Feed.createScoreCardViewController.instantiate()
                vc.isFromGameDetail = true
                vc.achievementData = self.mainData
                vc.gameId = mainData?.gameForScoreCard
                ez.topMostVC?.pushVC(vc)

                
            }else{
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Captain you need to put your stats after each game to get the points".localized, type: .info)

            }
            
            break

        case .bookings:
            
            if (UserSingleton.shared.isShowFieldsInDiscover){
                
                let vc = StoryboardScene.BookAField.initialScene.instantiate()
                vc.isFromDiscoverTab = false
                vc.isRequiredToShowGliveSlots = true
                ez.topMostVC?.pushVC(vc)
            }else{
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Fields in your country are currently unavailable".localized, type: .info)
                
            }

            break
        case .follow:
            
//            let vc = StoryboardScene.Home2.searchViewController.instantiate()
//            ez.topMostVC?.pushVC(vc)
            
            let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
            vc.isWorkoutEnabled = false
            
            if ^UserSingleton.shared.isTryoutEnabled{
                vc.selectedIndex = 3
            }else{
                vc.selectedIndex = 2
            }
            
            ez.topMostVC?.pushVC(vc)
            
            break
            
        case .following:
            
            let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()
            vc.listCount = ^UserSingleton.shared.menuModal?.followers
            vc.profileData =  (anotherProfile : false , userId : UserSingleton.shared.loggedInUser?.data?._id)
            ez.topMostVC?.presentVC(vc)

            
            break
        case .gameShare:
            
            if (mainData?.gameForInvite == nil){
                
                if !(^UserSingleton.shared.menuModal?.dataEnter){
                    
                    // Add your desired action here
                    let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                    vc.modalPresentationStyle = .fullScreen
                    vc.block = { [weak self] in
                        self?.openCreateGame()
                    }
                    self.topMostController()?.present(vc, animated: false)
                    
                }else{
                    openCreateGame()
                }
                
            }else{
                
                apiGetGameDetails(gameId: mainData?.gameForInvite, gameType: .Created, isCreator: "true", type: .gameShare)
                
            }
            
            
            break
        case .appShare:
            
            self.shareApp()
            
            break
        }
        
       
        
    }
    
    func openCreateGame(){
        
        let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
}


//MARK:- API Functions
extension AchievementsSubCatTableCell {
    
    //MARK: - Api's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType, isCreator: String?,type:ENUM_ACHIEVEMENT_SEGMENT_TYPE) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
//        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType.rawValue.toString(), isCreator: isCreator, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                switch type {
      
                case .voting:
                    
                    if (^response.data?.joinedCount < 5){
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                        return
                    }
                    
                    let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
                    
                    vc.gameId =  gameId
                    vc.gameCompleted = ^response.data?.completed
                    vc.achievementData = self.mainData
                    vc.isOwner = UserSingleton.shared.loggedInUser?.data?._id == response.data?.createdById
                    vc.isCreator = UserSingleton.shared.loggedInUser?.data?._id == response.data?.createdById
                    vc.gameSectionType = .Played
                    
                    ez.topMostVC?.pushVC(vc)

                    break
                case .rating:
                    
                    if (^response.data?.joinedCount < 5){
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game must have at least 5 joined players to be able to rate and vote.".localized, type: .info)
                        return
                    }
                    
                    let vc = StoryboardScene.MyGames.playerListForRateViewController.instantiate()
                    vc.achievementData = self.mainData
                    vc.gameId = gameId
                    vc.gameDetailModel = response
                    ez.topMostVC?.pushVC(vc)

                    break
        
                case .gameShare:
                    
                    if gameType == .Played {
                       // let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                       // let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                        vc.gameDetailModel = response
//                        vc.gameSectionType = gameType
                        vc.gameId = response.data?._id
                        vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: (^response.data?.createdById == ^UserSingleton.shared.loggedInUser?.data?._id)
                        ez.topMostVC?.pushVC(vc)

                    } else {
                       // let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                     //   let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                        vc.gameDetailModel = response
//                        vc.gameSectionType = gameType
                        vc.gameId = response.data?._id
                        vc.isFromOpenInvite = true
                     //   vc.gameId = response.data?._id
                        vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: (^response.data?.createdById == ^UserSingleton.shared.loggedInUser?.data?._id)
                        ez.topMostVC?.pushVC(vc)
                    }
                    
                default:
                    break
                    
                }
                
               
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    // post share feature
    func shareApp() {
        
//        guard let userID = otherUserId else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let text = ^L102Language.isRTL ? "لازم تحمل تطبيق قرنتافاي- اول منصة اجتماعية للاعبي الكرة الغير محترفين.أحجز ملعبك🏟. العب تمرينك⚽. اتكلم عن كورتك 🗣. وابني ملفك الكروي✊🏼" : "You got to download Grintafy- the first social platform for amateur footballers. Book🏟.Ball⚽. Brag🗣. And build your football CV✊🏼"
        self.CreateBranchIOLink(type: DeeplinkType.appShare.rawValue , id : "", txt: text)
    }
    
    func showGamesVC(_ type : GameSectionType? ,_ title : String?, gameType:String) {
        
        let vc  = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        vc.titleVC = ^title
        vc.gameSectionType = type
        vc.gametype = gameType
        ez.topMostVC?.pushVC(vc)
    }
    
    
}
