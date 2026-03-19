//
//  TeamStatusViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

//protocol UpdateGameDetailsListCount {
//    
//    func updateListCount(joinedCount : String , requestsCount : String , invitesCount : String  )
//}

protocol TeamStatusDelegate:class {
    
    func teamStatusContollerClosed()
}

var observerUpdateGame: NSObjectProtocol?

class TeamStatusViewController: BaseViewController , TeamStatusResultsDelegate   {
    
    //MARK: - Properties
    var segmentedViewController = SJSegmentedViewController()
    var headerController : TeamStatusHeaderViewController?
    var joinedResultVC   : UIViewController?
    var requestsResultVC : TeamStatusResultsViewController?
    var captainrequestsResultVC : TeamStatusResultsViewController?
    var invitesResultVC  : TeamStatusInvitesResultsViewController?
    var standByResultVC   : TeamStatusResultsViewController?
    var pendingPaymentResultVC   : TeamStatusResultsViewController?

    
    var arrGetPeopleInGame : GetPeopleData?
    var gameData : (gameId : String? , setSelectedIndexAt : Int?)
    var gameDetails : GameDetailData?
    var delegate:TeamStatusDelegate?
    var controllerTypee = ""
    var clouserCaptain:((String)->())?
    var clouserViewHeight:((String)->())?
    var isCreator = false // only for flow not used this paramter for foward screen check
    var gameSectionType : GameSectionType?
    var clouserShowAcceptReject:((Bool)->())?
    
    //MARK: - GameDetail Model
    var gameDetailModel : GameDetailModel?{
        didSet{
//           gameDetails = gameDetailModel?.data
//
//            setupUI()
//            setupChilds()
//            //setUpPagination()
//           // ez.runThisAfterDelay(seconds: 0.1, after: {
//
//                let vc = self.segmentedViewController.segmentControllers[self.gameData.setSelectedIndexAt!]
//                self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index: self.gameData.setSelectedIndexAt!)
//                self.segmentedViewController.setSelectedSegmentAt(self.gameData.setSelectedIndexAt!, animated: true)
//
//          //  })
//            
//            
//    //        apiGetPeopleInGame()
//            self.handleResponse(invitedList: gameDetails?.invited ?? [], joinedList: gameDetails?.joinedPositionNew ?? [], requestedList: gameDetails?.requested ?? [], paymentPending: gameDetails?.paymentPending ?? [], standBy: gameDetails?.standBy ?? [], captainRequests: gameDetails?.captainRequests ?? [])
        }
    }
    
