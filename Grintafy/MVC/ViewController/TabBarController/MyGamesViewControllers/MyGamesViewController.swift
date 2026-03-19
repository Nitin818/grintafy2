//
//  MyGamesViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 06/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SideMenu

class MyGamesViewController: BaseViewController , MyGamesResultsViewControllerDelegate   {
    
    //MARK: - Properties
    
    var segmentedViewController : SJSegmentedViewController?
    var selectedSegment: SJSegmentTab?
    
    
    var headerController        : MyGamesHeaderViewController?
    
    var createdGamesResultVC    : MyGamesResultsViewController?
    var upcomingGamesResultVC   : MyGamesResultsViewController?
    var requestedGamesResultVC  : MyGamesResultsViewController?
    var requestGamesResultVC    : MyGamesResultsViewController?
    var playedGamesResultVC     : MyGamesResultsViewController?
    
    var isFirstTime = true
    var isShowLoader = true
    
    
    //MARK: - Life Cycle Function
    
    override func viewDidLoad() {
        
        segmentedViewController = SJSegmentedViewController()
        
        setupChilds()
        setupUI()
        
        super.viewDidLoad()
        
        automaticallyAdjustsScrollViewInsets = false
        
        NotificationCenter.default.addObserver(self, selector: #selector(updateGameListModel), name: .refreshMyGameScreen, object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        apiMyGames()
        
        if isFirstTime {
            
            if L102Language.isRTL {
                
                segmentedViewController?.delegate?.didMoveToPage!(createdGamesResultVC!, segment: segmentedViewController?.segments[4], index: 0)
//                segmentedViewController?.setSelectedSegmentAtArabic(4 , animated: false)//todo sj
                
            } else {
                
                segmentedViewController?.delegate?.didMoveToPage!(createdGamesResultVC!, segment: segmentedViewController?.segments[0], index: 0)
                segmentedViewController?.setSelectedSegmentAt(0 , animated: false)
            }
            
            segmentedViewController?.segmentedScrollView.layoutIfNeeded()
            
            isFirstTime = false
        }
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        
//        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])
    }
    
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
    }
    
  
    //MARK: - Setup SJSegmentedScrollView
    
    func setupUI() {
        
        addChild(segmentedViewController!)
        self.view.addSubview((segmentedViewController?.view)!)
        
        segmentedViewController?.view.frame = CGRect(x: 0, y: UIScreen.main.bounds.height >= 812 ? 44.0 : 20.0 , width: self.view.bounds.width, height: self.view.bounds.height + 40.0 )
        segmentedViewController?.didMove(toParent: self)
    }
    
    //MARK: - set up childs
    
