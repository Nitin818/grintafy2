//
//  ChatLogsViewController.swift
//  Grintafy
//
//  Created by OSX on 13/08/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable
import SideMenu
import FirebaseAnalytics

class ChatLogsViewController: BaseTabViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var imageViewArrow: UIImageView!
    @IBOutlet weak var btnMore: UIButton!
    @IBOutlet weak var btnUnreadMessages: UIButton!
    @IBOutlet weak var btnAllMessages: UIButton!
    @IBOutlet weak var chatMoreOptionView: ViewMainHeaderBackground!
    @IBOutlet weak var containerView: UIView?
    @IBOutlet weak var viewSlider: UIView?
    @IBOutlet var btnCollectionSegments: [UIButton]?
    @IBOutlet var dotView: UIView!
    @IBOutlet weak var btnHistory: UIButton!
    @IBOutlet weak var vwHeader: AnimatableView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var vwPlayersGroup: UIView!

    //MARK:- Properties
    var point : CGPoint?
    var selectedIndex:Int = 0
    var explorationResultIndex : Int?
    let segmentControllerHome = SJSegmentedViewController()
    lazy var chatResultVC = R.storyboard.chat.chatListViewController()
    lazy var groupChatResultVC = R.storyboard.chat.groupChatListViewController()
    var segmentViewDataSource:SegmentViewDataSource? {
        didSet {
            segmentControllerHome.delegate = segmentViewDataSource
        }
    }
    var isAllMessagesSelected = true{
        didSet{
            
            let btnSelectedColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            let btnNotSelectedColor = UIColor.lightGray
            
            btnAllMessages.setTitleColor(isAllMessagesSelected ? btnSelectedColor : btnNotSelectedColor, for: .normal)
            
            btnUnreadMessages.setTitleColor(isAllMessagesSelected == false ? btnSelectedColor : btnNotSelectedColor, for: .normal)
            
        }
    }
    
    override func setUpTheme() {

        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        imageViewUserPic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        segmentControllerHome.backg
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwPlayersGroup.rx.backgroundColor))
            .bind({ $0.chatSliderColor }, to: (viewSlider!.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        chatMoreOptionView.backgroundColor = UIColor(hexString: "#222222")
        
//        if #available(iOS 15.0, *) {
//
//            btnAllMessages.titleEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? 0 : 12, bottom: 0, right: L102Language.isRTL ? 12 : 0)
//
//        } else {
//
//            btnAllMessages.titleEdgeInsets = UIEdgeInsets(top: 0, left: L102Language.isRTL ? 0 : 12, bottom: 0, right: L102Language.isRTL ? 12 : 0)
//
//        }
        
    }

    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imageViewArrow.isHidden = true
        
        
        let playerLoginData = UserSingleton.shared.loggedInUser?.data
        
        btnMore.isHidden = !(^playerLoginData?.userName == "grintafy" || ^playerLoginData?.userName == "grintafysupport" || ^playerLoginData?.userName == "grintafyegypt")
        
        setUpTheme()

        onViewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(socketDidConnect), name: NSNotification.Name(rawValue:NotificationNames.socketDidConnect.get()), object: nil)
        
        self.tabBarItem.badgeValue = UserSingleton.shared.unreadChatCountStringValue
      
//         let myTabBarItem4 = (self.tabBar.items?[3])! as UITabBarItem
        setTabBarIcon()

        isAllMessagesSelected = true
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()

        setTabBarIcon()

    }
    
    func setTabBarIcon(){
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        
        let normalImageName = "chatNewIconUnSelectTab".localized
        let darkImageName = "chatNewIconSelectTab".localized
        let lightImageName = "chatNewIconSelectTab".localized
        
        debugPrint("***normal image name****",normalImageName)
        self.tabBarItem.image = UIImage(named: normalImageName)
        
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarItem.title = "Chat".localized
        Analytics.logEvent("open_chats_page", parameters: nil)

        
        redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0

        
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "FEED_SWIPE_GESTURE"), object: nil, userInfo: ["value":false])

//        (self.tabBarController as? HomeTabBarViewController)?.stack?.isHidden = true
        
        setupDotHandler()
        
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.tabBarItem.title = ""
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
//        (self.tabBarController as? HomeTabBarViewController)?.stack?.isHidden = false
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    @IBAction func didTapUnreadMessages(_ sender: Any) {
        
        isAllMessagesSelected = false
        chatMoreOptionView.isHidden = true
        imageViewArrow.isHidden = true
        
        chatResultVC?.isUnread = true
        groupChatResultVC?.isUnread = true
        
        chatResultVC?.reloadList()
        groupChatResultVC?.reloadList()
    }
    
    @IBAction func didTapMore(_ sender: Any) {
        
        chatMoreOptionView.isHidden = !chatMoreOptionView.isHidden
        imageViewArrow.isHidden = chatMoreOptionView.isHidden

        
    }
    
    @IBAction func didTapAllMessages(_ sender: Any) {
        
        isAllMessagesSelected = true
        chatMoreOptionView.isHidden = true
        imageViewArrow.isHidden = true

        chatResultVC?.isUnread = false
        groupChatResultVC?.isUnread = false
        
        chatResultVC?.reloadList()
        groupChatResultVC?.reloadList()
    }
    
    
    @objc func socketDidConnect() {
        setupDotHandler()
    }
    
    func setupDotHandler() {
        //SocketIOManager.sharedInstance.removeHandlerForDot()
        SocketIOManager.sharedInstance.dotStatusListener { [weak self] (shouldShowDot) in
            self?.dotView.isHidden = (^self?.selectedIndex == 1 || !shouldShowDot)
        }
    }
    
    @IBAction func openHistory(_ sender: Any) {
        if let pastGameChatsVC = R.storyboard.chat.pastGamesChatListViewController()  {
            self.parent?.pushVC(pastGameChatsVC)
        }
    }
    
    @IBAction override func actionSearch(_ sender: UIButton) {
        EventsManager.logEvent(withNameString: "SearchClicked", infoDictionary: nil)
        guard let vc = R.storyboard.chat.chatSearchViewController() else {return}
        ez.topMostVC?.pushVC(vc)
    }
}