    //    var delegate : UpdateGameDetailsListCount?
    var selectedSegment: SJSegmentTab?
    var count = 1
        let disposeBag = DisposeBag()

        
        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .disposed(by: self.disposeBag)

            }

    //MARK:-Life Cycle Function
    
    override func viewDidLoad() {
        setupChilds()
        super.viewDidLoad()
//        setUpTheme()

        (joinedResultVC as? TeamStatusResultsViewController)?.delegate = self
        (pendingPaymentResultVC)?.delegate = self
        requestsResultVC?.delegate = self
        captainrequestsResultVC?.delegate = self
        standByResultVC?.delegate = self
        invitesResultVC?.delegate = self
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupUI()
        
        ez.runThisAfterDelay(seconds: 0.1, after: {

            let vc = self.segmentedViewController.segmentControllers[self.gameData.setSelectedIndexAt!]
            self.segmentedViewController.delegate?.didMoveToPage!(vc, segment: self.selectedSegment, index: self.gameData.setSelectedIndexAt!)
            self.segmentedViewController.setSelectedSegmentAt(self.gameData.setSelectedIndexAt!, animated: true)

        })
        
        
//        apiGetPeopleInGame()
        if gameDetails?.tryOut == true{
            self.handleResponse(invitedList: gameDetails?.invited ?? [], joinedList: gameDetails?.joinedPositionNew ?? [], requestedList: gameDetails?.requested ?? [], paymentPending: gameDetails?.paymentPending ?? [], standBy:[], captainRequests: gameDetails?.captainRequests ?? [])
        }else{
            self.handleResponse(invitedList: gameDetails?.invited ?? [], joinedList: gameDetails?.joinedPositionNew ?? [], requestedList: gameDetails?.requested ?? [], paymentPending: gameDetails?.paymentPending ?? [], standBy: gameDetails?.standBy ?? [], captainRequests: gameDetails?.captainRequests ?? [])
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        delegate?.teamStatusContollerClosed()

    }
    
    //MARK:- Setup SJSegmentedScrollView
    func setupUI() {
      
        addChild(segmentedViewController)
        self.view.addSubview(segmentedViewController.view)

        // Constrain the child view controller's view to fill the parent view controller's view
        segmentedViewController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            segmentedViewController.view.topAnchor.constraint(equalTo: view.topAnchor),
            segmentedViewController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            segmentedViewController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            segmentedViewController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        segmentedViewController.didMove(toParent: self)
    }
    
    // MARK:- set up childs
    func setupChilds() {
        
        if gameDetails?.isStcPay ?? false{
            
            joinedResultVC = StoryboardScene.MyGames.teamStatusJoinedResultsViewController.instantiate()
            pendingPaymentResultVC = StoryboardScene.MyGames.teamStatusResultsViewController.instantiate()
            
        }else{
            
            joinedResultVC = StoryboardScene.MyGames.teamStatusResultsViewController.instantiate()
            
        }
        joinedResultVC?.title = "string.joined".localized + " " + "\(gameDetails?.counts?.joined ?? 0)"
        pendingPaymentResultVC?.title = "Payment Pending".localized + " " + "\(gameDetails?.counts?.paymentPending ?? 0)"

        requestsResultVC = StoryboardScene.MyGames.teamStatusResultsViewController.instantiate()
        requestsResultVC?.title = "string.requests".localized + " " + "\(gameDetails?.counts?.requested ?? 0)"
        requestsResultVC?.type = CaptainRequests.request
        requestsResultVC?.clouserShowAcceptReject = { [self] value in
            clouserShowAcceptReject?(value)
        }
        
        captainrequestsResultVC = StoryboardScene.MyGames.teamStatusResultsViewController.instantiate()
        captainrequestsResultVC?.title = "Captains".localized  + " " + "\(gameDetails?.counts?.captainRequests ?? 0)"  //"Captains.Requests".localized
        captainrequestsResultVC?.type = CaptainRequests.captainrequest
        
        standByResultVC = StoryboardScene.MyGames.teamStatusResultsViewController.instantiate()
        standByResultVC?.title = "StandBy".localized + " " + "\(gameDetails?.counts?.standBy ?? 0)" //+ " ---"
        
        
        invitesResultVC = StoryboardScene.MyGames.teamStatusInvitesResultsViewController.instantiate()
        invitesResultVC?.title = "string.invites".localized + " " + "\(gameDetails?.counts?.invited ?? 0)"
        
        requestsResultVC?.blockFilterApplied = { [weak self] (filter) in
            
            if filter != nil{
                self?.apiGetFilterRequestsInGame(filterPosition: filter)
            }
        }
        
        captainrequestsResultVC?.blockFilterApplied = { [weak self] (filter) in
            
            if filter != nil{
                self?.apiGetFilterRequestsInGame(filterPosition: filter)
            }
        }
        
        invitesResultVC?.gameData = self.gameDetails
        (joinedResultVC as? TeamStatusResultsViewController)?.gameData = self.gameDetails
        
        pendingPaymentResultVC?.gameData = self.gameDetails
        pendingPaymentResultVC?.isPaymentPending = true
        
        requestsResultVC?.gameData = self.gameDetails
        standByResultVC?.gameData = self.gameDetails
        captainrequestsResultVC?.gameData = self.gameDetails
        setUpPagination()
    }
    
    
    func gamesTitleWithCount (titleText : String ,titleCount : String , index : Int) {
        
        segmentedViewController.segments[index].setTitle(titleText)
    }
    
    //MARK:- setup Pagination
    func setUpPagination() {
        
        /*
        headerController =  StoryboardScene.MyGames.teamStatusHeaderViewController.instantiate()
        segmentedViewController.headerViewController = headerController
        segmentedViewController.headerViewHeight =  64.0  //NavigationBar Height + Status Bar Height UIScreen.main.bounds.height >= 812 ? 80.0 :
        */
        segmentedViewController.headerViewHeight = 0.0
        guard let joined = joinedResultVC , let requestsVC = requestsResultVC ,let captainRequestsVC = captainrequestsResultVC , let invitesVC = invitesResultVC , let standByVC = standByResultVC  else {return}
        
        let isSTCPay = ^gameDetails?.isStcPay
        
        if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
            
//            if ^gameDetails?.elite == true{
            if ^gameDetails?.tryOut == false{
                segmentedViewController.segmentControllers = isSTCPay ? [joined,captainRequestsVC,requestsVC,invitesVC] : [joined,captainRequestsVC,requestsVC,invitesVC,standByVC]
            }else{
                segmentedViewController.segmentControllers = isSTCPay ? [joined,captainRequestsVC,requestsVC,invitesVC,pendingPaymentResultVC!] : [joined,captainRequestsVC,requestsVC,invitesVC,standByVC]
            }
            
            
         
        }else{
            if ^gameDetails?.tryOut{
                segmentedViewController.segmentControllers = isSTCPay ? [joined,requestsVC,invitesVC,pendingPaymentResultVC!] : [joined,requestsVC,invitesVC]
            }else{
//                if ^gameDetails?.elite == true{
                if ^gameDetails?.tryOut == false{
                    segmentedViewController.segmentControllers = isSTCPay ? [joined,requestsVC,invitesVC] : [joined,requestsVC,invitesVC,standByVC]
                }else{
                    segmentedViewController.segmentControllers = isSTCPay ? [joined,requestsVC,invitesVC,pendingPaymentResultVC!] : [joined,requestsVC,invitesVC,standByVC]
                }
            }
        }
        segmentedViewController.headerViewOffsetHeight =  0 //UIScreen.main.bounds.height >= 812 ? 124.0 :
        
        
        segmentedViewController.selectedSegmentViewHeight = 1.0
        guard let font = UIFont(name: HelperNames.fontName.get(), size: 14) else {return}
        segmentedViewController.segmentTitleFont = font
        segmentedViewController.segmentViewHeight = 44.0
        segmentedViewController.selectedSegmentViewColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)  //.white
        segmentedViewController.segmentBackgroundColor = UIColor.black
      //  segmentedViewController.segmentedScrollView.segmentView?.setSegmentsView(CGRect(x: 0, y: 0, width: 50, height: 44))
