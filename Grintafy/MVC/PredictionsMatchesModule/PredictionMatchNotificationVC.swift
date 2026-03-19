//
//  PredictionMatchNotificationVC.swift
//  Grintafy
//
//  Created by admin on 26/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PredictionMatchNotificationVC: UIViewController {
    
    @IBOutlet weak var notificationTV: UITableView!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var bckImage: UIImageView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var imgViewTopHeader: GrintafyPlayerCardImageView!
    
    var clouserUpdateDot :(()->())?
    let cellNotificationIdentifier = "PredictionNotificationTVCell"
    var pageNo:Int = 1
    var pagination = false
    var countNotification:Int = 0
    var notificationListArr = [NotificationItem]()
    var clouserBackUpdate : ((Int,String)->())?
    var selectedLeagueID:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerCell()
        getPredictionMatchNotification()
    }
    
    func registerCell(){
        notificationTV.register(UINib(nibName: cellNotificationIdentifier, bundle: nil), forCellReuseIdentifier: cellNotificationIdentifier)
    
        notificationTV.dataSource = self
        notificationTV.delegate = self
        notificationTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 50, right: 0)
        notificationTV.es.addPullToRefresh { [weak self] in
            self?.countNotification = 0
            self?.pageNo = 1
            self?.getPredictionMatchNotification()
        }
        
        if L102Language.isRTL {
            bckImage?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        
        let objectTopNoti = NotificationItem()
        objectTopNoti?.senderImage = "https://cdn-assets.grintafy.com/assets/newLogo.png"
        imgViewTopHeader?.data = objectTopNoti
        imgViewTopHeader?.isFemale = false
        
        
        lblNoData?.text = "alert.noDataAvailable".localized
      //  imgViewTopHeader?.loadImageWithUrl(with: URL(string: "https://cdn-assets.grintafy.com/assets/newLogo.png"))
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        clouserUpdateDot?()
        self.popVC()
    }

}

// MARK: - Table View Methods
extension PredictionMatchNotificationVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notificationListArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: cellNotificationIdentifier, for: indexPath) as? PredictionNotificationTVCell {
            cell.selectionStyle = .none
            if notificationListArr.count > 0{
                let notiData = notificationListArr[indexPath.row]
                if notiData.match != nil{
                    cell.viewMatchMain.isHidden = false
                    cell.viewMatchTopConstraint?.constant = 20
                    cell.viewMatchHeightConstraint?.constant = 134
                    cell.matches = notiData.match
                }else{
                    cell.viewMatchMain.isHidden = true
                    cell.viewMatchTopConstraint?.constant = 0
                    cell.viewMatchHeightConstraint?.constant = 0
                }
                cell.lblTitle.text = notiData.title
                cell.lblNotiMessage.text = notiData.message
               if L102Language.isRTL{
                    cell.lblNotiMessage.textAlignment = .right
                }
               // cell.imgViewSenderImage?.loadImageWithUrl(with: URL(string: notiData.senderImage ?? ""))
                cell.imgViewSenderImage?.data = notiData
                cell.getTimeDifference(timeStamp: notiData.timeStamp)
               // cell.imgViewSenderImage?.image = UIImage(named: "ic_place_holder")
               // if let imageUrl = model.senderId?.profilePicURL?.thumbnail{
//                    cell.imgViewSenderImage?.loadImageWithUrl(with: URL(string: notiData.senderImage ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
               // }
             //   cell.imgViewSenderImage?.shield =
                cell.imgViewSenderImage?.isFemale = false
            }
            return cell
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        if notificationListArr.count > 0{
            let notiData = notificationListArr[indexPath.row].match?.round ?? 0
            let notiLeagueIdData = notificationListArr[indexPath.row].leagueId
            self.clouserBackUpdate?(notiData, ^notiLeagueIdData)
            self.popVC()
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
}

extension PredictionMatchNotificationVC{
    func getPredictionMatchNotification(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getNotificationMatchePredict(pageNo: pageNo, leagueId: selectedLeagueID), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                self?.notificationTV.es.stopPullToRefresh()
                guard let matchData = responseValue as? NotificationsResponseModel, let list = matchData.data?.notifications else {
                    return
                }
                print(list.count)
               
                self?.countNotification = list.count +  (self?.countNotification ?? 0)
                self?.pagination = false
              
                if self?.pageNo == 1{
                    self?.notificationListArr.removeAll()
                    self?.notificationListArr = list
                 
                }else{
                    if let listArr = self?.notificationListArr{
                        self?.notificationListArr = listArr + list
                    }
                }

                self?.notificationTV.reloadData()
                
                if self?.notificationListArr.count == 0 {
                    self?.viewNoData.isHidden = false
                }else{
                    self?.viewNoData.isHidden = true
                }
                
                if list.isEmpty{
                    self?.notificationTV.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.notificationTV.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                        self?.notificationTV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                            if self?.countNotification == list.count{
                                self?.notificationTV.es.stopPullToRefresh()
                                self?.notificationTV.switchRefreshFooter(to: .noMoreData)
                                return
                            }
                            self?.pageNo += 1
                            self?.pagination = true
                            self?.getPredictionMatchNotification()
                        }
                   
                }
                
                break
            case.failure(let str, _):
                self?.notificationTV.es.stopPullToRefresh()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.notificationTV.es.stopPullToRefresh()
            weakSelf.notificationTV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
}
