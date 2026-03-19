//
//  GameCalenderViewController.swift
//  Grintafy
//
//  Created by NAVEEN on 10/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class GameCalenderViewController: BaseViewController , GameDetailViewControllerDelegate {
    
    //MARK: -  IBOutlet
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lcHeightConstraintCalender: NSLayoutConstraint!
    @IBOutlet weak var textFieldGameDates: UITextField!
    @IBOutlet weak var lblMonth: UILabel!
    @IBOutlet weak var scrollViewGame: UIScrollView!
    @IBOutlet weak var vwHeader: UIView!

    @IBOutlet fileprivate weak var koyomi: Koyomi!
    @IBOutlet var btnCalenderMonthCollection: [UIButton]!
    @IBOutlet weak var btnDownArrow : UIButton!
    @IBOutlet weak var tablViewGameListing: UITableView!
    @IBOutlet weak var tableViewHeaderGame: UIView!
    @IBOutlet weak var tableGameHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var imgArrowLeft: UIImageView!
    @IBOutlet weak var imgArrowRight: UIImageView!
    
    //MARK: - Property
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var arrMyGamesListing = [GameDetailData]()
    var countGameCalender = 0
    
    var myGamesDataSource : TableViewDataSource?
    let disposeBag = DisposeBag()

    
    var GameDatesTypeSelectedIndex : Int = 0
    
    var month  = String()
    var year   = String()
    var isFromGameDetail = false
    
    var arrAvailableDates : [GameDates]?
    var retainDate : Date?
    
    var monthYearEnglish : String?
    