//        segmentedViewController.segmentViewOffsetWidth = 16.0//todo sj
        segmentedViewController.view.backgroundColor = UIColor.black//AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        if let segmentedScrollView = segmentedViewController.view.subviews.first(where: { $0 is SJSegmentedScrollView }) as? SJSegmentedScrollView {
            segmentedScrollView.backgroundColor = UIColor.black //AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        }

        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 1, height: 1), color: UIColor(hexString: "#333333"), radius: 0.5, opacity: 1)
        
        segmentedViewController.showsHorizontalScrollIndicator = false
        segmentedViewController.showsVerticalScrollIndicator   = false
        segmentedViewController.delegate = self
        
        segmentedViewController.segmentSelectedTitleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        segmentedViewController.segmentTitleColor = UIColor(hexString: "#CCCCCC")
    }
    
    //MARK: - Delegate from Team Status results
    func updateTeamStatus() {
        self.count = 2
       // apiGetPeopleInGame()
//        if let idd =  gameDetails?._id{
//            if let typeee = gameDetails?.keyType{
//                if let createrrr = gameDetails?.isCreator{
//                    apiGetGameDetail(gameId: idd, gameType: self.getGameType(keyType:typeee) , isCreator: String(createrrr))
//                }
//            }
//        }
        self.apiGetGameDetail(gameId: gameDetails?._id, gameType: self.gameSectionType , isCreator: self.isCreator ? "true" : "false" )

        //self.dismiss(animated: false)
      //  self.popVC()
       /* let vc = R.storyboard.play.gameDetailPlayerViewController()!
        vc.gameId = gameDetails?._id
        vc.statusScreen = true
        vc.controllerTypee = controllerTypee
        //ez.topMostVC?.pushVC(vc)
        ez.topMostVC?.navigationController?.pushViewController(vc, animated: false)*/
        
        
       
//      let navigationController = UINavigationController.init()
//        navigationController.isNavigationBarHidden = true
//        let vc = R.storyboard.play.gameDetailPlayerViewController()!
//        vc.gameId = gameDetails?._id
//        vc.statusScreen = true
//        vc.controllerTypee = controllerTypee
//        //ez.topMostVC?.pushVC(vc)
//      //  ez.topMostVC?.navigationController?.pushViewController(vc, animated: false)
//        navigationController.modalPresentationStyle = .fullScreen
//        navigationController.viewControllers = [vc]
//        self.present(navigationController, animated: false)
     
    }
    
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetail(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                
                
                self?.gameDetails = self?.gameDetailModel?.data
                
                
                
                self?.joinedResultVC?.title = "string.joined".localized + " " + "\(self?.gameDetails?.counts?.joined ?? 0)"
//                if ^self?.gameDetails?.elite != true{
                if ^self?.gameDetails?.tryOut == true{
                    self?.pendingPaymentResultVC?.title = "Payment Pending".localized + " " + "\(self?.gameDetails?.counts?.paymentPending ?? 0)"
                }

                self?.requestsResultVC?.title = "string.requests".localized + " " + "\(self?.gameDetails?.counts?.requested ?? 0)"
                
                self?.captainrequestsResultVC?.title = "Captains".localized  + " " + "\(self?.gameDetails?.counts?.captainRequests ?? 0)"  //"Captains.Requests".localized
                
                self?.standByResultVC?.title = "StandBy".localized + " " + "\(self?.gameDetails?.counts?.standBy ?? 0)" //+ " ---"
                
                
                self?.invitesResultVC?.title = "string.invites".localized + " " + "\(self?.gameDetails?.counts?.invited ?? 0)"
                

                self?.invitesResultVC?.gameData = self?.gameDetails
                ( self?.joinedResultVC as? TeamStatusResultsViewController)?.gameData = self?.gameDetails
//                if ^self?.gameDetails?.elite != true{
                if ^self?.gameDetails?.tryOut == true{
                    self?.pendingPaymentResultVC?.gameData = self?.gameDetails
                    self?.pendingPaymentResultVC?.isPaymentPending = true
                }
                
                self?.requestsResultVC?.gameData = self?.gameDetails
                self?.standByResultVC?.gameData = self?.gameDetails
                self?.captainrequestsResultVC?.gameData = self?.gameDetails
                
//                self?.invitesResultVC?.tblViewTeamStatusInvitesResults?.reloadData()
//                (self?.joinedResultVC as? TeamStatusResultsViewController)?.tblViewteamStatusResults?.reloadData()
//                self?.pendingPaymentResultVC?.tblViewteamStatusResults?.reloadData()
//                self?.requestsResultVC?.tblViewteamStatusResults?.reloadData()
//                self?.standByResultVC?.tblViewteamStatusResults?.reloadData()
//                self?.captainrequestsResultVC?.tblViewteamStatusResults?.reloadData()
                
                self?.handleResponse(invitedList: self?.gameDetails?.invited ?? [], joinedList: self?.gameDetails?.joinedPositionNew ?? [], requestedList: self?.gameDetails?.requested ?? [], paymentPending: self?.gameDetails?.paymentPending ?? [], standBy: self?.gameDetails?.standBy ?? [], captainRequests: self?.gameDetails?.captainRequests ?? [])
                
                
//                if ^self?.isUpdationCountNeeded {
//                    self?.btnJoinedCount.setTitle (^response.data?.joined?.toString,for: .normal)
//                    self?.btnRequestCount.setTitle(^response.data?.requests?.toString, for: .normal)
//                    self?.btnInviteCount.setTitle (^response.data?.invites?.toString,  for: .normal)
//                    self?.btnStandbyCount.setTitle (^response.data?.standByPlayer?.count.toString,  for: .normal)
//                    self?.btnPendingPayments.setTitle (^response.data?.pendingPaymentCount?.toString,  for: .normal)
//                    self?.delegate?.updateGameListModel(gameIdFromDiscoverGame: self?.gameIdFromDiscoverGame)
                    
//                } else if ^self?.shouldRefreshTeam {
//                    self?.gameDetailModel?.data?.teamOne = response.data?.teamOne
//                    self?.gameDetailModel?.data?.teamTwo = response.data?.teamTwo
//                    self?.gameDetailModel?.data?.teamSetup = ^response.data?.teamSetup
//                }
                
//                if self?.isFromNotification ?? false{
//                    self?.isFromNotification = false
//                    self?.moveToJoinedList()
//                }
                
//                if (self?.isFromOpenInvite ?? false){
//                    
//                    self?.actionInvitePeople(UIButton())
//                    
//                }
                
                
               // Analytics.logEvent(^response.data?.tryOut ? "open_tryout_page" : "open_game_detail_page", parameters: nil)

                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
}

