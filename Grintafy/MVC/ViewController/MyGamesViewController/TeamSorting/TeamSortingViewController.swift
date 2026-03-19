//
//  TeamSortingViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

enum TeamColor: Int {
    case yellow = 0
    case red
    case blue
    case green
    case purple
    case white
    
    func colorObj() -> UIColor {
        switch self {
        case .blue:
            return UIColor(red:22.0/255.0, green:85.0/255.0, blue:202.0/255.0, alpha:1)
            
        case .red:
            return UIColor(red:255.0/255.0, green:78.0/255.0, blue:54.0/255.0, alpha:1)
            
        case .purple:
            return UIColor(red:161.0/255.0, green:28.0/255.0, blue:244.0/255.0, alpha:1)
            
        case .green:
            return UIColor(red:77.0/255.0, green:104.0/255.0, blue:54.0/255.0, alpha:1)
            
        case .yellow:
            return UIColor(red:245.0/255.0, green:250.0/255.0, blue:65.0/255.0, alpha:1)
            
        case .white:
            return UIColor(red:243.0/255.0, green:243.0/255.0, blue:243.0/255.0, alpha:1)
        }
    }
    
    func imageObj() -> UIImage {
        switch self {
        case .blue:
            return #imageLiteral(resourceName: "ic_jersey_1")
            
        case .red:
            return #imageLiteral(resourceName: "ic_jersey_3")
            
        case .purple:
            return #imageLiteral(resourceName: "ic_jersey_4")
            
        case .green:
            return #imageLiteral(resourceName: "ic_jersey_2")
            
        case .yellow:
            return #imageLiteral(resourceName: "ic_jersey_5")
            
        case .white:
            return #imageLiteral(resourceName: "ic_jersey_6")
        }
    }
    
    func imageObjTeamFormation() -> UIImage {
        switch self {
        case .blue:
            return UIImage.init(named: "ic_tshirt_3") ?? #imageLiteral(resourceName: "ic_jersey_1")
            
        case .red:
            return UIImage.init(named: "ic_tshirt_2") ?? #imageLiteral(resourceName: "ic_jersey_3")
            
        case .purple:
            return UIImage.init(named: "ic_tshirt_5") ?? #imageLiteral(resourceName: "ic_jersey_4")
            
        case .green:
            return UIImage.init(named: "ic_tshirt_4") ?? #imageLiteral(resourceName: "ic_jersey_2")
            
        case .yellow:
            return UIImage.init(named: "ic_tshirt_1") ?? #imageLiteral(resourceName: "ic_jersey_5")
            
        case .white:
            return UIImage.init(named: "ic_tshirt_6") ?? #imageLiteral(resourceName: "ic_jersey_6")
        }
    }
}

struct teamColors {
    static var teamA:TeamColor = .blue
    static var teamB:TeamColor = .red
}



class TeamSortingViewController: BaseViewController {
    
    @IBOutlet var subViewMatchDetails: UIView?
    @IBOutlet var subViewAutoShuffle: UIView?
    @IBOutlet var lblTeamA: UILabel?
    @IBOutlet var lblTeamB: UILabel?
    @IBOutlet var imgTeamAJersey: UIImageView?
    @IBOutlet var imgTeamBJersey: UIImageView?
    @IBOutlet var tableViewTeamA: UITableViewWithReloadCompletion?
    @IBOutlet var tableViewTeamB: UITableViewWithReloadCompletion?
    @IBOutlet var lblScreenTitle: UILabel?
    @IBOutlet var lblGameName: UILabel?
    @IBOutlet var lblDateAndTime: UILabel?
    @IBOutlet var lblLocationName: UILabel?
    @IBOutlet var tableHeightB: NSLayoutConstraint?
    @IBOutlet var tableHeightA: NSLayoutConstraint?
    @IBOutlet var btnSave: UIButton?
    @IBOutlet var btnSaveHeight: NSLayoutConstraint?
    @IBOutlet var notificationRequestPopup: UIView!
    @IBOutlet weak var teamBShirtBackGround: UIView!
    @IBOutlet weak var teamAShirtBackground: UIView!
    @IBOutlet weak var viewShuffle: UIStackView!
    @IBOutlet weak var heightViewShuffle: NSLayoutConstraint!
    @IBOutlet weak var btnAutoShuffle: UIButton!
    @IBOutlet weak var lblShuffleInfo: UILabel!
    
