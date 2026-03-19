//
//  NoShowNewViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 28/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class NoShowNewViewController: BaseViewController {
    
    @IBOutlet weak var lblFlagPlayerTxt: UILabel!
    @IBOutlet weak var viewPopup: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lblWantExcludeTxt: UILabel!
    
    @IBOutlet weak var btnYess: UIButton!
    @IBOutlet weak var btnCancell: UIButton!
    
    @IBOutlet weak var btnNoShoww: UIButton!
    
    var collectionDataSourcePlayerList : CollectionViewDataSource?
    var gameId: String?
    var arrDataSource:[PlayerNoShowInfo] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblFlagPlayerTxt?.text = "Flag Players".localized
        lblWantExcludeTxt?.text = "Do you want to exclude these players from the vote?".localized
        btnNoShoww?.setTitle("No Show".localized, for: .normal)
        btnYess?.setTitle("Yes".localized, for: .normal)
        btnCancell?.setTitle("buttonTitle.cancel".localized, for: .normal)
        
        configureCollectionView()
        getNoShowPlayers()
    }
    
    
    //MARK: - Configure CollectionView
    func configureCollectionView() {


        // status == true   ManOfMatchCollectionViewCell2 is coming with percent bar

        collectionView.contentInset = .init(top: 4, left: 0, bottom: 16, right: 0)

        collectionView.registerNibCollectionCell(nibName: FlagPlayerCollectionViewCell.className)

        collectionDataSourcePlayerList = CollectionViewDataSource(items: arrDataSource,
                                                                  collectionView: collectionView ,
                                                                  cellIdentifier:  FlagPlayerCollectionViewCell.className ,
                                                                  headerIdentifier: "",
                                                                  cellHeight: CGFloat(156),
                                                                  cellWidth: ((Screen.WIDTH - 48) / 2),
                                                                  configureCellBlock: {[weak self] (cell, item, indexPath) in

            if let cell = cell as? FlagPlayerCollectionViewCell , let item = item as?  PlayerNoShowInfo , let indexPath = indexPath {

                cell.configureCell(model: item, indexPath: indexPath)
                cell.imageViewProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
//
            guard let model = item as? PlayerNoShowInfo else {return}

            if model.playerId?.isMyProfile == true {
                return
            }
            
            if (^model.noShow || ^model.voted || ^model.rated){
                return
            }
            
            var indexPathsToReload:[IndexPath] = []

            model.isSelect = !model.isSelect
            indexPathsToReload.append(indexPath)
            self?.collectionView?.reloadItems(at: indexPathsToReload)


        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in

        })

        collectionView.delegate   = collectionDataSourcePlayerList
        collectionView.dataSource = collectionDataSourcePlayerList

        collectionView.reloadData()
    }

    @IBAction func didTapMarkNoShow(_ sender: Any) {
        
        var ids = arrDataSource.filter({^$0.isSelect}).map({^$0.playerId?._id})
        
        if ids.isEmpty{
            return
        }
        

        viewPopup.isHidden = false
        
    }
    
    @IBAction func didTapConfirm(_ sender: Any) {
        
        var ids = arrDataSource.filter({^$0.isSelect}).map({^$0.playerId?._id})
        var jsonOfIds = convertArrayIntoJson(array: ids ?? [])
        markNoShow(playerId: ^jsonOfIds)
        
        viewPopup.isHidden = true
    }
    
    
    @IBAction func didTapCancel(_ sender: Any) {
        
        viewPopup.isHidden = true

    }
}


extension NoShowNewViewController{
    
    func getNoShowPlayers() {
        guard let gameId = gameId else { return }
        
        APIManager.shared.request(with: GameEndPoint.getNoShowList(gameId: gameId), completion: { [weak self] (response) in
            self?.handleNoShowDataResponse(response: response)
        }, loader: true)
    }
    
    func handleNoShowDataResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let list = data as? [PlayerNoShowInfo] else {
                return
            }
            
            arrDataSource = list
            collectionDataSourcePlayerList?.items = list
            collectionView.reloadData()

            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func markNoShow(playerId: String) {

       
        APIManager.shared.request(with: GameEndPoint.markAsNoShow(gameId: ^gameId, playerIds: playerId), completion: { [weak self] (response) in
            
            self?.handleNoShowMarkResponse(response: response)
            
        }, loader: true)
        
    }
    
    func handleNoShowMarkResponse(response: Response) {
        
        switch response {
        case .success(_):
            
            self.popVC()
//            (playerListDataSource?.items as? [PlayerNoShowInfo])?[indexPath.row].noShow = status
//            tableViewPlayers.reloadRows(at: [indexPath], with: .none)
            break
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
}