//MARK:-  SJSegmented ViewController Delegate
extension TeamStatusViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if selectedSegment != nil {
            selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
        }
        
        if segmentedViewController.segments.count > 0 {
            selectedSegment = segmentedViewController.segments[index]
            selectedSegment?.titleColor(.white)
        }
        
        selectedIndexForGameDetail = index
        
        
        if index == 0 {
            clouserCaptain?("Team Sorting")
        }else{
            clouserCaptain?("Invite People")
        }
        
        if index == 1{
            clouserCaptain?("Request")
        }
        
        if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
            
            
            if index == 1{
                UserDefaults.standard.setValue(true, forKey: "CaptainSelected")
                UserDefaults.standard.synchronize()
            }else{
                UserDefaults.standard.removeObject(forKey: "CaptainSelected")
                UserDefaults.standard.synchronize()
            }
            
            if index == 0{
                clouserCaptain?("Invite Players")
            }else{
                clouserCaptain?("")
            }
            
            if index == 1 ||  index == 2 {
                clouserCaptain?("Request")
            }
            
        }
        
//        if index == 0{
//            clouserViewHeight?("Joined")
//        }else if index == 2{
//            clouserViewHeight?("Invite")
//        }
    }
}

extension TeamStatusViewController {
    
    //MARK: - Api Get People In Game
    
