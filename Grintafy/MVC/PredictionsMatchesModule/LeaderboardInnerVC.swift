//
//  LeaderboardInnerVC.swift
//  Grintafy
//
//  Created by admin on 22/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class LeaderboardInnerVC: UIViewController {
    
    @IBOutlet weak var leaderTV: UITableView!
    
    @IBOutlet weak var viewSelectedLeader: UIView!
    @IBOutlet weak var lblSelectedRowCount: UILabel!
    @IBOutlet weak var imgViewSelectedLeader: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblSelectedLeaderName: UILabel!
    @IBOutlet weak var lblSelectedleaderLevel: UILabel!
    @IBOutlet weak var lblSelectedCoins: UILabel!
    @IBOutlet weak var imgViewSelectedLeaderClub: UIImageView!
    
    @IBOutlet weak var lblLevel: UILabel!
    @IBOutlet weak var progressBG: UIImageView!
    @IBOutlet weak var progressFillWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var lblConsumePts: UILabel!
    @IBOutlet weak var lblTotalPts: UILabel!
    
    @IBOutlet var viewCommonSaudi: [UIView]!
    @IBOutlet var imageViewCommonSaudi: [UIImageView]!
    @IBOutlet var lblCommonSaudi: [UILabel]!
    @IBOutlet var viewCommonAll: [UIView]!
    @IBOutlet var lblCommonAll: [UILabel]!
    
    @IBOutlet weak var viewNoData: UIView!
    
    @IBOutlet weak var backImageBlackHeightConstraint: NSLayoutConstraint! //240
    @IBOutlet weak var stackViewFilterSaudi: UIStackView!
    @IBOutlet weak var stackViewFilterSaudiHeightConstraint: NSLayoutConstraint! //44
    @IBOutlet weak var stackViewFilterAll: UIStackView!
    @IBOutlet weak var stackViewFilterAllHeightConstraint: NSLayoutConstraint! //44
    @IBOutlet weak var leaderTVTopConstraint: NSLayoutConstraint! //16
    
    @IBOutlet weak var footerViewClubImgViewWidthConstraint: NSLayoutConstraint! //26
    @IBOutlet weak var footerViewClubImgViewLeadingConstraint: NSLayoutConstraint! //6
    
    var cellLeaderIdentifier = "LeaderBoardMatchTVCell"
    var cellLeaderFirstIdentifier = "LeaderBoardFirstRowTVCell"
    var pageNo:Int = 1
    var pagination = false
    var countLeader:Int = 0
    var leaderBoardListArr = [RankItem]()
    var isReverseMode = false
    private var currentLoadedPage: Int = 1
    var myCurrentPlayerId = ""
    private var lastContentOffset: CGFloat = 0
    private var isHiddenFilters = false
