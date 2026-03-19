//
//  FixtureInviteRequestVC.swift
//  Grintafy
//
//  Created by admin on 09/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class FixtureInviteRequestVC: UIViewController {
    
    @IBOutlet weak var btnBackArrow: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var noDataView: UIView!
    @IBOutlet weak var inviteRequestTV: UITableView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    var selectedTitle = ""
    var selectedTab = ""
    var pagination = false
    var pageNo: Int = 1
    var totalCount: Int = 0
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playGameResults = [GameDetailData]()
    var pullControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        inviteRequestTV.registerCell(GamesTVCell.className)
        inviteRequestTV.separatorStyle = .none
        
        inviteRequestTV.dataSource = self
        inviteRequestTV.delegate = self
      //  tableViewGameDetail.backgroundColor = .clear
        
       // tableViewGameDetail.registerCell(FixturerNewVotingTVCell.className)
       // tableViewGameDetail.registerCell(PastAndUpcomingTVCell.className)
        let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        lblNoDataTxt?.text = "No Results Found".localized
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        inviteRequestTV.addSubview(pullControl) // not required when using UITableViewController

        lblTitle.text = selectedTitle.localized
        if L102Language.isRTL{
            btnBackArrow.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        
        switch selectedTab {
        case "Request":
            getGamePlayApi(status: "requested", pullRefreshh: false)
        case "Invite":
            getGamePlayApi(status: "invited", pullRefreshh: false)
        case "Payment":
            getGamePlayApi(status: "payment", pullRefreshh: false)
        default:
            break
        }
 
    }
    
    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
        
        self.pageNo = 1
        self.pagination = false
        self.totalCount = 0
        
        
        switch selectedTab {
        case "Request":
            getGamePlayApi(status: "requested", pullRefreshh: true)
        case "Invite":
            getGamePlayApi(status: "invited", pullRefreshh: true)
        case "Payment":
            getGamePlayApi(status: "payment", pullRefreshh: true)
        default:
            break
        }
    }
    
    
    func getGamePlayApi(status:String,pullRefreshh : Bool) {
        if pagination == false{
            if pullRefreshh == false{
                if !playGameResults.isEmpty, totalCount <= playGameResults.count {
                    return
                }
            }
            APIManager.shared.request(with: HomeEndPoint.getPlayRequest(pageNo: pageNo, type: "game", status: status), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleGamePlayResponse(response: response,status:status)
                
            }, loader: (pageNo == 1))
            
        }else{
            if pagination == true{
                APIManager.shared.request(with: HomeEndPoint.getPlayRequest(pageNo: pageNo, type: "game", status: status), completion: { [weak self] (response) in
                    //  self?.isLoadingMoreData = false
                    self?.handleGamePlayResponse(response: response,status:status)
                    
                }, loader: (pageNo == 1))
                }
            }
    }
    
    
    func handleGamePlayResponse(response: Response,status:String) {
        switch response {
        case .success(let data):
            guard let gameData = data as? SearchGameData, let list = gameData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
          
            if pageNo == 1{
                //  DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                playGameResults.removeAll()
                totalCount = list.count
                playGameResults = list
              //  dataSource?.items = playGameResults
                //  }
            }else{
                //   DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                playGameResults = playGameResults + list
               // dataSource?.items = playGameResults
            }
 
             
            inviteRequestTV.reloadData()
            pullControl.endRefreshing()

            if playGameResults.count == 0{
                self.noDataView.isHidden = false
            }else{
                self.noDataView.isHidden = true
            }
            if list.isEmpty{
                inviteRequestTV.switchRefreshFooter(to: .noMoreData)
            }else{
                inviteRequestTV.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                inviteRequestTV.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNo += 1
                    self?.pagination = true
                    self?.getGamePlayApi(status: status, pullRefreshh: false)
                }
            }
            
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }

    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
}