    @IBOutlet weak var imgViewSelectTeams: UIImageView!
    @IBOutlet weak var imgViewTeamFormattion: UIImageView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var vwTeamSortng: UIView!
    @IBOutlet weak var vwTeamFormaton: UIView!
    @IBOutlet weak var btnBack11: UIButton!
    
    //MAKR: - Property
    var dataSourceTeamA : TableViewDataSource?
    var dataSourceTeamB : TableViewDataSource?
    var teamAColor: TeamColor = .blue
    var teamBColor: TeamColor = .red
    var gameDetails : GameDetailModel?
    var shouldReloadOnDidLayout = false
    let cellHeight: CGFloat = 48.0
    var isCreator = false
    var gameSectionType : GameSectionType?
    var needSortingToSave = false
    var shouldShowTeamFormation = false
    var shouldAutoShuffle = false
    var isAnythingChange = false
    var clouserUpdateGameDetail:(()->())?
    var savedetails :Bool = true
    var autoShuffle = false
    var gameStarted = false
    let disposeBag = DisposeBag()

    func setUpTheme() {

     //   AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
     //   vwTeamFormaton.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
     /*   themeService.rx
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (vwTeamSortng.rx.backgroundColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (vwTeamFormaton.rx.borderColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: ((btnSave?.rx.backgroundColor)!))

            .disposed(by: self.disposeBag)*/

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
       // setUpTheme()
      
        
        
       // var t = CGAffineTransform.identity
       
       // t = t.scaledBy(x: -1, y: 2)
       // imgViewSelectTeams.transform = t
      
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        onViewDidLoad()
      //  self.addBottomView()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if shouldReloadOnDidLayout {
            shouldReloadOnDidLayout = false
            tableViewTeamB?.reloadDataWithCompletion { [weak self] in
                self?.tableDidReload()
            }
        }
        
        if shouldShowTeamFormation{
            shouldShowTeamFormation = !shouldShowTeamFormation
          //  self.actionTeamFormation((Any).self)
        }
        
