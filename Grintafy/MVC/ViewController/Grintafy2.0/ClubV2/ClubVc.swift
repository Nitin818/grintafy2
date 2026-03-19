//
//  ClubVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 18/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh
import AVKit
import RxTheme
import EZSwiftExtensions

class ClubVc: BaseTabViewController {
    
    // MARK: - Outlets
  //  @IBOutlet weak var textFieldSearch: UITextField!
    @IBOutlet weak var collectionViewClub: UICollectionView!
    @IBOutlet weak var labelNoDataFound: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    @IBOutlet weak var viewContainerMenuClub: UIView!
    
    // MARK: - Properties
    let collectionViewHeaderFooterReuseIdentifier = "ClubCollectionHeader"
  //  let clubCellIdentifier = "ClubCVC"
    let clubCellIdentifier = "ClubNewCVC"
    let clubTryoutIdentifier = "ClubTryoutCVC"
    let clubChallengeIdentifier = "ClubChallengeNewCVCell"
    let clubTryoutNewIdentifier = "ClubTryoutNewCVC"
    let clubMarketNewIdentifier = "ClubMarktePlaceNewCVCell"
   // let clubChallengeNewIdentifier = "ClubChallengeNewCVCell"
    
    
    var sectionArray = ["club.clubs".localized,"club.tryouts".localized]
    var clubHomeModel: ClubHomeModel?
    var index : Double  = 0.0
    var checkFirstMenuClubTab = true
    var childVCClub = StoryboardScene.Play.newtabMiddleViewController.instantiate()
    var clouserMoveTryout:(()->())?
    var clouserMoveChallenge:(()->())?
    var clouserMoveMarket:(()->())?
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        localizationSetup()
        registerCell()
//        self.tabBarController?.tabBar.backgroundColor = .clear
//        self.tabBarController?.tabBar.layer.borderWidth = 0
//        self.tabBarController?.tabBar.clipsToBounds = true
//        self.tabBarController?.tabBar.shadowImage = UIImage.image(with: UIColor.clear)
       // setTabBarIcon()
        getClubHome()
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        // Do any additional setup after loading the view.
    }

    override func viewWillAppear(_ animated: Bool) {
    //    self.tabBarItem.title = "Clubs".localized
        
        
//        let indexSet = IndexSet(integer: 0)
//        collectionViewClub.reloadSections(indexSet)
        
       }

    override func viewWillDisappear(_ animated: Bool) {
      //  self.tabBarItem.title = ""
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
     //   setTabBarIcon()
    }


}

// MARK: - Custom Methods
extension ClubVc {
    
    func registerCell() {
        collectionViewClub.register(UINib(nibName: clubCellIdentifier, bundle: nil), forCellWithReuseIdentifier: clubCellIdentifier)
        collectionViewClub.register(UINib(nibName: clubTryoutIdentifier, bundle: nil), forCellWithReuseIdentifier: clubTryoutIdentifier)
        collectionViewClub.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
        collectionViewClub.register(UINib(nibName: clubMarketNewIdentifier, bundle: nil), forCellWithReuseIdentifier: clubMarketNewIdentifier)
        
//        collectionViewClub.register(UINib(nibName: AdsTryoutNewCVCell.className, bundle: nil), forCellWithReuseIdentifier: AdsTryoutNewCVCell.className)
        collectionViewClub.register(UINib(nibName: clubTryoutNewIdentifier, bundle: nil), forCellWithReuseIdentifier: clubTryoutNewIdentifier)
        if L102Language.isRTL{
            collectionViewClub.semanticContentAttribute = .forceRightToLeft
        }
        collectionViewClub.register(UINib(nibName: collectionViewHeaderFooterReuseIdentifier, bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier)
        collectionViewClub.es.addPullToRefresh { [weak self] in
            self?.getClubHome(isLoader: false)
        }
    }
    
    func localizationSetup() {
        //textFieldSearch.textAlignment = L102Language.isRTL ? .right : .left
     //   textFieldSearch.placeholder = "club_searchclubs".localized
        labelNoDataFound.text = "alert.noDataAvailable".localized
        lblNoDataTxt?.text = "No Results Found".localized
    }
    
    func setTabBarIcon() {
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "TShirtClub".localized
        let darkImageName = "TShirtClubSelected".localized
        let lightImageName = "TShirtClubSelected".localized
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""

    }
}

// MARK: - Action
extension ClubVc {
//    @IBAction func actionClubSearch(_ sender: UIButton) {
//        let vc = StoryboardScene.ClubV2.allClubVc.instantiate()
//        vc.comeFrom = .clubSearchVc
//        self.pushVC(vc)
//    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension ClubVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sectionArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        if section == 1{
            if clubHomeModel?.tryOuts?.count == 0{
                return 1
            }
        }
        
//        return section == 0 ? clubHomeModel?.clubs?.count ?? 0 : section == 1 ? clubHomeModel?.tryOuts?.count ?? 0 : clubHomeModel?.challenges?.count ?? 0
        