    func apiGetPeopleInGame() {
        
        var request:Router?
        
        if ^gameDetails?.isStcPay{
            
            request  = GameEndPoint.getPeopleInSTCGame(gameId: gameData.gameId)

        }else{
            
            request  = GameEndPoint.getPeopleInGame(gameId: gameData.gameId)

        }
        
        
        APIManager.shared.request(with: request!, completion: { [unowned self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GetPeopleInGameModel else {return}
                guard let model = response.data else {return}
                guard let invitedList = model.invited , let joinedList = model.joined , let requestedList = model.requested , let requestedList = model.requested , let captainRequestsList = model.captainRequests  else {return}
                
                self.handleResponse(invitedList: invitedList ?? [], joinedList: joinedList ?? [], requestedList: requestedList ?? [], paymentPending: model.paymentPending ?? [], standBy: model.standBy ?? [], captainRequests: captainRequestsList ?? [])
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: self.count == 1 ? true : false)
        self.count = 1
    }
    
    func handleResponse(invitedList:[PeopleData],joinedList:[PeopleData],requestedList:[PeopleData],paymentPending:[PeopleData],standBy:[PeopleData],captainRequests:[PeopleData]){
        
//        guard let response = responseValue  as? GetPeopleInGameModel else {return}
//        guard let model = response.data else {return}
//        guard let invitedList = model.invited , let joinedList = model.joined , let requestedList = model.requested  else {return}
//
//        let pendingPaymentJoinedList = model.paymentPending ?? []
//        let standBy =  model.standBy ?? []
        
//        self.arrGetPeopleInGame = response.data
        // Setting Joined List data
        (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonAcceptAll?.isHidden = true
//        if ^self.gameDetails?.elite != true{
        if ^self.gameDetails?.tryOut == true{
            (self.pendingPaymentResultVC)?.buttonAcceptAll?.isHidden = true
        }

        self.requestsResultVC?.buttonAcceptAll?.isHidden = false
        self.requestsResultVC?.buttonRemovePlayers?.isHidden = false
        self.requestsResultVC?.buttonAcceptAll?.setTitle("Accept".localized, for: .normal)
        self.requestsResultVC?.buttonRemovePlayers?.setTitle("Reject".localized, for: .normal)
        
        if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
            self.captainrequestsResultVC?.buttonAcceptAll?.isHidden = false
            self.captainrequestsResultVC?.buttonRemovePlayers?.isHidden = false
            self.captainrequestsResultVC?.buttonAcceptAll?.setTitle("Accept".localized, for: .normal)
            self.captainrequestsResultVC?.buttonRemovePlayers?.setTitle("Reject".localized, for: .normal)
        }
        self.captainrequestsResultVC?.stackViewDeclinePlayer?.isHidden = true
        self.captainrequestsResultVC?.stackViewDeclineHeightConstraint?.constant = 0
        self.standByResultVC?.buttonAcceptAll?.isHidden = true
        self.invitesResultVC?.buttonSelectAll?.isHidden = true
        self.standByResultVC?.stackViewDeclinePlayer?.isHidden = true
        self.standByResultVC?.stackViewDeclineHeightConstraint?.constant = 0
        self.standByResultVC?.viewCaptainSelect?.isHidden = true
        
        
        if (standBy.count == 0) {
            
            self.standByResultVC?.teamStatusDataSource?.items?.removeAll()
            if !(^self.gameDetails?.isStcPay){
            self.standByResultVC?.setTableViewBgView()
            }
            self.requestsResultVC?.tblViewteamStatusResults?.reloadData()
            if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                self.captainrequestsResultVC?.tblViewteamStatusResults?.reloadData()
            }
            if (self.standByResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                self.standByResultVC?.buttonSelectAll?.isHidden = false
            }else{
                self.standByResultVC?.buttonSelectAll?.isHidden = true
            }
            self.standByResultVC?.dataUpdated()
            
        } else {
            
            self.standByResultVC?.standByModel = (isStandBy :  true , standByModel : standBy)
            self.standByResultVC?.teamStatusDataSource?.items = standBy
            if !(^self.gameDetails?.isStcPay){
            self.standByResultVC?.setTableViewBgView()
            }
            self.standByResultVC?.tblViewteamStatusResults?.reloadData()
            if (self.standByResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                self.standByResultVC?.buttonSelectAll?.isHidden = false
            }else{
                self.standByResultVC?.buttonSelectAll?.isHidden = true
            }
            
            self.standByResultVC?.dataUpdated()
        }
        if ^self.gameDetails?.tryOut == false{
            if !(^self.gameDetails?.isStcPay){
                if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                    self.gamesTitleWithCount(titleText: "StandBy".localized  + " " + "\(gameDetails?.counts?.standBy ?? 0)", titleCount: standBy.count == 0 ? "0" : standBy.count.toString, index: 4)
                }else{
                    self.gamesTitleWithCount(titleText: "StandBy".localized  + " " + "\(gameDetails?.counts?.standBy ?? 0)", titleCount: standBy.count == 0 ? "0" : standBy.count.toString, index: 3)
                }
            }
        }
          //stc pay
        if ^self.gameDetails?.isStcPay{
            
//            if (joinedList.count == 0){
//                
//                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.tblViewteamStatusResults?.tableHeaderView = nil
//                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.teamStatusDataSource?.items?.removeAll()
//                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.setTableViewBgView()
//                 self.requestsResultVC?.tblViewteamStatusResults?.reloadData()
//                if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
//                    self.captainrequestsResultVC?.tblViewteamStatusResults?.reloadData()
//                }
//                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.buttonSelectAll?.isHidden = true
//                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.dataUpdated()
//                
//            }else{
                
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.joinedSTCTeamModel = (isJoined :  true , joinedTeamModel : [joinedList], model:gameDetails, pendingPaymentJoined:[])
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.lblTotalPayment?.text = String(format: "%.2f", ^gameDetails?.totalAmount) + " SAR"
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.lblReceivedPayment?.text = String(format: "%.2f", ^gameDetails?.receivedAmount) + " SAR"
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.lblRemainingPayment?.text = String(format: "%.2f", ^gameDetails?.remainingAmount) + " SAR"
            
            let textFont1 = UIFont(name: "CircularStd-Bold", size: 17) ?? UIFont.systemFont(ofSize: 12)
            
            (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.lblTotalPayment?.attributedText = NSAttributedString.withTextAndIcon(
              text: String(format: "%.2f", ^gameDetails?.totalAmount),
              icon: "\u{e900}",
              textFont: textFont1,
              iconSize: 17,
              textColor: .white,
              textLast: ""
            )
            
            
            let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
            
            (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.lblReceivedPayment?.attributedText = NSAttributedString.withTextAndIcon(
              text: String(format: "%.2f", ^gameDetails?.receivedAmount),
              icon: "\u{e900}",
              textFont: textFont,
              iconSize: 12,
              textColor: .white,
              textLast: ""
            )
            
            (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.lblRemainingPayment?.attributedText = NSAttributedString.withTextAndIcon(
              text: String(format: "%.2f", ^gameDetails?.remainingAmount),
              icon: "\u{e900}",
              textFont: textFont,
              iconSize: 12,
              textColor: .white,
              textLast: ""
            )
            
            
            
                let redProgressWidth =  (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.viewRedProgressBar?.frame.width
            
                let amountProgress =  ((^gameDetails?.receivedAmount / ^gameDetails?.totalAmount) * 100)
            
               (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.viewFillWidthConstraint.constant = ((amountProgress * (redProgressWidth ?? 0))/100) //^gameDetails?.receivedAmount
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.buttonSelectAll?.isHidden = true
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.tableDataSource?.items = [joinedList]
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.tblViewteamStatusResults?.reloadData()
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.viewPaymentInfo?.isHidden = false
                (self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.dataUpdated()
         //   }
            //                        if ((self.joinedResultVC as? TeamStatusJoinedResultsViewController)?.tableDataSource?.items?.count ?? 0) > 0 {
            //                            (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonSelectAll.isHidden = false
            //                        }else{
            //                            (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonSelectAll.isHidden = true
            //                        }
            
            
            if(paymentPending.count == 0) {
//                if self.gameDetails?.elite != true{
                if self.gameDetails?.tryOut == true{
                    (self.pendingPaymentResultVC)?.tblViewteamStatusResults?.tableHeaderView = nil
                    (self.pendingPaymentResultVC)?.teamStatusDataSource?.items?.removeAll()
                    (self.pendingPaymentResultVC)?.setTableViewBgView()
                    self.pendingPaymentResultVC?.tblViewteamStatusResults?.reloadData()
                    
                    if ((self.pendingPaymentResultVC)?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                        (self.pendingPaymentResultVC)?.buttonSelectAll?.isHidden = false
                    }else{
                        (self.pendingPaymentResultVC)?.buttonSelectAll?.isHidden = true
                    }
                    
                    pendingPaymentResultVC?.dataUpdated()
                }
                
            } else {
//                if self.gameDetails?.elite != true{
                    if self.gameDetails?.tryOut == true{
                    (self.pendingPaymentResultVC)?.tblViewteamStatusResults?.tableHeaderView = (self.pendingPaymentResultVC)?.viewCountHeaderView
                    (self.pendingPaymentResultVC)?.joinedTeamModel = (isJoined :  true , joinedTeamModel : paymentPending, model:gameDetails, pendingPaymentJoined:paymentPending)
                    
                    (self.pendingPaymentResultVC)?.teamStatusDataSource?.items = paymentPending
                    (self.pendingPaymentResultVC)?.setTableViewBgView()
                    (self.pendingPaymentResultVC)?.tblViewteamStatusResults?.reloadData()
                    if ((self.pendingPaymentResultVC)?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                        (self.pendingPaymentResultVC)?.buttonSelectAll?.isHidden = false
                    }else{
                        (self.pendingPaymentResultVC)?.buttonSelectAll?.isHidden = true
                    }
                    pendingPaymentResultVC?.dataUpdated()
                }

            }
            if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
             //   if self.gameDetails?.elite != true{
                if self.gameDetails?.tryOut == true{
                    self.gamesTitleWithCount(titleText: "Payment Pending".localized  + " " + "\(gameDetails?.counts?.paymentPending ?? 0)", titleCount: paymentPending.count == 0 ? "0" : paymentPending.count.toString, index: 4)
                }
            }else{
//                if self.gameDetails?.elite != true{
                if self.gameDetails?.tryOut == true{
                    self.gamesTitleWithCount(titleText: "Payment Pending".localized  + " " + "\(gameDetails?.counts?.paymentPending ?? 0)", titleCount: paymentPending.count == 0 ? "0" : paymentPending.count.toString, index: 3)
                }
            }
            
            
        }else{
            
            if(joinedList.count == 0) {
                
                (self.joinedResultVC as? TeamStatusResultsViewController)?.tblViewteamStatusResults?.tableHeaderView = nil
                (self.joinedResultVC as? TeamStatusResultsViewController)?.teamStatusDataSource?.items?.removeAll()
                (self.joinedResultVC as? TeamStatusResultsViewController)?.setTableViewBgView()
                self.requestsResultVC?.tblViewteamStatusResults?.reloadData()
                if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                    self.captainrequestsResultVC?.tblViewteamStatusResults.reloadData()
                }
                if ((self.joinedResultVC as? TeamStatusResultsViewController)?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                    (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonSelectAll?.isHidden = false
                }else{
                    (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonSelectAll?.isHidden = true
                }
                (self.joinedResultVC as? TeamStatusResultsViewController)?.dataUpdated()
                
            } else {
                (self.joinedResultVC as? TeamStatusResultsViewController)?.tblViewteamStatusResults?.tableHeaderView = (self.joinedResultVC as? TeamStatusResultsViewController)?.viewCountHeaderView
                
                (self.joinedResultVC as? TeamStatusResultsViewController)?.joinedTeamModel = (isJoined :  true , joinedTeamModel : joinedList, model:gameDetails, pendingPaymentJoined:paymentPending)
                
                (self.joinedResultVC as? TeamStatusResultsViewController)?.teamStatusDataSource?.items = joinedList
                (self.joinedResultVC as? TeamStatusResultsViewController)?.setTableViewBgView()
                (self.joinedResultVC as? TeamStatusResultsViewController)?.tblViewteamStatusResults?.reloadData()
                if ((self.joinedResultVC as? TeamStatusResultsViewController)?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                    (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonSelectAll?.isHidden = false
                }else{
                    (self.joinedResultVC as? TeamStatusResultsViewController)?.buttonSelectAll?.isHidden = true
                }
                (self.joinedResultVC as? TeamStatusResultsViewController)?.dataUpdated()
            }
            
        }
        self.gamesTitleWithCount(titleText: "string.joined".localized  + " " + "\(gameDetails?.counts?.joined ?? 0)", titleCount: joinedList.count == 0 ? "0" : joinedList.count.toString, index: 0)
        
        // Setting Requested List data
        if self.requestsResultVC?.selectedFilterByPosition == nil{
            if (requestedList.count == 0) {
                
                self.requestsResultVC?.tblViewteamStatusResults?.tableHeaderView = nil

                self.requestsResultVC?.teamStatusDataSource?.items?.removeAll()
                self.requestsResultVC?.setTableViewBgView()
                self.requestsResultVC?.tblViewteamStatusResults?.reloadData()
                if (self.requestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                    self.requestsResultVC?.buttonSelectAll?.isHidden = false
                }else{
                    self.requestsResultVC?.buttonSelectAll?.isHidden = true
                }
                requestsResultVC?.dataUpdated()

            } else {
                
                self.requestsResultVC?.requestsTeamModel = (isRequests :  true , requestTeamModel : requestedList)
                self.requestsResultVC?.teamStatusDataSource?.items = requestedList
                self.requestsResultVC?.tblViewteamStatusResults?.reloadData()
                if (self.requestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                    self.requestsResultVC?.buttonSelectAll?.isHidden = false
                }else{
                    self.requestsResultVC?.buttonSelectAll?.isHidden = true
                }
                self.requestsResultVC?.btnFilter?.isHidden = !(^UserSingleton.shared.loggedInUser?.data?.clubAccount)
                requestsResultVC?.dataUpdated()

            }
            if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                self.gamesTitleWithCount(titleText: "Captains".localized  + " " + "\(gameDetails?.counts?.captainRequests ?? 0)"/*"Captains.Requests".localized*/, titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 1)
                
                self.gamesTitleWithCount(titleText: "string.requests".localized  + " " + "\(gameDetails?.counts?.requested ?? 0)", titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 2)
            }else{
                self.gamesTitleWithCount(titleText: "string.requests".localized  + " " + "\(gameDetails?.counts?.requested ?? 0)", titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 1)
            }
            
        }
        
        if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
        
            if self.captainrequestsResultVC?.selectedFilterByPosition == nil{
                if (captainRequests.count == 0) {
                    
                    self.captainrequestsResultVC?.tblViewteamStatusResults?.tableHeaderView = nil
                    
                    self.captainrequestsResultVC?.teamStatusDataSource?.items?.removeAll()
                    self.captainrequestsResultVC?.setTableViewBgView()
                    self.captainrequestsResultVC?.tblViewteamStatusResults?.reloadData()
                    if (self.captainrequestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                        self.captainrequestsResultVC?.buttonSelectAll?.isHidden = false
                    }else{
                        self.captainrequestsResultVC?.buttonSelectAll?.isHidden = true
                    }
                    captainrequestsResultVC?.dataUpdated()
                    
                } else {
                    
                    self.captainrequestsResultVC?.requestsTeamModel = (isRequests :  true , requestTeamModel : captainRequests)
                    self.captainrequestsResultVC?.teamStatusDataSource?.items = captainRequests
                    self.captainrequestsResultVC?.tblViewteamStatusResults?.reloadData()
                    if (self.captainrequestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                        self.captainrequestsResultVC?.buttonSelectAll?.isHidden = false
                    }else{
                        self.captainrequestsResultVC?.buttonSelectAll?.isHidden = true
                    }
                    self.captainrequestsResultVC?.btnFilter?.isHidden = !(^UserSingleton.shared.loggedInUser?.data?.clubAccount)
                    captainrequestsResultVC?.dataUpdated()
                    
                }
                
            }
            if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                self.gamesTitleWithCount(titleText: "Captains".localized  + " " + "\(gameDetails?.counts?.captainRequests ?? 0)"/*"Captains.Requests".localized*/, titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 1)
                
                self.gamesTitleWithCount(titleText: "string.requests".localized  + " " + "\(gameDetails?.counts?.requested ?? 0)", titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 2)
            }else{
                self.gamesTitleWithCount(titleText: "string.requests".localized  + " " + "\(gameDetails?.counts?.requested ?? 0)", titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 1)
            }

        }
        
        
        // Setting Invited List data
        
        if (invitedList.count == 0) {
            
            self.invitesResultVC?.tblViewTeamStatusInvitesResults?.tableHeaderView = nil

            self.invitesResultVC?.teamStatusInvitesDataSource?.items?.removeAll()
            self.invitesResultVC?.setTableViewBgView()
            self.invitesResultVC?.inviteTeamModel = (isInvite :  true , inviteTeamModel : invitedList , gameId : ^self.gameData.gameId)
            if (self.invitesResultVC?.inviteTeamModel.inviteTeamModel?.count ?? 0) > 0 {
                self.invitesResultVC?.buttonSelectAll?.isHidden = false
            }else{
                self.invitesResultVC?.buttonSelectAll?.isHidden = true
            }
            self.invitesResultVC?.tblViewTeamStatusInvitesResults?.reloadData()
            invitesResultVC?.dataUpdated()

        } else {
            self.invitesResultVC?.buttonSelectAll?.isHidden = false
            
            self.invitesResultVC?.inviteTeamModel = (isInvite :  true , inviteTeamModel : invitedList , gameId : ^self.gameData.gameId)
            self.invitesResultVC?.teamStatusInvitesDataSource?.items = invitedList
            self.invitesResultVC?.tblViewTeamStatusInvitesResults?.reloadData()
            invitesResultVC?.dataUpdated()

        }
        if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
            self.gamesTitleWithCount(titleText: "string.invites".localized  + " " + "\(gameDetails?.counts?.invited ?? 0)" , titleCount: invitedList.count == 0 ? "0" : invitedList.count.toString, index: 3)
        }else{
            self.gamesTitleWithCount(titleText: "string.invites".localized  + " " + "\(gameDetails?.counts?.invited ?? 0)", titleCount: invitedList.count == 0 ? "0" : invitedList.count.toString, index: 2)
        }
        
    }
    
    func apiGetFilterRequestsInGame(filterPosition:LanguageHandlerString?) {
          
        APIManager.shared.request(with: GameEndPoint.getFilterRequests(gameId: gameData.gameId, positionId: filterPosition?._id), completion: { [self] (response) in
              
              switch response {
                  
              case .success(let responseValue):
                  
                  guard let response = responseValue  as? GetPeopleInGameModel else {return}
                  guard let model = response.data else {return}
                  guard let requestedList = model.requested else {return}
                  
                  
                  if (requestedList.count == 0) {
                    self.requestsResultVC?.teamStatusDataSource?.items?.removeAll()
                    self.requestsResultVC?.setTableViewBgView()
                    self.requestsResultVC?.tblViewteamStatusResults.reloadData()
                    if (self.requestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                        self.requestsResultVC?.buttonSelectAll.isHidden = false
                    }else{
                        self.requestsResultVC?.buttonSelectAll.isHidden = true
                    }
                    
                    
                  } else {
                    
                    self.requestsResultVC?.requestsTeamModel = (isRequests :  true , requestTeamModel : requestedList)
                    self.requestsResultVC?.teamStatusDataSource?.items = requestedList
                    self.requestsResultVC?.tblViewteamStatusResults.reloadData()
                    if (self.requestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                        self.requestsResultVC?.buttonSelectAll.isHidden = false
                    }else{
                        self.requestsResultVC?.buttonSelectAll.isHidden = true
                    }
                    
                  }
                  
                  if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                      guard let requestedList1 = model.captainRequests else {return}
                      if (requestedList1.count == 0) {
                          self.captainrequestsResultVC?.teamStatusDataSource?.items?.removeAll()
                          self.captainrequestsResultVC?.setTableViewBgView()
                          self.captainrequestsResultVC?.tblViewteamStatusResults.reloadData()
                          if (self.captainrequestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                              self.captainrequestsResultVC?.buttonSelectAll.isHidden = false
                          }else{
                              self.captainrequestsResultVC?.buttonSelectAll.isHidden = true
                          }
                          
                          
                      } else {
                          
                          self.captainrequestsResultVC?.requestsTeamModel = (isRequests :  true , requestTeamModel : requestedList1)
                          self.captainrequestsResultVC?.teamStatusDataSource?.items = requestedList1
                          self.captainrequestsResultVC?.tblViewteamStatusResults.reloadData()
                          if (self.captainrequestsResultVC?.teamStatusDataSource?.items?.count ?? 0) > 0 {
                              self.captainrequestsResultVC?.buttonSelectAll.isHidden = false
                          }else{
                              self.captainrequestsResultVC?.buttonSelectAll.isHidden = true
                          }
                          
                      }
                      
                  }
                  
                  if ^gameDetails?.captainVsCaptain == true && ^gameDetails?.teamB?.isEmpty == true{
                      
                      self.gamesTitleWithCount(titleText: "Captains".localized + " " + "\(gameDetails?.counts?.captainRequests ?? 0)"/*"Captains.Requests".localized*/, titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 1)
                      
                      self.gamesTitleWithCount(titleText: "string.requests".localized  + " " + "\(gameDetails?.counts?.requested ?? 0)", titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 2)
                  }else{
                      
                      self.gamesTitleWithCount(titleText: "string.requests".localized  + " " + "\(gameDetails?.counts?.requested ?? 0)", titleCount: requestedList.count == 0 ? "0" : requestedList.count.toString, index: 1)
                  }
                  
              case.failure(let str, let msg):
                  Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                  
              }
          }, loader: true)
      }
}