//    var leaderBoardListArr: [RankItem] {
//        return orderedLeaderItems
//    }
    
    var type = "saudi"
    var subType = "overall"
    var activeRound :Int?
    var saveActiveRound : Int?
  //  var pageSize = 0
    var pageSingleindex = 0
    var singleSelectionLeader = false
    var startReversePage = 0
    var selectedLeagueID:String?

    // Track extremes
    private var lowestPageLoaded = Int.max
    private var highestPageLoaded = 0

    // Loading flags
    private var isLoadingPrev = false
    private var isLoadingNext = false
    
    private var pageSize = 0                     // items per page
    private var totalApiPages = 0                     // from API once known

    // Track which pages we have already fetched
    var loadedPages = Set<Int>()

    // Keep pages grouped so we can insert in correct order
    private var pageMap: [Int: [RankItem]] = [:]

    /// Flattened list (always 1…n order) for tableView datasource
  /*  private var leaderBoardListArr: [RankItem] {
        let sortedPages = pageMap.keys.sorted()
        return sortedPages.flatMap { pageMap[$0]! }
    }*/

    override func viewDidLoad() {
        super.viewDidLoad()
       registerCell()
        lblSelectedRowCount?.font = UIFont(name: "CircularStd-BoldItalic", size: 16)
        lblSelectedLeaderName?.font = UIFont(name: "CircularStd-BoldItalic", size: 16)
        lblSelectedleaderLevel?.font = UIFont(name: "CircularStd-BookItalic", size: 10)
        lblSelectedCoins?.font = UIFont(name: "CircularStd-BoldItalic", size: 16)
    //    getLeaderBoardApi(type: type, subType: subType, round: nil, selectedLeagueID: selectedLeagueID)
    }
    
    func registerCell(){
        leaderTV.register(UINib(nibName: cellLeaderFirstIdentifier, bundle: nil), forCellReuseIdentifier: cellLeaderFirstIdentifier)
        leaderTV.register(UINib(nibName: cellLeaderIdentifier, bundle: nil), forCellReuseIdentifier: cellLeaderIdentifier)
        leaderTV.dataSource = self
        leaderTV.delegate = self
        leaderTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 85, right: 0)
      /*  leaderTV.es.addPullToRefresh { [weak self] in
            self?.setCommonUISaudiMethod(tag: 0)
            self?.setCommonUIAllBtnMethod(tag: 0)
            self?.countLeader = 0
            self?.pageNo = 1
            self?.loadedPages.removeAll()
            self?.pageMap.removeAll()
            self?.totalApiPages = 0
            self?.leaderTV.reloadData()
            self?.getLeaderBoardApi(type: self?.type ?? "saudi", subType: self?.subType ?? "overall", round: nil)
        }*/
        setCommonUIAllBtnMethod(tag: 0)
        setCommonUISaudiMethod(tag: 0)
    }
    
    func setCommonUISaudiMethod(tag:Int){
        viewCommonSaudi.forEach { view in
            if view.tag == tag{
                view.backgroundColor = UIColor(hexString: "42C55A")
                view.layer.borderColor = UIColor.clear.cgColor
            }else{
                view.backgroundColor = UIColor.clear
                view.layer.borderColor = UIColor(hexString: "42C55A").cgColor
            }
        }
        
        lblCommonSaudi.forEach { lbl in
            if lbl.tag == tag{
                lbl.textColor = UIColor.white
            }else{
                lbl.textColor = UIColor(hexString: "42C55A")
            }
        }
        
        switch tag {
        case 0:
            imageViewCommonSaudi[0].image = UIImage(named: "ic_leader_saudi_active")
            imageViewCommonSaudi[1].image = UIImage(named: "ic_leader_global")
            imageViewCommonSaudi[2].image = UIImage(named: "ic_standingPred")
        case 1:
            imageViewCommonSaudi[0].image = UIImage(named: "ic_filter_saudiUnselect")
            imageViewCommonSaudi[1].image = UIImage(named: "ic_filter_global_active")
            imageViewCommonSaudi[2].image = UIImage(named: "ic_standingPred")
        case 2:
            imageViewCommonSaudi[0].image = UIImage(named: "ic_filter_saudiUnselect")
            imageViewCommonSaudi[1].image = UIImage(named: "ic_leader_global")
            imageViewCommonSaudi[2].image = UIImage(named: "ic_filter_club_active")
        default:
            break
        }
        
        
    }
    
    func setCommonUIAllBtnMethod(tag:Int){
        viewCommonAll.forEach { view in
            if view.tag == tag{
                view.backgroundColor = UIColor(hexString: "42C55A")
                view.layer.borderColor = UIColor.clear.cgColor
            }else{
                view.backgroundColor = UIColor.clear
                view.layer.borderColor = UIColor(hexString: "42C55A").cgColor
            }
        }
        
        lblCommonAll.forEach { lbl in
            if lbl.tag == tag{
                lbl.textColor = UIColor.white
            }else{
                lbl.textColor = UIColor(hexString: "42C55A")
            }
        }
    }
    
    func updateProgressLeader(model:UserCoinsData){
        lblLevel?.text = "LV".localized + "\(model.level ?? 0) " + (model.levelName ?? "")
        lblConsumePts?.text = "\(model.coins ?? 0)" //+ "Coins".localized
        lblTotalPts?.text = "\(model.nextLevelCoins ?? 0)" //+ "Coins".localized
        
        let totalWidth: CGFloat = progressBG?.frame.width ?? 0
        let onePercent = totalWidth * 0.01
        
        let fillValue = onePercent * CGFloat(model.percent ?? 0)
        progressFillWidthConstraint?.constant = fillValue
    }
    
    func updateMyRankLeader(model:RankItem){
        lblSelectedRowCount?.text = "\(model.rank ?? 0)"
        lblSelectedCoins?.text = "\(model.coins ?? 0)"// + "Coins".localized
        lblSelectedleaderLevel?.text = "LV".localized + "\(model.level ?? 0) " + (model.levelName ?? "")
        imgViewSelectedLeaderClub?.loadImageWithUrl(with: URL(string: model.team?.image ?? ""))
        imgViewSelectedLeader?.data = model.player
//        myCurrentPlayerId = model.id

        
        if let img = model.player?.profilePicURL?.thumbnail {
            imgViewSelectedLeader?.updateProfileImage(img)
        } else {
            imgViewSelectedLeader?.image = model.player?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        imgViewSelectedLeader?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        imgViewSelectedLeader?.shield = model.player?.shield
        imgViewSelectedLeader?.isFemale = model.player?.isFemale ?? false
        
        
        
        lblSelectedLeaderName?.text = model.player?.fullName
    }
    
    func checkCurrentPlayerPosition(currentPlayerId: String) -> Int {
        guard let idx = leaderBoardListArr.firstIndex(where: { $0.id == currentPlayerId }) else {
            return -1
        }
        return idx
    }

    /// Returns true if the player is inside the top-3 list.
    func checkIfUserIsInTopThree(currentPlayerId: String) -> Bool {
         let top = leaderBoardListArr
        return top.contains(where: { $0.id == currentPlayerId })
    }
    
    //MARK: IBAction

    @IBAction func saudiGlobalClubClicked(_ sender: UIButton) {
        setCommonUISaudiMethod(tag: sender.tag)
        switch sender.tag {
        case 0: // Saudi click
            self.type = "saudi"
        case 1: // Global click
            self.type = "global"
        case 2: // Club click
            self.type = "club"
        default:
            break
        }
        countLeader = 0
        pageNo = 1
        isReverseMode = false
        startReversePage = 0
        loadedPages.removeAll()
        leaderBoardListArr.removeAll()
        leaderTV.reloadData()
        self.getLeaderBoardApi(type: self.type, subType: self.subType, round: self.activeRound, selectedLeagueID: selectedLeagueID)
    }
    
    @IBAction func allByRoundByMonthClicked(_ sender: UIButton) {
        setCommonUIAllBtnMethod(tag: sender.tag)
        switch sender.tag {
        case 0: // All click
            self.subType = "overall"
            self.activeRound = nil
        case 1: // By Round click
            self.subType = "round"
            self.activeRound = self.saveActiveRound
        case 2: // By Month click
            self.subType = "monthly"
            self.activeRound = nil
        default:
            break
        }
        countLeader = 0
        pageNo = 1
        isReverseMode = false
        startReversePage = 0
        loadedPages.removeAll()
        leaderBoardListArr.removeAll()
        leaderTV.reloadData()
        self.getLeaderBoardApi(type: self.type, subType: self.subType, round: self.activeRound, selectedLeagueID: selectedLeagueID)
    }
    
    @IBAction func levelInfoClicked(_ sender: UIButton) {
        DispatchQueue.main.asyncAfter(deadline: .now(), execute: {[self] in
            let vc = LevelInfoLeaderVC()
            vc.modalPresentationStyle = .overFullScreen
            self.presentVC(vc)
        })
    }
    
    
    
  /*  @IBAction func singleRowLeaderClicked(_ sender: UIButton) {
        singleSelectionLeader = true
       // if pageNo > 1{
            
              let perPage    = pageSize                    // items per page
              let totalCount = totalApiPages         // value from your API response
              
              // 1️⃣ Find total pages (in case you need validation)
              let totalPages = Int(ceil(Double(totalCount) / Double(perPage)))

              // 2️⃣ Determine which page this index belongs to (pages start at 1)
              let pageNumber = (pageSingleindex / pageSize) + 1
            
            

        //}
        
        
        
      // let page = (pageSingleindex / pageSize) + 1
        
        
     
        
        self.pageNo = pageNumber
        self.getLeaderBoardApi(type: self.type, subType: self.subType, round: self.activeRound)
        
       /* jumpToPage(pageSingleindex, type: self.type, subType: self.subType, round: self.activeRound)*/
        
     /*   singleSelectionLeader = true

            let targetPage = max(1, (pageSingleindex / pageSize) + 1)

            // ✅ If we already have that page loaded, just scroll—no API hit or reset
            if loadedPages.contains(targetPage) {
                scrollToMyRank()
                return
            }

            // ✅ Reverse mode ON because we jump to a higher page
            isReverseMode = true
            startReversePage = targetPage        // 🆕 remember where reverse began
            pageNo = targetPage

            // ✅ Remove old data only if our current set does not include the target
            leaderBoardListArr.removeAll()
            loadedPages.removeAll()
            leaderTV.reloadData()

            // Start loading from the chosen page
            getLeaderBoardApi(type: type,
                              subType: subType,
                              round: activeRound)*/
        
    }*/
    
    @IBAction func singleRowLeaderClicked(_ sender: UIButton) {
    /*   singleSelectionLeader = true
        let perPage    = pageSize                    // items per page
        let totalCount = totalApiPages         // value from your API response
        
        // 1️⃣ Find total pages (in case you need validation)
        let totalPages = Int(ceil(Double(totalCount) / Double(perPage)))

        // 2️⃣ Determine which page this index belongs to (pages start at 1)
     //   let pageNumber = (pageSingleindex / pageSize) + 1
        
        
        
        let currentPlayerId = myCurrentPlayerId   // however you obtain it

        let position = checkCurrentPlayerPosition(currentPlayerId: currentPlayerId)
        let isTop3   = checkIfUserIsInTopThree(currentPlayerId: currentPlayerId)

        if position == -1 { return }      // not found
        if isTop3 { return }              // already in top 3
        
        let pageNumber = (pageSingleindex / pageSize) + 1
           // 4️⃣ If we’re already on that page, skip
           if pageNumber == self.pageNo {
               return
           }
                
        self.pageNo = pageNumber
        self.getLeaderBoardApi(type: self.type, subType: self.subType, round: self.activeRound)*/
    }
    
    
    func scrollToMyRank(animated: Bool = true) {
        // Find the row where this user’s rank lives
        guard let row = leaderBoardListArr.firstIndex(where: { $0.rank == pageSingleindex }) else {
            return
        }
        let indexPath = IndexPath(row: row, section: 0)

        // Make sure the row exists in the current table snapshot
        if row < leaderTV.numberOfRows(inSection: 0) {
            leaderTV.scrollToRow(at: indexPath, at: .middle, animated: animated)
        }
    }
    
}

