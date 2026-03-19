//
//  ChallengeWinnersViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

enum ENUM_FEED_TYPES:String {
    case saff = "saff"
    case grintafy = "grintafy"
    case feedTab = "feed"
}

class ChallengeWinnersViewController: BaseViewController {

    @IBOutlet weak var dotImageView: UIImageView!
    @IBOutlet weak var btnFilter: UIButton!
    
    func getBackgroundImage(type:ENUM_FEED_TYPES )-> UIImage?{
        
        switch (type){
            
        case .grintafy,.feedTab:
            
           return AppMode.isDarkMode ? UIImage(named: "winner_bg") : UIImage(named: "winner_bg")
            
        case .saff:
            
            return AppMode.isDarkMode ? UIImage(named: "ic_bg_vote-1") : UIImage(named: "ic_bg_vote_white")
        }
        
    }
    
    @IBOutlet weak var tableViewWinners: UITableView!
    
    var tableViewDatasource:ChallengeWinnersTableDataSource?
    var challengeId:String?
    var type:String?{
        didSet{
            tableViewDatasource?.isSections = type == "grintafy"
            if (type == "grintafy"){
                btnFilter?.isHidden = false
            }
        }
    }
    var challenge:Challenge?
    var arrayListWinners:[WeekWinnerRoot] = []{
        didSet{
            
            tableViewDatasource?.items = arrayListWinners
            tableViewWinners.reloadData()
            
            if (self.arrayListWinners.isEmpty){
                
                self.tableViewWinners?.isHidden = true
                self.view.viewWithTag(21)?.isHidden = false
            }
        }
    }
    var filterData:FeedFilterData?{
        didSet{
            
            dotImageView?.isHidden = filterData == nil
            applyFilter()
        }
    }

    
    override func viewDidLoad() {
        super.viewDidLoad()

        btnFilter?.isHidden = true
        btnFilter.addTarget(self, action: #selector(self.didTapFilter(sender:)), for: .touchUpInside)
        
        apiWinnersList(challengeId: challengeId)
        
        configureWinnersTableView()
        
    }
    
     func configureWinnersTableView() {
        
         let nib = UINib(nibName: "ChallengeHeaderView", bundle: nil)
         tableViewWinners.register(nib, forHeaderFooterViewReuseIdentifier: "ChallengeHeaderView")
         tableViewWinners.registerCell(ChallengeWinnerTableViewCell.className)
        
         tableViewDatasource = ChallengeWinnersTableDataSource(items: [], tableView: tableViewWinners, cellIdentifier: ChallengeWinnerTableViewCell.className, configureCellBlock: { (cell, item, indexpath)
            in
            
            guard let cell = cell as? ChallengeWinnerTableViewCell else { return }
             
             if (^self.type == "grintafy"){
                 
                 cell.configureTDCWinnerCell(data: item as! WeekWinnerCategoryData)
                 
             }else{
                 
                 cell.configureCell(data: self.arrayListWinners[^indexpath?.row])
                 
             }
             cell.btnPlayWinner1Video.tag = ^indexpath?.row
             cell.btnPlayWinner2Video.tag = ^indexpath?.row
             cell.btnPlayWinner1Video.addTarget(self, action: #selector(self.playWinnerOneVideo(sender:)), for: .touchUpInside)
             cell.btnPlayWinner2Video.addTarget(self, action: #selector(self.playWinnerTwoVideo(sender:)), for: .touchUpInside)
             cell.imageViewBackground.image = self.getBackgroundImage(type: ^self.challenge?.type == "grintafy" ? .grintafy : .saff)

        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { [weak self] (int) -> UIView? in
            
            if (^self?.type == "grintafy"){
                return self?.getHeaderView(section: int)
            }else{
                return nil
            }
        })
         
         tableViewDatasource?.blockHeightForHeaderInSection = { [weak self] (_)->CGFloat in
             
             
             if (^self?.type == "grintafy"){
                 return 48
             }else{
                 return 0
             }
             
         }
        
         tableViewWinners.delegate = tableViewDatasource
         tableViewWinners.dataSource = tableViewDatasource
         tableViewWinners.reloadData()
    }
    
    
    
    func getHeaderView(section:Int) -> UIView?{
        
        guard let headerView = self.tableViewWinners.dequeueReusableHeaderFooterView(withIdentifier: "ChallengeHeaderView") as? ChallengeHeaderView else {
            fatalError()
        }
        
        headerView.lblTitle.text = ^(self.tableViewDatasource?.items?[section] as? WeekWinnerRoot)?.week
        headerView.viewTimer.isHidden = true
        headerView.lblTitle.isHidden = false
        
        return headerView
    }
    
    func applyFilter(){
        
        func getFilteredCategories(json:String) -> [String]{
            
            let data = Data(json.utf8)
            do {
                
                let ids = try JSONSerialization.jsonObject(with: data) as! [String]
                return ids
               
            } catch {
                return []
            }
            
        }
        
        
        var filteredWeekList:[WeekWinnerRoot] = []
        
        if let jsonCategory = filterData?.jsonSelectedCategories as? String{
            
            arrayListWinners.forEach { (weekChallenge) in
                
                let ids = getFilteredCategories(json: (jsonCategory))

                if (ids.contains(^weekChallenge.weekName)){
                    
                    filteredWeekList.append(weekChallenge)
                    
                }
               
            }
            
            self.tableViewDatasource?.items = filteredWeekList
            self.tableViewWinners.reloadData()
            
        }else{
            
            self.tableViewDatasource?.items = arrayListWinners
            self.tableViewWinners.reloadData()
            
        }
        
    }
    
    @objc func didTapFilter(sender:UIButton){
        
        var filterCategories:[FeedCategories] = []
        self.arrayListWinners.forEachEnumerated { offset, element in
            
            let item = FeedCategories(_id: element.weekName, en: element.weekName, ar: element.weekName, darkMode: nil, lightMode: nil)
            filterCategories.append(item)
            
        }
        
        let vc = StoryboardScene.New.challengeFilterViewController.instantiate()
        vc.modalPresentationStyle = .overCurrentContext
        vc.filterData = self.filterData
        vc.arrayChallengeCategories = filterCategories
        vc.isHaveImageInCategories = false
        vc.callBackFilterUpdate = { (filterData) in
            
            self.filterData = filterData
            
        }
        self.presentVC(vc)
        
    }
    
    @objc func playWinnerOneVideo(sender:UIButton){
        
        if (^self.type == "grintafy"){
            
            if let cell = (sender.superview?.superview?.superview?.superview?.superview?.superview?.superview as? ChallengeWinnerTableViewCell),let indexpath = tableViewWinners.indexPath(for:cell){
                
                debugPrint(indexpath)
                self.play(identifier: ^self.arrayListWinners[indexpath.section].categories?[safe: indexpath.row]?.video)
                
            }
            
        }else{
            
            self.play(identifier: ^self.arrayListWinners[sender.tag].categories?.first?.video)
            
        }
        
        
    }
    
    @objc func playWinnerTwoVideo(sender:UIButton){
        
        if (^self.type == "grintafy"){

            //if you are showing 2nd video also
            self.play(identifier: ^self.arrayListWinners[sender.tag].categories?.last?.video)
            
        }else{
            
            self.play(identifier: ^self.arrayListWinners[sender.tag].categories?.last?.video)
            
        }
        
        
    }
    
    func play(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        if let videoURL = URL(string: identifier){
            
            let player = AVPlayer(url: videoURL)
            let playerViewController = AVPlayerViewController()
            playerViewController.player = player
            ez.topMostVC?.present(playerViewController, animated: true){
                playerViewController.player!.play()
            }
            
        }
        
    }
    
    func apiWinnersList(challengeId:String?){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getChallengeWinners(challengeId: challengeId), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let mainData = responseValue  as? WeekWinnerMain else {
                    return
                }
                
                self?.type = ^mainData.type
                self?.arrayListWinners = mainData.data ?? []
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
}