//MARK:- Custom Functions
extension ChatLogsViewController {
    
    ///MARK:- onViewDidLoad
    func onViewDidLoad() {
        setupSegments()
        getDotStatus()
    }
    
    //MARK:- To Setup Initial Segments
    func setupSegments() {
        
        guard let singleChat = chatResultVC , let grpChat = groupChatResultVC  else {return}
        singleChat.isGame = false
        setupSegmentView(segments: [singleChat, grpChat])
        setupPagination(selectedIndex)
        
        segmentControllerHome.view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        segmentControllerHome.segmentedScrollView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
    }
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        if sender.tag == 1 {
            unDotApi()
            groupChatResultVC?.updatedListOneTime()
        }
        
        UIView.animate(withDuration: 0.25) { [weak self] in
            self?.point = self?.viewSlider?.center
            self?.point?.x = (sender.center.x)
            self?.viewSlider?.center = (self?.point!)!
        }
        btnCollectionSegments?.forEach() {$0.setTitleColor($0.tag == sender.tag ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :  #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)}
        self.viewSlider?.layoutIfNeeded()
    }
    
    func setupPagination( _ index : Int? ) {
        
        self.scrollViewAnimate( ^(self.btnCollectionSegments?[^index])!)
        let totalSegments = segmentControllerHome.segments.count
        let temp = index//^L102Language.isRTL ? totalSegments - ^index - 1 : ^index
        segmentControllerHome.setSelectedSegmentAt(^temp , animated: false)
    }
    
    //MARK: - Segment View DataSource
    func setupSegmentView(segments: Array<UIViewController>?) {
        
        segmentViewDataSource = SegmentViewDataSource(segmentController: segmentControllerHome, containerView: containerView, segments: segments, segmentViewHeight: 0, segmentTitleFont: UIFont.boldSystemFont(ofSize: 16), segmentTitleColor:#colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.4760541524), selectedSegmentTitleFont: UIFont.boldSystemFont(ofSize: 16), selectedSegmentTitleColor: #colorLiteral(red: 0.3149277866, green: 0.4704856277, blue: 0.6754546762, alpha: 1), selectedSegmentBarHeight: 2, segmentShadow: SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear , radius: 0, opacity: 0) , selectedIndex: { (index) in
            
        }, movedToSegment: { [weak self] (viewController, sjSegmentTab, index) in
            
            guard let totalSegments = self?.segmentControllerHome.segments.count else {return}
            let temp = ^L102Language.isRTL ? totalSegments - index - 1 : index
            self?.explorationResultIndex =  temp
            
            if self?.selectedIndex != index {
                self?.selectedIndex = index
                self?.scrollViewAnimate( ^(self?.btnCollectionSegments?[^index])!)
            }
            
        })
    }
}

//MARK:- CollectionView Configure and Handling Functions
extension ChatLogsViewController {
    
    
}

//MARK:- TableView Configure and Handling Functions
extension ChatLogsViewController {
    
    
}


//MARK:- Button Actions
extension ChatLogsViewController {
    
    @IBAction func btnActnSegmentChanged(_ sender: UIButton) {
        setupPagination(sender.tag)
    }
    
}

//MARK:- API Functions
extension ChatLogsViewController {
    
}

//MARK:- Game Dot
extension ChatLogsViewController {
    func getDotStatus() {
        dotView.isHidden = true
        APIManager.shared.request(with: HomeEndPoint.gameDot, completion: { [weak self] (response) in
            self?.handleDotResponse(response: response)
            }, loader: false)
    }
    
    func handleDotResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let dotStatus = data as? DotStatus else { return }
            dotView.isHidden = (selectedIndex == 1 || !dotStatus.dot)
            
        case .failure(_):
            break
        }
    }
    
    func unDotApi() {
        dotView.isHidden = true
        APIManager.shared.request(with: HomeEndPoint.unDot, completion: { [weak self] (response) in
            self?.handleUnDotResponse(response: response)
            }, loader: false)
    }
    
    func handleUnDotResponse(response: Response) {
        switch response {
        case .success(_):
            break//
            
        case .failure(_):
            break
        }
    }
}


