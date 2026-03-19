//
//  InviteToGroupViewController.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol AddPlayerToGroupDelegate: class {
    func addPlayerToGroup(players: [GroupMember]?)
}

class InviteToGroupViewController: BaseViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, AddPlayerToGroupDelegate, SelectedPlayerCellDelegate, ChatSearchDelegate {

    
    
    //MARK: - Outlets
    @IBOutlet weak var containerView: UIView?
    @IBOutlet weak var viewSlider: UIView?
    @IBOutlet  var btnCollectionSegments: [UIButton]?
    @IBOutlet weak var collectionViewSelectedPlayers: UICollectionView!
    @IBOutlet weak var lblPlayerCount: UILabel!
    @IBOutlet weak var constraintHeaderHeight: NSLayoutConstraint!
    @IBOutlet weak var subViewSelectedPlayers: UIView!
    @IBOutlet weak var vwHeader: AnimatableView!
    @IBOutlet weak var segmentBgColor: UIView!
    @IBOutlet weak var btnDone: UIButton!
    
    //MARK:- Properties
    var point : CGPoint?
    var selectedIndex:Int = 0
    var explorationResultIndex : Int?
    let segmentControllerHome = SJSegmentedViewController()
    lazy var playerListVC = R.storyboard.chat.playersInviteListViewController()
    lazy var gameListVC = R.storyboard.chat.lastGameInviteListViewController()
    var segmentViewDataSource:SegmentViewDataSource? {
        didSet {
            segmentControllerHome.delegate = segmentViewDataSource
        }
    }
    var isForEdit = false
    var currentMembers: [GroupMember]?
    var groupId: String?
    weak var delegateEditGroup: EditGroupDelegate?
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

//        themeService.rx
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (segmentBgColor.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnDone.rx.backgroundColor))
//
////            .bind({ $0.headerViewBackgroundColor }, to: (subViewNavBar.rx.backgroundColor))
////            .bind({ $0.editProfileButtonTitleColor }, to: (lblGroupName.rx.textColor))
////            .bind({ $0.editProfileButtonTitleColor }, to: (lblGroupInfo.rx.textColor))
////            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitleActiveGames.rx.textColor))
////            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitlePopularVideos.rx.textColor))
////            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitlePopularPlayers.rx.textColor))
//            .disposed(by: self.disposeBag)

        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        if L102Language.isRTL {
            collectionViewSelectedPlayers.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        lblPlayerCount.text = "\(0) " + "players selected".localized
        constraintHeaderHeight.constant = 0
        setupSegments()
     //   self.addBottomView()
    }
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        UIView.animate(withDuration: 0.25) { [weak self] in
            self?.point = self?.viewSlider?.center
            self?.point?.x = (sender.center.x)
            self?.viewSlider?.center = (self?.point!)!
        }
        btnCollectionSegments?.forEach() {$0.setTitleColor($0.tag == sender.tag ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) :  #colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)}
        self.viewSlider?.layoutIfNeeded()
    }
    
    func setupSegments() {
        
        guard let playerListVC = playerListVC , let gameListVC = gameListVC  else {return}
        playerListVC.delegate = self
        playerListVC.isForEdit = isForEdit
        playerListVC.currentMembers = currentMembers
        gameListVC.delegate = self
        gameListVC.isForEdit = isForEdit
        gameListVC.currentMembers = currentMembers
        setupSegmentView(segments: [playerListVC, gameListVC])
        setupPagination(selectedIndex)
        segmentControllerHome.view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        segmentControllerHome.segmentedScrollView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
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
    
    //MARK: - Actions
    
    override func btnBack(_ sender: UIButton) {
        super.btnBack(sender)
        ChatGroupDataController.shared.clearData()
    }
    
    @IBAction func btnActnSegmentChanged(_ sender: UIButton) {
        setupPagination(sender.tag)
    }
    
    @IBAction func doneBtnAction(_ sender: Any) {
        if ChatGroupDataController.shared.selectedPlayers.isEmpty {
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "Please select players for group".localized, type: .info)
            return
        }
        
        apiCreateGroup()
    }
    
    @IBAction func searchBtnAction(_ sender: Any) {
        guard let searchVC = R.storyboard.chat.chatSearchViewController() else {return}
        searchVC.isForGroup = true
        searchVC.currentMembers = ((currentMembers ?? []) + ChatGroupDataController.shared.selectedPlayers)
        searchVC.delegate = self
        self.pushVC(searchVC)
    }
    
    //MARK: - CollectionView delegate and datasource
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.selectedGroupPlayerCell.rawValue, for: indexPath)
        (cell as? SelectedGroupPlayerCell)?.player = ChatGroupDataController.shared.selectedPlayers[indexPath.item]
        (cell as? SelectedGroupPlayerCell)?.delegate = self
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ChatGroupDataController.shared.selectedPlayers.count
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
    
    return CGSize(width: 60, height: 66)
    }
    
    //MARK: - AddPlayerToGroupDelegate
    func addPlayerToGroup(players: [GroupMember]?) {
        
        guard let players = players else { return }
        
        let sharedController = ChatGroupDataController.shared
        
        players.forEach { (player) in
            
            let results = sharedController.selectedPlayers.filter() {$0._id == player._id}
            if results.isEmpty && player._id != UserSingleton.shared.loggedInUser?.data?._id {
                
                sharedController.selectedPlayers.append(player)
                collectionViewSelectedPlayers.reloadData()
                
                if (sharedController.selectedPlayers.count > 1){
                    
                    collectionViewSelectedPlayers.scrollToItem(at: IndexPath(item: (sharedController.selectedPlayers.count - 1), section: 0), at: .centeredHorizontally, animated: true)
                    
                }
                
                lblPlayerCount.text = "\(sharedController.selectedPlayers.count) " + (sharedController.selectedPlayers.count == 1 ? "player selected".localized : "players selected".localized)
            }
        }
        playerListVC?.newPlayerAdder(member: players.count > 1 ? nil : players.first)
        gameListVC?.newPlayerAdder()
        constraintHeaderHeight.constant = sharedController.selectedPlayers.isEmpty ? 0 : 112
        self.view.layoutIfNeeded()
    }
    
    //MARK: - SelectedPlayerCellDelegate
    func didRemovePlayer(player: GroupMember?) {
        let sharedController = ChatGroupDataController.shared
        
        sharedController.selectedPlayers = sharedController.selectedPlayers.filter() { $0._id != player?._id }
        collectionViewSelectedPlayers.reloadData()
        lblPlayerCount.text = "\(sharedController.selectedPlayers.count) " + (sharedController.selectedPlayers.count == 1 ? "player selected".localized : "players selected".localized)
        playerListVC?.newPlayerAdder(member: player)
        gameListVC?.newPlayerAdder()
        constraintHeaderHeight.constant = sharedController.selectedPlayers.isEmpty ? 0 : 112
        self.view.layoutIfNeeded()
    }
    
    //MARK: - Create group
    func apiCreateGroup() {
        let playerIDs = ChatGroupDataController.shared.selectedPlayers.map() { /$0._id }
        guard let json = self.convertArrayOfImageIntoJson(array: playerIDs) else { return } //array to json
        if isForEdit {
            apiAddNewMembers(members: json)
            return
        }
        APIManager.shared.request(withImage: HomeEndPoint.createGroupChat(groupName: /ChatGroupDataController.shared.groupName, members: json) , image: ChatGroupDataController.shared.groupImage, imageName : "groupImage")  {[weak self] (response) in
            self?.handleCreateGroup(response: response)
        }
    }
    
    func handleCreateGroup(response: Response) {
        
        switch response {
            //TO DO Phase 3
        case .success(_):
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.groupCreated.get()), object: nil, userInfo: nil)
            for viewController in self.navigationController?.viewControllers ?? [] {
                if viewController is LMRootViewController {
                    ChatGroupDataController.shared.clearData()
                    UserDefaults.standard.set(true, forKey: "InviteGroupPopVc")
                    UserDefaults.standard.synchronize()
                    self.navigationController?.popToViewController(viewController, animated: true)
                }
            }
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK: - add group
    func apiAddNewMembers(members: Any) {
        guard let groupId = groupId else {
            debugPrint("ERROR groupId nil")
            return
        }
        APIManager.shared.request(with: HomeEndPoint.addGroupMember(groupId: groupId, members: members, deepLink: nil), completion: {[weak self] (response) in
            self?.handleAddMembers(response: response)
        }, loader: true)
    }
    
    func handleAddMembers(response: Response) {
        
        switch response {
            
        case .success(let data):
            guard let responseObj = data as? EditGroupResponse else { return }
            delegateEditGroup?.didAddPlayers(playerCount: responseObj.memberCount)
            ChatGroupDataController.shared.clearData()
            popVC()
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK: - ChatSeachDelegate
    func didSelect(player: UserDetails) {
        let member = GroupMember(userName: player.userName,
                                 profilePicURL: player.profilePicURL,
                                 _id: player._id,
                                 isFollowing: false,//player.isFollowing,
                                 fullName: player.fullName)
        member.isAdded = true
        let result = currentMembers?.contains(where: { (groupMember) -> Bool in
            return member._id == groupMember._id
        }) ?? false
        if !result {
            addPlayerToGroup(players: [member])
        }
    }
}
