//
//  TeamStatusResultsViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol TeamStatusResultsDelegate {
    
    func updateTeamStatus()
}

var observerAccept: NSObjectProtocol?
var observerReject: NSObjectProtocol?
var selectedRequestedPlayers1 = [String]()

class TeamStatusResultsViewController: BaseViewController , TeamStatusTableDelegate, InvitationRejectPopupDelegate {
    
    @IBOutlet var viewCountHeaderView: UIView!
    @IBOutlet weak var lblJoinedCountOfTableHeader: UILabel!
    @IBOutlet weak var lblCountTitleOfTableHeader: UILabel!
    @IBOutlet weak var stackViewDeclinePlayer: UIStackView!
    @IBOutlet weak var stackViewDeclineHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblPlayerPosition: AnimatableLabel!
    @IBOutlet weak var btnFilter: UIButton!
    //MARK:-Outlets
    @IBOutlet weak var tblViewteamStatusResults: UITableView!
    @IBOutlet weak var buttonRemovePlayers: AnimatableButton!
    @IBOutlet weak var buttonAcceptAll: AnimatableButton!
    @IBOutlet weak var buttonSelectAll: UIButton!
    @IBOutlet weak var constraintStackHeight: NSLayoutConstraint!
    @IBOutlet weak var viewCaptainSelect: UIView!
    @IBOutlet weak var viewDisableCaptainBG: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    @IBOutlet weak var lblSelectCaptainTxt: UILabel!
    
    @IBOutlet weak var btnDeclined: UIButton!
    @IBOutlet weak var btnAccepted: UIButton!
    
    
    @IBOutlet weak var btnRquestedAllCheckbox: AnimatableButton!
    @IBOutlet weak var lblSelectAllTxt: UILabel!
    
    //MARK:-Properties
    var joinedTeamModel : (isJoined :  Bool? , joinedTeamModel : [PeopleData]?,model:GameDetailData?,pendingPaymentJoined:[PeopleData]?)
    var requestsTeamModel  : (isRequests : Bool? , requestTeamModel : [PeopleData]?)
    var standByModel  : (isStandBy : Bool? , standByModel : [PeopleData]?)
    
    var teamStatusDataSource : TableViewDataSource?
    var arrTeamStatus = [PeopleData]()
    var delegate : TeamStatusResultsDelegate?
    
    var selectedJoinedPlayers = [String]()
    var selectedRequestedPlayers = [String]()
    var selectedStandByPlayers = [String]()
    