      /*  if shouldAutoShuffle{
            shouldAutoShuffle = false
            getRandomPlayers()
        }*/
    }
    
    func onViewDidLoad() {
        
        let darkteamImage = L102Language.isRTL ? UIImage(named: "ic_team")?.withHorizontallyFlippedOrientation() : UIImage(named: "ic_team")
        let darkformationImage = L102Language.isRTL ? UIImage(named: "ic_formation")?.withHorizontallyFlippedOrientation() : UIImage(named: "ic_formation")
        
        let lightteamImage = L102Language.isRTL ? UIImage(named: "ic_teams_bg")?.withHorizontallyFlippedOrientation() : UIImage(named: "ic_teams_bg")
        let lightformationImage = L102Language.isRTL ? UIImage(named: "ic_formation_bg")?.withHorizontallyFlippedOrientation() : UIImage(named: "ic_formation_bg")
        
        imgViewSelectTeams.image = AppMode.isDarkMode ? darkteamImage : lightteamImage//L102Language.isRTL ? UIImage(named: "ic_teams_bgAr") : UIImage(named: "ic_teams_bg")
        imgViewTeamFormattion.image = AppMode.isDarkMode ? darkformationImage : lightformationImage//L102Language.isRTL ? UIImage(named: "ic_formation_bgAr") : UIImage(named: "ic_formation_bg")
        
        if L102Language.isRTL{
            btnBack11?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        self.needSortingToSave = ^gameDetails?.data?.teamOne?.players?.isEmpty
        
        self.teamAShirtBackground.backgroundColor = teamAColor.colorObj().withAlphaComponent(0.2)
        self.teamBShirtBackGround.backgroundColor = teamBColor.colorObj().withAlphaComponent(0.2)
        
        configureDataSourceTeamA()
        configureDataSourceTeamB()
        isCreator = ^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetails?.data?.createdById
        
        if let type = gameSectionType {
            isCreator = (^UserSingleton.shared.loggedInUser?.data?._id == ^self.gameDetails?.data?.createdById && type != .Played)
        }
        
        if !isCreator{
            heightViewShuffle.constant = 0.0
            btnAutoShuffle.isHidden = true
            lblShuffleInfo.isHidden = true
        }
        
        subViewMatchDetails?.isHidden = isCreator
      //  btnSave?.contentEdgeInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: UIScreen.main.safeAreaHeightBottom, right: 0.0)
        if !isCreator {
            lblGameName?.text = gameDetails?.data?.title
            lblLocationName?.text = gameDetails?.data?.address
            btnSave?.isHidden = true
            
            btnSaveHeight?.constant = 0
            let date = gameDetails?.data?.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            
            if L102Language.isRTL {
                lblDateAndTime?.text = ^date  +  " · "  + "\u{200E}" + ^gameDetails?.data?.time
                
            } else {
                lblDateAndTime?.text = ^date  +  " · "   + ^gameDetails?.data?.time
            }
        }
        else {
            if gameStarted{
                btnSave?.isHidden = true
                btnSaveHeight?.constant = 0
                btnAutoShuffle?.isUserInteractionEnabled = false
            }else{
                
                btnSaveHeight?.constant = 56//45 + UIScreen.main.safeAreaHeightBottom
            }
        }
            getRandomPlayers()
            
        /* else if let teamColorA = TeamColor(rawValue: ^gameDetails?.data?.teamOne?.color), let teamColorB = TeamColor(rawValue: ^gameDetails?.data?.teamTwo?.color) {
            setTeamA(color: teamColorA, name: ^gameDetails?.data?.teamOne?.name)
            setTeamB(color: teamColorB, name: ^gameDetails?.data?.teamTwo?.name)
            setScreenTitle(count: (^gameDetails?.data?.teamOne?.players?.count + ^gameDetails?.data?.teamTwo?.players?.count))
            shouldReloadOnDidLayout = true
        }*/
    }
    
    func setScreenTitle(count: Int) {
        lblScreenTitle?.text = "Team Sorting".localized + " \(count) " + "Players".localized
    }
    
    //MARK:- Table View Configure Function
    func configureDataSourceTeamA() {
        dataSourceTeamA = TableViewDataSource(items: gameDetails?.data?.teamOne?.players, tableView: tableViewTeamA, cellIdentifier: CellIdentifiers.TeamAPlayerCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            (cell as? TeamAPlayerCell)?.player = item as? JoinedPeople
            (cell as? TeamAPlayerCell)?.teamColor = self.teamAColor
            (cell as? TeamAPlayerCell)?.backgroundColor = (^indexpath?.row % 2 == 0) ? UIColor.init(hex: 0x3B3B3B).withAlphaComponent(0.5) : .clear
            
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            
            self?.tappedOnTeamAPlayer(indexPath: indexPath)
            
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        dataSourceTeamA?.cellHeight = cellHeight
        tableViewTeamA?.delegate   = dataSourceTeamA
        tableViewTeamA?.dataSource = dataSourceTeamA
    }
    
    func configureDataSourceTeamB() {
        dataSourceTeamB = TableViewDataSource(items: gameDetails?.data?.teamTwo?.players, tableView: tableViewTeamB, cellIdentifier: CellIdentifiers.TeamBPlayerCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            (cell as? TeamBPlayerCell)?.player = item as? JoinedPeople
            (cell as? TeamBPlayerCell)?.teamColor = self.teamBColor
            (cell as? TeamBPlayerCell)?.backgroundColor = (^indexpath?.row % 2 == 0) ? UIColor.init(hex: 0x3B3B3B).withAlphaComponent(0.5) : .clear
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            self?.tappedOnTeamBPlayer(indexPath: indexPath)
            
            }, willDisplayCell: { (indexPath,cell,item) in
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        dataSourceTeamB?.cellHeight = cellHeight
        tableViewTeamB?.delegate   = dataSourceTeamB
        tableViewTeamB?.dataSource = dataSourceTeamB
    }
    
    func tappedOnTeamAPlayer(indexPath: IndexPath) {
        guard isCreator, ^dataSourceTeamA?.items?.count > 1 else {
            return
        }
        if let item  = dataSourceTeamA?.items?.remove(at: indexPath.row) {
            needSortingToSave = true
            dataSourceTeamB?.items?.insert(item, at: 0)
            tableViewTeamA?.reloadData()
            tableViewTeamB?.reloadDataWithCompletion { [weak self] in
                self?.tableDidReload()
            }
        }
    }
    
    func tappedOnTeamBPlayer(indexPath: IndexPath) {
        guard isCreator, ^dataSourceTeamB?.items?.count > 1 else {
            return
        }
        if let item  = dataSourceTeamB?.items?.remove(at: indexPath.row) {
            needSortingToSave = true
            self.isAnythingChange = true
            dataSourceTeamA?.items?.insert(item, at: 0)
            tableViewTeamA?.reloadData()
            tableViewTeamB?.reloadDataWithCompletion { [weak self] in
                self?.tableDidReload()
            }
        }
    }
    
    func tableDidReload() {
        let countA = ^dataSourceTeamA?.items?.count
        let countB = ^dataSourceTeamB?.items?.count
        
        let contentHeight: CGFloat = ((countA > countB) ? CGFloat(countA)*cellHeight : CGFloat(countB)*cellHeight) + 8.0
        
        tableHeightA?.constant = contentHeight
        tableHeightB?.constant = contentHeight
        self.view.layoutIfNeeded()
    }
    
    @IBAction func editTeamB(_ sender: Any) {
        guard isCreator else {
            return
        }
        if gameStarted == false{
            let editTeamVC: EditTeamViewController = EditTeamViewController.instance(isTeamB: true, currentColor: teamBColor, otherTeamColor: teamAColor, teamName: ^lblTeamB?.text)
            editTeamVC.delegate = self
            self.pushVC(editTeamVC)
        }
    }
    
    @IBAction func editTeamA(_ sender: Any) {
        guard isCreator else {
            return
        }
        if gameStarted == false{
            let editTeamVC: EditTeamViewController = EditTeamViewController.instance(isTeamB: false, currentColor: teamAColor, otherTeamColor: teamBColor, teamName: ^lblTeamA?.text)
            editTeamVC.delegate = self
            self.pushVC(editTeamVC)
        }
    }
    
    @IBAction func saveBtnAction(_ sender: Any) {
       // self.view.bringSubviewToFront(notificationRequestPopup)
        notificationRequestPopup.isHidden = false
    }
    
    @IBAction func shuffleBtnAction(_ sender: UIButton) {
        if gameStarted == false{
            savedetails = false
            autoShuffle = true
            sender.isUserInteractionEnabled = false
            getRandomPlayers()
            sender.isUserInteractionEnabled = true
        }
    }
    
    @IBAction func yesBtnAction(_ sender: Any) {
        notificationRequestPopup.isHidden = true
        apiSaveTeam(sendPush: true)
    }
    
    @IBAction func noBtnAction(_ sender: Any) {
        notificationRequestPopup.isHidden = true
        apiSaveTeam(sendPush: false)
    }
    
    @IBAction func dismissPopup(_ sender: Any) {
        notificationRequestPopup.isHidden = true
    }
    
    @IBAction func actionTeamFormation(_ sender: Any?) {
        
        if isCreator{
            if needSortingToSave == true && isAnythingChange {
                Alerts.shared.show(alert:Alert.alert.getLocalised(), message: "sort.saveTeam".localized, type: .info)
            }
            else{
                self.apiGetSavedTeamResponse()
            }
        }
        else{
            if ^gameDetails?.data?.formationSetup{
                self.apiGetSavedTeamResponse()
            }
            else{
                Alerts.shared.show(alert:Alert.alert.getLocalised(), message: "Team not setup yet.".localized, type: .info)
            }
        }
    }
    
    @IBAction func backClicked11(_ sender: UIButton) {
        self.popVC()
    }
    
}

extension TeamSortingViewController: EditTeamDelegate {
    func didEditTeam(color: TeamColor, name: String, isTeamB: Bool) {
        //needSortingToSave = true
        
        if isTeamB {
            setTeamB(color: color, name: name)
            
        } else {
            setTeamA(color: color, name: name)
        }
        
        self.tableViewTeamA?.reloadData()
        self.tableViewTeamB?.reloadData()
        
        self.apiSaveOnDelegateTeam(sendPush: false)
    }
    
    func setTeamA(color: TeamColor, name: String) {
        lblTeamA?.text = name
        lblTeamA?.textColor = color.colorObj()
        imgTeamAJersey?.image = color.imageObj()
        teamAColor = color
        self.teamAShirtBackground.backgroundColor = color.colorObj().withAlphaComponent(0.2)
        tableViewTeamA?.reloadData()
        
        
    }
    
    func setTeamB(color: TeamColor, name: String) {
        lblTeamB?.text = name
        lblTeamB?.textColor = color.colorObj()
        imgTeamBJersey?.image = color.imageObj()
        self.teamBShirtBackGround.backgroundColor = color.colorObj().withAlphaComponent(0.2)
        teamBColor = color
    }
    
    func getTeamJson(jsonObj: AnyObject) -> String {
        guard let data = try? JSONSerialization.data(withJSONObject: jsonObj, options: []) else {
            return ""
        }
        return ^String(data: data, encoding: String.Encoding.utf8)
    }
}

extension TeamSortingViewController {
    
    func getRandomPlayers() {
        guard let gameId = self.gameDetails?.data?._id else {return}
        
        let creator = self.gameDetails?.data?.isCreator
        let countt = self.gameDetails?.data?.counts?.teamOne

        if ^creator && ^countt == 0{
            savedetails = false
        }
      
        APIManager.shared.request(with: GameEndPoint.randomPlayers(gameId: gameId, savedDetails: String(savedetails)), completion: { [weak self] (response) in
            self?.needSortingToSave = true
            self?.isAnythingChange = true
            self?.handleRandomPlayersResponse(response: response)
            }, loader: true)
    }
    
    func handleRandomPlayersResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let sortingData: TeamSortingData = data as? TeamSortingData else { return }
            
            if autoShuffle == false {
                if let teamColorA = TeamColor(rawValue: sortingData.teamOne?.color ?? 1), let teamColorB = TeamColor(rawValue: sortingData.teamTwo?.color ?? 1) {
                    setTeamA(color: teamColorA, name: sortingData.teamOne?.name ?? "")
                    setTeamB(color: teamColorB, name: sortingData.teamTwo?.name ?? "")
                    shouldReloadOnDidLayout = true
                }
            }else{
                autoShuffle = false
            }
            
            dataSourceTeamA?.items = sortingData.teamOne?.players
            tableViewTeamA?.reloadData()
            dataSourceTeamB?.items = sortingData.teamTwo?.players
            tableViewTeamB?.reloadDataWithCompletion { [weak self] in
                self?.tableDidReload()
            }
            setScreenTitle(count: (^sortingData.teamOne?.players?.count + ^sortingData.teamTwo?.players?.count))

        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func apiSaveTeam(sendPush: Bool) {
        
        guard let gameId = self.gameDetails?.data?._id else {return}
        
        let teamAPlayers = (dataSourceTeamA?.items as? [JoinedPeople])?.map() {/$0._id} ?? [String]()
        let teamA = TeamSaveRequestData(name: ^lblTeamA?.text, color: teamAColor.rawValue, players: teamAPlayers, playerModel : nil, gameDetail: nil).toJSON()
        
        
        let teamBPlayers = (dataSourceTeamB?.items as? [JoinedPeople])?.map() {/$0._id} ?? [String]()
        let teamB = TeamSaveRequestData(name: ^lblTeamB?.text, color: teamBColor.rawValue, players: teamBPlayers, playerModel : nil, gameDetail: nil).toJSON()
        
        APIManager.shared.request(with: GameEndPoint.saveSortedTeam(gameId: gameId, teamOne: getTeamJson(jsonObj: teamA as AnyObject), teamTwo: getTeamJson(jsonObj: teamB as AnyObject), isPush: sendPush ? "true" : "false"), completion: { [weak self] (response) in
            self?.needSortingToSave = false
             self?.isAnythingChange = false
            self?.handleTeamSaveResponse(response: response)
            }, loader: true)
        
    }
    
    func handleTeamSaveResponse(response: Response) {
        switch response {
        case .success(_):
            
            // Changes by sachet
            guard let gameDetailsObj = gameDetails?.data else {return}
            var check : Bool = true
            if gameDetailsObj.teamOne?.players?.count == (dataSourceTeamA?.items as? [JoinedPeople])?.count || gameDetailsObj.teamTwo?.players?.count == (dataSourceTeamB?.items as? [JoinedPeople])?.count {
                for i in 0 ... ^gameDetailsObj.teamOne?.players?.count - 1{
                    if gameDetailsObj.teamOne?.players?[i]._id != (dataSourceTeamA?.items?[i] as? JoinedPeople)?._id{
                        check = true
                        break
                    }else{
                        check = false
                    }
                }
            }else{
                check = true
            }

            if check{
                gameDetailsObj.teamOne?.name = lblTeamA?.text
                gameDetailsObj.teamOne?.color = teamAColor.rawValue
                gameDetailsObj.teamOne?.players = (dataSourceTeamA?.items as? [JoinedPeople])
                
                gameDetailsObj.teamTwo?.name = lblTeamB?.text
                gameDetailsObj.teamTwo?.color = teamBColor.rawValue
                gameDetailsObj.teamTwo?.players = (dataSourceTeamB?.items as? [JoinedPeople])
                gameDetailsObj.formationTwo = false
                gameDetailsObj.formationOne = false
            }

            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Team changes save successfully.".localized, type: .info)
            self.clouserUpdateGameDetail?()
            self.popVC()
         //   actionTeamFormation(nil)
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    
    
    func handleTeamResponse(response: Response) {
        switch response {
        case .success(_):
            guard let gameDetailsObj = gameDetails?.data else {return}
            gameDetailsObj.teamOne?.name = lblTeamA?.text
            gameDetailsObj.teamOne?.color = teamAColor.rawValue
           // gameDetailsObj.teamOne?.players = (dataSourceTeamA?.items as? [JoinedPeople])
           // gameDetailsObj.formationTwo = false
           // gameDetailsObj.formationOne = false
            gameDetailsObj.teamTwo?.name = lblTeamB?.text
            gameDetailsObj.teamTwo?.color = teamBColor.rawValue
           // gameDetailsObj.teamTwo?.players = (dataSourceTeamB?.items as? [JoinedPeople])
            
            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "Team changes save successfully.".localized, type: .info)
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    
    
    
    
    
    func apiGetSavedTeamResponse(){
        
        guard let gameId = self.gameDetails?.data?._id else {return}
        
        APIManager.shared.request(with: GameEndPoint.getTeamFormation(gameId: gameId), completion: { [weak self] (response) in
            
            switch response {
            case .success(let data):
                
                guard let dataResponse = data as? TeamFormation else{return}
                self?.popVC()
              //  self?.openTeamFormation(response: dataResponse.data)
                
            case .failure(let errorMsg, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
            
            }, loader: true)
    }
    
    func openTeamFormation(response:FormationData?){
        guard let teamFormationVC = R.storyboard.teamSorting.teamFormationViewController() else {return}
        
        let teamAPlayersIds = (dataSourceTeamA?.items as? [JoinedPeople])?.map() {/$0._id} ?? [String]()
        let teamAPlayers = (dataSourceTeamA?.items as? [JoinedPeople])
        
        let teamA = TeamSaveRequestData(name: ^lblTeamA?.text, color: teamAColor.rawValue, players: teamAPlayersIds, playerModel: teamAPlayers, gameDetail: self.gameDetails)
        
        let teamBPlayersIds = (dataSourceTeamB?.items as? [JoinedPeople])?.map() {/$0._id} ?? [String]()
        let teamBPlayers = (dataSourceTeamB?.items as? [JoinedPeople])
        
        let teamB = TeamSaveRequestData(name: ^lblTeamB?.text, color: teamBColor.rawValue, players: teamBPlayersIds, playerModel: teamBPlayers, gameDetail: self.gameDetails)
        
        // add check here
        
//        if !(/gameDetails?.data?.teamSetup){
//            teamFormationVC.teamAPlayers = teamA.playerModel
//            teamFormationVC.teamBPlayers = teamB.playerModel
//        }
//        else{
            if ^gameDetails?.data?.formationOne && !(^response?.formationOne?.players?.isEmpty){
                teamFormationVC.teamAPlayers = response?.formationOne?.players
            }
            else{
                teamFormationVC.teamAPlayers = teamA.playerModel
                
                //teamAPlayers
                    //teamA.playerModel
            }
            if ^gameDetails?.data?.formationTwo && !(^response?.formationTwo?.players?.isEmpty){
                teamFormationVC.teamBPlayers = response?.formationTwo?.players
            }
            else{
                teamFormationVC.teamBPlayers = teamB.playerModel
                //teamBPlayers
                    
                    //teamB.playerModel
            }
//        }
        
        teamFormationVC.gameDetails  = gameDetails
        teamFormationVC.savedTeamFormation = response
        teamFormationVC.teamColorA = teamAColor
        teamFormationVC.teamColorB = teamBColor
        
        teamColors.teamA = teamAColor
        teamColors.teamB = teamBColor
        
        teamFormationVC.teamAName = lblTeamA?.text
        teamFormationVC.teamBName = lblTeamB?.text
        teamFormationVC.alreadySavedTeamA = ^gameDetails?.data?.formationOne
        teamFormationVC.alreadySavedTeamB = ^gameDetails?.data?.formationTwo
        teamFormationVC.isGameOrganiser = isCreator
        
        print("gameDetails?.data?.teamTwo?.players?.count=====\(gameDetails?.data?.teamTwo?.players?.count)")
        
        teamFormationVC.totalPlayerCount = ^gameDetails?.data?.teamOne?.players?.count + ^gameDetails?.data?.teamTwo?.players?.count
        
        //        lblTeamA?.text = name
        //        lblTeamA?.textColor = color.colorObj()
        //        imgTeamAJersey?.image = color.imageObj()
        //        teamAColor = color
        
        self.pushVC(teamFormationVC)
    }
    
}





extension TeamSortingViewController{
    
    func apiSaveOnDelegateTeam(sendPush: Bool) {
        
        guard let gameId = self.gameDetails?.data?._id else {return}
        
       // let teamAPlayers = (dataSourceTeamA?.items as? [JoinedPeople])?.map() {/$0._id} ?? [String]()
        
        let teamAPlayers =  [String]()
        let teamA = TeamSaveRequestData(name: ^lblTeamA?.text, color: teamAColor.rawValue, players: teamAPlayers, playerModel : nil, gameDetail: nil).toJSON()
        
        let teamBPlayers =  [String]()
        let teamB = TeamSaveRequestData(name: ^lblTeamB?.text, color: teamBColor.rawValue, players: teamBPlayers, playerModel : nil, gameDetail: nil).toJSON()
        
        APIManager.shared.request(with: GameEndPoint.saveSortedTeam(gameId: gameId, teamOne: getTeamJson(jsonObj: teamA as AnyObject), teamTwo: getTeamJson(jsonObj: teamB as AnyObject), isPush: sendPush ? "true" : "false"), completion: { [weak self] (response) in
            self?.handleTeamResponse(response: response)
          //  self?.handleTeamSaveResponse(response: response)
//            self?.needSortingToSave = false
            }, loader: true)
        
    }
    
    
}

