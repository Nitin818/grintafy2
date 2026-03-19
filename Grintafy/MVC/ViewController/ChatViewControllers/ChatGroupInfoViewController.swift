//
//  ChatGroupInfoViewController.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import MXParallaxHeader
import SDWebImage
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

protocol EditGroupDelegate: class {
    func didAddPlayers(playerCount: Int)
    func didEditInfo(imageUrl: String?, name: String?)
    func didRemoveOtherPlayer()
    func didLeftGroup()
}

extension EditGroupDelegate {
    func didRemoveOtherPlayer() {}
    func didLeftGroup() {}
}

class ChatGroupInfoViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource, EditGroupDelegate, MemberCellDelegate {
    
    @IBOutlet var viewHeader: UIView!
    @IBOutlet weak var lcConstraintsHeaderTop: NSLayoutConstraint?
    @IBOutlet weak var imgViewCover: UIImageView!
    @IBOutlet weak var lblGroupName: UILabel!
    @IBOutlet weak var lblGroupInfo: UILabel!
    @IBOutlet weak var subViewMenuOptions: UIView!
    @IBOutlet weak var btnAddPlayers: UIButton!
    @IBOutlet weak var btnDeleteGroup: UIButton!
    @IBOutlet weak var btnEditGroup: UIButton!
    @IBOutlet weak var btnLeaveGroup: UIButton!
    @IBOutlet weak var subViewNavBar: UIView!
    @IBOutlet weak var btnMenu: UIButton!
    @IBOutlet weak var separator1: UIView!
    @IBOutlet weak var separator2: UIView!
    @IBOutlet weak var separator3: UIView!
    
