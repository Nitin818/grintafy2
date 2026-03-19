//
//  DiscoverPlayerListNewVC.swift
//  Grintafy
//
//  Created by admin on 29/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverPlayerListNewVC: UIViewController {

    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var playersTV: UITableView!
    @IBOutlet weak var lblFilterTxt: UILabel!
    @IBOutlet weak var viewPlayerNoData: UIView!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var lblNoResult: UILabel!
    
    var pagination = false
    var pageNo: Int = 1
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playersListArr = [PlayerIdData]()
    var playersTopListArr = [PlayerData]()
    var countGame:Int = 0
    var isFilterApplied = false
    var minAge = 0.0
    var maxAge = 0.0
    var minRatedBy = 0.0
    var maxRatedBy = 0.0
    var city:String?
    var sortOrder:String?
    private var arrayList:[LanguageHandlerString] = []
    var countryId : String?
    var updateFollowClouser:((String,String,Bool)->())?

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerCell()
        apiList(pageNo: 1, search: nil)
        getPlayerListingApi(city: nil, maxAge: nil, minAge: nil, minRatedBy: nil, maxRatedBy: nil, sortOrder: nil)
    }
    
    func registerCell(){
        playersTV.register(UINib(nibName: "DiscoverPlayerListingNewTVCell", bundle: nil), forCellReuseIdentifier: "DiscoverPlayerListingNewTVCell")
        
        
        playersTV.register(UINib.init(nibName: "EliteTopPlayerCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.EliteTopPlayerCell.rawValue)
        
        playersTV.backgroundColor = .clear
        playersTV.backgroundView?.backgroundColor = .clear
        
        playersTV.es.addPullToRefresh { [weak self] in
            self?.countGame = 0
            self?.pageNo = 1
           if self?.isFilterApplied == true{
               self?.getPlayerListingApi(city: self?.city ?? "", maxAge: Int(self?.maxAge ?? 60), minAge: Int(self?.minAge ?? 8), minRatedBy: Int(self?.minRatedBy ?? 0), maxRatedBy: Int(self?.maxRatedBy ?? 100) , sortOrder: self?.sortOrder)
            }else{
                self?.getPlayerListingApi(city: nil, maxAge: nil, minAge: nil, minRatedBy: nil, maxRatedBy: nil, sortOrder: nil)

            }
        }
        if L102Language.isRTL {
            btnBack?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        lblHeaderTitle?.text = "PlayersNew".localized
        lblFilterTxt?.text = "play.filters".localized
    }
    
    //MARK: IB Actions
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    @IBAction func filterClicked(_ sender: UIButton) {
        let vc = StoryboardScene.SideMenu.discoverPlayerListingFilterNewViewController.instantiate()
        vc.delegate = self
        vc.arrayList = self.arrayList
        vc.isFilterApplied = self.isFilterApplied
        vc.modalPresentationStyle = .fullScreen
        if self.isFilterApplied == true{
            vc.minAge = self.minAge
            vc.maxAge = self.maxAge
            vc.minRatedBy = self.minRatedBy
            vc.maxRatedBy = self.maxRatedBy
            vc.city = city ?? "All"
            vc.sortOrder = sortOrder ?? ""
        }
     //   self.pushVC(vc)
        ez.topMostVC?.presentVC(vc)
    }
    
}

// MARK: - Table View Methods
extension DiscoverPlayerListNewVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // If top players exist, add one extra row at top
        return playersTopListArr.isEmpty ? playersListArr.count : playersListArr.count + 1
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let hasTopCell = !playersTopListArr.isEmpty

        if hasTopCell && indexPath.row == 0 {
            // Top Players Cell
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "EliteTopPlayerCell", for: indexPath) as? EliteTopPlayerCell else {
                return UITableViewCell()
            }
            cell.topPlayers = playersTopListArr
            cell.delegate = self
            cell.backgroundColor = .clear
            cell.contentView.backgroundColor = .clear
            cell.selectionStyle = .none
            return cell
        }

        // Player List Cell
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverPlayerListingNewTVCell", for: indexPath) as? DiscoverPlayerListingNewTVCell else {
            return UITableViewCell()
        }

        let modelIndex = hasTopCell ? indexPath.row - 1 : indexPath.row

        guard modelIndex >= 0 && modelIndex < playersListArr.count else {
            return UITableViewCell() // Prevent out-of-bounds
        }

        let player = playersListArr[modelIndex]

        cell.selectionStyle = .none
        cell.btnFollow.tag = modelIndex
        cell.btnInvite.tag = modelIndex
        cell.item2 = player

        cell.followClouser = { [weak self] tag in
            guard let self = self else { return }

            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }

            let id = self.playersListArr[tag]._id ?? ""
            let isFollowing = self.playersListArr[tag].isFollowing == true
            let followStatus = isFollowing ? "0" : "1"

            self.apiFollow(isFollow: followStatus, id: id) {
                self.playersListArr[tag].isFollowing = !isFollowing
                self.updateFollowClouser?(id, followStatus, !isFollowing)
                cell.updateFollowBtn(following: !isFollowing)
            }
        }

        cell.inviteClouser = { [weak self] tag in
            guard let self = self else { return }

            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }

            let id = self.playersListArr[tag]._id
            let vc = StoryboardScene.DiscoverPlayer.gameListViewController.instantiate()
            vc.playerId = id
            self.pushVC(vc)
        }

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }

        let hasTopCell = !playersTopListArr.isEmpty
        let modelIndex = hasTopCell ? indexPath.row - 1 : indexPath.row

        if modelIndex >= 0 && modelIndex < playersListArr.count {
            let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()
            vc.otherUserId = playersListArr[modelIndex]._id
            self.pushVC(vc)
        }
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if !playersTopListArr.isEmpty && indexPath.row == 0 {
            //            if UIDevice().type == .iPhone15ProMax || UIDevice().type == .iPhone14ProMax || UIDevice().type == .iPhone16ProMax{
            //                return 430
            //            }
            print("Simulator Identifier:", ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] ?? "nil")
            print("Device Name:", DeviceInfo.modelName())
            if UIScreen.main.nativeBounds.height >= 2796 {
                return 430
            }
            return 400 // Elite top player cell height
        }
        return 272 // Regular player listing cell height
    }
}