// MARK: - Table View Methods
extension LeaderboardInnerVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        guard !leaderBoardListArr.isEmpty else { return 0 }
//           // Show the second group (rows for 4th, 5th …) only if we have 3 or more
//           if leaderBoardListArr.count > 3 {
//               return 1 + (leaderBoardListArr.count - 3)
//           } else {
//               // Fewer than 3: only the top cell
//               return 1
//           }
        
        
        guard !leaderBoardListArr.isEmpty else { return 0 }
        return leaderBoardListArr.count > 3
        ? 1 + (leaderBoardListArr.count - 3) // top cell + remaining
        : 1
        
        
//        let othersCount = max(leaderBoardListArr.count - 3, 0)
//        return 1 + othersCount
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            if let cell = tableView.dequeueReusableCell(withIdentifier: cellLeaderFirstIdentifier, for: indexPath) as? LeaderBoardFirstRowTVCell {
                cell.selectionStyle = .none
                let topThree = Array(leaderBoardListArr.prefix(3))
               /* if leaderBoardListArr.count == 1{
                    cell.viewLeaderFisrt.isHidden = false
                    cell.viewLeaderSecond.isHidden = true
                    cell.viewLeaderThird.isHidden = true
                }else if leaderBoardListArr.count == 2{
                    cell.viewLeaderFisrt.isHidden = false
                    cell.viewLeaderSecond.isHidden = false
                    cell.viewLeaderThird.isHidden = true
                }else{
                    cell.viewLeaderFisrt.isHidden = false
                    cell.viewLeaderSecond.isHidden = false
                    cell.viewLeaderThird.isHidden = false
                }*/
                cell.configure(with: topThree)
                
                if self.type == "club"{
                    cell.imgViewLeaderFirstClub?.isHidden = true
                    cell.imgViewLeaderSecondClub?.isHidden = true
                    cell.imgViewThirdLeaderFirstClub?.isHidden = true
                }else{
                    cell.imgViewLeaderFirstClub?.isHidden = false
                    cell.imgViewLeaderSecondClub?.isHidden = false
                    cell.imgViewThirdLeaderFirstClub?.isHidden = false
                }
                
                return cell
            }
        }else{
            
            if let cell = tableView.dequeueReusableCell(withIdentifier: cellLeaderIdentifier, for: indexPath) as? LeaderBoardMatchTVCell {
                cell.selectionStyle = .none
                let dataIndex = indexPath.row + 2   // +2 because row0 is top3, and we want element 3 onwards
                let item = leaderBoardListArr[dataIndex] // safe because of numberOfRowsInSection
                let rankNumber = indexPath.row + 3
                cell.lblRowCount.text = "\(rankNumber)"
                cell.configure(with: item)
                if self.type == "club"{
                    cell.imgViewClubWidthConstraint?.constant = 0
                    cell.imgViewClubLeadingConstraint?.constant = 0
                }else{
                    cell.imgViewClubWidthConstraint?.constant = 26
                    cell.imgViewClubLeadingConstraint?.constant = 6
                }
                return cell
            }
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 0 {
            if self.type == "club"{
                return 290
            }
            return 304
        }
        return 82//UITableView.automaticDimension
    }
    