    var groupDetails: ChatGroupDetails?{
        didSet{
            btnEditGroup.isHidden = ^groupDetails?.creator?._id != ^UserSingleton.shared.loggedInUser?.data?._id
            separator1.isHidden = ^groupDetails?.creator?._id != ^UserSingleton.shared.loggedInUser?.data?._id
        }
    } //set after response
    var groupId: String?
    var groupName: String?
    var groupImageUrl: String?
    var hasLeftTheGroup = false
    var isDeleted = false
    weak var delegateEditGroup: EditGroupDelegate?
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.backgroundColor }, to: (vwBg.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (viewHeader.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (subViewNavBar.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGroupName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGroupInfo.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitleActiveGames.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitlePopularVideos.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblTitlePopularPlayers.rx.textColor))
            .disposed(by: self.disposeBag)

        }


    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        subViewNavBar.layer.zPosition = 111
        subViewMenuOptions.isHidden = true
        btnMenu.isHidden = hasLeftTheGroup || isDeleted
        setupParallaxHeader()
        setupGroupData(createdOn: "")
        getGroupDetails()
        imgViewCover.addTapGesture {[weak self] (gesture) in
            self?.showImageViewer(original: self?.groupImageUrl, thumbnail: self?.groupImageUrl, refernceView: (self?.imgViewCover)!, thumbnailImg: self?.imgViewCover.image)
        }
        
        btnAddPlayers.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
        btnDeleteGroup.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
        btnEditGroup.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
        btnLeaveGroup.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
    }
    
    func setupGroupData(createdOn: String?) {
        lblGroupName.text = groupName
        lblGroupInfo.text = createdOn
        imgViewCover?.image = R.image.ic_cover_group()
        if let imgUser = groupImageUrl, !imgUser.isEmpty {
            imgViewCover?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: R.image.ic_cover_group(), options: .highPriority, completed: nil)
        }
    }
    
    func setupParallaxHeader() {
        // Parallax Header
        tableView.parallaxHeader.view = viewHeader
        if #available(iOS 11.0, *) {
            tableView.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        lcConstraintsHeaderTop?.constant = UIScreen.main.bounds.height >= 812 ? 32 : 20
        tableView.parallaxHeader.mode = .fill
        var headerHeight: CGFloat = UIScreen.main.bounds.height >= 812 ? 460 : 440
        if !GLiveConstants.isGliveEnabled {
            headerHeight -= 30
        }
        tableView.parallaxHeader.height = headerHeight
        tableView.parallaxHeader.minimumHeight = 0//UIScreen.main.bounds.height >= 812 ? 96 : 64
    }
    
    //MARK: - APIs
    func getGroupDetails() {
        guard let groupId = groupId else { return }
        
        APIManager.shared.request(with: HomeEndPoint.getGroupDetails(groupId: groupId), completion: {[weak self] (response) in
            self?.handleGroupDetailsApi(response: response)
        }, loader: true)
    }
    
    func handleGroupDetailsApi(response: Response) {
        switch response {
            
        case .success(let responseValue):
            guard let groupDetails = responseValue as? ChatGroupDetails else { return }
            self.groupDetails = groupDetails
            self.groupImageUrl = groupDetails.groupImage?.original
            self.groupName = groupDetails.groupName
            if let creationDate = groupDetails.createdOn?.stringToFullDateFormat() {
                let txt = "Created on".localized + " " + creationDate.dateToStringWithLocale(format: DateFormat.dd_MMM_yyyy.get(), locale: (L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue))
               setupGroupData(createdOn: txt)
            }
            tableView.reloadData()
            if groupDetails.isCreator {
                btnLeaveGroup.isHidden = true
                separator3.isHidden = true
            } else {
                btnDeleteGroup.isHidden = true
                btnAddPlayers.isHidden = true
                separator2.isHidden = true
                separator3.isHidden = true
            }
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func removeFromGroup(memberId: String?, memberName: String) {
        guard let groupId = groupId else { return }
        
        APIManager.shared.request(with: HomeEndPoint.leftGroupMember(groupId: groupId, members: memberId, memberName: memberName, isDeleted: "false"), completion: {[weak self] (response) in
            self?.handleRemoveFromGroupApi(response: response, memberId: memberId)
            
        }, loader: true)
    }
    
    func handleRemoveFromGroupApi(response: Response, memberId: String?) {
        switch response {
            
        case .success(_):
            let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^self.groupId]
            SocketIOManager.sharedInstance.leaveGroupChat(chatType: .customGroup, data: sendMessageParam as! [String : String], completionHandler: { (_) in
            })
            
            if memberId == nil {
                delegateEditGroup?.didLeftGroup()
                popVC()
            } else {
                groupDetails?.members = groupDetails?.members?.filter() { $0._id != memberId }
                tableView.reloadData()
                delegateEditGroup?.didRemoveOtherPlayer()
            }
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func deleteGroupApi() {
        guard let groupId = groupId else { return }
        
        APIManager.shared.request(with: HomeEndPoint.leftGroupMember(groupId: groupId, members: nil, memberName: "Dummy", isDeleted: "true"), completion: {[weak self] (response) in
            self?.handleDeleteGroupApi(response: response)
            
            }, loader: true)
    }
    
    func handleDeleteGroupApi(response: Response) {
        switch response {
            
        case .success(_):
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.groupCreated.get()), object: nil, userInfo: nil)
            //TO DO Phase 3
            for viewController in self.navigationController?.viewControllers ?? [] {
                if viewController is LMRootViewController {
                    ChatGroupDataController.shared.clearData()
                    self.navigationController?.popToViewController(viewController, animated: true)
                }
            }
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK: - Tableview datasource delegate methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 0 ? (groupDetails?.creator == nil ? 0 : 1) : ^groupDetails?.members?.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: R.reuseIdentifier.groupMemberCell.identifier) as? GroupMemberCell
        cell?.delegate = self
        cell?.indexPath = indexPath
        if indexPath.section == 0 {
            cell?.member = groupDetails?.creator
        } else {
            cell?.member = groupDetails?.members?[indexPath.row]
        }
        cell?.imgViewMember.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        cell?.btnChat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_message_active") : #imageLiteral(resourceName: "ic_chat_group") , for: .normal)
//        cell?.btnChat.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblUsername.rx.textColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblRating.rx.textColor)!))
            .disposed(by: self.disposeBag)

        return cell!
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.memberListHeaderCell.rawValue)
        let titleLabel = headerView?.viewWithTag(1) as? UILabel
        titleLabel?.text = section == 0 ? "Group admin".localized : ("\(^groupDetails?.members?.count) " + (^groupDetails?.members?.count == 1 ? "Group member".localized : "Group members".localized))
        
        return headerView
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let memberId = indexPath.section == 0 ? groupDetails?.creator?._id : groupDetails?.members?[indexPath.row]._id
        guard let id = memberId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        self.presentVC(navigationController)
    }
    
    //MARK: - Member cell delegate methods
    func memberCellLongPressed(member: GroupMember?, indexPath: IndexPath?) {
        if indexPath?.section != 0 && member?._id != UserSingleton.shared.loggedInUser?.data?._id && ^groupDetails?.isCreator && !isDeleted {
            DispatchQueue.main.async {[weak self] in
                self?.playerTapped(member: member)
            }
        }
    }
    
    func showImageViewer(original: String?, thumbnail:String?, refernceView : UIView, thumbnailImg: UIImage?) {
        
        let imgUrl = URL(string : ^original)
        let thmbUrl = URL(string: ^thumbnail)
        
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
        let thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
        img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
        
        let galleryPreview = INSPhotosViewController(photos: [img], initialPhoto: img, referenceView: refernceView)
        self.present(galleryPreview, animated: true, completion: nil)
    }
    
    //MARK: - Actions
    @IBAction func menuBtnAction(_ sender: Any) {
        subViewMenuOptions.isHidden = false
    }
    
    @IBAction func addPlayersAction(_ sender: Any) {
        guard let groupDetails = groupDetails else {
            getGroupDetails()
            return
        }
        
        if let addVC = R.storyboard.chat.inviteToGroupViewController() {
            addVC.isForEdit = true
            var currentMembers: [GroupMember] = groupDetails.members ?? []
            if let admin = groupDetails.creator {
                currentMembers.append(admin)
            }
            addVC.currentMembers = currentMembers
            addVC.groupId = groupId
            addVC.delegateEditGroup = self
            self.pushVC(addVC)
        }
        subViewMenuOptions.isHidden = true
    }
    
    @IBAction func editGroupBtnAction(_ sender: Any) {
        if let createGroupVC = R.storyboard.chat.createGroupViewController() {
            createGroupVC.groupId = groupId
            createGroupVC.groupName = groupName
            createGroupVC.groupImageUrl = groupImageUrl
            createGroupVC.delegateEditGroup = self
            createGroupVC.isForEdit = true
           self.pushVC(createGroupVC)
        }
        subViewMenuOptions.isHidden = true
    }
    
    @IBAction func deleteGroupBtnAction(_ sender: Any) {
        subViewMenuOptions.isHidden = true
        
        let alert = UIAlertController(title: nil, message:"Are you sure you want to delete this group?".localized, preferredStyle: UIAlertController.Style.alert)
        
        alert.addAction(UIAlertAction(title:"Yes".localized  , style: UIAlertAction.Style.default , handler: {[weak self] action in
            
            self?.deleteGroupApi()
        }))
        
        alert.addAction(UIAlertAction(title: "No".localized  , style: UIAlertAction.Style.cancel , handler: nil))
        
        self.present(alert, animated: true, completion: nil)
    }
    
    @IBAction func leaveGroupBtnAction(_ sender: Any) {
        subViewMenuOptions.isHidden = true
        guard let name = UserSingleton.shared.loggedInUser?.data?.fullName else { return }
        
        let alert = UIAlertController(title: nil, message:"Are you sure you want to leave this group?".localized, preferredStyle: UIAlertController.Style.alert)
        
        alert.addAction(UIAlertAction(title:"Yes".localized  , style: UIAlertAction.Style.default , handler: {[weak self] action in
            
            self?.removeFromGroup(memberId: nil, memberName: name)
        }))
        
        alert.addAction(UIAlertAction(title: "No".localized  , style: UIAlertAction.Style.cancel , handler: nil))
        
        self.present(alert, animated: true, completion: nil)
    }
    
    @IBAction func hideMenuSubView(_ sender: Any) {
        subViewMenuOptions.isHidden = true
    }
    
    func playerTapped(member: GroupMember?) {
        guard let memberId = member?._id, let name = member?.fullName else { return }
        UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Remove from group".localized]) { [weak self] (str) in
            if str == "Remove from group".localized {
                
                let alert = UIAlertController(title: nil, message: ("Do you want to remove".localized + " \(name)?" ), preferredStyle: UIAlertController.Style.alert)
                
                alert.addAction(UIAlertAction(title:"Yes".localized  , style: UIAlertAction.Style.default , handler: {[weak self] action in
                    
                    self?.removeFromGroup(memberId: memberId, memberName: name)
                }))
                
                alert.addAction(UIAlertAction(title: "No".localized  , style: UIAlertAction.Style.cancel , handler: nil))
                
                self?.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    //MARK: EditGroupDelegate
    func didAddPlayers(playerCount: Int) {
        self.getGroupDetails()
        self.delegateEditGroup?.didAddPlayers(playerCount: playerCount)
    }
    
    func didEditInfo(imageUrl: String?, name: String?) {
        groupName = name
        groupImageUrl = imageUrl
        lblGroupName.text = name
        if let imgUser = groupImageUrl, !imgUser.isEmpty {
            imgViewCover?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: imgViewCover.image, options: .highPriority, completed: nil)
        }
        
        delegateEditGroup?.didEditInfo(imageUrl: imageUrl, name: name)
    }
}