    var isPaymentPending = false
    var isJoinedAllSelected = false
    var isRequestedAllSelected = false
    var isStandByAllSelected = false
    var gameData : GameDetailData?
    var currentPage = ""
    let disposeBag = DisposeBag()
    var selectedFilterByPosition:LanguageHandlerString?{
        didSet{
            blockFilterApplied?(selectedFilterByPosition)
        }
    }
    var blockFilterApplied:((LanguageHandlerString?)->())? = nil
    var type : CaptainRequests = .request
    var isPagination = false
    var gamePlayerData : GamePlayerDetailData?
    var arrTeamResulttStatus = [PeopleData]()
    var addRemovetext = "Please select player for add or remove".localized
    var clouserShowAcceptReject:((Bool)->())?
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        //        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        //        segmentControllerHome.backg
        buttonRemovePlayers.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , forState: .normal)
        buttonAcceptAll.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        buttonSelectAll.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            //        .bind({ $0.discoverCreateGameBackgoundColor }, to: (btnGames.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }


    //MARK:-Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        //        setUpTheme()
       // self.view.backgroundColor = UIColor.black
        btnFilter?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_switch_filter_dark") : #imageLiteral(resourceName: "ic_switch_filter") , for: .normal)
        configureTamStatusResultsTable(arr : arrTeamStatus)
        buttonSelectAll?.setTitle("selectAll".localized, for: .normal)
        lblNoDataTxt?.text = "No Results Found".localized
        lblSelectAllTxt?.text = "selectAll".localized
        if L102Language.isRTL{
            lblSelectCaptainTxt?.text = "Select Captains".localized //"(2)" + "Select Captains".localized
        }else{
            lblSelectCaptainTxt?.text = "Select Captains".localized // + "(2)"
        }
        
        btnDeclined?.setTitle("decline".localized, for: .normal)
        btnAccepted?.setTitle("AcceptCap".localized, for: .normal)

        
        constraintStackHeight?.constant = 0
        //     self.tblViewteamStatusResults.frame = CGRectMake(viewCountHeaderView.frame.x, viewCountHeaderView.frame.y, viewCountHeaderView.frame.width , 50);
        
        tblViewteamStatusResults?.tableHeaderView = viewCountHeaderView
        
        if(self.requestsTeamModel.isRequests != true) {
            tblViewteamStatusResults?.tableHeaderView?.frame.size = CGSize(width:viewCountHeaderView.frame.width, height: CGFloat(50))
        }else{
//            tblViewteamStatusResults.tableHeaderView?.frame.size = CGSize(width:viewCountHeaderView.frame.width, height: CGFloat(107))
        }
        
        
        //    tblViewteamStatusResults.sectionHeaderHeight =  50
        
        
        if let observer = observerAccept {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerAccept = NotificationCenter.default.addObserver(forName: .notifyAcceptNotification, object: nil, queue: .main) { [self] notification in
            if (^gameData?.tryOut){
                
                let title = L102Language.isRTL ? "هل أنت متأكد من قبول \(selectedRequestedPlayers1.count) طلبات انضمام لتجربة الأداء؟" : L102Language.isSpanish ? "Está seguro de que desea aceptar \(selectedRequestedPlayers1.count) para la prueba?" : "Are you sure you want to Accept \(selectedRequestedPlayers1.count) to the tryout?"
                Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                    self?.selectedRequestedPlayers = selectedRequestedPlayers1
                    self?.apiAcceptRequests()
                }
                
            }else{
                if selectedRequestedPlayers1.count > 0 {
                    let title = L102Language.isRTL ? "هل أنت متأكد من قبول \(selectedRequestedPlayers1.count) طلبات للانضمام للتمرين ؟" : L102Language.isSpanish ? "¿Estás seguro de que quieres aceptar \(selectedRequestedPlayers1.count) las solicitudes de ingreso al juego?" : "Are you sure you want to accept \(selectedRequestedPlayers1.count) game join requests?"
                    Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                        self?.selectedRequestedPlayers = selectedRequestedPlayers1
                        self?.apiAcceptRequests()
                    }
                }else{
                    Alerts.shared.showAlert(alert: addRemovetext, message: "", buttonTitles: ["alertTitle.ok".localized], viewController: self)
                }
            }
        }
        
        if let observer = observerReject {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerReject = NotificationCenter.default.addObserver(forName: .notifyRejectUpdateNotification, object: nil, queue: .main) { [self] notification in
            if selectedRequestedPlayers1.count > 0 {
                
                let title = L102Language.isRTL ? "هل انت متأكد من رفض \(selectedRequestedPlayers1.count) طلبات إنضمام ؟" : L102Language.isSpanish ? "¿Estás seguro de que quieres rechazar \(selectedRequestedPlayers1.count) solicitudes de unión?" : "Are you sure you want to reject \(selectedRequestedPlayers1.count) join requests ?"
                
                Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                    self?.selectedRequestedPlayers = selectedRequestedPlayers1
                    self?.apiRejectRequestsPlayers()
                }
            }else{
                Alerts.shared.showAlert(alert: addRemovetext, message: "", buttonTitles: ["alertTitle.ok".localized], viewController: self)
            }
        }
        
    }
    
    func dataUpdated(){
        viewCaptainSelect?.isHidden = true
        if ^joinedTeamModel.isJoined{
            
            lblCountTitleOfTableHeader?.text = isPaymentPending ? "Players".localized : "Joined".localized
            
            if isPaymentPending == true{
                lblJoinedCountOfTableHeader?.text = "\(gameData?.counts?.paymentPending ?? 0)" //^joinedTeamModel.model?.counts?.joined?.toString//^joinedTeamModel.joinedTeamModel?.count.toString
                arrTeamResulttStatus = self.joinedTeamModel.joinedTeamModel ?? []
                if gameData?.nextPage?.paymentPending?.count ?? 0 > 0 {
                    
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        
                        if self?.isPagination == false{
                            self?.apiGetAllPaginationDetail(type: "paymentPending", array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.paymentPending))
                            
                        }else{
                            self?.apiGetAllPaginationDetail(type: "paymentPending", array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                        }
                    }
                }
            }else{
                
                if gameData?.captainVsCaptain == false{
                   if gameData?.tryOut == true{
                       self.viewCaptainSelect?.isHidden = true
                    }else{
                        self.viewCaptainSelect?.isHidden = false
                    }
                }else{
                    viewCaptainSelect?.isHidden = true
                }
                
                lblJoinedCountOfTableHeader?.text = /*^joinedTeamModel.joinedTeamModel?.count.toString*/ ^joinedTeamModel.model?.counts?.joined?.toString + "/" + "\(gameData?.playersNeeded ?? 0)"
                arrTeamResulttStatus = self.joinedTeamModel.joinedTeamModel ?? []
                if gameData?.nextPage?.joined?.count ?? 0 > 0 {
                    
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        
                        if self?.isPagination == false{
                            self?.apiGetAllPaginationDetail(type: "joined", array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.joined))
                            
                        }else{
                            self?.apiGetAllPaginationDetail(type: "joined", array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                        }
                    }
                }
            }
                    
        }else if ^(requestsTeamModel.isRequests){
            
            lblCountTitleOfTableHeader?.text = "Requests".localized
            
            if type == .captainrequest {
                lblJoinedCountOfTableHeader?.text = ^joinedTeamModel.model?.counts?.captainRequests?.toString//^gameData?.captainRequests?.count.toString
                
                
                if gameData?.nextPage?.captainRequests?.count ?? 0 > 0 {
                    
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        
                        if self?.isPagination == false{
                            self?.apiGetAllPaginationDetail(type: "captainRequests", array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.captainRequests))
                            
                        }else{
                            self?.apiGetAllPaginationDetail(type: "captainRequests", array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                        }
                    }
                }
                                
            }else{
                lblJoinedCountOfTableHeader?.text = self.gameData?.counts?.requested?.toString//^joinedTeamModel.model?.counts?.requested?.toString //^requestsTeamModel.requestTeamModel?.count.toString
                
                if gameData?.nextPage?.requested?.count ?? 0 > 0 {
                    
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    footerRefreshView.textLabel.textColor = .clear
                    footerRefreshView.spinner.color = .clear
                    tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        
                        if self?.isPagination == false{
                            self?.apiGetAllPaginationDetail(type: "requested", array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.requested))
                            
                        }else{
                            self?.apiGetAllPaginationDetail(type: "requested", array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                        }
                    }
                }
                
                
            }
            
        }else if ^(standByModel.isStandBy){
            
            lblCountTitleOfTableHeader?.text = "Players".localized
            lblJoinedCountOfTableHeader?.text = self.gameData?.counts?.standBy?.toString//^joinedTeamModel.model?.counts?.standBy?.toString//^standByModel.standByModel?.count.toString
            
            if gameData?.nextPage?.standBy?.count ?? 0 > 0 {
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    
                    if self?.isPagination == false{
                        self?.apiGetAllPaginationDetail(type: "standBy", array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.standBy))
                        
                    }else{
                        self?.apiGetAllPaginationDetail(type: "standBy", array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                    }
                }
            }
            
        }else{
            lblCountTitleOfTableHeader?.text = "Players".localized
            
            
            if gameData?.nextPage?.paymentPending?.count ?? 0 > 0 {
                
                let footerRefreshView = Utility.GetRefreshFooterView()
                tblViewteamStatusResults?.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    
                    if self?.isPagination == false{
                        self?.apiGetAllPaginationDetail(type: "paymentPending", array: ^self?.convertArrayIntoJson(array: self?.gameData?.nextPage?.paymentPending))
                        
                    }else{
                        self?.apiGetAllPaginationDetail(type: "paymentPending", array: ^self?.convertArrayIntoJson(array: self?.gamePlayerData?.nextPage))
                    }
                }
            }
            
        }
        
      //  viewCaptainSelect.isHidden = ^joinedTeamModel.model?.captainVsCaptain == false
        
    
        
        if gameData?.captainSet == true{
            // viewCaptainSelect.backgroundColor = UIColor.black.withAlphaComponent(0.45)
            viewCaptainSelect?.isUserInteractionEnabled = true //false
           // viewDisableCaptainBG.isHidden = false
            //viewDisableCaptainBG.isUserInteractionEnabled = false
        }
        
    }
    
    //MARK: - APi's Get player Detail Of A Game
    func apiGetAllPaginationDetail(type:String,array:Any?) {
      //  ^convertArrayIntoJson(array: gameData?.nextPage?.invited)
        APIManager.shared.request(with: GameEndPoint.getGameJoinedDetails(gameId: gameData?._id,type: type,ids:array) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameJoinedlistDetailModel else {return}
                self?.isPagination = false
                if let list = response.data?.list{
                    if type == "joined" {
                        if let arr = self?.joinedTeamModel.joinedTeamModel{
                            self?.joinedTeamModel.joinedTeamModel = arr + list
                            
                            self?.teamStatusDataSource?.items = self?.joinedTeamModel.joinedTeamModel
                            
                           // DispatchQueue.main.async {
                            //    self?.tblViewteamStatusResults.reloadData()
                           // }
                            UIView.performWithoutAnimation {
                                self?.tblViewteamStatusResults?.reloadData()
                            }
                            
                           // self?.tblViewteamStatusResults.setContentOffset(.zero, animated: true)
//                            if self?.joinedTeamModel.joinedTeamModel?.count ?? 0 > 11{
//                                self?.tblViewteamStatusResults.scrollToRow(at: IndexPath(row: 11, section: 0), at: .middle, animated: false)
//                            }
                            
//                            let indexPath = IndexPath(row:(self?.joinedTeamModel.joinedTeamModel?.count ?? 0) - 1, section:0)
//                            self?.tblViewteamStatusResults.insertRows(at: [indexPath], with: .none)
                            
                            
//                            self?.tblViewteamStatusResults.beginUpdates()
//                            self?.tblViewteamStatusResults.insertRows(at: [IndexPath(row: list.count-1, section: 1)], with: .automatic)
//                            self?.tblViewteamStatusResults.endUpdates()
                            
                            
                            
                            
                            //self?.tblViewteamStatusResults.insertRowsAtIndexPaths([indexPath], withRowAnimation:.default)
                            
                          //  self?.tblViewteamStatusResults.reloadData()
                            
                        }
                    }else if type == "captainRequests" || type == "requested"{
                        if let arr = self?.requestsTeamModel.requestTeamModel{
                            self?.requestsTeamModel.requestTeamModel = arr + list
                            
                            self?.teamStatusDataSource?.items = self?.requestsTeamModel.requestTeamModel
                            UIView.performWithoutAnimation {
                                self?.tblViewteamStatusResults?.reloadData()
                            }
                      
                           // self?.tblViewteamStatusResults.setContentOffset(.zero, animated: true)
//                            if self?.requestsTeamModel.requestTeamModel?.count ?? 0 > 11{
//                                self?.tblViewteamStatusResults.scrollToRow(at: IndexPath(row: 11, section: 0), at: .middle, animated: false)
//                            }
                            
//                            self?.tblViewteamStatusResults.reloadData()
                            
                        }
                    }else if type == "standBy"{
                        if let arr = self?.standByModel.standByModel{
                            self?.standByModel.standByModel = arr + list
                            
                            self?.teamStatusDataSource?.items = self?.standByModel.standByModel
                            
                            UIView.performWithoutAnimation {
                                self?.tblViewteamStatusResults?.reloadData()
                            }
                            
                           // self?.tblViewteamStatusResults.setContentOffset(.zero, animated: true)
//                            if self?.standByModel.standByModel?.count ?? 0 > 11{
//                                self?.tblViewteamStatusResults.scrollToRow(at: IndexPath(row: 11, section: 0), at: .middle, animated: false)
//                            }
                            
                            
                           // self?.tblViewteamStatusResults.reloadData()
                            
                        }
                    }else if type == "paymentPending"{
                        if let arr = self?.joinedTeamModel.pendingPaymentJoined{
                            self?.joinedTeamModel.pendingPaymentJoined = arr + list
                            
                            self?.teamStatusDataSource?.items = self?.joinedTeamModel.pendingPaymentJoined
                            
                            UIView.performWithoutAnimation {
                                self?.tblViewteamStatusResults?.reloadData()
                            }
                        }
                    }
                }
                
                if let list = response.data?.nextPage{
                    if list.isEmpty{
                        self?.tblViewteamStatusResults?.switchRefreshFooter(to: .noMoreData)
                    }else{
                        self?.isPagination = true
                        self?.gamePlayerData = response.data
                        self?.tblViewteamStatusResults?.switchRefreshFooter(to: .normal)
                    }
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
    
    //MARK: Configure MyGamesCreated TableView
    func configureTamStatusResultsTable(arr : [PeopleData]?) {
        
        teamStatusDataSource = TableViewDataSource.init(items: arr, tableView: tblViewteamStatusResults, cellIdentifier: CellIdentifiers.TeamStatusTableViewCell.rawValue, configureCellBlock: { [self] (cell, item, indexpath) in
            
            let cell = cell as? TeamStatusTableViewCell
            guard let indexPath = indexpath else {return}
            cell?.indexpath = indexPath
            cell?.delegate = self
            
            
            if(self.joinedTeamModel.isJoined == true) {
                self.currentPage = "JOINED"
                
                self.joinedTeamModel.joinedTeamModel?.count == 0 ? self.setTableViewBgView() : (self.tblViewteamStatusResults?.backgroundView = nil)
                stackViewDeclinePlayer?.isHidden = true
                stackViewDeclineHeightConstraint?.constant = 0
                cell?.isJoined = true
                
                if self.isPaymentPending{
                    cell?.btnChat?.isHidden = true
                    if self.joinedTeamModel.pendingPaymentJoined?.count ?? 0 > 0{
                        if self.joinedTeamModel.model?.tryOut == true {
                            cell?.tryOutValue = true
                        }
                        cell?.item =  self.joinedTeamModel.pendingPaymentJoined?[indexPath.row]
                    }
                }else{
                    if self.joinedTeamModel.model?.tryOut == true{
                        cell?.tryOutValue = true
                    }
                    cell?.item =  self.joinedTeamModel.joinedTeamModel?[indexPath.row]
                    cell?.btnChat?.isHidden = false
                    let position = self.joinedTeamModel.joinedTeamModel?[indexPath.row].playerId?.position?.primary
                    
                    cell?.lblTeamPlayerPosition?.text = L102Language.isRTL ? position?.codeAr : position?.codeEn //positon
                }
                cell?.btnCheckBox?.isHidden = true
                cell?.btnCheckBoxWidthConstraint?.constant = 0
                cell?.imageViewShieldLeadingConstraint?.constant = 0
           
                
                cell?.selectedButton = {[weak self] (indexPath) in
                    guard let self = self else { return }
                    if self.selectedJoinedPlayers.contains((cell?.item?.playerId!._id!)!){
                        cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                        let nArray = self.selectedJoinedPlayers as NSArray
                        let nIndex = nArray.index(of:
                            cell?.item?.playerId?._id)
                        self.selectedJoinedPlayers.remove(at: nIndex)
                        
                    }else{
                        cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                        self.selectedJoinedPlayers.append(cell?.item?.playerId?._id ?? "")
                    }
                    if self.selectedJoinedPlayers.count > 0{
                        
                        UIView.animate(withDuration: 0.2, animations: {
                           // self.buttonCancelInvite.isHidden = false
                             self.constraintStackHeight?.constant = 56
                            self.view.layoutIfNeeded()
                        })
                    }else{
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight?.constant = 0
                            //self.buttonCancelInvite.isHidden = true
                            self.view.layoutIfNeeded()
                        })
                    }
                    
                    if self.selectedJoinedPlayers.count == ^self.teamStatusDataSource?.items?.count{
                        self.buttonRemovePlayers?.setTitle("RemoveAllPlayers".localized, for: .normal)
                        self.isJoinedAllSelected = true
                        self.buttonSelectAll?.setTitle("clearAll".localized, for: .normal)
                    }else{
                        self.buttonRemovePlayers?.setTitle("RemovePlayers".localized, for: .normal)
                        self.isJoinedAllSelected = false
                        self.buttonSelectAll?.setTitle("selectAll".localized, for: .normal)
                    }
                }

                cell?.layoutIfNeeded()
                cell?.setNeedsDisplay()
                
            }  else if(self.requestsTeamModel.isRequests == true) {
                self.currentPage = "REQUESTED"
              
                self.requestsTeamModel.requestTeamModel?.count == 0 ? self.setTableViewBgView() : (self.tblViewteamStatusResults?.backgroundView = nil)
                cell?.isJoined = false
                if self.joinedTeamModel.model?.tryOut == true{
                    cell?.tryOutValue = true
                }
                //cell?.tryOutValue = //self.joinedTeamModel.model?.tryOut ?? false
                cell?.item =  self.requestsTeamModel.requestTeamModel?[indexPath.row]
//                cell?.lblPlayerPosition.isHidden =  self.currentPage != "REQUESTED"
                cell?.btnNewCheckBox?.tag = indexpath?.row ?? 0
                let captainSelected = UserDefaults.standard.value(forKey: "CaptainSelected") as? Bool
                if type == .captainrequest{
                    tblViewteamStatusResults?.tableHeaderView?.frame.size = CGSize(width:viewCountHeaderView.frame.width, height: CGFloat(50))
                    stackViewDeclinePlayer?.isHidden = true
                    stackViewDeclineHeightConstraint?.constant = 0
                    cell?.btnCheckBox?.isHidden = true
                    cell?.btnCheckBoxWidthConstraint?.constant = 0
                    cell?.imageViewShieldLeadingConstraint?.constant = 0
                }else{
                    tblViewteamStatusResults?.tableHeaderView?.frame.size = CGSize(width:viewCountHeaderView.frame.width, height: CGFloat(100))
                    stackViewDeclinePlayer?.isHidden = false
                    stackViewDeclineHeightConstraint.constant = 50
//                    stackViewDeclinePlayer?.isHidden = true
//                    stackViewDeclineHeightConstraint.constant = 0
//                    cell?.btnCheckBox?.isHidden = false
//                    cell?.btnCheckBoxWidthConstraint?.constant = 32
//                    cell?.imageViewShieldLeadingConstraint?.constant = 10
                    cell?.btnCheckBox?.isHidden = true
                    cell?.btnCheckBoxWidthConstraint?.constant = 0
                    cell?.imageViewShieldLeadingConstraint?.constant = 0
                }
                
                
                cell?.btnChat.isHidden = true
                
                
                if self.selectedRequestedPlayers.contains(((item as? PeopleData)?.playerId!._id)!){
                    cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                  //  cell?.btnCheckBox?.setImage(#imageLiteral(resourceName: "CheckboxNewRequested"), for: .normal)
                  //  cell?.btnNewCheckBox?.isSelected = false
                  //  cell?.btnNewCheckBox?.setImage(#imageLiteral(resourceName: "CheckboxNewRequested"), for: .normal)
                }else{
                    cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                   // cell?.btnCheckBox?.setImage(#imageLiteral(resourceName: "checkboxGreenunfill"), for: .normal)
                   // cell?.btnNewCheckBox?.isSelected = true
                 //  cell?.btnNewCheckBox?.setImage(#imageLiteral(resourceName: "checkBoxNewunselect"), for: .normal)
                }
                
                cell?.selectedButton = {[weak self] (indexPath) in
                    guard let self = self else { return }
                    if selectedRequestedPlayers1.contains((cell?.item?.playerId!._id!)!){
                        cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                      //  cell?.btnCheckBox?.setImage(#imageLiteral(resourceName: "checkboxGreenunfill"), for: .normal)
                        cell?.btnNewCheckBox?.isSelected = false
                     //   cell?.btnNewCheckBox?.setImage(#imageLiteral(resourceName: "checkBoxNewunselect"), for: .normal)
                        let nArray = selectedRequestedPlayers1 as NSArray
                        let nIndex = nArray.index(of:
                            cell?.item?.playerId?._id)
                        selectedRequestedPlayers1.remove(at: nIndex)
                        
                    }else{
                        cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                     //   cell?.btnCheckBox?.setImage(#imageLiteral(resourceName: "CheckboxNewRequested"), for: .normal)
                        cell?.btnNewCheckBox?.isSelected = true
                      //  cell?.btnNewCheckBox?.setImage(#imageLiteral(resourceName: "CheckboxNewRequested"), for: .normal)


                        selectedRequestedPlayers1.append(cell?.item?.playerId?._id ?? "")
                    }
                    if selectedRequestedPlayers1.count > 0{
                        
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight?.constant = 56
                            // self.buttonCancelInvite.isHidden = false
                            self.view.layoutIfNeeded()
                        })
                    }else{
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight?.constant = 0
                            //self.buttonCancelInvite.isHidden = true
                            self.view.layoutIfNeeded()
                        })
                    }
                    if selectedRequestedPlayers1.count == ^self.teamStatusDataSource?.items?.count{
                       
                        self.isRequestedAllSelected = true
                        self.buttonSelectAll?.setTitle("clearAll".localized, for: .normal)
                    }else{
                        self.isRequestedAllSelected = false
                        self.buttonSelectAll?.setTitle("selectAll".localized, for: .normal)
                    }
                }
                
                if btnRquestedAllCheckbox.isSelected{
                    cell?.btnDecline?.isHidden = true
                    cell?.btnRequestStatus?.isHidden = true
                    cell?.viewCheckBox?.isHidden = false
                    cell?.btnNewCheckBox?.isHidden = false
                    cell?.btnNewCheckBox?.isSelected = true
                    selectedRequestedPlayers1.append(cell?.item?.playerId?._id ?? "")
                }else{
                    cell?.btnDecline?.isHidden = false
                    cell?.btnRequestStatus?.isHidden = false
                    cell?.viewCheckBox?.isHidden = true
                    cell?.btnNewCheckBox?.isHidden = true
                    cell?.btnNewCheckBox?.isSelected = false
                    selectedRequestedPlayers1.removeAll()
                }
                
         //       teamStatusDataSource?.headerHeight = 100
                
            }else {
                self.currentPage = "STANDBY"
                tblViewteamStatusResults?.tableHeaderView?.frame.size = CGSize(width:viewCountHeaderView.frame.width, height: CGFloat(50))
                stackViewDeclinePlayer?.isHidden = true
                stackViewDeclineHeightConstraint?.constant = 0
                self.standByModel.standByModel?.count == 0 ? self.setTableViewBgView() : (self.tblViewteamStatusResults.backgroundView = nil)
                cell?.isJoined = true
                if self.joinedTeamModel.model?.tryOut == true{
                    cell?.tryOutValue = true
                }
                //cell?.tryOutValue = self.joinedTeamModel.model?.tryOut ?? false
                cell?.item =  self.standByModel.standByModel?[indexPath.row]
                cell?.btnChat?.isHidden = true
                cell?.btnCheckBox?.isHidden = true
                cell?.btnCheckBoxWidthConstraint?.constant = 0
                cell?.imageViewShieldLeadingConstraint?.constant = 0
                cell?.selectedButton = {[weak self] (indexPath) in
                    guard let self = self else { return }
                    if self.selectedStandByPlayers.contains((cell?.item?.playerId!._id!)!){
                        cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                        let nArray = self.selectedStandByPlayers as NSArray
                        let nIndex = nArray.index(of:
                            cell?.item?.playerId?._id)
                        self.selectedStandByPlayers.remove(at: nIndex)
                        
                    }else{
                        cell?.buttonSelection?.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                        self.selectedStandByPlayers.append(cell?.item?.playerId?._id ?? "")
                    }
                    if self.selectedStandByPlayers.count > 0{
                        
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight?.constant = 56
                            // self.buttonCancelInvite.isHidden = false
                            self.view.layoutIfNeeded()
                        })
                    }else{
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight?.constant = 0
                            //self.buttonCancelInvite.isHidden = true
                            self.view.layoutIfNeeded()
                        })
                    }
                    
                    if self.selectedStandByPlayers.count == ^self.teamStatusDataSource?.items?.count{
                        self.buttonRemovePlayers?.setTitle("RemoveAllPlayers".localized, for: .normal)
                        self.isStandByAllSelected = true
                        self.buttonSelectAll?.setTitle("clearAll".localized, for: .normal)
                    }else{
                        self.buttonRemovePlayers?.setTitle("RemovePlayers".localized, for: .normal)
                        self.isStandByAllSelected = false
                        self.buttonSelectAll?.setTitle("selectAll".localized, for: .normal)
                    }
                }
                
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            
            let isJoined = self?.joinedTeamModel.isJoined
            
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            
            if self?.isPaymentPending == true{
                vc.otherUserId = isJoined == true ? self?.joinedTeamModel.pendingPaymentJoined?[indexPath.row].playerId?._id : self?.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id
            }else{
                vc.otherUserId = isJoined == true ? self?.joinedTeamModel.joinedTeamModel?[indexPath.row].playerId?._id : self?.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id
            }
            self?.pushVC(vc)
            
            }, willDisplayCell: { (indexPath,cell,item) in
//                let cell = cell as? TeamStatusTableViewCell
//                cell?.indexpath = indexPath
//                cell?.delegate = self
                
                if self.joinedTeamModel.isJoined == true{
                   /* if self.selectedJoinedPlayers.contains(((item as? PeopleData)?.playerId!._id)!){
                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                    }else{
                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                    }
                    
                    if self.selectedJoinedPlayers.count > 0{
                        
                        UIView.animate(withDuration: 0.2, animations: {
                            // self.buttonCancelInvite.isHidden = false
                            self.constraintStackHeight.constant = 56
                            self.view.layoutIfNeeded()
                        })
                    }else{
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight.constant = 0
                            //self.buttonCancelInvite.isHidden = true
                            self.view.layoutIfNeeded()
                        })
                    }
                    
                    if self.selectedJoinedPlayers.count == ^self.teamStatusDataSource?.items?.count{
                        self.buttonRemovePlayers.setTitle("RemoveAllPlayers".localized, for: .normal)
                        self.isJoinedAllSelected = true
                        self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
                    }else{
                        self.buttonRemovePlayers.setTitle("RemovePlayers".localized, for: .normal)
                        self.isJoinedAllSelected = false
                        self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
                    }*/
                    
                }else if self.requestsTeamModel.isRequests == true{
                   /* let cell = cell as? TeamStatusTableViewCell
                    cell?.indexpath = indexPath
                    cell?.delegate = self
                    if self.selectedRequestedPlayers.contains(((item as? PeopleData)?.playerId!._id)!){
                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                        cell?.btnCheckBox.setImage(#imageLiteral(resourceName: "CheckboxNewRequested"), for: .normal)
                    }else{
                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                        cell?.btnCheckBox.setImage(#imageLiteral(resourceName: "checkboxGreenunfill"), for: .normal)
                    }
                    
                    if self.selectedRequestedPlayers.count > 0{
                        
                        UIView.animate(withDuration: 0.2, animations: {
                            // self.buttonCancelInvite.isHidden = false
                            self.constraintStackHeight.constant = 56
                            self.view.layoutIfNeeded()
                        })
                    }else{
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight.constant = 0
                            //self.buttonCancelInvite.isHidden = true
                            self.view.layoutIfNeeded()
                        })
                    }
                    
                    if self.selectedRequestedPlayers.count == ^self.teamStatusDataSource?.items?.count{
                        
                        self.isRequestedAllSelected = true
                        self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
                    }else{
                        self.isRequestedAllSelected = false
                        self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
                    }*/
                    
                }else{
                   /* let cell = cell as? TeamStatusTableViewCell
                    cell?.indexpath = indexPath
                    cell?.delegate = self
                    if self.selectedStandByPlayers.contains(((item as? PeopleData)?.playerId!._id)!){
                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_1.png"), for: .normal)
                    }else{
                        cell?.buttonSelection.setImage(#imageLiteral(resourceName: "ic_check_0.png"), for: .normal)
                    }
                    
                    if self.selectedStandByPlayers.count > 0{
                        
                        UIView.animate(withDuration: 0.2, animations: {
                            // self.buttonCancelInvite.isHidden = false
                            self.constraintStackHeight.constant = 56
                            self.view.layoutIfNeeded()
                        })
                    }else{
                        UIView.animate(withDuration: 0.2, animations: {
                            self.constraintStackHeight.constant = 0
                            //self.buttonCancelInvite.isHidden = true
                            self.view.layoutIfNeeded()
                        })
                    }
                    
                    if self.selectedStandByPlayers.count == ^self.teamStatusDataSource?.items?.count{
                        self.buttonRemovePlayers.setTitle("RemoveAllPlayers".localized, for: .normal)
                        self.isStandByAllSelected = true
                        self.buttonSelectAll.setTitle("clearAll".localized, for: .normal)
                    }else{
                        self.buttonRemovePlayers.setTitle("RemovePlayers".localized, for: .normal)
                        self.isStandByAllSelected = false
                        self.buttonSelectAll.setTitle("selectAll".localized, for: .normal)
                    }*/
                }
                
        }, viewforHeaderInSection: { (int) -> UIView? in
            
            return nil
        })
        tblViewteamStatusResults?.delegate = teamStatusDataSource
        tblViewteamStatusResults?.dataSource = teamStatusDataSource
    }
    
    @IBAction func didTapFilters(_ sender: UIButton) {
        
        let vc = StoryboardScene.SideMenu.gameRequestFilterVC.instantiate()
        vc.selectedPosition = self.selectedFilterByPosition
        vc.blockSlectedPosition = { [weak self] (selectedFilter) in
            self?.selectedFilterByPosition = selectedFilter
        }
        self.pushVC(vc)

    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (^self.teamStatusDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
          //  emptyLabel.text = "alert.noDataAvailable".localized
            emptyLabel.textAlignment = .center
            self.tblViewteamStatusResults?.backgroundView = emptyLabel
            self.viewNoData?.isHidden = false
            self.teamStatusDataSource?.items = []
            self.tblViewteamStatusResults?.reloadData()
        }
        else {
            self.viewNoData?.isHidden = true
            self.tblViewteamStatusResults?.backgroundView?.removeFromSuperview()
            self.tblViewteamStatusResults?.backgroundView = nil
        }
    }
    
    
    //MARK: - api's Common
    func apiCommon(router : Router , indexPath : IndexPath) {
        
        APIManager.shared.request(with: router , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                self?.teamStatusDataSource?.items?.remove(at: indexPath.row)
                self?.tblViewteamStatusResults?.deleteRows(at: [indexPath], with: .automatic)
                self?.delegate?.updateTeamStatus()
                self?.setTableViewBgView()
                self?.tblViewteamStatusResults?.reloadData()
                
                
            case.failure(let str, let msg): Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
            }, loader: true)
    }
    
    func apiAcceptRejectInvitation(router : Router) {
        
        APIManager.shared.request(with: router, completion: { (response) in
            
            switch response {
            case .success(let responseValue):
                let res = responseValue as? WithdrawModel
                if res != nil{
                    if let msg = res?.data?.popupMsg {
                        UtilityFunctions.showWithOk(alert: Alert.alert.getLocalised(), message: msg, buttonTitle: "buttonTitle.ok".localized, buttonOk: {
                            
                        })
                       
                    }
                }
                self.delegate?.updateTeamStatus()                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiStandByReject() {
        
    }
    
    //MARK : - Delegate Frrom Team Status TableView Cell
    func btnAcceptRejectPressed(indexpath : IndexPath?) {
        
        guard  let indexPath = indexpath  else { return}
        
        if (^standByModel.isStandBy ) {
            
            let msg = L102Language.isRTL ? "متاكد من الاعتذار عن التمرين؟" : "Are you sure you want to remove the request?".localized
            UtilityFunctions.show(alert: Alert.alert.getLocalised() , message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
                
                self?.apiCommon(router: GameEndPoint.standByExit(gameId: ^self?.standByModel.standByModel?[indexPath.row]._id, playerId: self?.standByModel.standByModel?[indexPath.row].playerId?._id, remark: nil), indexPath: indexPath)
            }
        }
        else {
            
            if(self.joinedTeamModel.isJoined == true) {
                
                let msg = L102Language.isRTL ? "هل انت متأكد من إزالة اللاعب ؟" : "Are you sure you want to remove this player?".localized
                UtilityFunctions.show(alert: Alert.alert.getLocalised(),message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
                
                    if (^self?.isPaymentPending){
                        
                        self?.apiAcceptRejectInvitation(router:GameEndPoint.removeJoinedPendingPaymentPlayers(gameId: ^self?.joinedTeamModel.joinedTeamModel?[indexPath.row]._id, playerId:  ^self?.convertArrayIntoJson(array: [^self?.joinedTeamModel.joinedTeamModel?[indexPath.row].playerId?._id])))
                        
                    }else{
                    
                    self?.apiAcceptRejectInvitation(router: GameEndPoint.withdrawGame(gameId: ^self?.joinedTeamModel.joinedTeamModel?[indexPath.row]._id, playerId: ^self?.joinedTeamModel.joinedTeamModel?[indexPath.row].playerId?._id, remark: nil))
                    }
                    
                }
                
            } else {
                
                if ^gameData?.isStcPay{
                    
                    let isGameFull = ^gameData?.joinedCount == ^gameData?.playersNeeded
                    
                    if isGameFull{
                        
                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "This game is full.".localized, type: .info)
                        return
                    }
                    
                    apiAcceptRejectInvitation(router: GameEndPoint.stcPayAcceptRequest(gameId: self.requestsTeamModel.requestTeamModel?[indexPath.row]._id, playerId: self.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id))
                    
                    
                }else{
                    apiAcceptRejectInvitation(router: GameEndPoint.acceptRejectInvitation(gameId: self.requestsTeamModel.requestTeamModel?[indexPath.row]._id, playerId: self.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id , isAccepted: "true", remark: nil, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: gameData?.tryOut,promoId: nil,discount: nil, team: ""))
                }
            }
            
            //self.teamStatusDataSource?.items?.remove(at: indexPath.row)
            //self.tblViewteamStatusResults.deleteRows(at: [indexPath], with: .automatic)
            //self.setTableViewBgView()
            //self.tblViewteamStatusResults.reloadData()
        }
    }
    
    func btnDeclinePressed(indexpath : IndexPath?) {
        
        guard let indexPath = indexpath else {return}
        
        showRejectPopup(gameId: self.requestsTeamModel.requestTeamModel?[indexPath.row]._id, indexPath: indexPath, type: nil, senderId: self.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id,tryout: false)
//       apiAcceptRejectInvitation(router: GameEndPoint.acceptRejectInvitation(gameId: self.requestsTeamModel.requestTeamModel?[indexPath.row]._id, playerId: self.requestsTeamModel.requestTeamModel?[indexPath.row].playerId?._id , isAccepted: "false"))
    }
    
    func btnDeclineElitePressed(indexpath : IndexPath?) {
     /*  let msg = L102Language.isRTL ? "هل انت متأكد من إلغاء مشاركة هذا اللاعب المنضم؟" : "Are you sure you want to remove the player?".localized
        UtilityFunctions.show(alert: Alert.alert.getLocalised(),message: msg , buttonText: "alertTitle.ok".localized) { [weak self] in
        
//            GameEndPoint.withdrawGame(gameId: /self?.joinedSTCTeamModel.joinedTeamModel?[/indexpath?.section][/indexpath?.row]._id, playerId: /self?.joinedSTCTeamModel.joinedTeamModel?[/indexpath?.section][/indexpath?.row].playerId?._id, remark: nil)
            self?.apiAcceptRejectInvitation(router: GameEndPoint.stcPayWithdrawGame(gameId: ^self?.joinedSTCTeamModel.joinedTeamModel?[^indexpath?.section][^indexpath?.row]._id, playerId: ^self?.joinedSTCTeamModel.joinedTeamModel?[^indexpath?.section][^indexpath?.row].playerId?._id, remark: nil, status: nil))
        }*/
    }
    
    func showRejectPopup(gameId: String?, indexPath: IndexPath?, type: String?, senderId: String?,tryout:Bool?) {
        let rejectionPopupVC = StoryboardScene.Feed.inviteRejectPopupViewController.instantiate()
        rejectionPopupVC.modalPresentationStyle = .overCurrentContext
//        let rejectionPopupVC = RejectGameWithdrawNewPopUpVC()
//        rejectionPopupVC.modalPresentationStyle = .overFullScreen
        rejectionPopupVC.delegate = self
        rejectionPopupVC.gameId = gameId
        rejectionPopupVC.indexPath = indexPath
        rejectionPopupVC.senderId = senderId
        rejectionPopupVC.tryout = tryout
        ez.topMostVC?.present(rejectionPopupVC, animated: false, completion: nil)
    }
    
    func rejectInvitation(gameId: String?, indexPath: IndexPath?, type: String?, remark: String?, senderId: String?) {
        
        apiAcceptRejectInvitation(router: GameEndPoint.acceptRejectInvitation(gameId: gameId, playerId: senderId, isAccepted: "false", remark: remark, amountPaid: nil, totalAmountPaid: nil,transactionId: nil, stcPayNo: nil, paymentMethod: nil, tryOut: nil,promoId: nil,discount: nil, team: ""))
        
        guard let indexPath = indexPath else {return}
        
        self.teamStatusDataSource?.items?.remove(at: indexPath.row)
        self.tblViewteamStatusResults.deleteRows(at: [indexPath], with: .automatic)
        self.setTableViewBgView()
        self.tblViewteamStatusResults.reloadData()
    }
    
    @IBAction func btnActionSelectAll(_ sender: Any) {
        
    //    if joinedTeamModel.isJoined == true{
            isJoinedAllSelected = !isJoinedAllSelected
            
            if isJoinedAllSelected{
                buttonSelectAll?.setTitle("clearAll".localized, for: .normal)
               // let pendingList =  joinedTeamModel.joinedTeamModel?.filter({$0.playerId?.status == "Pending"}) ?? []
                for list in joinedTeamModel.joinedTeamModel ?? []{
                    self.selectedJoinedPlayers.append(list.playerId!._id!)
                }
            }else{
                buttonSelectAll.setTitle("selectAll".localized, for: .normal)
                self.selectedJoinedPlayers.removeAll()
            }
            self.tblViewteamStatusResults?.reloadData()
            if self.selectedJoinedPlayers.count > 0{
                UIView.animate(withDuration: 0.2, animations: {
                    self.constraintStackHeight?.constant = 56
                  //  self.buttonCancelInvite.isHidden = false
                    self.view.layoutIfNeeded()
                })
            }else{
                UIView.animate(withDuration: 0.2, animations: {
                    self.constraintStackHeight?.constant = 0
                    self.view.layoutIfNeeded()
                })
            }
     //   }else if requestsTeamModel.isRequests == true{
            isRequestedAllSelected = !isRequestedAllSelected
            
            if isRequestedAllSelected{
                buttonSelectAll?.setTitle("clearAll".localized, for: .normal)
              //  let pendingList =  requestsTeamModel.requestTeamModel?.filter({$0.playerId?.status == "Pending"}) ?? []
                for list in requestsTeamModel.requestTeamModel ?? []{
                    self.selectedRequestedPlayers.append(list.playerId!._id!)
                }
            }else{
                buttonSelectAll?.setTitle("selectAll".localized, for: .normal)
                self.selectedRequestedPlayers.removeAll()
            }
            self.tblViewteamStatusResults?.reloadData()
            if self.selectedRequestedPlayers.count > 0{
                UIView.animate(withDuration: 0.2, animations: {
                    self.constraintStackHeight?.constant = 56
                    //  self.buttonCancelInvite.isHidden = false
                    self.view.layoutIfNeeded()
                })
            }else{
                
                UIView.animate(withDuration: 0.2, animations: {
                    self.constraintStackHeight?.constant = 0
                    self.view.layoutIfNeeded()
                })
            }
      //  }else{
            isStandByAllSelected = !isStandByAllSelected
            
            if isStandByAllSelected{
                buttonSelectAll?.setTitle("clearAll".localized, for: .normal)
              
                for list in standByModel.standByModel ?? []{
                    self.selectedStandByPlayers.append(list.playerId!._id!)
                }
            }else{
                buttonSelectAll?.setTitle("selectAll".localized, for: .normal)
                self.selectedStandByPlayers.removeAll()
            }
        
            if self.selectedStandByPlayers.count > 0{
                UIView.animate(withDuration: 0.2, animations: {
                    self.constraintStackHeight?.constant = 56
                 
                    self.view.layoutIfNeeded()
                })
            }else{
                UIView.animate(withDuration: 0.2, animations: {
                    self.constraintStackHeight?.constant = 0
                    self.view.layoutIfNeeded()
                })
            }
         self.tblViewteamStatusResults?.reloadData()
  //      }
    }
    
    @IBAction func btnActionAcceptAll(_ sender: Any) {
        
        if (^gameData?.tryOut){
            
            let title = L102Language.isRTL ? "هل أنت متأكد من قبول \(selectedRequestedPlayers.count) طلبات انضمام لتجربة الأداء؟" : L102Language.isSpanish ? "Está seguro de que desea aceptar \(selectedRequestedPlayers.count) para la prueba?" : "Are you sure you want to Accept \(selectedRequestedPlayers.count) to the tryout?"
            Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                self?.apiAcceptRequests()
            }
            
        }else{
            if selectedRequestedPlayers.count > 0 {
                let title = L102Language.isRTL ? "هل أنت متأكد من قبول \(selectedRequestedPlayers.count) طلبات للانضمام للتمرين ؟" : L102Language.isSpanish ? "¿Estás seguro de que quieres aceptar \(selectedRequestedPlayers.count) las solicitudes de ingreso al juego?" : "Are you sure you want to accept \(selectedRequestedPlayers.count) game join requests?"
                Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                    self?.apiAcceptRequests()
                }
            }else{
                Alerts.shared.showAlert(alert: addRemovetext, message: "", buttonTitles: ["alertTitle.ok".localized], viewController: self)
            }
        }
    }
    
    @IBAction func btnActionRemovePlayer(_ sender: Any) {
        switch currentPage{
        case "JOINED":
            let title = L102Language.isRTL ? "هل أنت متأكد من إلغاء انضمام \(selectedJoinedPlayers.count) لاعب ؟" : L102Language.isSpanish ? "¿Va a eliminar \(selectedJoinedPlayers.count) a los jugadores ?" : "Are you going to remove \(selectedJoinedPlayers.count) players?"
            Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                self?.apiRemoveSelectedPlayers()
            }
            break
        case "REQUESTED":
            
            if selectedRequestedPlayers.count > 0 {
                
                let title = L102Language.isRTL ? "هل انت متأكد من رفض \(selectedRequestedPlayers.count) طلبات إنضمام ؟" : L102Language.isSpanish ? "¿Estás seguro de que quieres rechazar \(selectedRequestedPlayers.count) solicitudes de unión?" : "Are you sure you want to reject \(selectedRequestedPlayers.count) join requests ?"
                
                Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                    self?.apiRejectRequestsPlayers()
                }
            }else{
                Alerts.shared.showAlert(alert: addRemovetext, message: "", buttonTitles: ["alertTitle.ok".localized], viewController: self)
            }
            break
        case "STANDBY":
            let title = L102Language.isRTL ? "هل أنت متأكد من إلغاء انضمام \(selectedStandByPlayers.count) لاعب ؟" : L102Language.isSpanish ? "¿Vas a eliminar \(selectedStandByPlayers.count) jugadores?" : "Are you going to remove \(selectedStandByPlayers.count) players?"
            Alerts.shared.showAlertWithActionBlock(title: title , message: "", actionTitle: "alertTitle.ok".localized, viewController: self) { [weak self] in
                self?.apiRemoveStandByPlayers()
            }
            break
        default:
            break
        }
    }
    
    @IBAction func btnSelectedAllRequestClicked(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        if sender.isSelected{
            clouserShowAcceptReject?(false)
        }else{
            clouserShowAcceptReject?(true)
        }
        UIView.performWithoutAnimation {
            tblViewteamStatusResults.reloadData()
            tblViewteamStatusResults.layoutIfNeeded() // ensures proper layout after reload
        }
    }
    
    @IBAction func selectCaptionClick(_ sender: UIButton) {
        let vc = StoryboardScene.MyGames.selectCaptainViewController.instantiate()
        vc.gameId = ^self.gameData?._id
        vc.clouserUpdateSelectCaptainBtn = {[self] in
           // viewCaptainSelect.backgroundColor = UIColor.black.withAlphaComponent(0.5)
            self.delegate?.updateTeamStatus()
            //viewDidLoad()
        }
        var dataPlayer = [PlayerIdData]()
        var playerCreated = PlayerIdData()
                
        for list in joinedTeamModel.joinedTeamModel ?? []{
            if let data = list.playerId{
                dataPlayer.append(data)
            }
        }
        
        if let gamedataa = gameData{
            if let created = gamedataa.createdBy{
                playerCreated?._id = created._id
                playerCreated?.profilePicURL = created.profilePicURL
                playerCreated?.userName = created.userName
                playerCreated?.fullName = created.userName
                playerCreated?.position = created.position
                playerCreated?.avgRating = created.avgRating
                playerCreated?.gender = created.gender
                playerCreated?.shield = created.shield
                playerCreated?.isSeeMoreDetailOn = created.isDetailRatingOpened
                playerCreated?.frame = created.frame
                playerCreated?.label = created.label
            }
        }
        
        
        if let play = playerCreated{
            dataPlayer.append(play)
        }
        vc.arrDataSource = dataPlayer
        ez.topMostVC?.pushVC(vc)
    }
    
    func apiRemoveStandByPlayers(){
        
        self.callPostRequestAPI(GameEndPoint.removeStandByPlayers(gameId: ^self.gameData?._id, playerId: ^convertArrayIntoJson(array: self.selectedStandByPlayers)), isLoader: true) { [weak self](response) in
            
            for people in self!.selectedStandByPlayers{
                self?.standByModel.standByModel?.removeAll(where: {$0.playerId?._id == people})
            }
            
            self?.delegate?.updateTeamStatus()
            self?.arrTeamStatus = self?.standByModel.standByModel ?? []
            
            self?.teamStatusDataSource?.items = self?.standByModel.standByModel
            if (self?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll?.isHidden = false
            }else{
                self?.buttonSelectAll?.isHidden = true
            }
            self?.selectedStandByPlayers.removeAll()
            self?.tblViewteamStatusResults?.reloadData()
            
            
            UIView.animate(withDuration: 0.2, animations: {
                self?.constraintStackHeight.constant = 0
                //self?.buttonCancelInvite.isHidden = true
                self?.view.layoutIfNeeded()
            })
        }
    }
    
    func apiAcceptRequests(){
        
        var request:Router?
        
        if ^gameData?.isStcPay{
            request = GameEndPoint.stcPayacceptMultipleRequest(gameId: ^self.gameData?._id, playerId: ^convertArrayIntoJson(array: self.selectedRequestedPlayers))
        }else{
            request = GameEndPoint.acceptRequests(gameId: ^self.gameData?._id, playerId: ^convertArrayIntoJson(array: self.selectedRequestedPlayers))
        }
        
        self.callPostRequestAPI(request!, isLoader: true) { [weak self](response) in
            
            for people in self!.selectedRequestedPlayers{
                self?.requestsTeamModel.requestTeamModel?.removeAll(where: {$0.playerId?._id == people})
            }
            self?.delegate?.updateTeamStatus()
            self?.arrTeamStatus = self?.requestsTeamModel.requestTeamModel ?? []
            self?.clouserShowAcceptReject?(true)
            self?.teamStatusDataSource?.items = self?.requestsTeamModel.requestTeamModel
            if (self?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll?.isHidden = false
            }else{
                self?.buttonSelectAll?.isHidden = true
            }
            self?.selectedRequestedPlayers.removeAll()
            self?.tblViewteamStatusResults?.reloadData()
            
            
            UIView.animate(withDuration: 0.2, animations: {
                self?.constraintStackHeight?.constant = 0
                //self?.buttonCancelInvite.isHidden = true
                self?.view.layoutIfNeeded()
            })
            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "msg_allPlayers_accepted".localized, type: .info)
        }
    }
    
    func apiRejectRequestsPlayers(){
        self.callPostRequestAPI(GameEndPoint.rejectRequests(gameId: ^self.gameData?._id, playerId: ^convertArrayIntoJson(array: self.selectedRequestedPlayers)), isLoader: true) { [weak self](response) in
            
            for people in self!.selectedRequestedPlayers{
                self?.requestsTeamModel.requestTeamModel?.removeAll(where: {$0.playerId?._id == people})
            }
            self?.delegate?.updateTeamStatus()
            self?.arrTeamStatus = self?.requestsTeamModel.requestTeamModel ?? []
            self?.clouserShowAcceptReject?(true)
            self?.teamStatusDataSource?.items = self?.requestsTeamModel.requestTeamModel
            if (self?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll?.isHidden = false
            }else{
                self?.buttonSelectAll?.isHidden = true
            }
            self?.selectedRequestedPlayers.removeAll()
            self?.tblViewteamStatusResults?.reloadData()
            
            
            UIView.animate(withDuration: 0.2, animations: {
                self?.constraintStackHeight.constant = 0
                //self?.buttonCancelInvite.isHidden = true
                self?.view.layoutIfNeeded()
            })
        }
         Alerts.shared.show(alert: Alert.success.getLocalised(), message: "msg_allPlayers_rejected".localized, type: .info)
    }
    
    func apiRemoveSelectedPlayers(){
        
        var router:GameEndPoint?
        
        if isPaymentPending{
            
            router = GameEndPoint.removeJoinedPendingPaymentPlayers(gameId: ^self.gameData?._id, playerId:  ^convertArrayIntoJson(array: self.selectedJoinedPlayers))
            
        }else{
            
            router = GameEndPoint.removeJoinedPlayers(gameId: ^self.gameData?._id, playerId:  ^convertArrayIntoJson(array: self.selectedJoinedPlayers))
            
        }
        
        guard let route = router else {
            return
        }

        
        
        self.callPostRequestAPI(route, isLoader: true) { [weak self](response) in
            for people in self!.selectedJoinedPlayers{
                self?.joinedTeamModel.joinedTeamModel?.removeAll(where: {$0.playerId?._id == people})
            }
            self?.delegate?.updateTeamStatus()
            self?.arrTeamStatus = self?.joinedTeamModel.joinedTeamModel ?? []
            
            self?.teamStatusDataSource?.items = self?.joinedTeamModel.joinedTeamModel
            if (self?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                self?.buttonSelectAll?.isHidden = false
            }else{
                self?.buttonSelectAll?.isHidden = true
            }
            self?.selectedJoinedPlayers.removeAll()
            self?.tblViewteamStatusResults?.reloadData()
            
            
            UIView.animate(withDuration: 0.2, animations: {
                self?.constraintStackHeight.constant = 0
                //self?.buttonCancelInvite.isHidden = true
                self?.view.layoutIfNeeded()
            })
            Alerts.shared.show(alert: Alert.success.getLocalised(), message: "msg_allPlayer_removed".localized, type: .info)
        }
        
        
    }
    
  
}

