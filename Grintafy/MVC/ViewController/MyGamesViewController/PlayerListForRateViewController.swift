//
//  PlayerListForRateViewController.swift
//  Grintafy
//
//  Created by NAVEEN on 09/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class PlayerListForRateViewController: BaseViewController {
    
    //MARK: - IBOutlet 's
    
    @IBOutlet weak var tableViewPlayerList: UITableView!
    @IBOutlet weak var vwHeader: UIView!

    //MARK:-Properties
    var playerListDataSource : TableViewDataSourceRating?
    var arrDataSource = [RatePlayerData]()
    
    var gameId : String?
    
    var gameDetailModel : GameDetailModel?
    let disposeBag = DisposeBag()
    var achievementData:AchievementsData?

  
        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
    //        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
    //            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
    //            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (txtFldCity.rx.textColor))
//                .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))
                .disposed(by: self.disposeBag)

        }

    //MARK: - ViewController LifeCycle Function
  
    override func viewDidLoad () {
        super.viewDidLoad()
        setUpTheme()

        // Do any additional setup after loading the view.
        
        self.tableViewPlayerList.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 0, right: 0)
        configureTableView()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        apigetPeopleToRate()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    
    
    //MARK: -  API's
    
    func apigetPeopleToRate () {
    
        APIManager.shared.request(with: GameEndPoint.getPeopleToRate(gameId: gameId)  , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let responses =  responseValue as? RatePlayerListingModel else {return}
                
                if let arr = responses.data {
                    if (arr.isEmpty){
                        self?.achievementData?.gameForRate = nil
                    }
                    self?.arrDataSource = arr
                    self?.playerListDataSource?.items = arr
                    self?.setTableViewBgView()
                    self?.tableViewPlayerList.reloadData()
                    self?.view.layoutIfNeeded()
                }
               
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)

        
    }
    
    //MARK: - Congigure TableView
    
    func configureTableView () {
    
        playerListDataSource = TableViewDataSourceRating.init(items: arrDataSource  , tableView: tableViewPlayerList, cellIdentifier: CellIdentifiers.PlayerListForRateTableViewCell.rawValue, configureCellBlock: {
            
            (cell, item, indexpath) in
            
            let cell = cell as? PlayerListForRateTableViewCell
            guard let indexPath = indexpath else {return}
            
            if let model = item as? RatePlayerData {
                cell?.configurePlayerListCell (model : model , indexPath : indexPath)
            }
            cell?.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: ((cell?.lblPlayerName.rx.textColor)!))
                .bind({ $0.editProfileButtonBackgroundColor }, to: ((cell?.lblPlayerPosition.rx.textColor)!))
                .disposed(by: self.disposeBag)

            
        }, aRowSelectedListener: { [weak self ] (indexPath, cell) in
            
            
            if let model = self?.playerListDataSource?.items?[indexPath.row] as? RatePlayerData {

                if (UserSingleton.shared.isSummaryRating){
                    
                    let vc = StoryboardScene.Games.ratingSelectionViewController.instantiate()
                    vc.playerData = model
                    vc.gameId = self?.gameId
                    vc.gameDetailModel = self?.gameDetailModel
                    
                    self?.pushVC(vc)
                    
                }else{
                    
                    let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
                    vc.playerData = model
                    vc.gameId = self?.gameId
                    vc.gameDetailModel = self?.gameDetailModel
                    
                    self?.pushVC(vc)
                    
                }
                
            }

        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewPlayerList.delegate   = playerListDataSource
        tableViewPlayerList.dataSource = playerListDataSource
    
    }
    
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (arrDataSource.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = L102Language.isRTL ? "لم يتم العثور على أي لاعب" : "No player found".localized
            //"noplayerfound".localized
            emptyLabel.textAlignment = .center
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            self.tableViewPlayerList?.backgroundView = emptyLabel
            
            self.playerListDataSource?.items = []
            self.tableViewPlayerList?.reloadData()
            
        }else {
            self.tableViewPlayerList?.backgroundView = nil
        }
    }

}