    func setupChilds() {
        
        createdGamesResultVC = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        createdGamesResultVC?.title = "  " + "Created".localized + "  "
        createdGamesResultVC?.gameSectionType = .Created
        createdGamesResultVC?.delegate = self
        
        upcomingGamesResultVC = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        upcomingGamesResultVC?.title = "   " + "Upcoming".localized + "  "
        upcomingGamesResultVC?.gameSectionType = .Upcoming
        upcomingGamesResultVC?.delegate = self
        
        requestedGamesResultVC = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        requestedGamesResultVC?.title = "    " + "Requested".localized
        requestedGamesResultVC?.gameSectionType = .Requested
        requestedGamesResultVC?.delegate = self

        
        requestGamesResultVC = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        requestGamesResultVC?.title = "Invites".localized
        requestGamesResultVC?.gameSectionType = .Request
        requestGamesResultVC?.delegate = self

        
        playedGamesResultVC = StoryboardScene.MyGames.myGamesResultsViewController.instantiate()
        playedGamesResultVC?.title =  "Played".localized
        playedGamesResultVC?.gameSectionType = .Played
        playedGamesResultVC?.delegate = self
        
        setUpPagination()
    }
    
    
    func myGamesTitleWithCount (titleText : String ,titleCount : String , index : Int) {
        
        segmentedViewController?.segments[index].setTitle(titleText + " " + titleCount)
        selectedSegment?.layoutIfNeeded()
    }
    
    
    //MARK: - setup Pagination
    func setUpPagination() {
        
        headerController =  StoryboardScene.MyGames.myGamesHeaderViewController.instantiate()
        segmentedViewController?.headerViewController = headerController
        segmentedViewController?.headerViewHeight = 56.0  //NavigationBar Height + Status Bar Height
        
        guard let createdVC = createdGamesResultVC , let upcomingVC = upcomingGamesResultVC ,let requestedVC = requestedGamesResultVC ,let requestVC = requestGamesResultVC  ,let playedVC = playedGamesResultVC else {return}
        
        segmentedViewController?.segmentControllers = [createdVC, upcomingVC, requestedVC, requestVC, playedVC]
        segmentedViewController?.headerViewOffsetHeight = 56.0
        
        segmentedViewController?.selectedSegmentViewHeight = 2.0
        guard let font = UIFont(name: HelperNames.fontBoldName.get(), size: 15) else {return}
        segmentedViewController?.segmentTitleFont = font
        
        segmentedViewController?.segmentBounces = false
        segmentedViewController?.automaticallyAdjustsScrollViewInsets = false
        
        
        segmentedViewController?.segmentTitleColor = #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315)
        segmentedViewController?.selectedSegmentViewColor = .white
        segmentedViewController?.segmentBackgroundColor = #colorLiteral(red: 0.1674376428, green: 0.1674425602, blue: 0.167439878, alpha: 1)
        
        segmentedViewController?.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0, opacity: 0)
        
        segmentedViewController?.showsHorizontalScrollIndicator = false
        segmentedViewController?.showsVerticalScrollIndicator   = false
        segmentedViewController?.delegate = self
        
        
    }
    
    //MARK: - MyGamesResultsViewControllerDelegate && Notification func same Name
    
    @objc func updateGameListModel() { 
        apiMyGames()
    }
    
}

//MARK: -  SJSegmented ViewController Delegate
extension MyGamesViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if selectedSegment != nil {
            selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
        }
        
        if (segmentedViewController?.segments.count)! > 0 {
            
            selectedSegment = segmentedViewController?.segments[index]
            selectedSegment?.titleColor(.white)
        }
    }
}

extension MyGamesViewController {
    
