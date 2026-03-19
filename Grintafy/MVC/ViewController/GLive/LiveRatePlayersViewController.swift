//
//  LiveRatePlayersViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 2/27/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


class LiveRatePlayersViewController: BaseViewController,RatingViewDelegate ,LivePlayerCardDelegate {
    
    var liveGameData:LiveGameData? {
        didSet {
            setGameDetailModel(data: liveGameData)
        }
    }
    var isListViewEnabled: Bool = false {
        didSet {
            UIView.animate(withDuration: 0.5, delay: 0,
                           options: UIView.AnimationOptions.curveEaseInOut,
                           animations: { [weak self] in
                            self?.tableView.reloadData()
                }, completion: nil)
        }
    }
    var gameId: String?
    var gameData: GameDetailModel?
    var members = [TeamMember]()
    let disposeBag = DisposeBag()
    
    @IBOutlet weak var lblPlayers: UILabel?
    @IBOutlet weak var btnCardListOption: UIButton?
    @IBOutlet var vwBackground: UIView!
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        vwBackground.backgroundColor = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //AppMode.isDarkMode ?  #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : .black
        
        tableView.backgroundColor = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            //        .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            
            .disposed(by: self.disposeBag)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        
        getAllPlayers()
        lblPlayers?.text = nil
        
        let nib = UINib(nibName: CellIdentifiers.grintaCardHeaderView.rawValue, bundle: nil)
        tableView.register(nib, forHeaderFooterViewReuseIdentifier: CellIdentifiers.grintaCardHeaderView.rawValue)
        
        tableView.registerCell("LiveRatePlayerCell")
        btnCardListOption?.isSelected = true
        isListViewEnabled = ^btnCardListOption?.isSelected
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.view.endEditing(true)
    }
    
    func setGameDetailModel(data: LiveGameData?) {
        guard let data = data else { return }
        var dict:[String:Any] = [:]
        dict["date"] = data.date
        dict["time"] = data.time
        dict["title"] = data.title
        dict["address"] = data.address
        
        let gameDetailData = Mapper<GameDetailData>().map(JSON: dict)
        gameData = GameDetailModel(data: gameDetailData)
        
    }
    var liveRatingView:GLiveRatingView?
    
    func rateLivePlayer(playerData: RatePlayerData, gameId: String, gameDetailModel: GameDetailModel, starColor: UIColor, playerRated: @escaping ((Bool) -> Void)) {
        
        liveRatingView = GLiveRatingView(frame: self.view.bounds, delegate: self, playerData: playerData, gameId: gameId, gameDetailModel: gameDetailModel, starColor: starColor, playerRated: playerRated)
        self.view.addSubview(liveRatingView!)
        self.view.bringSubviewToFront(liveRatingView!)
    }
    
    func openRatingUI(_ index: Int, playerRated: ((_ success: Bool) -> Void)?) {
        let position = Position(primary: members[index].primaryPosition,
                                secondary: members[index].secondaryPosition)
        let ratePlayerData = RatePlayerData(userName: members[index].username,
                                            fullName: members[index].fullName,
                                            profilePicURL: members[index].profilePicURL,
                                            _id: members[index]._id, position: position)
        
        liveRatingView = GLiveRatingView(frame: self.view.bounds, delegate: self, playerData: ratePlayerData, gameId: gameId ?? "", gameDetailModel: gameData!, starColor: .red, playerRated: playerRated)
        liveRatingView?.ratingViewCollection.forEach { (view) in
            view.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        }
        self.view.addSubview(liveRatingView!)
        self.view.bringSubviewToFront(liveRatingView!)
        
        //        let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
        //        vc.playerData = ratePlayerData
        //        vc.gameId = gameId
        //        vc.gameDetailModel = gameData
        //        vc.starColor = .blue
        //        vc.screenDelegate = self
        //        vc.view.tag = 2222
        //        vc.playerRated = playerRated
        //        vc.isFromLive = true
        //        self.view.addSubview(vc.view)
        //        self.view.bringSubviewToFront(vc.view)
        //self.screenDelegate?.didTapOnRate(vc:vc)
    }
    
    func showAlert(){
        Alerts.shared.showConfirmationAlertWithActionBlock(title: "NotRatedAllSkills".localized, message: "", actionTitleYes: L102Language.isRTL ? "Yes".localized : "alertTitle.ok".localized, actionTitleNo: L102Language.isRTL ? "No".localized : "alertTitle.cancel".localized, viewController: self, actionYes: {[weak self] in
            if let router = self?.liveRatingView?.getRatingRouter(){
                self?.liveRatingView?.apiPlayerRating(router: router)
            }
            
            }, actionNo: {
                
        })
    }
    
    
    func dismissRatingView() {
        for view in self.view.subviews{
            if view.tag == 2222{
                view.removeFromSuperview()
            }
        }
    }
    
    
    //MARK: - APIs
    func getAllPlayers() {
        guard let gameId = gameId else { return }
        APIManager.shared.request(with: GLiveEndPoint.gamePlayersList(gameId: gameId), completion: {[weak self] (response) in
            self?.handlePlayersResponse(response: response)
            }, loader: true)
    }
    
    func handlePlayersResponse(response: Response) {
        
        switch response {
        case .success(let data):
            guard let list = data as? [TeamMember] else { return }
            members = list
            lblPlayers?.text = ["Total players".localized, "\(members.count)"].joined(separator: " • ")
            tableView.reloadData()
            
        case .failure(let str, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK:=> Action Methods
    @IBAction func btnListCardSwitchActions(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        isListViewEnabled = sender.isSelected
    }
    
}


//MARK: - Tableview datasource and delegate
extension LiveRatePlayersViewController:  UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isListViewEnabled ? members.count : 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.liveRatePlayerCell.rawValue, for: indexPath) as! LiveRatePlayerCell
        cell.player = members[indexPath.row]
        cell.lblPlayerName.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell.lblRatingCount.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell.lblPosition.textColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        cell.lblPosition.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        cell.vwBackground.backgroundColor = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : .black
        
        
        cell.imgProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        cell.btnRate.setBackgroundColor(members[indexPath.row].isRated ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.clear, forState: .normal)
        cell.btnRate.backgroundColor = members[indexPath.row].isRated ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.clear
        cell.btnRate.borderWidth = 1
        cell.btnRate.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        cell.btnRate.setTitle(members[indexPath.row].isRated ? "Rated".localized : "Rate".localized, for: .normal)
        cell.btnRate.setTitleColor(members[indexPath.row].isRated ? (AppMode.isDarkMode ? UIColor.black : UIColor.white) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)), for: .normal)
        
        
        let playerRated:((_ success: Bool) -> Void) = { [weak self] success in
            if success {
                self?.members[indexPath.row].isRated = true
                self?.tableView.reloadData()
                self?.getAllPlayers()
            }
        }
        
        cell.btnRate.addTapGesture { [weak self] (_) in
            
            if Utility.shared.guestLogin() { // Guest user not allowed to rate
                Utility.shared.showGuestLoginPopUp()
                return
            }
            self?.openRatingUI(indexPath.row, playerRated: playerRated)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "GrintaCardHeaderView") as? GrintaCardHeaderView else {
            fatalError()
        }
        headerView.teamMembers = members
        headerView.gameId = gameId
        headerView.gameData = gameData
        headerView.liveDelegate = self
        headerView.isFromLive = true
        return headerView
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return isListViewEnabled ? 0 : 400
    }
}
