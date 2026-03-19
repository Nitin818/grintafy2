//
//  ManOfTheMatchOrganizerViewController.swift
//  Grintafy
//
//  Created by admin on 01/06/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ManOfTheMatchOrganizerViewController: ManOfTheMatchViewController {

    @IBOutlet weak var collectionViewVotesManOfTheMatch: UICollectionView!
    @IBOutlet weak var lblTotalVotes: UILabel!
    @IBOutlet weak var collectionViewVotes: UICollectionView!
    
    var collectionDataSourceVotes : CollectionViewDataSource?
    var arrVotedPeople : [JoinedPeopleProfilePicURL]?
    
    var collectionDataSourceManOfTheMatchVotes : CollectionViewDataSource?
    var arrManOfTheMatchVotedPeople : [JoinedPeopleProfilePicURL]?
    
    var manOfTheMatchData:ManOfMatchListingData?

    override func viewDidLoad() {

        setupTheme()
        initialSetup()
    }
    
    override func initialSetup(){
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        heightConstraintBackgroundImage?.constant = isFromVoteManOfTheMatch ? 200 : 350
        
        let HEADER_HEIGHT = isFromVoteManOfTheMatch ? 200 : 343
        tableView.tableHeaderView?.frame.size = CGSize(width: tableView.frame.width, height: CGFloat(HEADER_HEIGHT))
        
        if L102Language.currentAppleLanguage() == "ar" {
            
            if let btn = btnBack {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        configureCollectionViewVotes()
        configureCollectionViewManOfTheMatchVotes()
        self.apiManOfMatchPlayerListing()
        btnBottom.isHidden = true
//        self.isOwner = true
//        subViewTimer.isHidden = !gameCompleted
        btnBottom.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
        if L102Language.isRTL {
            lblTotalVotes.textAlignment = .left
        }
        
        collectionViewVotesManOfTheMatch.addTapGesture { (_) in
            
            guard let vc = R.storyboard.myGames.votingListViewController(),
                  let voters = self.manOfTheMatchData?.votedBy else { fatalError()}
            
            if (voters.isEmpty){
                return
            }
            
            vc.isNavViewHides = false
            vc.voters = voters
            ez.topMostVC?.pushVC(vc)
            
        }
        
        imageViewBackground.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_mom_bg_dark-1") : #imageLiteral(resourceName: "ic_mom_bg-1")
        self.grintaManOfMatchCard?.updateManOfTheMatchData(userData: manOfTheMatch,isCheckFemale: false)

    }
    
    override func configureManOfTheMatchTable() {
        
        tableView.registerCell(CellIdentifiers.ManOfTheMatchNewTableViewCell.rawValue)
        
        tableDatasource = TableViewDataSource(items: arrDataSource, tableView: tableView, cellIdentifier: CellIdentifiers.ManOfTheMatchNewTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath)
            in
            guard let cell = cell as? ManOfTheMatchNewTableViewCell else { return }
            cell.viewTopRound.isHidden = true
            cell.isFromVoteManOfTheMatch = self.isFromVoteManOfTheMatch
            
            let isMakeGreen = ^(self.arrDataSource[0] as? ManOfMatchListingData)?.totalVotesReceived == (item as? ManOfMatchListingData)?.totalVotesReceived
            cell.configureOrganizerMatchCell(model: item as? ManOfMatchListingData, indexPath: indexpath, totalCount: ^self.totalPlayerVoted, status: self.status, isOwner: ^self.isOwner,isMakeGreen: isMakeGreen)

        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            guard let vc = R.storyboard.myGames.votingListViewController(),
                  let voters = (self?.arrDataSource[indexPath.row] as? ManOfMatchListingData)?.votedBy else { fatalError()}
            
            if (voters.isEmpty){
                return
            }
            
            vc.isNavViewHides = false
            vc.voters = voters
            ez.topMostVC?.pushVC(vc)
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
    }
    
    
    override func apiManOfMatchPlayerListing() {
        
        APIManager.shared.request(with: GameEndPoint.manOfTheMatchListing(gameId: gameId, createdBy: self.isOwner ? "true" : "false")  , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let response = responseValue as? ManOfMatchListingModel else { return }
                guard let model = response.data else {return}
                
                self?.handlePlayersListing(model: model)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }
    
    func handlePlayersListing(model:ManOfMatchData){
        
        guard let arr = model.playerListing else {return}
        self.seconds = Int(^model.timeLeft/1000.0)//CLong((model.timeLeft ?? 0)) / 1000 - NSTimeZone.local.secondsFromGMT()
        self.status = model.status == "true"
        
        if (self.gameCompleted ) {
            self.runTimer()
        }
        
        if model.status == "true" {
            let str = ^model.totalUsersVoted.toString  + " " + (L102Language.isRTL ? "المصوتين" : "People Voted".localized)
            self.btnBottom.setTitle(str, for: .normal)
            self.btnBottom.isHidden = false

        } else {
            
            self.btnBottom.isHidden = false
            self.btnBottom.setTitle(L102Language.isRTL ?  "صوت" : "Vote".localized, for: .normal)
        }
        
        
        self.arrDataSource = arr
        
        self.totalPlayerVoted = model.totalUsersVoted
        
        if !(^self.isFromVoteManOfTheMatch){
            
            self.setUpManOfTheMatchVoters(model: self.arrDataSource.removeFirst() as? ManOfMatchListingData2)
            
        }

        self.configureManOfTheMatchTable()

        self.setUpVoters(model: model)
        
    }
    
    override func setUpManOfTheMatchVoters(model:ManOfMatchListingData2?){
        
        /*
        self.manOfTheMatchData = model
        self.arrManOfTheMatchVotedPeople = model?.votedBy?.map() { JoinedPeopleProfilePicURL(profilePic: $0.profilePicURL,gender: $0.gender,shield: $0.shield) }
     
        if let voters = self.arrManOfTheMatchVotedPeople, voters.count > 5 {
            
            let arrayToShow = Array(voters.prefix(6))
            self.collectionDataSourceManOfTheMatchVotes?.items = arrayToShow
            
        } else {
            
            self.collectionDataSourceManOfTheMatchVotes?.items = self.arrManOfTheMatchVotedPeople ?? []
            
        }
        
        self.collectionViewVotesManOfTheMatch.reloadData()
        
//        let voteText = /model?.votedBy?.count == 1 ? "Vote".localized : "Votes".localized
//        lblTotalManOfMatchVotes.text = /model?.votedBy?.count.toString + " " + voteText
        
        var percentage =  String(format:"%.1f", (Float(^model?.votedBy?.count)/Float(^self.totalPlayerVoted)) * 100)
        
        //            var percentage =  String(format:"%.1f", (Float(2)/Float(2)) * 100)
        
        if totalPlayerVoted == 0 {
            percentage = "0"
        }
        
//        manOfMatchVoteProgess?.value = percentage.toDouble()?.toCGFloat ?? 0.0
        manOfMatchVoteProgess.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat)

        */
    }
    
    
    func setUpVoters(model:ManOfMatchData){
        
        //voters
        self.arrVotedPeople = model.voters?.map() { JoinedPeopleProfilePicURL(profilePic: $0.profilePicURL,gender: $0.gender,shield: $0.shield) }
        
        if let voters = self.arrVotedPeople, voters.count > 6 {
            
            let arrayToShow = Array(voters.prefix(7))
            self.collectionDataSourceVotes?.items = arrayToShow
            
        } else {
            
            self.collectionDataSourceVotes?.items = self.arrVotedPeople ?? []
            
        }
        
        self.collectionViewVotes.reloadData()
        self.lblTotalVotes.text = "\(model.totalUsersVoted)/\(^model.playerListing?.count) " + (L102Language.isRTL ? "لاعب صوت" : "Player voted".localized)
        
    }
   
    
    @IBAction func didTapTotalVotes(_ sender: UIButton) {
        
        guard let gameId = self.gameId  else {
            return
        }
        let vc = UIStoryboard(name: "MyGames", bundle: nil).instantiateViewController(withIdentifier: "VotingListContainerViewController") as! VotingListContainerViewController
        vc.gameId = gameId
        pushVC(vc)
        
    }
    
}

extension ManOfTheMatchOrganizerViewController {
    
    //MARK: -  configureCollectionView()
    func configureCollectionViewVotes () {
        
        collectionDataSourceVotes = CollectionViewDataSource.init(items: nil ,
                                                             collectionView: collectionViewVotes,
                                                             cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue,
                                                             headerIdentifier: nil,
                                                             cellHeight: 28,
                                                             cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
            if let modal = item as? JoinedPeopleProfilePicURL {
                cell.imageViewPlayerPic.data = modal

                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                cell.imageViewPlayerPic.layer.borderWidth = 0.0
                cell.imageViewPlayerPic?.shield = ^modal.shield
                cell.imageViewPlayerPic?.isFemale = ^modal.isFemale

                let lblCount = cell.viewWithTag(4) as? UILabel
                if let totalVoters = self?.arrVotedPeople?.count, totalVoters > 6, ^indexPath?.item == (^self?.collectionDataSourceVotes?.items?.count - 1) {
                    lblCount?.isHidden = false
                    let extra = totalVoters - 6
                    lblCount?.text = " +\(extra)"
                    ez.runThisAfterDelay(seconds: 0.2, after: {
                        cell.addOpaqueLayer()
                    })
                } else {
                    lblCount?.isHidden = true
                }
            }
                                                                
            cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            self?.collectionViewVotes.bringSubviewToFront(cell)
            
            }, aRowSelectedListener: { (indexPath, item) in
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            if let cell1 = self?.collectionViewVotes.cellForItem(at: indexPath) {
                self?.collectionViewVotes.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewVotes.dataSource = collectionDataSourceVotes
        self.collectionViewVotes.delegate   = collectionDataSourceVotes
    }
    
    func configureCollectionViewManOfTheMatchVotes () {
        
        collectionDataSourceManOfTheMatchVotes = CollectionViewDataSource.init(items: nil ,
                                                             collectionView: collectionViewVotesManOfTheMatch,
                                                             cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue,
                                                             headerIdentifier: nil,
                                                             cellHeight: 28,
                                                             cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
            if let modal = item as? JoinedPeopleProfilePicURL {
                cell.imageViewPlayerPic.data = modal

                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                cell.imageViewPlayerPic.layer.borderWidth = 0.0
                cell.imageViewPlayerPic?.shield = ^modal.shield
                cell.imageViewPlayerPic?.isFemale = ^modal.isFemale

                let lblCount = cell.viewWithTag(4) as? UILabel
                if let totalVoters = self?.arrVotedPeople?.count, totalVoters > 6, ^indexPath?.item == (^self?.collectionDataSourceManOfTheMatchVotes?.items?.count - 1) {
                    lblCount?.isHidden = false
                    let extra = totalVoters - 6
                    lblCount?.text = " +\(extra)"
                    ez.runThisAfterDelay(seconds: 0.2, after: {
                        cell.addOpaqueLayer()
                    })
                } else {
                    lblCount?.isHidden = true
                }
            }
                                                                
            cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            self?.collectionViewVotesManOfTheMatch.bringSubviewToFront(cell)
            
            }, aRowSelectedListener: { [weak self] (indexPath, item) in
                
                
                
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            if let cell1 = self?.collectionViewVotesManOfTheMatch.cellForItem(at: indexPath) {
                self?.collectionViewVotesManOfTheMatch.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewVotesManOfTheMatch.dataSource = collectionDataSourceManOfTheMatchVotes
        self.collectionViewVotesManOfTheMatch.delegate   = collectionDataSourceManOfTheMatchVotes
    }
}