        return section == 0 ? 1 : section == 1 ? 1 : 1
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section == 0 {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubCellIdentifier, for: indexPath) as? ClubNewCVC else {return UICollectionViewCell()}
             
            cell.clubs = clubHomeModel?.clubs
            cell.registerCell()
            return cell
        }
        else if indexPath.section == 1 {
            if clubHomeModel?.tryOuts?.count == 0{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutIdentifier, for: indexPath) as? ClubTryoutCVC else {return UICollectionViewCell()}
                cell.viewNoData?.isHidden = false
                cell.mainView?.isHidden = true
                cell.viewBg?.isHidden = true
                cell.lblNoDataTxtt?.text = "No tryouts right now , use this time to level up your skill and play more games".localized
                cell.clouserUploadClick = {
                    NotificationCenter.default.post(name: .pushPlayScreenNotification, object: nil)
                }
                return cell
            }
            
            
            
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutNewIdentifier, for: indexPath) as? ClubTryoutNewCVC else {return UICollectionViewCell()}
            
            cell.tryOutsArr = clubHomeModel?.tryOuts
            cell.registerCell()
            return cell

            
         /*   if clubHomeModel?.tryOuts?[indexPath.row].advertisement != nil{
                
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: AdsTryoutNewCVCell.className, for: indexPath) as? AdsTryoutNewCVCell else {return UICollectionViewCell()}
                
                cell.modelAds = clubHomeModel?.tryOuts?[indexPath.row].advertisement
                cell.delegate = self
                cell.index = indexPath
                return cell
                
            }else{
                
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutIdentifier, for: indexPath) as? ClubTryoutCVC else {return UICollectionViewCell()}
                cell.viewNoData?.isHidden = true
                cell.mainView?.isHidden = false
                cell.viewBg?.isHidden = false
                
                cell.object = clubHomeModel?.tryOuts?[indexPath.row]
                let tryout = clubHomeModel?.tryOuts?[indexPath.row]
                cell.clouserTryoutShare = {
              //      guard let gameData = games else {return}
                    GIFLoader.shared.showGIFLoaderXib()
                    let date = tryout?.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                    let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                    
                    let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                    
                    let msg = self.getShareMessage(title: ^tryout?.title, date: ^date, time: ^tryout?.time,type:"tryout")
                    
                    let text = L102Language.isSpanish ? spanishMsg : msg
                    
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                    self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout?._id, txt: ^text)
                }
                
                
                return cell
            }*/
        } else if indexPath.section  == 2 {
            if clubHomeModel?.challengesV2?.count ?? 0 > 0{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengeNewCVCell else {return UICollectionViewCell()}
                cell.challenges = clubHomeModel?.challengesV2
                cell.registerCell()
                return cell
            }else{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubMarketNewIdentifier, for: indexPath) as? ClubMarktePlaceNewCVCell else {return UICollectionViewCell()}
                cell.arrayCamp = clubHomeModel?.camps
                cell.registerCell()
                return cell
            }
        }else{
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubMarketNewIdentifier, for: indexPath) as? ClubMarktePlaceNewCVCell else {return UICollectionViewCell()}
            cell.arrayCamp = clubHomeModel?.camps
            cell.registerCell()
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
            
        case UICollectionView.elementKindSectionHeader:
            guard  let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier, for: indexPath) as? ClubCollectionHeader else {return UICollectionReusableView()}
            headerView.labelClubHeaderTitle.text = sectionArray[indexPath.section]
            headerView.seeAllBlock = { [weak self] in
                if indexPath.section == 0 {
                    let vc = StoryboardScene.ClubV2.allClubVc.instantiate()
                    vc.clouserUpdateCollection = { [weak self] value,value1 in
                        self?.clubHomeModel?.clubs?[value].isFollowing = value1
                        let indexSet = IndexSet(integer: 0)
                        self?.collectionViewClub.reloadSections(indexSet)
                        
//                        let indexPath = IndexPath(item: value, section: 0)
//                        self?.collectionViewClub.reloadItems(at: [indexPath])
                    }
                    vc.clouserUpdateDotCollection = { [weak self] value,value1 in
                        self?.clubHomeModel?.clubs?[value].dot = value1
                        let indexSet = IndexSet(integer: 0)
                        self?.collectionViewClub.reloadSections(indexSet)
                        
//                        let indexPath = IndexPath(item: value, section: 0)
//                        self?.collectionViewClub.reloadItems(at: [indexPath])
                        
                    }
                   // self?.pushVC(vc)
                    ez.topMostVC?.pushVC(vc)
                } else if indexPath.section == 1 {

                    self?.clouserMoveTryout?()
                    
                } else if indexPath.section == 2 {
                    if self?.clubHomeModel?.challengesV2?.count ?? 0 > 0{
                        self?.clouserMoveChallenge?()
                    }else{
                        self?.clouserMoveMarket?()
                    }
                }else{
                    self?.clouserMoveMarket?()
                }
            }
            return headerView
            
            
        default:
            assert(false, "Unexpected element kind")
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let cellWidth = self.view.frame.size.width
        if indexPath.section == 0 {
            return CGSize(width: cellWidth, height: 110)
        }else if indexPath.section == 1 {
            if clubHomeModel?.tryOuts?.count == 0{
                return CGSize(width: cellWidth, height: 200)
            }
         /*   if clubHomeModel?.tryOuts?[indexPath.row].advertisement != nil{
                
                if clubHomeModel?.tryOuts?[indexPath.row].advertisement?.url == "" || clubHomeModel?.tryOuts?[indexPath.row].advertisement?.url == nil {
                    let heightAdvertisement = ((clubHomeModel?.tryOuts?[indexPath.row].advertisement?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width))
                    return CGSize(width: cellWidth1, height: heightAdvertisement /*103*/)
                 }else{
                     let heightAdvertisement = ((clubHomeModel?.tryOuts?[indexPath.row].advertisement?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width))
                     return CGSize(width: cellWidth1, height: heightAdvertisement + 153)
                 }
               