extension DiscoverPlayerListNewVC {
    func getPlayerListingApi(city: String?,maxAge: Int?,minAge: Int?,minRatedBy: Int?,maxRatedBy: Int?,sortOrder: String?) {
            APIManager.shared.request(with: HomeEndPoint.getPlayerList(lat: lat, long: lng, pageNo: pageNo,city: city,maxAge: maxAge,minAge: minAge,minRatedBy: minRatedBy,maxRatedBy: maxRatedBy,sortOrder: sortOrder), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleGamePlayResponse(response: response)
                
            }, loader: (pageNo == 1))
    }
    
    func handleGamePlayResponse(response: Response) {
        switch response {
        case .success(let data):
            playersTV.es.stopPullToRefresh()
            guard let gameData = data as? PlayerListModel, let list = gameData.data?.players else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            print(list.count)
            self.countGame = list.count +  self.countGame

            self.pagination = false
          
            if pageNo == 1{
                playersListArr.removeAll()
                playersListArr = list
                if let topPlay = gameData.data?.topPlayers{
                    playersTopListArr = topPlay
                }
             
            }else{
                playersListArr = playersListArr + list
            }

            playersTV.reloadData()
            
            if playersListArr.count == 0{
                self.viewPlayerNoData.isHidden = false
            }else{
                self.viewPlayerNoData.isHidden = true
            }
       
            if list.isEmpty{
                playersTV.switchRefreshFooter(to: .noMoreData)
            }else{
                playersTV.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                playersTV.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    if self?.countGame == gameData.data?.count{
                        self?.playersTV.es.stopPullToRefresh()
                        self?.playersTV.switchRefreshFooter(to: .noMoreData)
                        return
                    }
                    self?.pageNo += 1
                    self?.pagination = true
                    if self?.isFilterApplied == true{
                        self?.getPlayerListingApi(city: self?.city ?? "", maxAge: Int(self?.maxAge ?? 60), minAge: Int(self?.minAge ?? 8), minRatedBy: Int(self?.minRatedBy ?? 0), maxRatedBy: Int(self?.maxRatedBy ?? 100) , sortOrder: self?.sortOrder)
                     }else{
                         self?.getPlayerListingApi(city: nil, maxAge: nil, minAge: nil, minRatedBy: nil, maxRatedBy: nil, sortOrder: nil)

                     }
                  //  self?.getPlayerListingApi(city: nil, maxAge: nil, minAge: nil, minRatedBy: nil, maxRatedBy: nil, sortOrder: nil)
                }
            }
            
        case .failure(let str, _):
            playersTV.es.stopPullToRefresh()
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
   /* func apiFollow (isFollow : String?,id:String?) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: id, notificationId: nil) , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                NotificationCenter.default.post(name: Notification.Name(rawValue: NotificationNames.playerFollowUnfollow.get()) , object: nil , userInfo: nil)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }*/
    
    func apiFollow(isFollow: String?, id: String?, completion: (() -> Void)? = nil) {
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: id, notificationId: nil), completion: { [weak self] response in
            switch response {
            case .success(_):
                NotificationCenter.default.post(name: Notification.Name(rawValue: NotificationNames.playerFollowUnfollow.get()), object: nil, userInfo: nil)
                completion?() // ✅ Call the completion after success
            case .failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiList(pageNo:Int?,search:String?){
        
        let userData = UserSingleton.shared.loggedInUser?.data
        countryId = userData?.nationality?._id
        
        guard let cityRouter = GetLocation.City("\(^countryId)").get() as? Router else {return}
        
        APIManager.shared.request(with: cityRouter , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
              
                let item1 = LanguageHandlerString(_id: "", ar: "All".localized, en: "All".localized)
                
                self?.arrayList.append(contentsOf: [item1])
                if let responseData = responses.data {
                    self?.arrayList.append(contentsOf: responseData)
                }
                
               // self?.arrayList = responses.data ?? []

              //  self?.update(items: self?.arrayList ?? [], animate: false)
                
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
        
    }
}

extension DiscoverPlayerListNewVC : DelegatePlayerFilter{
    func filterApplied(maxAge: Double?, minAge: Double?, minRatedBy: Double?, maxRatedBy: Double?, city: String?, sortOrder: String?, isFilterApplied: Bool) {
        self.pageNo = 1
        self.pagination = false
        self.isFilterApplied = isFilterApplied
        self.maxAge = maxAge ?? 60
        self.minAge = minAge ?? 8
        self.minRatedBy = minRatedBy ?? 0
        self.maxRatedBy = maxRatedBy ?? 100
        self.city = city ?? nil
        self.sortOrder = sortOrder ?? nil
        
        if isFilterApplied == true{
            getPlayerListingApi(city: self.city, maxAge: Int(self.maxAge), minAge: Int(self.minAge), minRatedBy: Int(self.minRatedBy), maxRatedBy: Int(self.maxRatedBy) , sortOrder: self.sortOrder)
        }else{
            getPlayerListingApi(city: nil, maxAge: nil, minAge: nil, minRatedBy: nil, maxRatedBy: nil, sortOrder: nil)
        }
    }
}

extension DiscoverPlayerListNewVC : PlayerListTableViewCellDelegate{
    func openOtherUserProfile(model: PlayerData?, indexPath: IndexPath?) {
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = model?._id
        self.pushVC(vc)
    }
}
