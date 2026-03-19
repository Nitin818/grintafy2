//
//  ChallengeListViewController.swift
//  Grintafy
//
//  Created by admin on 23/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengeListViewController: BaseViewController {
    
    //MARK:- OUTLETS
    
    @IBOutlet weak var dotFilter: UIImageView!
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    
    //MARK:- PROPERTIES
    
    var challengeTableDataSource:ChallengeTableDataSource?
    var challenge:Challenge?{
        didSet{
            lblTitle?.text = challenge?.title
            imageViewLogo?.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo ,placeHolderImage: nil)
        }
    }
    var filterData:FeedFilterData?{
        didSet{
            
            dotFilter.isHidden = filterData == nil
            applyFilter()
        }
    }
    var isFromVotingList:Bool = false
    
    //MARK:- VIEW CONTROLLER LIFECYCLE
    
    var weekChallengeList:[WeekChallengeData] = []{
        didSet{
            if (challengeTableDataSource == nil){
                
                self.configureChallengeListTableDataSource()
                
            }else{
                
                self.challengeTableDataSource?.items = weekChallengeList
                self.tableView.reloadData()
                
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initialSetup()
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
        
        
        switch (^self.challenge?.type){
            
        case "grintafy":
            
            var filteredWeekList:[WeekChallengeData] = []
            
            if let jsonCategory = filterData?.jsonSelectedCategories as? String{
                
                weekChallengeList.forEach { (weekChallenge) in
                    
                    let ids = getFilteredCategories(json: (jsonCategory))

                    if (ids.contains(^weekChallenge.week)){
                        
                        filteredWeekList.append(weekChallenge)
                    }
                   
                }
                
                self.challengeTableDataSource?.items = filteredWeekList
                self.tableView.reloadData()
                
            }else{
                
                self.challengeTableDataSource?.items = weekChallengeList
                self.tableView.reloadData()
                
            }
            
            break
        default:
            
            
            var filteredWeekList:[WeekChallengeData] = []
            
            if let jsonCategory = filterData?.jsonSelectedCategories as? String{
                
                weekChallengeList.forEach { (weekChallenge) in
                    
                    let weekData = WeekChallengeData()
                    weekData.endDate = weekChallenge.endDate
                    weekData.startDate = weekChallenge.startDate
                    weekData.week = weekChallenge.week
                    weekData.categories = []
                    weekData.section = weekChallenge.section
                    
                    let ids = getFilteredCategories(json: (jsonCategory))
                    
                    weekChallenge.categories?.forEach({ (category) in
                        
                        if (ids.contains(^category._id)){
                            
                            if (!filteredWeekList.contains(where: {$0.week == weekChallenge.week})){
                                
                                filteredWeekList.append(weekData)
                            }
                            
                            weekData.categories?.append(category)
                            
                        }
                        
                    })
                    
                }
                
                self.challengeTableDataSource?.items = filteredWeekList
                self.tableView.reloadData()
                
            }else{
                
                self.challengeTableDataSource?.items = weekChallengeList
                self.tableView.reloadData()
                
            }
            
        }
        
    }
    
    @IBAction func didTapFilter(_ sender: UIButton) {
        
        switch (^self.challenge?.type){
            
        case "grintafy":
            
            var filterCategories:[FeedCategories] = []
            self.weekChallengeList.forEachEnumerated { offset, element in
                
                let item = FeedCategories(_id: element.week, en: element.week, ar: element.week, darkMode: nil, lightMode: nil)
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
            
        default:
            let vc = StoryboardScene.New.challengeFilterViewController.instantiate()
            vc.modalPresentationStyle = .overCurrentContext
            vc.filterData = self.filterData
            vc.arrayChallengeCategories = self.weekChallengeList.flatMap({$0.categories ?? []})
            vc.callBackFilterUpdate = { (filterData) in
                
                self.filterData = filterData
                
            }
            self.presentVC(vc)
        }
        
        
       
    }
    
    func initialSetup(){
        
        apiChallengeList(challengeId: challenge?._id)
        
        lblTitle.text = challenge?.title
        imageViewLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo ,placeHolderImage: nil)
    }
    
    
    func configureChallengeListTableDataSource(){
        
        tableView.registerCell("ChallengeTableViewCell")
        
        let nib = UINib(nibName: "ChallengeHeaderView", bundle: nil)
        tableView.register(nib, forHeaderFooterViewReuseIdentifier: "ChallengeHeaderView")
        
        challengeTableDataSource = ChallengeTableDataSource(items: weekChallengeList, tableView: tableView, cellIdentifier: "ChallengeTableViewCell", configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            if let cell = cell as? ChallengeTableViewCell{
                
                cell.configureChallengeCell(model: item, indexPath: indexPath,isFromVoteList: ^self?.isFromVotingList)
                
            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            self?.didTapCategorySelection(indexPath: indexPath)
            
        }, willDisplayCell: nil, viewforHeaderInSection: { [weak self] (section) -> UIView? in
            
            return self?.getHeaderView(section: section)
        })
        
        
        challengeTableDataSource?.blockHeightForHeaderInSection = { [weak self] (section)->CGFloat in
            
            if (^self?.challenge?.type == "grintafy" && ^self?.isFromVotingList == false){
                return 48
            }else{
                return 120
            }
            
        }
        
        tableView.delegate = challengeTableDataSource
        tableView.dataSource = challengeTableDataSource
        tableView.reloadData()
        
    }
    
    func getHeaderView(section:Int) -> UIView?{
        
        guard let headerView = self.tableView.dequeueReusableHeaderFooterView(withIdentifier: "ChallengeHeaderView") as? ChallengeHeaderView else {
            fatalError()
        }
        
        if (^challenge?.type == "grintafy"){
            
            headerView.configureChallengeHeaderForGrintafyTDC(data: self.challengeTableDataSource?.items?[section])
            
        }else{
            
            headerView.configureHeaderData(data: self.challengeTableDataSource?.items?[section])
        }
        
        return headerView
    }
    
    func didTapCategorySelection(indexPath:IndexPath){
        
        let eventName = ^(self.challengeTableDataSource?.items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row].en
        
        if (^self.challenge?.type) == "grintafy"{
            EventsManager.logEvent(withNameString: eventName, infoDictionary: nil)
        }
        
        let vc = StoryboardScene.Challenge.selectedChallengeFeedViewController.instantiate()
        
        vc.challenge = self.challenge
        vc.weekChallengeCategory = (self.challengeTableDataSource?.items?[indexPath.section] as? WeekChallengeData)?.categories?[indexPath.row]
        vc.isComingFromVC = IsComingFrom.challengeMainFeed
        
        self.pushVC(vc)
        
    }
    
    //MARK:- API
    
    func apiChallengeList(challengeId:String?){
        
        let uniqueDeviceId = UIDevice.current.getUUID()
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getChallengeCategories(challengeId: challengeId,forVote: isFromVotingList, deviceId: Utility.shared.guestLogin() && isFromVotingList ? uniqueDeviceId : nil), completion: { (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? WeekChallenge, let list = responses.weeks, !list.isEmpty else {
                    return
                }
                
                self.challenge = responses.challenge
                self.weekChallengeList = list
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
}
