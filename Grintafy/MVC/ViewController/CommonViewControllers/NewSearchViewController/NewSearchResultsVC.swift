//
//  NewSearchResultsVC.swift
//  Grintafy
//
//  Created by admin on 01/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//



import UIKit
import SDWebImage
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


protocol SearchHeaderUpdateDelegate:Any{
    func updateUI()
    func updateSearchData(type:NewSearchType)
}

class NewSearchResultsVC: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var searchTblview: UITableView!
    @IBOutlet weak var lblSearchCount: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    //MARK: - Properties
    var searchResultstDataSource : TableViewDataSource?
    var peopleModel : (isPeople :  Bool?, searchPeopleModel : SearchPeopleModel?)
    var fieldModel  : (isFields :  Bool?, searchFieldModel  : SearchFieldsModel?)
    var gamesModel  : (isGames  :  Bool?, searchGamesModel  : SearchGamesModel?)
    var arrSearchResults = [Any]()
    let disposeBag = DisposeBag()
    var searchPlayerResults = [PlayerIdData]()
    var searchFieldResults = [DescriptionData]()
    var searchGameResults = [GameDetailData]()
    var searchTryoutResults = [GameDetailData]()
    var delegate1:SearchHeaderUpdateDelegate?
    
    var item11 : GameDetailData?

    // property for searching
    var searchText = ""
    var type : NewSearchType = .users // for games, fields, users , tryouts
    var pageNo = 2
    let arra = ["1","1","1","1","1"]
    
    //MARK : Property
    var delegate : SearchResultsViewControllerDelegate?
    
     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))

            .disposed(by: self.disposeBag)


    }

    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        searchTblview.registerCell(UserTVCell.className)
        searchTblview.registerCell(FieldTVCell.className)
        searchTblview.registerCell(GamesTVCell.className)
        searchTblview.registerCell(TryoutTVCell.className)
        initialSetUp()
    }
    
    override func viewWillAppear(_ animated: Bool) {
       // initialSetUp()
    }
    
    //MARK: - Custom Method's
    func initialSetUp() {
       // footerRefresh()
        //configureSearchResultsTable(arr: arrSearchResults)
        
//        switch self.type {
//        case .games:
//            gamesSearchTableViewSetup()
//        case .fields:
//            //fieldsSearchTableViewSetup()
//            break
//        case .users:
//            //usersSearchTableViewSetup(arr: searchPlayerResults)
//            break
//        case .tryouts:
//            tryoutSearchTableViewSetup()
//        }
       // footerRefresh()
        delegate1?.updateSearchData(type: self.type)
        lblNoDataTxt?.text = "No Results Found".localized
    }
    
    
    
    //MARK: - Footer TableView