//                let heightAdvertisement = ((clubHomeModel?.tryOuts?[indexPath.row].advertisement?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width)) //+ 133 + 20
//                return CGSize(width: cellWidth, height: heightAdvertisement + 153)
            }*/
            return CGSize(width: cellWidth, height: 240)
        }else if indexPath.section == 2{
            
            return CGSize(width: cellWidth, height: 140)
        }else{
            return CGSize(width: cellWidth, height: 170)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: self.view.frame.size.width, height: 55)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
        if section == 0 || section == 1  {
            
            return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)

        }
        
        if section == 2{
            if sectionArray.count == 4{
                return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
            }else{
                return UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
            }
            
        }
        
        return UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.section == 0 {
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()
            vc.clubId = clubHomeModel?.clubs?[indexPath.row]._id
            vc.comeFrom = .clubHome
            self.pushVC(vc)
        } else if indexPath.section == 1 {
//            let vc = StoryboardScene.ClubV2.TryoutDetailVc.instantiate()
//            vc.tryoutObject = clubHomeModel?.tryOuts?[indexPath.row]
//            self.pushVC(vc)
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            if self.clubHomeModel?.tryOuts?.count ?? 0 > 0{
                if self.clubHomeModel?.tryOuts?[indexPath.row].advertisement == nil{
                   // guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return}
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.comeFrom = .clubHome
                    vc.titleText = "Tryout Detail".localized
                    vc.gameId = clubHomeModel?.tryOuts?[indexPath.row]._id
                    self.pushVC(vc)
                }
            }
        } else if indexPath.section == 2 {
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            if self.clubHomeModel?.challengesV2?.count ?? 0 > 0{
           /*     let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
                vc.challengeId = clubHomeModel?.challenges?[indexPath.row]._id
                self.pushVC(vc)*/
                let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
                vc.challengeId = clubHomeModel?.challengesV2?[indexPath.item]._id ?? ""
                ez.topMostVC?.pushVC(vc)
            }
        }
        
    }
}

// MARK: - Service Implementation
extension ClubVc {
    func getClubHome(isLoader:Bool=true) {

        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }

