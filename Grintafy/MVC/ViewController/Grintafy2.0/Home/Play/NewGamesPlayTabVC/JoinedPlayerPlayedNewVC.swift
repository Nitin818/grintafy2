//
//  JoinedPlayerPlayedNewVC.swift
//  Grintafy
//
//  Created by admin on 12/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class JoinedPlayerPlayedNewVC: UIViewController {

    @IBOutlet weak var bckBtn: UIButton!
    @IBOutlet weak var lblJoinedTitle: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var joinedTV: UITableView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    var pagination = false
    var pageNo: Int = 1
    var totalCount: Int = 0
    var lat = LocationManager.shared.latitude.rounded(toPlaces: 7)
    var lng = LocationManager.shared.longitude.rounded(toPlaces: 7)
    var playGameResults = [GameDetailData]()
    var pullControl = UIRefreshControl()
    var gameId = ""
    var teamJoinedDataSource : TableViewDataSource?
    var joinedPlayerArr = [PlayerIdData]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        joinedTV.registerCell(UserTVCell.className)
        joinedTV.separatorStyle = .none
//        
//        joinedTV.dataSource = teamJoinedDataSource
//        joinedTV.delegate = teamJoinedDataSource
     /*   let attributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        pullControl.attributedTitle = NSAttributedString(string: "Pull to refresh".localized, attributes: attributes)
        pullControl.tintColor = .white
        pullControl.addTarget(self, action: #selector(pulledRefreshControl(_:)), for: UIControl.Event.valueChanged)
        joinedTV.addSubview(pullControl)*/ // not required when using UITableViewController
        
        
        
        lblNoDataTxt?.text = "No Results Found".localized
        lblJoinedTitle.text = "Joined Players".localized
        if L102Language.isRTL{
            bckBtn.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        
        configureJoinedPlayerTV()
        getJoinedPlayerApi()
    }
    
//    @objc func pulledRefreshControl(_ refreshControl: UIRefreshControl) {
//        
//        self.pageNo = 1
//        self.pagination = false
//        self.totalCount = 0
//        
//    }
    
    //MARK: - Configure Table View
    func configureJoinedPlayerTV() {
        teamJoinedDataSource = TableViewDataSource.init(items:  joinedPlayerArr , tableView: joinedTV, cellIdentifier: UserTVCell.className, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? UserTVCell
            cell?.chatJoinedHidden = true
            guard let indexPath = indexpath?.row else {return}
            
            let player = self?.joinedPlayerArr[indexPath]
            cell?.item2 = player
            

            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
       
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            
            return nil
        })
        
        teamJoinedDataSource?.cellHeight = 70
        
        joinedTV.delegate = teamJoinedDataSource
        joinedTV.dataSource = teamJoinedDataSource
        joinedTV.reloadData()
    }
  
    
    func getJoinedPlayerApi() {
     
            APIManager.shared.request(with: HomeEndPoint.getJoinList(gameId: gameId), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                self?.handleJoinedPlayerResponse(response: response)
                
            }, loader: (pageNo == 1))
            
        
    }
    
    func handleJoinedPlayerResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let userData = data as? JoinedNewPlayerData, let list = userData.data else {
//                if pageNo > 1 {
//                    pageNo -= 1
//                }
                return
            }
            self.pagination = false
          
            joinedPlayerArr.removeAll()
            joinedPlayerArr = list
            teamJoinedDataSource?.items = list
            joinedTV.reloadData()

            if joinedPlayerArr.count == 0{
                self.viewNoData.isHidden = false
            }else{
                self.viewNoData.isHidden = true
            }
            
        case .failure(let str, _):
//            if pageNo > 1 {
//                pageNo -= 1
//            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    @IBAction func didTapBack(_ sender: UIButton) {
        self.popVC()
    }

}