//    func footerRefresh() {
//        
//        let footer = searchTblview.setUpFooterRefresh { [weak self] in
//            if let _ = self?.searchText , let _ = self?.type {
//                
//                self?.pageNo += 1 // skip Limit
//            
//               // self?.apiSearchByKey()
//            }
//        }.SetUp { (footer) in
//                
//                footer.setText("", mode: .pullToRefresh)
//                footer.setText("string.loading".localized, mode: .refreshing)
//        }
//        footer.refreshMode = .scroll
//        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
//    }

    //MARK: - Configure Search TableView
    
    func usersSearchTableViewSetup(arr:[PlayerIdData]?,count:Int){
      //  lblSearchCount.text = "\(count)" + " Users found for you"
        searchResultstDataSource = TableViewDataSource(items: arr, tableView: searchTblview, cellIdentifier:UserTVCell.className , configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? UserTVCell
           // let player = modelFeeds?.team?[indexPath.row]
            let player = arr![indexpath!.row]
            cell?.item2 = player
            self?.delegate1?.updateUI()
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
   
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection:  { (int) -> UIView? in
//            let view = SearchNewHeaderView.instanceFromNib()
//            view.lblTitle.text = "19 Users found for you"
            return nil
        })
        searchResultstDataSource?.cellHeight = 70
        //searchResultstDataSource?.headerHeight = 25
        
        searchTblview.delegate   = searchResultstDataSource
        searchTblview.dataSource = searchResultstDataSource
        searchTblview.reloadData()
       
        if arr?.count ?? 0 > 0 {
            lblSearchCount.text = "\(count) " + "Users found for you".localized
            lblSearchCount.isHidden = false
        }else{
            lblSearchCount.text = ""
            lblSearchCount.isHidden = true
        }
    }
    
    func fieldsSearchTableViewSetup(arr:[DescriptionData]?,count:Int){
        //lblSearchCount.text = "\(count)" + " Fields found for you"
        searchResultstDataSource = TableViewDataSource(items: arr, tableView: searchTblview, cellIdentifier:FieldTVCell.className , configureCellBlock: { [weak self] (cell, item, indexpath) in
            let cell = cell as? FieldTVCell
            let fields = arr![indexpath!.row]
            cell?.item = fields
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            let fields = arr![indexPath.row]
           // let vc = StoryboardScene.BookAField.fieldDetailViewController.instantiate()
            let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
            vc.fieldDetailModel = fields
            vc.fieldDetailId = fields._id ?? ""
            vc.isFromDiscoverTab = true
            vc.isHideBottomBtn = true
            self?.pushVC(vc)
            
           /* let vc = R.storyboard.play.captainVSCaptainScroreVardVC()!
            self?.pushVC(vc)*/
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection:  { (int) -> UIView? in
//            let view = SearchNewHeaderView.instanceFromNib()
//            view.lblTitle.text = "2 Fields found for you"
            return nil
        })
        searchResultstDataSource?.cellHeight = 187
       // searchResultstDataSource?.headerHeight = 25
        
        searchTblview.delegate   = searchResultstDataSource
        searchTblview.dataSource = searchResultstDataSource
        searchTblview.reloadData()
       
        if arr?.count ?? 0 > 0 {
            lblSearchCount.text = "\(count) " + "Fields found for you".localized
            lblSearchCount.isHidden = false
        }else{
            lblSearchCount.text = ""
            lblSearchCount.isHidden = true
        }
    }
    
    func gamesSearchTableViewSetup(arr:[GameDetailData]?,count:Int){
        searchResultstDataSource = TableViewDataSource(items: arr, tableView: searchTblview, cellIdentifier:GamesTVCell.className , configureCellBlock: { [weak self] (cell, item, indexpath) in
            let cell = cell as? GamesTVCell
            cell?.comeFromFixture = "Search Game"
            let games = arr![indexpath!.row]
           if games.friends?.count == 0  || games.friends == nil {
                cell?.stackViewJoinee.isHidden = true
               cell?.viewJoineeFriendHeghtConstraint.constant = 0
               cell?.stackJoineeBottomConstraint.constant = 10
                cell?.belowViewHeight.constant = 70 + 30 //+ 30
                if games.captainVsCaptain == true || games.captainSet == true{
                    self?.searchResultstDataSource?.cellHeight = 326 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = false
//                    cell?.viewMainCaptainHeightConstraint.constant = 111
                }else{
                    self?.searchResultstDataSource?.cellHeight = 209 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = true
//                    cell?.viewMainCaptainHeightConstraint.constant = 0
                }
            }else if games.joinedCount == 0{
                cell?.stackViewJoinee.isHidden = true
                cell?.viewJoineeFriendHeghtConstraint.constant = 0
                cell?.stackJoineeBottomConstraint.constant = 10
                cell?.belowViewHeight.constant = 70 + 30 //+ 30
                if games.captainVsCaptain == true || games.captainSet == true{
                    self?.searchResultstDataSource?.cellHeight = 326 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = false
//                    cell?.viewMainCaptainHeightConstraint.constant = 111
                }else{
                    self?.searchResultstDataSource?.cellHeight = 209 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = true
//                    cell?.viewMainCaptainHeightConstraint.constant = 0
                }
            }else{
                cell?.stackViewJoinee.isHidden = false
                cell?.viewJoineeFriendHeghtConstraint.constant = 24
                cell?.stackJoineeBottomConstraint.constant = 16
                cell?.belowViewHeight.constant = 104 + 40// + 30
                if games.captainVsCaptain == true || games.captainSet == true{
                    self?.searchResultstDataSource?.cellHeight = 360 + 40 + 40 //+ 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = false
//                    cell?.viewMainCaptainHeightConstraint.constant = 111
                }else{
                    self?.searchResultstDataSource?.cellHeight = 243 + 40 + 40// + 23
//                    cell?.viewMainCaptainVsCaptain.isHidden = true
//                    cell?.viewMainCaptainHeightConstraint.constant = 0
                }
             
            }
            cell?.configureViewGameCell()
            cell?.item = games
            self?.item11 = games
            cell?.btnShare.tag = indexpath?.row ?? 0
            let gameData = arr?[indexpath!.row]
            cell?.clouserGameShare = {[self] tag in
          //      guard let gameData = games else {return}
                GIFLoader.shared.showGIFLoaderXib()
                let gameData = arr?[tag]
                let date = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                
                let time = gameData?.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                
                let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData?.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData?.title) \n التاريخ و الوقت: \(^date) \(^gameData?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                
                let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData?.title) \n Date & Time: \(^date) \(^gameData?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                
                let msg = self?.getShareMessage(title: ^gameData?.title, date: ^date, time: ^time,type:"")
                
                let text = L102Language.isSpanish ? spanishMsg : msg
                
        //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                self?.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData?._id, txt: ^text)
            }
            
            cell?.layoutIfNeeded()
            
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            let games = arr![indexPath.row]
          //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = games._id
            self?.pushVC(vc)
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection:  { (int) -> UIView? in
//            let view = SearchNewHeaderView.instanceFromNib()
//            view.lblTitle.text = "4 Games found for you"
            return nil
        })
        
/*        if self.item11?.friends?.count == 0 {
//            cell?.stackViewJoinee.isHidden = true
//            cell?.belowViewHeight.constant = 70
            if self.item11?.captainVsCaptain == true || self.item11?.captainSet == true{
                self.searchResultstDataSource?.cellHeight = 326
//                cell?.viewMainCaptainVsCaptain.isHidden = false
//                cell?.viewMainCaptainHeightConstraint.constant = 111
            }else{
                self.searchResultstDataSource?.cellHeight = 209
//                cell?.viewMainCaptainVsCaptain.isHidden = true
//                cell?.viewMainCaptainHeightConstraint.constant = 0
            }
        }else if self.item11?.joinedCount == 0{
//            cell?.stackViewJoinee.isHidden = true
//            cell?.belowViewHeight.constant = 70
            if self.item11?.captainVsCaptain == true || self.item11?.captainSet == true{
                self.searchResultstDataSource?.cellHeight = 326
//                cell?.viewMainCaptainVsCaptain.isHidden = false
//                cell?.viewMainCaptainHeightConstraint.constant = 111
            }else{
                self.searchResultstDataSource?.cellHeight = 209
//                cell?.viewMainCaptainVsCaptain.isHidden = true
//                cell?.viewMainCaptainHeightConstraint.constant = 0
            }
        }else{
//            cell?.stackViewJoinee.isHidden = false
//            cell?.belowViewHeight.constant = 104
            if self.item11?.captainVsCaptain == true || self.item11?.captainSet == true{
                self.searchResultstDataSource?.cellHeight = 360
//                cell?.viewMainCaptainVsCaptain.isHidden = false
//                cell?.viewMainCaptainHeightConstraint.constant = 111
            }else{
                self.searchResultstDataSource?.cellHeight = 243
//                cell?.viewMainCaptainVsCaptain.isHidden = true
//                cell?.viewMainCaptainHeightConstraint.constant = 0
            }
         
        }*/
        
        //searchResultstDataSource?.cellHeight = 243
      //  searchResultstDataSource?.headerHeight = 25
        
        searchTblview.delegate   = searchResultstDataSource
        searchTblview.dataSource = searchResultstDataSource
        searchTblview.reloadData()
        
        if arr?.count ?? 0 > 0 {
            lblSearchCount.text = "\(count) " + "Games found for you".localized
            lblSearchCount.isHidden = false
        }else{
            lblSearchCount.text = ""
            lblSearchCount.isHidden = true
        }
        
    }

    func tryoutSearchTableViewSetup(arr:[GameDetailData]?,count:Int){
       
        searchResultstDataSource = TableViewDataSource(items: arr, tableView: searchTblview, cellIdentifier:TryoutTVCell.className , configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? TryoutTVCell
            let tryout = arr![indexpath!.row]
            cell?.item = tryout
            
            cell?.clouserTryoutShare = {
          //      guard let gameData = games else {return}
                GIFLoader.shared.showGIFLoaderXib()
                let date = tryout.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                
                let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                
                let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                
                let msg = self?.getShareMessage(title: ^tryout.title, date: ^date, time: ^tryout.time,type:"tryout")
                
                let text = L102Language.isSpanish ? spanishMsg : msg
                
        //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                self?.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout._id, txt: ^text)
            }
            
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            let tryout = arr![indexPath.row]
           // let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = tryout._id
            self?.pushVC(vc)
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection:  { (int) -> UIView? in
//            let view = SearchNewHeaderView.instanceFromNib()
//            view.lblTitle.text = "2 Tryouts found for you"
            return nil
        })
        searchResultstDataSource?.cellHeight = 187
       // searchResultstDataSource?.headerHeight = 25
        
        searchTblview.delegate   = searchResultstDataSource
        searchTblview.dataSource = searchResultstDataSource
        searchTblview.reloadData()
        if arr?.count ?? 0 > 0 {
            lblSearchCount.text = "\(count) " + "Tryouts found for you".localized
            lblSearchCount.isHidden = false
        }else{
            lblSearchCount.text = ""
            lblSearchCount.isHidden = true
        }
    }

    
    func SetupEmptySearchResultLabel() {
        
        let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
        emptyLabel.font = UIFont(name: HelperNames.fontName.get() , size: 14)
        
        emptyLabel.textColor = .darkGray
       // emptyLabel.text = "alert.noDataAvailable".localized
        emptyLabel.textAlignment = .center
        
        self.searchTblview.backgroundView = emptyLabel
        self.searchResultstDataSource?.items = []
        self.searchTblview.reloadData()
    }
    
}