//    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 100
//    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let yOffset = scrollView.contentOffset.y
        
        if yOffset > 10, !isHiddenFilters {
            // Hide only once when crossing threshold
            isHiddenFilters = true
            UIView.animate(withDuration: 0.25) {
              //  self.backImageBlackHeightConstraint.constant = 130
                self.leaderTVTopConstraint.constant = -16
                self.stackViewFilterSaudi.isHidden = true
                self.stackViewFilterSaudiHeightConstraint.constant = 0
                self.stackViewFilterAll.isHidden = true
                self.stackViewFilterAllHeightConstraint.constant = 0
                self.view.layoutIfNeeded()
            }
        }
        else if yOffset <= 10, isHiddenFilters {
            // Show again when scrolling back down
            isHiddenFilters = false
            UIView.animate(withDuration: 0) {
             //   self.backImageBlackHeightConstraint.constant = 240
                self.leaderTVTopConstraint.constant = 16
                self.stackViewFilterSaudi.isHidden = false
                self.stackViewFilterSaudiHeightConstraint.constant = 44
                self.stackViewFilterAll.isHidden = false
                self.stackViewFilterAllHeightConstraint.constant = 26
                self.view.layoutIfNeeded()
            }
        }
    }
}


extension LeaderboardInnerVC{
    