    func apiMyGames() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.myGames(offset: String(format:"%i", dateOffset)), completion: {[weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
                guard let model = responseValue  as? MyGamesModel else {return}
                self?.isShowLoader = false
                self?.setMyGameListData(model: model)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isShowLoader)
    }
    
    
    func setMyGameListData (model : MyGamesModel) {
        
        
        guard let createdGames = model.data?.created  , let upcomingGames = model.data?.upcoming , let requestedGames = model.data?.requested ,let requestGames = model.data?.request ,let playedGames = model.data?.played else {return}
        
        //Setting Created Games data
        if (createdGames.count == 0) {
            
            self.createdGamesResultVC?.setupEmptySearchHeader()
            self.myGamesTitleWithCount(titleText: "Created".localized, titleCount: "", index: 0)
            self.createdGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
        } else {
            
            self.createdGamesResultVC?.viewBackgroundPlaceholder.isHidden = true
            self.createdGamesResultVC?.createdGamesModel = (isCreatedGames :  true , createdGamesModel : createdGames)
            self.createdGamesResultVC?.myGamesDataSource?.items = createdGames
            self.createdGamesResultVC?.tblViewMyGamesCreated.reloadData()
            self.createdGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            self.myGamesTitleWithCount(titleText: "Created".localized, titleCount: createdGames.count.toString, index: 0)
        }
        
        // Setting Upcoming Games data
        
        if (upcomingGames.count == 0) {
            
            self.upcomingGamesResultVC?.setupEmptySearchHeader()
            self.myGamesTitleWithCount(titleText: "Upcoming".localized, titleCount: "" , index: 1)
            self.upcomingGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            
        } else {
            
            self.upcomingGamesResultVC?.viewBackgroundPlaceholder.isHidden = true
            self.upcomingGamesResultVC?.upcomingGamesModel = (isUpcomingGames :  true , upcomingGamesModel : upcomingGames)
            self.upcomingGamesResultVC?.myGamesDataSource?.cellIdentifier = CellIdentifiers.MyGamesTableViewCell.rawValue
            self.upcomingGamesResultVC?.myGamesDataSource?.items = upcomingGames
            self.upcomingGamesResultVC?.tblViewMyGamesCreated.reloadData()
            self.upcomingGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            self.myGamesTitleWithCount(titleText: "Upcoming".localized, titleCount: upcomingGames.count.toString, index: 1)
        }
        
        // Setting Requested Games data
        
        if (requestedGames.count == 0) {
            
            self.requestedGamesResultVC?.setupEmptySearchHeader()
            self.myGamesTitleWithCount(titleText: "Requested".localized, titleCount: "", index: 2)
            self.requestedGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
        } else {
            
            self.requestedGamesResultVC?.viewBackgroundPlaceholder.isHidden = true
            self.requestedGamesResultVC?.viewMyGamesHeader.frame.size.height = 0.0
            self.requestedGamesResultVC?.myGamesDataSource?.cellIdentifier = CellIdentifiers.MyGamesTableViewCell.rawValue
            
            self.requestedGamesResultVC?.requestedGamesModel = (isRequestedGames :  true , requestedGamesModel : requestedGames)
            self.requestedGamesResultVC?.myGamesDataSource?.items = requestedGames
            self.requestedGamesResultVC?.tblViewMyGamesCreated.reloadData()
            self.requestedGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            
            self.myGamesTitleWithCount(titleText: "Requested".localized, titleCount: requestedGames.count.toString, index: 2)
        }
        
        // Setting Request Games data
        if (requestGames.count == 0) {
            
            self.requestGamesResultVC?.setupEmptySearchHeader()
            self.myGamesTitleWithCount(titleText: "Invites".localized, titleCount: "", index: 3)
            self.requestGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            
        } else {
            
            self.requestGamesResultVC?.viewBackgroundPlaceholder.isHidden = true
            self.requestGamesResultVC?.myGamesDataSource?.cellIdentifier = CellIdentifiers.MyGamesTableViewCell.rawValue
            self.requestGamesResultVC?.requestGamesModel = (isRequestGames :  true , requestGamesModel : requestGames)
            self.requestGamesResultVC?.myGamesDataSource?.items = requestGames
            self.requestGamesResultVC?.tblViewMyGamesCreated.reloadData()
            self.requestGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            self.myGamesTitleWithCount(titleText: "Invites".localized, titleCount: requestGames.count.toString, index: 3)
            
        }
        
        // Setting Played Games data
        if (playedGames.count == 0) {
            
            self.playedGamesResultVC?.setupEmptySearchHeader()
            self.myGamesTitleWithCount(titleText:  "Played".localized, titleCount: "", index: 4)
            self.playedGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
        } else {
            
            self.playedGamesResultVC?.viewBackgroundPlaceholder.isHidden = true
            
            self.playedGamesResultVC?.myGamesDataSource?.cellIdentifier = CellIdentifiers.MyGamesTableViewCell.rawValue
            self.playedGamesResultVC?.playedGamesModel = (isPlayedGames :  true , playedGamesModel : playedGames)
            self.playedGamesResultVC?.myGamesDataSource?.items = playedGames
            self.playedGamesResultVC?.tblViewMyGamesCreated.reloadData()
            self.playedGamesResultVC?.tblViewMyGamesCreated.endHeaderRefreshing()
            
            self.myGamesTitleWithCount(titleText: "Played".localized , titleCount: playedGames.count.toString, index: 4)
        }
        
    }
}
