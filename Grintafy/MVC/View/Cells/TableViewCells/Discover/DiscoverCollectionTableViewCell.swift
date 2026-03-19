//
//  DiscoverCollectionTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import FirebaseAnalytics

class DiscoverCollectionTableViewCell: UITableViewCell {

    @IBOutlet weak var topConstraintToSuperView: NSLayoutConstraint!
    @IBOutlet weak var bottomConstraintToSuperView: NSLayoutConstraint!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var btnViewAll: UIButton!
    @IBOutlet weak var collectionView: UICollectionView!
    var collectionDataSource: CollectionViewDataSource?
    
    let disposeBag = DisposeBag()

    var isFromFDL = false
    var sectionData:DiscoverSectionData?{
        
        didSet{
            
            switch (^sectionData?.type){
                
            case "game":
                
                btnViewAll.isHidden = false
                lblTitle.text = "Active games near you".localized
                let list = self.getGamesList(discoverGames: sectionData?.games ?? [])
                
                self.configureCollectionViewForGames(games: L102Language.isRTL ? list.reversed() : list )
                
                break
                
            case "tryout":
                
                btnViewAll.isHidden = false
                lblTitle.text = "Active tryouts".localized
                
                let list = self.getTryoutsList(discoverTryouts: sectionData?.tryouts ?? [])

                
                self.configureCollectionViewForTryouts(items: L102Language.isRTL ? list.reversed() : list )
                
                break
            case "advertisement":
            
                btnViewAll.isHidden = true
                lblTitle.text = "Advertisements".localized
                self.configureCollectionViewAdverisements(items: sectionData?.ads ?? [])
                
                break
 
            case "featuredGoal":
                
                btnViewAll.isHidden = false
                lblTitle.text = "Featured Goals".localized
                self.configureCollectionViewGoals(items: sectionData?.featuredGoal ?? [])
         
                break
            case "featuredSkill":
                btnViewAll.isHidden = false
                lblTitle.text = "Featured Skills".localized
                self.configureCollectionViewSkills(items: sectionData?.featuredSkill ?? [])
                break
            case "successStory":
                btnViewAll.isHidden = false
                lblTitle.text = "Success Stories".localized
                self.configureCollectionViewSuccessStories(items: sectionData?.successStory ?? [])
                break

            default:
                break
            }
            
        }
    }
  
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnViewAll.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)

        lblTitle.textAlignment = L102Language.isRTL ? .right : .left
        btnViewAll.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        btnViewAll.addTarget(self, action: #selector(self.didTapMore(sender:)), for: .touchUpInside)
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCollectionViewGoals(items:[Any]) {
        
        collectionView.registerNibCollectionCell(nibName: "DiscoverVideoCollectionViewCell")

        collectionDataSource = CollectionViewDataSourceDiscover(items: items, collectionView: collectionView, cellIdentifier: "DiscoverVideoCollectionViewCell", headerIdentifier: "", cellHeight: 222, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? PopularVideosCell, let item  = item as? Feeds, let indexPath = indexPath {
//                cell.modelData = item
//                cell.delegate = self
                cell.configureCell(model: item, indexPath: indexPath)
                cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.delegate = self
            }
            
            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
                
                let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                vc.arrDataSource = self?.collectionDataSource?.items as! [Feeds]
                vc.selectedIndex = indexPath.row
//                vc.pageNo = Int(self?.pageNo ?? 1.0)
                vc.isComingFromVC = IsComingFrom.featuredGoal
                ez.topMostVC?.pushVC(vc)

            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionView?.delegate   = collectionDataSource
        collectionView?.dataSource = collectionDataSource
        collectionView.reloadData()
    }
    
    func configureCollectionViewSkills(items:[Any]) {
        
        collectionView.registerNibCollectionCell(nibName: "DiscoverVideoCollectionViewCell")

        collectionDataSource = CollectionViewDataSourceDiscover(items: items, collectionView: collectionView, cellIdentifier: "DiscoverVideoCollectionViewCell", headerIdentifier: "", cellHeight: 222, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? DiscoverVideoCollectionViewCell, let item  = item as? Feeds, let indexPath = indexPath {
//                cell.modelData = item
//                cell.delegate = self
                cell.configureCell(model: item, indexPath: indexPath)
                cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .players
                cell.delegate = self
            }
            
            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
                
                let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                vc.arrDataSource = self?.collectionDataSource?.items as! [Feeds]
                vc.selectedIndex = indexPath.row
//                vc.pageNo = Int(self?.pageNo ?? 1.0)
                vc.isComingFromVC = IsComingFrom.featuredSkill
                ez.topMostVC?.pushVC(vc)

            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionView?.delegate   = collectionDataSource
        collectionView?.dataSource = collectionDataSource
        collectionView.reloadData()
    }
 
    func configureCollectionViewSuccessStories(items:[Any]) {
        
        collectionView.registerNibCollectionCell(nibName: "DiscoverSuccessStoryCollectionViewCell")

        collectionDataSource = CollectionViewDataSourceDiscover(items: items, collectionView: collectionView, cellIdentifier: "DiscoverSuccessStoryCollectionViewCell", headerIdentifier: "", cellHeight: 198, cellWidth: 136, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? DiscoverSuccessStoryCollectionViewCell, let item  = item as? Feeds, let indexPath = indexPath {

                
                cell.imageViewBgPic?.sd_setImage(with: URL.init(string: ^item.activityImage?[0].thumbnail), placeholderImage: UIImage(color: #colorLiteral(red: 25/255, green: 25/255, blue: 25/255, alpha: 1)), options: .highPriority, completed: nil)
                
                cell.imageViewPlayerPic.isHidden = true
                cell.lblTitle?.text = item.textFeed
                
            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                
                cell.placeHolderType = .players
                cell.delegate = self
            }
            
            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
                let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                vc.arrDataSource = self?.collectionDataSource?.items as! [Feeds]
                vc.selectedIndex = indexPath.row
                vc.isComingFromVC = IsComingFrom.successStories
                ez.topMostVC?.pushVC(vc)

            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionView?.delegate   = collectionDataSource
        collectionView?.dataSource = collectionDataSource
        collectionView.reloadData()
    }

    func configureCollectionViewForGames(games:[Any]) {
      
        
        collectionView?.register(UINib.init(nibName: "DiscoverGameCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "DiscoverGameCollectionViewCell")
        collectionView?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        let height = (180.0/272.0) * self.contentView.bounds.height
        collectionDataSource = CollectionViewDataSourceDiscover(items: games, collectionView: collectionView, cellIdentifier: "DiscoverGameCollectionViewCell", headerIdentifier: "", cellHeight: height, cellWidth: Screen.WIDTH - 60, configureCellBlock: {[weak self] (cell, item, indexPath) in
            
            if let cell: DiscoverGameMapCollectionViewCell = cell as? DiscoverGameMapCollectionViewCell, let item:DiscoverGameData = item as? DiscoverGameData {
                cell.indexPath  = indexPath
                cell.item = item
                cell.delegate = self
                cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1) ? "Withdraw".localized : "Join".localized
                
                cell.btnGameOption?.setTitle(title, for: .normal)
//                cell.btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)

//                themeService.rx
//                    .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOption?.rx.borderColor)!))
//                    .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOption?.rx.backgroundColor)!))
//                    .disposed(by: self!.disposeBag)



            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                cell.placeHolderType = .games
                cell.delegate = self
                
                cell.btnUpper.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                cell.btnLower.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
                cell.imgIcon.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_games_discover_new.png") : #imageLiteral(resourceName: "ic_games_discover_white_new.png")

                themeService.rx
                    .bind({ $0.discoverCreateGameBackgoundColor }, to: (cell.vwBg.rx.backgroundColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblAroundYou.rx.textColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblOr.rx.textColor))
                    .bind({ $0.headerProfilePicBorderColor }, to: (cell.btnUpper.rx.borderColor))
                    .bind({ $0.editProfileButtonBackgroundColor }, to: (cell.btnUpper.rx.backgroundColor))
                    .disposed(by: self!.disposeBag)

            }
            
            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
                if let model = item as? DiscoverGameData {
                    print(model.keyType)
                    var key: GameSectionType? = self?.getGameType(keyType : model.keyType)
                    if ^model.isCreator {
                        key = .Created
                    }
                    EventsManager.logEvent(withNameString: "ActiveGameTapped", infoDictionary: [ "gameName" : ^model.title])
                    
                    self?.apiGetGameDetails2(gameId: model._id , gameType: nil, isCreator: ^model.isCreator ? "true" : "false")
                }
                
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionDataSource?.sizeForItemAt = { [weak self] (indexPath)-> CGSize in
            
            
            if self?.collectionDataSource?.items?[indexPath.row] as? DiscoverPlaceholderItem != nil {
                
                return CGSize(width: Screen.WIDTH - 66, height: height)
                
            }else{
                
                return CGSize(width:Screen.WIDTH - 60 , height: height)
                
            }
            

        }
        
        collectionView?.delegate   = collectionDataSource
        collectionView?.dataSource = collectionDataSource
        collectionView.reloadData()
        
    }
    
    func configureCollectionViewForTryouts(items:[Any]) {
        
        btnViewAll.setImage(AppMode.isDarkMode ? (isFromFDL ? #imageLiteral(resourceName: "ic_arrow_upcoming") : #imageLiteral(resourceName: "ic_next_discover_new")) : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)

        
        let layout = (collectionView.collectionViewLayout as? UICollectionViewFlowLayout)
        layout?.sectionInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 16)
        
        collectionView?.register(UINib.init(nibName: "DiscoverPlaceholderCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.discoverPlaceholderCell.rawValue)
        
        collectionView?.register(UINib.init(nibName: "TryoutCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.TryoutCollectionViewCell.rawValue)
        
        let height = (232.0/304.0) * self.contentView.bounds.height
        let placeHolderHeight = (206.0/304.0) * self.contentView.bounds.height
        
        collectionDataSource = CollectionViewDataSourceDiscover(items: items, collectionView: collectionView, cellIdentifier: CellIdentifiers.TryoutCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: height, cellWidth: Screen.WIDTH - 48, configureCellBlock: {[weak self] (cell, item, indexPath) in
            
            if let cell: TryoutCollectionViewCell = cell as? TryoutCollectionViewCell, let item:DiscoverGameData = item as? DiscoverGameData {
//                cell.indexPath = indexPath
                cell.isFromFDL = ^self?.isFromFDL
                cell.item = item
                cell.delegate = self
            
                //                playerView.selectedMaxValue = CGFloat(joined)
                cell.playerCountView?.maxValue = CGFloat(^item.playersNeeded)
                cell.playerCountView?.selectedMaxValue = CGFloat(^item.joined)
//                cell.delegate = self
//                cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
                let title = (^(item.isCreator)) ? "Details".localized : (^item.keyType == 1 || ^item.keyType == 5) ? "Withdraw".localized : "Join".localized
                
                cell.btnGameOptions?.setTitle(title, for: .normal)
//                cell.btnGameOptions?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                
//                themeService.rx
//                    .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOptions?.rx.borderColor)!))
//                    .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOptions?.rx.backgroundColor)!))
//                    .disposed(by: self!.disposeBag)



            } else if let cell: DiscoverPlaceholderCell = cell as? DiscoverPlaceholderCell {
                
                cell.placeHolderType = .tryout
                cell.delegate = self
                
                cell.btnUpper.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
                cell.btnLower.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
           

                themeService.rx
                    .bind({ $0.discoverCreateGameBackgoundColor }, to: (cell.vwBg.rx.backgroundColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblAroundYou.rx.textColor))
                    .bind({ $0.discoverlblNoAroundColor }, to: (cell.lblOr.rx.textColor))
                    .bind({ $0.headerProfilePicBorderColor }, to: (cell.btnUpper.rx.borderColor))
                    .bind({ $0.editProfileButtonBackgroundColor }, to: (cell.btnUpper.rx.backgroundColor))
                    .disposed(by: self!.disposeBag)

            }
            
            }, aRowSelectedListener: {[weak self] (indexPath, item) in
                
                if let model = item as? DiscoverGameData {
                    print(model.keyType)
                    var key: GameSectionType? = self?.getGameType(keyType : model.keyType)
                    if ^model.isCreator {
                        key = .Created
                    }
                    EventsManager.logEvent(withNameString: "ActiveGameTapped", infoDictionary: [ "gameName" : ^model.title])
                    
                    self?.apiGetGameDetails2(gameId: model._id , gameType: nil, isCreator: ^model.isCreator ? "true" : "false")
                }
                
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionDataSource?.sizeForItemAt = { [weak self] (indexPath)-> CGSize in
            
            
            if self?.collectionDataSource?.items?[indexPath.row] as? DiscoverPlaceholderItem != nil {
                
                return CGSize(width: Screen.WIDTH - 56 , height: placeHolderHeight)
                
            }else{
                
                return CGSize(width:Screen.WIDTH - 56 , height: height)
                
            }
            

        }
        
        collectionView?.delegate   = collectionDataSource
        collectionView?.dataSource = collectionDataSource
        collectionView.reloadData()
    }
    
    func configureCollectionViewAdverisements(items:[Any]) {
        
        collectionView?.registerNibCollectionCell(nibName: CellIdentifiers.AdvertisementDiscoverCollectionViewCell.rawValue)

        let totalWidthOfView = UIScreen.main.bounds.width - 32
        let width = items.count == 1 ? totalWidthOfView : (totalWidthOfView * 80/100)
        
        collectionDataSource = CollectionViewDataSourceDiscover(items: items, collectionView: collectionView, cellIdentifier: CellIdentifiers.AdvertisementDiscoverCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 230, cellWidth: width, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? AdvertisementDiscoverCollectionViewCell {
                
                cell.modelAds = item as? Advertisement
                cell.delegate = self
                cell.index = indexPath
                cell.layer.cornerRadius = 4
                cell.layer.masksToBounds = true
                
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
            
            
            
        })
        
        collectionView?.delegate   = collectionDataSource
        collectionView?.dataSource = collectionDataSource
        collectionView?.reloadData()
    }
    
    @objc func didTapMore(sender:UIButton){
        
        switch (^sectionData?.type){
            
        case "game":
            
           moveToGames()
            
            break
            
        case "tryout":
            
            self.moveToTryout()
            
            break
        case "advertisement":
        
            break

        case "featuredGoal":
            self.moveToFeaturedGoals()
            
            break
        case "featuredSkill":
            self.moveToFeaturedSkills()
            
        case "successStory":
            self.moveToSuccessStory()
            break

        default:
            break
        }
        
    }
    
    func moveToTryout() {
        
        Analytics.logEvent("discover_tryout", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_tryout", infoDictionary: nil)

        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        
        vc.selectedIndex = 1
        
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToGames() {
        
        Analytics.logEvent("discover_games", parameters: nil)
        EventsManager.logEvent(withNameString: "discover_games", infoDictionary: nil)

        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isHaveAnyGliveGame = (^UserSingleton.shared.discoverhomeData?.gliveGames)
        vc.selectedIndex = 0
        ez.topMostVC?.pushVC(vc)
    }

    func moveToFeaturedGoals(){
        
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = sectionData?.featuredGoal ?? []
        vc.selectedIndex = 0
        vc.isComingFromVC = IsComingFrom.featuredGoal
        ez.topMostVC?.pushVC(vc)

    }
    
    func moveToFeaturedSkills(){
        
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = sectionData?.featuredSkill ?? []
        vc.selectedIndex = 0
        vc.isComingFromVC = IsComingFrom.featuredSkill
        ez.topMostVC?.pushVC(vc)

    }
    
    func moveToSuccessStory(){
        
        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.arrDataSource = self.sectionData?.successStory ?? []
        vc.selectedIndex = 0
        vc.pageNo = 1
        vc.isComingFromVC = IsComingFrom.successStories
        ez.topMostVC?.pushVC(vc)
    }
}


extension DiscoverCollectionTableViewCell:ProfileVcDelegate ,DelegateShareGamePlayer, DiscoverPlaceholderDelegate,DelegateShareGame,FeedsCellDelegate{
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, id: String?, gameDate: String?, time: String?, title: String?) {
        
        guard let gameId = id , let type = type  else {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let date = gameDate?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let spanishMsg = "Quieres jugar a un increíble juego🔥🔥🔥? ?\n•\n\(^title)\nOn \(^date) \(^time)\n Haz clic en el enlace y ver \nQuién está jugando 👥 \nUbicación 🗺 \nCompartir 💵 \nDespués del juego, puedes ... \nPuntuar a los jugadores con los que jugaste ⭐ \nVotar por el jugador del partido 🥇 \nSubir la tarjeta de puntuación del juego y las estadísticas ⚽ \nSubir videos de tus goles o imágenes 🎥📸 \n • \n • \nMuéstranos tu Grinta 🔥 "
        
        let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^title) \n التاريخ و الوقت: \(^date) \(^time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
        
        let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^title) \n Date & Time: \(^date) \(^time) \n Click on the link for more details! \nGrintafy your game‼️"
        
        let msg = getShareMessage(title: ^title, date: ^date, time: ^time,type:"")
        
        let text = L102Language.isSpanish ? spanishMsg : msg
        
//        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/title)\n\(/date) \(/time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/title)\nOn \(/date) \(/time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
        self.CreateBranchIOLink(type: type.rawValue , id : gameId, txt: ^text)
    }
    
    func shareGame(_ indexPath: IndexPath?, type: DeeplinkType?, gameData: DiscoverGameData?) {
        
        guard let indexPth = indexPath , let type = type else {return}
        switch type {
            
        case .gameShared:
            
            guard let gameData = self.collectionDataSource?.items?[indexPth.row] as? DiscoverGameData else {return}
            GIFLoader.shared.showGIFLoaderXib()
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^gameData.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";
            
            let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
            
            let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
            
            let msg = getShareMessage(title: ^gameData.title, date: ^date, time: ^gameData.time,type:"")
            
            let text = L102Language.isSpanish ? spanishMsg : msg
            
//            let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
            self.CreateBranchIOLink(type: type.rawValue , id : ^gameData._id, txt: ^text)
            
        case .userProfileShare:
            
            guard let gameData = self.collectionDataSource?.items?[indexPth.row] as? PlayerData else {return}
            GIFLoader.shared.showGIFLoaderXib()
            let text = L102Language.isRTL ? "سلام، شوف الملف الرياضي للاعب هذا في قرنتافاي ، شكله لعيب! ممكن نطلبه يلعب معنا تمرين او مباراه عبر التطبيق✊🏼" : "Hey, check out this player’s profile on Grintafy, we could invite him for a pickup game through the app , he seems good ✊🏼"
            self.CreateBranchIOLink(type: DeeplinkType.userProfileShare.rawValue , id : ^gameData._id, txt: text)
            
        default: break
        }
        
    }
    
    //MARK:- SHaare APP
    func shareApp() {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        self.handleShare()
        
    }
    
    
    // post share feature
    func handleShare() {
        
        //        guard let userID = otherUserId else  {return}
        GIFLoader.shared.showGIFLoaderXib()
        
        let text = ^L102Language.isRTL ? "لازم تحمل تطبيق قرنتافاي- اول منصة اجتماعية للاعبي الكرة الغير محترفين.أحجز ملعبك🏟. العب تمرينك⚽. اتكلم عن كورتك 🗣. وابني ملفك الكروي✊🏼" : "You got to download Grintafy- the first social platform for amateur footballers. Book🏟.Ball⚽. Brag🗣. And build your football CV✊🏼"
        self.CreateBranchIOLink(type: DeeplinkType.appShare.rawValue , id : "", txt: text)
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
        
        
        Analytics.logEvent("discover_ad_click", parameters: nil)

        APIManager.shared.request(with:  NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: {
            (response) in
            
            switch response {
            case .success(_):
                print("success")

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
}

extension DiscoverCollectionTableViewCell{
    
    
    var collectionViewOffset: CGFloat {
        set { collectionView.contentOffset.x = newValue }
        get { return collectionView.contentOffset.x }
    }
    
    func getGamesList(discoverGames:[Any]) -> [Any]{
        
        var games: [Any] = discoverGames
        
        var nearbyGamesEndIndex = discoverGames.filter() { /($0 as? DiscoverGameData)?.distance <= Constants.farGameDistance }.count
        nearbyGamesEndIndex = nearbyGamesEndIndex < 0 ? 0 : nearbyGamesEndIndex
        
        if games.count != nearbyGamesEndIndex || games.isEmpty {
            games.insert(DiscoverPlaceholderItem(), at: nearbyGamesEndIndex)
        }
        
        return games
    }
    
    func getTryoutsList(discoverTryouts:[Any])-> [Any]{
        
        var tryoutGames: [Any] = discoverTryouts
        
        var nearbyTryoutGamesEndIndex = discoverTryouts.filter() { /($0 as? DiscoverGameData)?.distance <= Constants.farTryoutDistance }.count ?? 0
        nearbyTryoutGamesEndIndex = nearbyTryoutGamesEndIndex < 0 ? 0 : nearbyTryoutGamesEndIndex
        if tryoutGames.count != nearbyTryoutGamesEndIndex || tryoutGames.isEmpty {
            tryoutGames.insert(DiscoverPlaceholderItem(), at: nearbyTryoutGamesEndIndex)
        }
        
        return tryoutGames
    }
}