 /*   func getLeaderBoardApi(isLoader: Bool = true,
                           type: String,
                           subType: String,
                           round: Int?) {

        // --- 🆕 1. Block duplicate hits --------------------
        if loadedPages.contains(pageNo) {
            print("Page \(pageNo) already loaded – skipping API call")
            return
        }

        APIManager.shared.request(
            with: ClubEndPoint.getSplLeaderboard(pageNo: pageNo,
                                                 type: type,
                                                 subType: subType,
                                                 round: round),
            completion: { [weak self] (response) in
                guard let self = self else { return }

                self.leaderTV.es.stopPullToRefresh()
                self.leaderTV.es.stopLoadingMore()

                switch response {
                case .success(let responseValue):

                    guard let matchData = responseValue as? RankingsResponseModel,
                          let list = matchData.data?.rankings else {
                        return
                    }

                    print(list.count)
                    self.currentLoadedPage = self.pageNo
                    self.countLeader = list.count + self.countLeader
                    self.pagination = false

                    // --- 🆕 2. Track pages for forward/back detection ---
                    self.loadedPages.insert(self.pageNo)

                    // --- 🆕 3. Handle reverse mode ---
                    if self.isReverseMode {
                        // First page of a reverse jump: drop old forward data once
                        if self.pageNo == self.startReversePage {
                            self.leaderBoardListArr.removeAll()
                        }
                        // Prepend new results so list stays descending
                       // self.leaderBoardListArr.insert(contentsOf: list, at: 0)
                        
                        
                        if pageNo < currentLoadedPage {
                            // true reverse → prepend
                            leaderBoardListArr.insert(contentsOf: list, at: 0)
                        } else {
                            // user started scrolling forward → append instead
                            leaderBoardListArr.append(contentsOf: list)
                        }

                        // Stop when we reach page 1
                        if self.pageNo <= 1 {
                            self.leaderTV.switchRefreshFooter(to: .noMoreData)
                        }
                        
                        
                    }
                    else {
                        // ---------- Existing forward logic ---------------
                        if self.pageNo == 1 {
                            self.totalApiPages = list.count
                            if list.count > 0 {
                                self.viewNoData?.isHidden = true
                            } else {
                                self.viewNoData?.isHidden = false
                            }
                            self.leaderBoardListArr.removeAll()
                            self.leaderBoardListArr = list
                            if let userData = matchData.data?.userData {
                                self.updateProgressLeader(model: userData)
                            }
                            if let pageSize = matchData.data?.pageSize {
                                self.pageSize = pageSize
                            }
                            if let myRank = matchData.data?.myRank {
                                self.viewSelectedLeader.isHidden = false
                                self.pageSingleindex = myRank.rank ?? 0
                                self.updateMyRankLeader(model: myRank)
                            } else {
                                self.viewSelectedLeader.isHidden = true
                            }
                        } else {
                            // Append forward pages
                            self.leaderBoardListArr += list
                        }
                    }

                    self.leaderTV.reloadData()

                    if list.isEmpty {
                        self.leaderTV.switchRefreshFooter(to: .noMoreData)
                    } else {
                        self.leaderTV.switchRefreshFooter(to: .normal)
                    }

                    if self.singleSelectionLeader == true {
                        self.singleSelectionLeader = false
                        let rowInPage = (self.pageSingleindex) % (self.pageSize == 0 ? 10 : self.pageSize)
                        let indexPath = IndexPath(row: rowInPage, section: 0)
                        if rowInPage < self.leaderTV.numberOfRows(inSection: 0) {
                            self.leaderTV.scrollToRow(at: indexPath, at: .middle, animated: true)
                        }
                    }

                    // ---------- Footer for next/prev page ----------------
                    if !list.isEmpty {
                        let footerRefreshView = Utility.GetRefreshFooterView()
                        self.leaderTV.configRefreshFooter(with: footerRefreshView,
                                                          container: self) { [weak self] in
                            guard let self = self else { return }
                            if self.countLeader == list.count {
                                self.leaderTV.es.stopPullToRefresh()
                                self.leaderTV.switchRefreshFooter(to: .noMoreData)
                                return
                            }
                            if self.isReverseMode {
                                // reverse pagination: go to previous page
                                if self.pageNo > 1 {
                                    self.pageNo -= 1
                                    self.getLeaderBoardApi(type: type,
                                                           subType: subType,
                                                           round: round)
                                } else {
                                    self.leaderTV.switchRefreshFooter(to: .noMoreData)
                                }
                            } else {
                                // normal forward pagination
                                self.pageNo += 1
                                self.pagination = true
                                self.getLeaderBoardApi(type: type,
                                                       subType: subType,
                                                       round: round)
                            }
                        }
                    }

                case .failure(let str, _):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(),
                                       message: ^str,
                                       type: .info)
                }
            },
            loader: isLoader
        )
    }*/

    
    func getLeaderBoardApi(isLoader:Bool=true,type:String,subType:String,round:Int?,selectedLeagueID:String?) {
        APIManager.shared.request(with: ClubEndPoint.getSplLeaderboard(pageNo: pageNo, type: type, subType: subType, round: round, leagueId: selectedLeagueID), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                self?.leaderTV.es.stopPullToRefresh()
                guard let matchData = responseValue as? RankingsResponseModel, let list = matchData.data?.rankings else {
                    return
                }
                print(list.count)
                self?.currentLoadedPage = self?.pageNo ?? 1
                self?.countLeader = list.count +  (self?.countLeader ?? 0)
                self?.pagination = false
                
                if self?.type == "club"{
                    self?.footerViewClubImgViewWidthConstraint?.constant = 0
                    self?.footerViewClubImgViewLeadingConstraint?.constant = 0
                }else{
                    self?.footerViewClubImgViewWidthConstraint?.constant = 26
                    self?.footerViewClubImgViewLeadingConstraint?.constant = 6
                }
              
                if self?.pageNo == 1{
                    self?.countLeader = list.count
                    self?.totalApiPages = list.count
                    if list.count > 0{
                        self?.viewNoData?.isHidden = true
                    }else{
                        self?.viewNoData?.isHidden = false
                    }
                    self?.leaderBoardListArr.removeAll()
                    self?.leaderBoardListArr = list
                    if let userData = matchData.data?.userData{
                        self?.updateProgressLeader(model: userData)
                    }
                    if let pageSize = matchData.data?.pageSize {
                        self?.pageSize = pageSize
                    }
                    if let myRank = matchData.data?.myRank{
                        self?.viewSelectedLeader.isHidden = false
                        self?.pageSingleindex = myRank.rank ?? 0
                        self?.updateMyRankLeader(model: myRank)
                    }else{
                        self?.viewSelectedLeader.isHidden = true
                    }
                }else{
                    if let listArr = self?.leaderBoardListArr{
                        self?.leaderBoardListArr = listArr + list
                    }
                }

                self?.leaderTV.reloadData()
                
                if list.isEmpty{
                    self?.leaderTV.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.leaderTV.switchRefreshFooter(to: .normal)
                }
                
            /*    if self?.singleSelectionLeader == true{
                    self?.singleSelectionLeader = false
                    
                    /*  let localIndex = (self?.pageSingleindex ?? 0) % (self?.pageSize ?? 0)  // row in current page
                     let indexPath = IndexPath(row: localIndex, section: 0)
                     
                     // Make sure the indexPath exists
                     if localIndex < self?.leaderTV.numberOfRows(inSection: 0) ?? 0 {
                     self?.leaderTV.scrollToRow(at: indexPath, at: .middle, animated: true)
                     }*/
                   let rowInPage = (self?.pageSingleindex ?? 0) % (self?.pageSize ?? 10)
                    let indexPath = IndexPath(row: rowInPage, section: 0)
                    
                    // Ensure that row exists
                    if rowInPage < self?.leaderTV.numberOfRows(inSection: 0) ?? 0 {
                        self?.leaderTV.scrollToRow(at: indexPath, at: .bottom, animated: true)
                    }
                    
                }*/
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                        self?.leaderTV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                            if self?.countLeader == matchData.data?.count{
                                self?.leaderTV.es.stopPullToRefresh()
                                self?.leaderTV.switchRefreshFooter(to: .noMoreData)
                                return
                            }
                            self?.pageNo += 1
                            self?.pagination = true
                            self?.getLeaderBoardApi(type: type, subType: subType, round: round, selectedLeagueID: selectedLeagueID)
                        }
                   
                }
                
                break
            case.failure(let str, _):
                self?.leaderTV.es.stopPullToRefresh()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.leaderTV.es.stopPullToRefresh()
            weakSelf.leaderTV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
    

    
  /*  func getLeaderBoardApi(isLoader: Bool = true,
                           type: String,
                           subType: String,
                           round: Int?,
                           page: Int? = nil) {

        let targetPage = page ?? pageNo
        guard targetPage >= 1 else { return }              // don't hit API if < 1
        guard !loadedPages.contains(targetPage) else {     // already have it
            print("Page \(targetPage) already loaded")
            return
        }

        APIManager.shared.request(
            with: ClubEndPoint.getSplLeaderboard(pageNo: targetPage,
                                                 type: type,
                                                 subType: subType,
                                                 round: round),
            completion: { [weak self] response in
                guard let self = self else { return }

                self.leaderTV.es.stopPullToRefresh()
                self.leaderTV.es.stopLoadingMore()

                switch response {
                case .success(let responseValue):
                    guard
                        let matchData = responseValue as? RankingsResponseModel,
                        let list = matchData.data?.rankings
                    else { return }

                    // Remember this page
                    self.loadedPages.insert(targetPage)
                    
                    if let pageSize = matchData.data?.pageSize {
                        self.pageSize = pageSize
                    }

                    self.pageSize = max(self.pageSize, list.count)

                    // Insert or replace page’s items
                    self.pageMap[targetPage] = list

                    // Total pages (if API gives totalCount)
                    if let totalCount = matchData.data?.count {
                        self.totalApiPages = Int(ceil(Double(totalCount) / Double(self.pageSize)))
                    }
                
                    // Refresh table in page order
                    self.leaderTV.reloadData()
                    
                    if self.singleSelectionLeader == true{
                        self.singleSelectionLeader = false
                        if let absoluteRow = self.leaderBoardListArr.firstIndex(where: { $0.rank == self.pageSingleindex }) {
                            let indexPath = IndexPath(row: absoluteRow, section: 0)

                            if absoluteRow < (self.leaderTV.numberOfRows(inSection: 0)) {
                                self.leaderTV.scrollToRow(at: indexPath, at: .middle, animated: true)
                            }
                        }
                    }
                    

                    // first-page only tasks
                    if targetPage == 1 {
                        self.viewNoData?.isHidden = !list.isEmpty
                        if let userData = matchData.data?.userData {
                            self.updateProgressLeader(model: userData)
                        }
                        if let myRank = matchData.data?.myRank {
                            self.viewSelectedLeader.isHidden = false
                            self.pageSingleindex = myRank.rank ?? 0
                            self.updateMyRankLeader(model: myRank)
                        } else {
                            self.viewSelectedLeader.isHidden = true
                        }
                    }

                    // configure footer for forward scroll
                    if !list.isEmpty && targetPage < self.totalApiPages {
                        let footerRefreshView = Utility.GetRefreshFooterView()
                        self.leaderTV.configRefreshFooter(with: footerRefreshView,
                                                          container: self) { [weak self] in
                            self?.loadNextPage(type: type, subType: subType, round: round)
                        }
                    }

                case .failure(let err, _):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(),
                                       message: "\(err)",
                                       type: .info)
                }
            },
            loader: isLoader
        )
    }*/
    
    private func loadNextPage(type: String, subType: String, round: Int?) {
        let nextPage = (loadedPages.max() ?? 0) + 1
        guard totalApiPages == 0 || nextPage <= totalApiPages else { return }
       // getLeaderBoardApi(isLoader: false, type: type, subType: subType, round: round, page: nextPage)
    }
    
    func loadPreviousPage(type: String, subType: String, round: Int?) {
        guard let minPage = loadedPages.min() else { return }
        let prevPage = minPage - 1
        guard prevPage >= 1 else { return }                 // stop at page 1
        guard !loadedPages.contains(prevPage) else { return } // don’t reload

//        getLeaderBoardApi(isLoader: false,
//                          type: type,
//                          subType: subType,
//                          round: round,
//                          page: prevPage)
    }
    
    func jumpToPage(_ target: Int, type: String, subType: String, round: Int?) {
        guard target >= 1 else { return }
      //  getLeaderBoardApi(isLoader: true, type: type, subType: subType, round: round, page: target)
        // Optionally pre-fetch neighbours for smooth reverse scrolling:
        // for p in stride(from: target-1, through: 1, by: -1) { ... }
    }
    
  /*  func scrollViewDidScroll(_ scrollView: UIScrollView) {
        // Only care when user pulls near the top while in reverse mode
        guard isReverseMode else { return }

        if scrollView.contentOffset.y <= 50 {
            let prevPage = (loadedPages.min() ?? pageNo) - 1

            // ✅ Stop if we reached page 1 or if we’re back to/before the starting reverse page
            guard prevPage >= 1,
                  !loadedPages.contains(prevPage),
                  prevPage < startReversePage       // 🆕 don't go past the original jump
            else { return }

            pageNo = prevPage
            getLeaderBoardApi(type: type,
                              subType: subType,
                              round: activeRound)
        }
    }*/


}
