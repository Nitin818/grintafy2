//
//  MyBookedGameViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 14/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

protocol myBookedGameViewControllerDelagte {
    
    func updatedBookingFieldData(createPickupModal : CreatePickupData?)
    func addGameToBookedField(model : GamesListData?)
}


class MyBookedGameViewController: BaseViewController , gameLinkedToFieldDelegate {

    //MARK: - IBOutlets
    @IBOutlet weak var tableViewMyBookedGame: UITableView!
    
    //MARK: - Property
    var myBookedGamesDataSource : TableViewDataSource?
    var arrMyBookedGames = [GamesListData]()
    var bookingData     : MyBookingsList?
    
    var delegate : myBookedGameViewControllerDelagte?
    
    //MARK: - Life Cycle Methds
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        apiGetGameOnDate()
        configureMyGamesCreatedTable()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    //MARK: - Api's Get Already Booked arrMyGames
    
    func apiGetGameOnDate() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGamesOnDate(date: bookingData?.date , time : bookingData?.time, type: nil, offset: String(format:"%i", dateOffset)) , completion: {
            [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue as? MyGameCalenderListingModel else { return }
                
                self?.myBookedGamesDataSource?.items = []
                self?.myBookedGamesDataSource?.items = response.data
                self?.tableViewMyBookedGame.reloadData()
                self?.setTableViewBgView()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
              }
            }, loader: true)
    
    }

    //MARK:- Configure MyGamesCreated TableView
    func configureMyGamesCreatedTable() {
        
        myBookedGamesDataSource = TableViewDataSource.init(items: arrMyBookedGames, tableView: tableViewMyBookedGame, cellIdentifier: CellIdentifiers.MyGamesTableViewCell.rawValue, configureCellBlock:
            { (cell, item, indexpath) in
                
                
                if let cell = cell as? MyGamesTableViewCell ,let  item = item as? GamesListData   {
                    
                    cell.item = item
                    cell.btnGameAction?.setTitle("Detail".localized, for: .normal)
                }
                
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            guard let self = self else { return }
            if let model = self.myBookedGamesDataSource?.items?[indexPath.row] as? GamesListData {
                
                if let bookingData = self.bookingData, bookingData.gliveEnabled {
                    //open Glive payment method
                    guard let vc = R.storyboard.gLive.gliveOptionViewController() else { return }
                    vc.fieldId = bookingData.fieldId
                    vc.invitePeople = false
                    vc.isFromMyGamePlaceHolder = false
                    vc.isFromMyBooking = true
                    vc.gameId = model._id
                    vc.fromMyBookingFlow = { [weak self] in
                        guard let self = self else { return }
                        self.delegate?.addGameToBookedField(model : model)
                    }
                    self.pushVC(vc)
                    
                } else {
                    
                    self.delegate?.addGameToBookedField(model : model)
                    /*Alerts.shared.showAlertWithActionBlock(title: Alert.confirm.getLocalised(), message: "AreYouSureYouWantToLinkThisGame?".localized, actionTitle: "Yes".localized, viewController: self, action1: {
                        
                        self.delegate?.addGameToBookedField(model : model)
                    })*/
                }
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewMyBookedGame.delegate   = myBookedGamesDataSource
        tableViewMyBookedGame.dataSource = myBookedGamesDataSource
    
    }
    
    
    
    // Empty TableView Handling
    func setTableViewBgView () {
        
        if (myBookedGamesDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "NoBookedGame".localized
            emptyLabel.textAlignment = .center
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            self.tableViewMyBookedGame?.backgroundView = emptyLabel
            
        }else {
            
            self.tableViewMyBookedGame?.backgroundView = nil
        }
    }


    //MARK: - Button Action
    @IBAction func actionCreateNewGame(_ sender: Any) {
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount

        if clubAccount{
            
            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()

            vc.bookingData = bookingData
            vc.isFromMyBooking = true
            vc.delegate = self
            vc.isFromTryout = true
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(vc)

          //  pushVC(vc)
            
        }else{
            
            if !(^UserSingleton.shared.menuModal?.dataEnter){
                
                // Add your desired action here
                let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//                vc.modalPresentationStyle = .fullScreen
                vc.block = { [weak self] in
                    self?.openCreateGame()
                }
                self.present(vc, animated: false)
                
            }else{
                openCreateGame()
            }
            
            
        }
       
        
    }
    
    func openCreateGame(){
        let vc = StoryboardScene.Tryout.createGameViewController.instantiate()

        vc.bookingData = bookingData
        vc.isFromMyBooking = true
        vc.delegate = self
        
        pushVC(vc)
    }
    
    //MARK: -  updatedBookingFieldData
    
    func updatedBookingFieldData(createPickupModal : CreatePickupData?) {
    
        self.delegate?.updatedBookingFieldData(createPickupModal: createPickupModal)
    }

}