        APIManager.shared.request(with: ClubEndPoint.clubHome(lat: lat, lng: lng), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            weakSelf.collectionViewClub.es.stopPullToRefresh()
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    weakSelf.clubHomeModel = data.data
                    
                    if weakSelf.clubHomeModel?.count as? Int ?? 0 > 0{
                        if weakSelf.clubHomeModel?.count as? Int ?? 0 > 1 && data.data?.ad != nil{
                            if let adsData = data.data?.ad {
                                var startRange = 0
                                let adGameData = GameDetailData()
                                adGameData.advertisement = adsData
                                if let presntArr = weakSelf.clubHomeModel?.tryOuts?.filter({$0.advertisement != nil}) {
                                    if presntArr.count > 0 {
                                        if let lastObject = presntArr.last{
                                            if let modelTry = weakSelf.clubHomeModel?.tryOuts{
                                                let mArray = modelTry as NSArray
                                                startRange =  mArray.index(of: lastObject)
                                            }
                                        }
                                    }
                                    let position = ^adsData.position
                                    var adPlacementIndex = Int(weakSelf.index + 10) - (10 - position) - 1
                                    if adPlacementIndex >= weakSelf.clubHomeModel?.tryOuts?.count ?? 0{
                                        adPlacementIndex = weakSelf.clubHomeModel?.tryOuts?.count ?? 0
                                    }
                                    if let count = weakSelf.clubHomeModel?.tryOuts?.count {
                                        let randomIndex = Int.random(within: startRange..<(count))
                                        if adPlacementIndex >= 0{
                                            weakSelf.clubHomeModel?.tryOuts?.insert(adGameData, at: adPlacementIndex)
                                        }
                                    }
                                }
                            }
                        }
                        
                    
                        
                    }
                    
                    if let challenges = data.data?.challengesV2 {
                        let updateCallenges  = challenges
                        for i in 0..<updateCallenges.count {
                            let object =  updateCallenges[i]
                            let seconds = CLong((object.timer ?? 0)) / 1000
                            updateCallenges[i].seconds = seconds
                        }
                        data.data?.challengesV2 = updateCallenges
                    }
                    
                    if weakSelf.clubHomeModel?.challengesV2?.count ?? 0 > 0{
                        
                        self?.sectionArray = ["club.clubs".localized,"club.tryouts".localized,"club.challenges".localized]
                    }
                    
                    if weakSelf.clubHomeModel?.camps?.count ?? 0 > 0 {
                        if weakSelf.clubHomeModel?.challengesV2?.count ?? 0 > 0{
                            self?.sectionArray = ["club.clubs".localized,"club.tryouts".localized,"club.challenges".localized,"club.camps".localized]
                        }else{
                            self?.sectionArray = ["club.clubs".localized,"club.tryouts".localized,"club.camps".localized]
                        }
                    }
                    
                    weakSelf.labelNoDataFound.isHidden = true
                    weakSelf.collectionViewClub.isHidden = false
                    weakSelf.collectionViewClub.reloadData()
                }
                break
            case.failure(let str, _):
                weakSelf.labelNoDataFound.isHidden = false
                weakSelf.collectionViewClub.isHidden = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
        
    }
}

extension ClubVc: FeedsCellDelegate {
    
    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {
        
        guard let indexPath = indexpath else {return}

    }
    
    func actionViewProfile(id: String?) {
        
        guard let userId = id else {return}
        self.openOtherUserProfile(userId: userId)
    }

    
    func actionFilterBtnPressed(senderTag: Int?) {
        
    }
    
    func actionViewMore(model:Advertisement){
        let url  = URL(string: model.url ?? "" )
        
        if let URL = url,UIApplication.shared.canOpenURL(URL) {
            
            self.apiNewAdsClick(modelAds: model)

            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                
            }else{
                
                
                UIApplication.shared.open(url!, options: [:], completionHandler: nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
        }
    }
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
      //  Analytics.logEvent("field_ad_click", parameters: nil)

        
        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: {
            (response) in
            
            switch response {
            case .success(_):
                print("success")
                //                guard let url  = URL(string: modelAds.url ?? "www.google.com") else { return }
                //
                //                if UIApplication.shared.canOpenURL(url) {
                //                    UIApplication.shared.openURL(url)
                //                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func actionVideo(url : URL?) {
        
        guard let urlVideo = url  else { return}
        
        let player = AVPlayer(url: urlVideo)
        let playerViewController = AVPlayerViewController()
        
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        
        playerViewController.player = player
        player.play()
        
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
    }
    
    
    // MARK: - Handle Feeds Feature - Like , Comment , Share
    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {

    }
    
    // comment Feature
    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {

    }
    
    // post share feature
    func handleShare(indexPath  : IndexPath , model : Feeds) {

    }

    func openOtherUserProfile(userId: String?) {
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }
    
}