extension FixtureInviteRequestVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    return playGameResults.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            if playGameResults.count > 0{
                let gameData = playGameResults[indexPath.row]
                    if let cell = tableView.dequeueReusableCell(withIdentifier: GamesTVCell.className, for: indexPath) as? GamesTVCell{
                        cell.selectionStyle = .none
                        //cell.confi()
                        let games = playGameResults[indexPath.row]
                        if games.friends?.count == 0 || games.friends == nil {
                            cell.stackViewJoinee.isHidden = true
                            cell.viewJoineeFriendHeghtConstraint.constant = 0
                            cell.stackJoineeBottomConstraint.constant = 10
                            cell.belowViewHeight.constant = 70 + 30
                            if games.captainVsCaptain == true || games.captainSet == true{
                                //self.dataSource?.cellHeight = 346
                            }else{
                               // self.dataSource?.cellHeight = 229
                            }
                        }else if games.joinedCount == 0{
                            cell.stackViewJoinee.isHidden = true
                            cell.viewJoineeFriendHeghtConstraint.constant = 0
                            cell.stackJoineeBottomConstraint.constant = 10
                            cell.belowViewHeight.constant = 70 + 30
                            if games.captainVsCaptain == true || games.captainSet == true{
                               // self.dataSource?.cellHeight = 346
                            }else{
                              //  self.dataSource?.cellHeight = 229
                            }
                        }else{
                            cell.stackViewJoinee.isHidden = false
                            cell.viewJoineeFriendHeghtConstraint.constant = 24
                            cell.stackJoineeBottomConstraint.constant = 16
                            cell.belowViewHeight.constant = 104 + 40
                            if games.captainVsCaptain == true || games.captainSet == true{
                               // self.dataSource?.cellHeight = 380
                            }else{
                              //  self.dataSource?.cellHeight = 263
                            }
                        }
                        cell.item = games
                        cell.btnShare.tag = indexPath.row
                        let gameData = playGameResults[indexPath.row]
                        
                        cell.clouserGameShare = {[self] tag in
                      //      guard let gameData = games else {return}
                            GIFLoader.shared.showGIFLoaderXib()
                            let gameData = playGameResults[tag]
                            let date = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                            let time = gameData.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                            
                            let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^gameData.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                            let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^gameData.title) \n التاريخ و الوقت: \(^date) \(^gameData.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                            
                            let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^gameData.title) \n Date & Time: \(^date) \(^gameData.time) \n Click on the link for more details! \nGrintafy your game‼️"
                            
                            let msg = self.getShareMessage(title: ^gameData.title, date: ^date, time: ^time,type:"tryout")
                            
                            let text = L102Language.isSpanish ? spanishMsg : msg
                            
                    //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^gameData._id, txt: ^text)
                        }
                        
                        
                        return cell
                    }
                
            }
        return UITableViewCell()

    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            if playGameResults.count > 0 {
                let games = playGameResults[indexPath.row]
                if games.advertisement == nil {
                  //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.controllerTypee = "NewSearchResultsVC"
                    vc.gameId = games._id
                    self.pushVC(vc)
                }
            }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            if playGameResults.count > 0 {
                let dataaType = playGameResults[indexPath.row]
                if dataaType.advertisement == nil{
                    let games = playGameResults[indexPath.row]
                    if games.friends?.count == 0 || games.friends == nil {
                        if games.captainVsCaptain == true || games.captainSet == true{
                            return 326 + 40 + 40 //+ 23//346
                        }else{
                            return 229 + 40 + 40// + 23
                        }
                    }else if games.joinedCount == 0{
                        if games.captainVsCaptain == true || games.captainSet == true{
                            return 326 + 40 + 40 //+ 23//346
                        }else{
                            return 229 + 40 + 40 //+ 23
                        }
                    }else{
                        if games.captainVsCaptain == true || games.captainSet == true{
                            return 360 + 40 + 40 //+ 23//380
                        }else{
                            return 263 + 40 + 40 //+ 23
                        }
                    }
                }else{
                   if dataaType.advertisement?.url == "" || dataaType.advertisement?.url == nil {
                        let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) //103
                        return heightAdvertisement
                    }else{
                        let heightAdvertisement = ((dataaType.advertisement?.media?.first?.ratio ?? 0.32) * self.view.bounds.width) + 133 + 20
                        return heightAdvertisement
                    }
                }
            }
        
        return UITableView.automaticDimension
    }
}