//    var unavailableDate : [Any]?
//    var selectedIndexPathSlot  = IndexPath(row: 0, section: 1)
//    var isFromDiscoverTab = false
//    var isFromPickup = false
    
    
    fileprivate let invalidPeriodLength = 90
    
    // MARK: - Property Passed To Forwad Screen
    
    var bookingType : String?
    var arrayDates  = [String]()
    
    func setUpTheme() {

       // AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        btnViewAllCreated.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
//        btnViewAllPlayed.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
//
        
        
//        themeService.rx
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.editProfileTextColor }, to: (lblMonth.rx.textColor))
//
//            .disposed(by: self.disposeBag)

        }

    //MARK: - ViewController lifeCycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        lblTitle.text = UserSingleton.isClubAccount ? "Tryouts calendar".localized : "My games calender".localized
        EventsManager.logEvent(withNameString: "GameCalenderScreenOpened", infoDictionary: nil)
        
        initialSetUp()
    }
    
    override func viewWillLayoutSubviews() {
        
        super.viewWillLayoutSubviews()
        
        DispatchQueue.main.async {
            
            if L102Language.isRTL {
                
                self.koyomi.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                self.changeButtonImageAlignment(btns: [self.btnDownArrow])
                self.textFieldGameDates.textAlignment = .right
                
                for btn in self.btnCalenderMonthCollection {
                    btn.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                }
                self.imgArrowLeft?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
                self.imgArrowRight?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
            } else {
                
                self.textFieldGameDates.textAlignment = .left
            }
        }
    }
    
    //MARK: - InitailSetUp
    func initialSetUp () {
        tablViewGameListing.registerCell(GamesTVCell.className)
        self.textFieldGameDates.text = L102Language.isRTL ? Arrays.gameCalenderTypeArabic.get().reversed()[0] : Arrays.gameCalenderType.get()[0]
        
        bookingType = self.textFieldGameDates.text
        lcHeightConstraintCalender.constant = Screen.WIDTH - 32.0
        
        let Year = Date().dateToString(format: "yyyy")
        let month = L102Language.isRTL ?  Date().dateToStringArabic(format:  "MMMM") : Date().dateToString(format: "MMM")
        
        let date = month + ", " + Year
        lblMonth.text  = date

        monthYearEnglish = Date().dateToString(format: "MMM , yyyy")
        setMonthYearParamter(date: Date().dateToString(format: "MMM , yyyy"))
         self.apiMyGameCalender()
    
        
        self.configureCalender()
        self.configureTableView()
    }
    
    //MARK: - Method's
    
    func setMonthYearParamter  (date : String) {
        
        month = date.components(separatedBy: " , ")[0]
        year  = date.components(separatedBy: " , ")[1]
    }
    
    func configurePickerViews(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = (textField == self.textFieldGameDates) ? array[GameDatesTypeSelectedIndex] : array[0]
        self.pickerView.selectRow(textField == self.textFieldGameDates ? GameDatesTypeSelectedIndex : 0, inComponent: 0, animated: false)
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in
            
            textField?.text = array[index]
            self?.GameDatesTypeSelectedIndex = index
            self?.apiMyGameCalender()
            
            self?.resetAllCalender ()
        })
    }
    
     func  getGameType() -> GameSectionType {
        
        switch self.GameDatesTypeSelectedIndex {
            
            
        case 0 :
            return .Upcoming
            
        case 1 :
            return .Requested
            
        case 2 : // means invite
            return .Request
            
        case 3 :
            return .Played
            
        default:
            return .Created
            
        }
    }
    
    
    func getGameCalenderType () -> String {
        
        switch self.GameDatesTypeSelectedIndex {
            
        case 0 :
            return "0"
            
        case 3:
            return "4"
            
        case 1 :
            return "1"
            
        case 2:
            return "2"
            
        case 4:
            return "3"
            
        default:
            return "1"
        }
    }
    
    //MARK: - Configure TableView Game Listing
    
    func configureTableView () {
    
        myGamesDataSource = TableViewDataSource.init(items: arrMyGamesListing, tableView: tablViewGameListing, cellIdentifier: GamesTVCell.className, configureCellBlock:
            {[weak self] (cell, item, indexpath) in
                
//                guard let indexPath = indexpath else {return}
                
               /* if let cell = cell as? MyGamesTableViewCell ,let  item = item as? GamesListData   {
                    cell.delegateShare = self
                    cell.item = item
                    
                    switch ^self?.GameDatesTypeSelectedIndex {
                        
                    case 0 :
                        cell.btnGameAction?.isHidden =  item.isCreator == 1
                        cell.btnGameAction?.setTitle( "Withdraw".localized , for: .normal)
                        cell.btnGameAction?.backgroundColor = .clear
                        cell.btnGameAction?.titleLabel?.textColor = .white
                        cell.btnGameAction?.borderColor = .white
                        
                    case 1 :
                        cell.btnGameAction?.setTitle(L102Language.isRTL ? "قيم" : "Rate".localized, for: .normal)
                        if item.completed {
                            cell.btnGameAction?.backgroundColor = .clear
                            cell.btnGameAction?.titleLabel?.textColor = .white
                            cell.btnGameAction?.borderColor = .white
                        } else {
                            cell.btnGameAction?.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.3)
                            cell.btnGameAction?.titleLabel?.textColor = .lightGray
                            cell.btnGameAction?.borderColor = .lightGray
                        }
                        
                    case 2 : // means invite
                        cell.btnGameAction?.isHidden = false
                        cell.btnGameAction?.setTitle("NeedActionCap".localized, for: .normal)
                        cell.btnGameAction?.backgroundColor = .clear
                        cell.btnGameAction?.titleLabel?.textColor = .white
                        cell.btnGameAction?.borderColor = .white
                        
                    case 3 :
                        cell.btnGameAction?.isHidden = false
                        cell.btnGameAction?.setTitle(L102Language.isRTL ? "قيم" : "Rate".localized, for: .normal)
                        if item.completed {
                            cell.btnGameAction?.backgroundColor = .clear
                            cell.btnGameAction?.titleLabel?.textColor = .white
                            cell.btnGameAction?.borderColor = .white
                        } else {
                            cell.btnGameAction?.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.3)
                            cell.btnGameAction?.titleLabel?.textColor = .lightGray
                            cell.btnGameAction?.borderColor = .lightGray
                        }
                        
                    case 4:
                        cell.btnGameAction?.isHidden =  item.isCreator == 1
                        cell.btnGameAction?.setTitle( "Details".localized , for: .normal)
                        cell.btnGameAction?.backgroundColor = .clear
                        cell.btnGameAction?.titleLabel?.textColor = .white
                        cell.btnGameAction?.borderColor = .white
                        
                    default:
                        cell.btnGameAction?.isHidden = true
                        
                    }
                } */
            
            
//            let cell = cell as? GamesTVCell
//            let games = arrMyGamesListing[indexpath!.row]
            
            
            if let cell = cell as? GamesTVCell ,let  gameData = item as? GameDetailData   {
                
                
                
                if gameData.friends?.count == 0  || gameData.friends == nil {
                    cell.stackViewJoinee.isHidden = true
                    cell.viewJoineeFriendHeghtConstraint.constant = 0
                    cell.stackJoineeBottomConstraint.constant = 10
                    cell.belowViewHeight.constant = 70 + 30 //+ 30
                    if gameData.captainVsCaptain == true || gameData.captainSet == true{
                        self?.myGamesDataSource?.cellHeight = 326 + 40 + 40 //+ 23
                        self?.tableGameHeightConstraint.constant = CGFloat(406 * (self?.countGameCalender ?? 0)) + 400
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                    }else{
                        self?.myGamesDataSource?.cellHeight = 209 + 40 + 40 //+ 23
                        self?.tableGameHeightConstraint.constant = CGFloat(289 * (self?.countGameCalender ?? 0)) + 400
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                    }
                }else if gameData.joinedCount == 0{
                    cell.stackViewJoinee.isHidden = true
                    cell.viewJoineeFriendHeghtConstraint.constant = 0
                    cell.stackJoineeBottomConstraint.constant = 10
                    cell.belowViewHeight.constant = 70 + 30 + 30
                    if gameData.captainVsCaptain == true || gameData.captainSet == true{
                        self?.myGamesDataSource?.cellHeight = 326 + 40 + 40 //+ 23
                        self?.tableGameHeightConstraint.constant = CGFloat(406 * (self?.countGameCalender ?? 0)) + 400
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                    }else{
                        self?.myGamesDataSource?.cellHeight = 209 + 40 + 40 //+ 23
                        self?.tableGameHeightConstraint.constant = CGFloat(289 * (self?.countGameCalender ?? 0)) + 400
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                    }
                }else{
                    cell.stackViewJoinee.isHidden = false
                    cell.viewJoineeFriendHeghtConstraint.constant = 24
                    cell.stackJoineeBottomConstraint.constant = 16
                    cell.belowViewHeight.constant = 104 + 40 + 30
                    if gameData.captainVsCaptain == true || gameData.captainSet == true{
                        self?.myGamesDataSource?.cellHeight = 360 + 40 + 40 //+ 23
                        self?.tableGameHeightConstraint.constant = CGFloat(440 * (self?.countGameCalender ?? 0)) + 400
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = false
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 111
                    }else{
                        self?.myGamesDataSource?.cellHeight = 243 + 40 + 40 //+ 23
                        self?.tableGameHeightConstraint.constant = CGFloat(323 * (self?.countGameCalender ?? 0)) + 400
                        //                    cell?.viewMainCaptainVsCaptain.isHidden = true
                        //                    cell?.viewMainCaptainHeightConstraint.constant = 0
                    }
                    
                }
                cell.configureViewGameCell()
                cell.item = gameData
                cell.btnShare.tag = indexpath?.row ?? 0
                //   self?.item11 = games
                
                cell.clouserGameShare = {[self] tag in
              //      guard let gameData = games else {return}
                    GIFLoader.shared.showGIFLoaderXib()
                    let date = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let time = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                    
                    let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                    let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                    
                    let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
                    
                    let msg = self?.getShareMessage(title: ^gameData.title, date: ^date, time: ^time,type:"")
                    
                    let text = L102Language.isSpanish ? spanishMsg : msg
                    
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                    self?.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
                }
                
                
                
                
                
            }
                
        }, aRowSelectedListener: { [self](indexPath, cell) in
            
//            if let model = self.myGamesDataSource?.items?[indexPath.row]  as? GamesListData{
//                
//                self.apiGetGameDetails(gameId: model._id , gameType: self.GameDatesTypeSelectedIndex == 4 ? self.getGameType(keyType: model.keyType) : self.getGameType() , isCreator: model.isCreator == 1 ? "true" : "false" )
//            }
            if let model = self.myGamesDataSource?.items?[indexPath.row]  as? GameDetailData{
               // let games = arrMyGamesListing[indexPath.row]
              //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                vc.controllerTypee = "NewSearchResultsVC"
                vc.gameId = model._id
                self.pushVC(vc)
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tablViewGameListing.delegate   = myGamesDataSource
        tablViewGameListing.dataSource = myGamesDataSource

    }
    
    
    func removeDotInDateString () {
        
        if let arr = self.arrAvailableDates {
        
            for dateModel in arr {
        
                let date = dateModel.date?.toDouble()                
                dateModel.date = date?.clean
            }
        }
    }
    
    //MARK: - Reset Screen Data
    func resetAllCalender () {
        
        self.koyomi.maintainSelectedDate = [Date]()
        self.koyomi.unselectAll()
        self.koyomi.reloadData()

        self.arrMyGamesListing = [GameDetailData]()
        self.myGamesDataSource?.items = self.arrMyGamesListing
        self.arrayDates = []
        self.tablViewGameListing.reloadData()
        self.setTableViewBgView()
    }
    

    
    //MARK : - Configure CalenderView
    
    func configureCalender () {
        
      //  koyomi.circularViewDiameter = 0.2
        koyomi.calendarDelegate = self
     //   koyomi.inset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
//        koyomi.weeks = ("Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat")
        koyomi.weeks = ("weekday.sun".localized, "weekday.mon".localized, "weekday.tue".localized, "weekday.wed".localized, "weekday.thu".localized, "weekday.fri".localized, "weekday.sat".localized)
        koyomi.style = AppMode.isDarkMode ? .deepBlack : .monotone
        koyomi.dayPosition = .center
        koyomi.isFromBookAField = false
        koyomi.isGameCalender = true
        koyomi.selectionMode = .single(style: .circle)//.single(style: .background)
        koyomi.selectedStyleColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        koyomi.myTextColor = UIColor.lightGray
        koyomi
            .setDayFont(size: 14)
            .setWeekFont(size: 14)
    }
    
    //MARK: - GameType 
    func getGameTypeForListing () -> String {
        
        switch self.GameDatesTypeSelectedIndex {
            
        case 0 :
            return "upcoming"//"1"
            
        case 1 :
            return "requested"
            
        case 2 : // means invite
            return "invited"  //"3"
            
        case 3 :
            return "past"//"0"
            
        case 4:
            return "all"//"4"
            
        default:
            return "upcoming"//"1"
            
        }
    }
    

    
    
    // MARK: -  apiMyGameCalender
    func apiMyGameCalender () {
        
        let arr = Arrays.month.get()
        let monthIndex = arr.index(of: self.month)
        let year = self.year.toDouble()?.abs
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        print("monthIndex:- " , ^monthIndex)
     
            APIManager.shared.request(with: GameEndPoint.myGameCalender(type: self.getGameTypeForListing() , month: ^monthIndex?.toString , year: year)  , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let year = self?.year else {return}
                guard let month = self?.month else {return}
                guard  let index = monthIndex else {return}

                let month1 = L102Language.isRTL ? Arrays.monthArabic.get()[index]   : month
                
                self?.lblMonth.text = ^month1 + " , " + year
                guard let responses =  responseValue as? MyGameCalenderModel else {return}
                self?.arrAvailableDates = responses.data
                
                self?.removeDotInDateString()
                
                if let arr = self?.arrAvailableDates {
                
                    self?.koyomi.availableGameDates = arr
                    self?.lblMonth.text = ^month1 + " , " + year
                    self?.koyomi.reloadData()
                    
                    if self?.isFromGameDetail == true {
                        self?.apiGameOnDate()
                    }
                }
                
            case.failure(let str, let msg):
                self?.koyomi.display(in: .current)
                self?.setMonthYearParamter(date: ^self?.monthYearEnglish)
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
//                    let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    self.pushVC(vc)
                    
                } else {
                   // let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                  //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                  //  vc.gameId = response.data?._id
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    self.pushVC(vc)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK: - APi's apiGameOnDate
    
    func apiGameOnDate () {
    
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: GameEndPoint.getGamesOnDate1(type: self.getGameTypeForListing() ,date: arrayDates[0]) , completion: {
            
            [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue as? GameCalenderData else { return }
                self?.myGamesDataSource?.items = []
                self?.myGamesDataSource?.items = response.data
                
                if response.data?.count ?? 0 > 0{
                    self?.countGameCalender = response.data?.count ?? 0
                }
                
                
                self?.tablViewGameListing.reloadData()
                self?.setScrollViewOffset()
                self?.setTableViewBgView()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
                }
            }, loader: true)
    }
    
    //MARK : - button's Action
    
    @IBAction func actionDropDowns(_ sender: UIButton) {
        
        self.configurePickerViews(array: L102Language.isRTL ? Arrays.gameCalenderTypeArabic.get().reversed() : Arrays.gameCalenderType.get(),  textField: self.textFieldGameDates)
    }
    
    
    @IBAction func actionPreviousAndNextMonth(_ sender: UIButton) {
        
        let month : MonthType  = {
            
            switch sender.tag {
            case 1:
                return .previous
                
            default:
                return .next
            }
        }()
        
        koyomi.display(in: month)
    }
    
    
  //  MARK: - setScrollViewOffset
    func setScrollViewOffset () {
        
        if (arrayDates.count != 0) {
            
            var offset = scrollViewGame.contentOffset
            offset.y = scrollViewGame.contentSize.height + scrollViewGame.contentInset.bottom - scrollViewGame.bounds.size.height
          //  scrollViewGame.setContentOffset(offset, animated: true)
        }
    }
    
}


extension GameCalenderViewController : KoyomiDelegate {
    
    // MARK : - API's GetAvailable Slot &&  Koyomi Delegate Function
    func koyomi(_ koyomi: Koyomi, didSelect date: Date?, forItemAt indexPath: IndexPath, completion: @escaping (Bool) -> ()) {
        
        self.setUpCalenderDates(date : date)
        self.setTableViewBgView()
        
        if (arrayDates.count == 0) {
            
            completion(true)
            
        } else {
            
            let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
            
            APIManager.shared.request(with: GameEndPoint.getGamesOnDate1(type: self.getGameTypeForListing() ,date: arrayDates[0]) , completion: {
                
                [weak self] (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    
                    guard let response = responseValue as? GameCalenderData else { return }
                    self?.myGamesDataSource?.items = []
                    self?.myGamesDataSource?.items = response.data
                    if response.data?.count ?? 0 > 0{
                        self?.countGameCalender = response.data?.count ?? 0
                    }
                    
                    self?.tablViewGameListing.reloadData()
                    self?.setScrollViewOffset()
                    self?.setTableViewBgView()
                    
                    completion(true)
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                    completion(false)
                    
                }
                }, loader: true)
        }
    }
    
    func koyomi(_ koyomi: Koyomi, currentDateString dateString: String) {
        
        let arr = dateString.components(separatedBy: "/")
        
        let month = Arrays.month.get()[arr[0].toInt()! - 1]
        let date = month + " , " + arr[1]
        
        monthYearEnglish = date
        lblMonth.text = date
        
        if L102Language.isRTL {
            let monthInArabic =  Arrays.monthArabic.get()[arr[0].toInt()! - 1]
            lblMonth.text = monthInArabic + " , " + arr[1]
        }

        setMonthYearParamter(date: date)
        self.apiMyGameCalender()
    }
    
    func koyomi(_ koyomi: Koyomi, shouldSelectDates date: Date?, to toDate: Date?, withPeriodLength length: Int) -> Bool {
        if length > invalidPeriodLength {
            print("More than \(invalidPeriodLength) days are invalid period.")
            return false
        }
        return true
    }
    
    
    // Calender Dates Validation
    func setUpCalenderDates (date : Date?) {
        
        guard let milliSecond = date?.millisecondsSince1970 else {return }
        
        let finalDate = milliSecond + Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let date = finalDate.abs.toString
        
        arrayDates = []             // One Time
        arrayDates.append(date)
    }
    
    
    // Empty TableView Handling
    func setTableViewBgView () {
        
        if (arrayDates.count == 0) {
            
            self.tablViewGameListing.tableHeaderView = self.tableViewHeaderGame
            self.tablViewGameListing.tableHeaderView?.frame = .init(x: 0, y: 0, w: self.view.frame.width, h: 100)
            self.myGamesDataSource?.items = []
            self.tablViewGameListing.reloadData()
            
        } else {
            self.tablViewGameListing.tableHeaderView = nil
        }
    }
    
    //MARK: - GameDetailViewControllerDelegate
    func updateGameListModel(gameIdFromDiscoverGame: String?) {

        self.resetAllCalender()
        self.apiMyGameCalender()
        NotificationCenter.default.post(name: .RefreshMyGameScreen , object: nil , userInfo: nil)
    }
}

extension GameCalenderViewController : DelegateShareGame {
    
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
}

