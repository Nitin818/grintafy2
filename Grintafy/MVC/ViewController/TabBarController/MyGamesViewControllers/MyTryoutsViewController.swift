//
//  MyTryoutsViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 09/04/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class MyTryoutsViewController: MyGamesNewViewController {

    @IBOutlet weak var viewUpcomingMainPlaceholder: UIView!
    @IBOutlet weak var topConstraintMyTryout: NSLayoutConstraint!
    @IBOutlet weak var stackViewUpcomingCreateTryoutPlaceholder: UIStackView!
    @IBOutlet weak var viewCountHeader: UIView!
    
    override func viewDidLoad() {
        
        self.isTryout = true
        
        super.viewDidLoad()
        
        viewCountHeader.isHidden = UserSingleton.isClubAccount == false
        stackViewUpcomingCreateTryoutPlaceholder.isHidden = UserSingleton.isClubAccount == false

        if (UserSingleton.isClubAccount == false){
            
            topConstraintMyTryout.constant = 12
            
        }
        
    }
    
    override func setUpTheme() {
        super.setUpTheme()
        
        imgVwUpcomingDiscvoer.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_no_tryout") : #imageLiteral(resourceName: "ic_no_tryout")

    }
    
    override func actnDiscoverGames(_ sender: Any) {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        //        vc.isTryout = true
        vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        vc.isWorkoutEnabled = false
        
        vc.selectedIndex = 1
        ez.topMostVC?.pushVC(vc)
    }
    
    override func viewAllPastGames(_ sender: Any) {
        showGamesVC(.Played ,"Played Tryout".localized, gameType: "My Games")

    }
    
    override func handleMyGameDataResponse(response: Response) {
        
        switch response {
            
        case .success(let responseValue):
            guard let model = responseValue  as? MyGamesModel else {return}
            myGamesData = model.data
            
            btnRequestsCount?.setTitle(myGamesData?.requestedCount.toString, for: .normal)
            btnInvitesCount?.setTitle(myGamesData?.requestCount.toString, for: .normal)
            btnPendingPaymentCount?.setTitle(^myGamesData?.paymentPendingCount.toString, for: .normal)
//            btnCreatedViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.createdCount))", for: .normal)
//            btnUpcomingViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.upcomingCount))", for: .normal)
//            btnPastViewAll?.setTitle("\("buttonTitle.viewAll".localized) (\(/myGamesData?.playedCount))", for: .normal)
            
            self.setupViewAllButton()
            
            if let createdGames = myGamesData?.created, !createdGames.isEmpty {
                viewCreatedPlaceHolder?.isHidden = true
                viewCreated?.isHidden = UserSingleton.isClubAccount == false
                collectioDataSourceCreated?.items = createdGames
                collectionViewCreated?.reloadData()
            } else {
                
               // viewCreatedPlaceHolder?.isHidden = false
                viewCreated?.isHidden = true
            }
            
            if let upcomingGames = myGamesData?.upcoming, !upcomingGames.isEmpty {
                
                viewUpcomingPlaceHolder?.isHidden = true
                collectioDataSourceUpcoming?.items = upcomingGames
                collectionViewUpcoming?.reloadData()
                lblUpcoming.isHidden = false
                
            } else {
                
                viewUpcomingPlaceHolder?.isHidden = false
//                viewUpComing?.isHidden = true
                lblUpcoming.isHidden = true
            }
            
            if let pastGames = myGamesData?.played, !pastGames.isEmpty {
                viiewPast?.isHidden = false
                collectioDataSourcePast?.items = pastGames
                collectionViewPast?.reloadData()
            } else {
                
                 viiewPast?.isHidden = true
            }
            
            if (UserSingleton.isClubAccount == false){
                
                self.viewUpcomingMainPlaceholder.isHidden = !(^myGamesData?.upcoming?.count == 0 && ^myGamesData?.played?.count == 0)
                
                if (self.viewUpcomingMainPlaceholder.isHidden == false){
                    viewUpcomingPlaceHolder?.isHidden = true
                }
            }
            
            
            // unhide ScrollView
            scrollViewMyGames?.isHidden = false
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.01 , execute: {
                self.rearrangeScreentoRTL()
            })


            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
        
    }
    
    override func configureCollectionViewForUpcoming () {
        
        collectionViewUpcoming?.registerNibs(nibNames: [.upcomingTryoutCollectionViewCell])

        collectioDataSourceUpcoming = CollectionViewDataSource(items: nil, collectionView: collectionViewUpcoming, cellIdentifier: CellIdentifiers.upcomingTryoutCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 204, cellWidth: 310.0, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? UpcomingGameDetailsCell , let item  = item as? DiscoverGameData else {return}
//            cell.gameData = item
//            cell.delegate = self
//            themeService.rx
////                .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
////                .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                .disposed(by: self.disposeBag)
//
//
//            cell.btnGameOption?.isHidden =  item.isCreator == 1
//            cell.btnGameOption?.setTitle("Withdraw".localized, for: .normal)
            
            
            cell.indexPath  = indexPath
            cell.item = item
            cell.delegateUpcoming = self
            cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
            let title = (^(item.isCreator)) ? "Details".localized : "Withdraw".localized
            
            cell.btnGameOption?.setTitle(title, for: .normal)
            
//            cell.btnGameOption?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) , for: .normal)
//
//
//            themeService.rx
//                .bind({ $0.discoverJoinButtonBorderColor }, to: ((cell.btnGameOption?.rx.borderColor)!))
//                .bind({ $0.discoverJoinButtonBackgroundColor }, to: ((cell.btnGameOption?.rx.backgroundColor)!))
//                .disposed(by: self.disposeBag)
           
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            guard let item = item as? DiscoverGameData else {return}
            let isCreator =  ^item.isCreator ? "true" : "false"
            self?.apiGetGameDetails(gameId: item._id , gameType: .Upcoming, isCreator: isCreator)
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewUpcoming?.delegate   = collectioDataSourceUpcoming
        collectionViewUpcoming?.dataSource = collectioDataSourceUpcoming
    }
 
    override func configureCollectionViewForPast () {
        
        collectionViewPast?.registerNibs(nibNames: [.upcomingTryoutCollectionViewCell])
        
        collectioDataSourcePast = CollectionViewDataSource(items: nil, collectionView: collectionViewPast, cellIdentifier: CellIdentifiers.upcomingTryoutCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 204, cellWidth: 310.0, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? UpcomingGameDetailsCell , let item  = item as? DiscoverGameData else {return}
//            cell.gameData = item
//            cell.delegate = self
//            themeService.rx
////                .bind({ $0.myGamesVwDateTimeColor }, to: (cell.vwDateTime.rx.backgroundColor))
////                .bind({ $0.backgroundColor }, to: (cell.lblDayAndTime.rx.textColor))
//                .disposed(by: self.disposeBag)
//
//
//            cell.btnGameOption?.isHidden =  item.isCreator == 1
//            cell.btnGameOption?.setTitle("Withdraw".localized, for: .normal)
            
            cell.indexPath  = indexPath
            cell.item = item
            cell.delegateUpcoming = self
            (cell).btnGameOption?.isHidden = false
            (cell).btnShare?.isHidden = true
            cell.configureMapViewGameCell(model: item, indexPath: indexPath!)
            let title = L102Language.isRTL ? "قيم" : "Rate".localized
            
            cell.btnGameOption?.setTitle(title, for: .normal)
            
//            (cell).btnGameOption?.backgroundColor = .clear
//            (cell).btnGameOption?.setTitleColor(UIColor.white, for: .normal)
//            (cell).btnGameOption?.borderColor = .white
            
            (cell).btnGameOption?.isEnabled = false
            cell.imgOrganisor.isHidden = ^item.joinedPeople?.count == 0



        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            guard let item = item as? DiscoverGameData else {return}
            self?.apiGetGameDetails(gameId: item._id , gameType: .Played, isCreator: nil)
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewPast?.delegate   = collectioDataSourcePast
        collectionViewPast?.dataSource = collectioDataSourcePast
    }
}
