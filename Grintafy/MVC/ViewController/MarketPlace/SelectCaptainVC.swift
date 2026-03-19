//
//  SelectCaptainVC.swift
//  Grintafy
//
//  Created by admin on 11/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class SelectCaptainVC:  BaseViewController {
    
    @IBOutlet weak var viewPopup: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    
    @IBOutlet weak var lblVoteTime: UILabel!
    
    @IBOutlet weak var lblSelectCaptain: UILabel!
    
    @IBOutlet weak var btnSaved: UIButton!
    
    @IBOutlet weak var lblTxt: UILabel!
    
    @IBOutlet weak var btnYes: UIButton!
    @IBOutlet weak var btnCancel: UIButton!
    
    var collectionDataSourcePlayerList : CollectionViewDataSource?
    var gameId: String?
    var arrDataSource:[PlayerIdData] = []
    var dataSelectedIndex = [Int]()
    
    var clouserUpdateSelectCaptainBtn:(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        btnSaved?.setTitle("Save".localized, for: .normal)
        lblTxt?.text = "Are you sure you want to select these players as captains?".localized
        btnYes?.setTitle("Yes".localized, for: .normal)
        btnCancel?.setTitle("Cancel".localized, for: .normal)

        for (indexx11,value11) in arrDataSource.enumerated(){
            
            if let label1 = value11.label{
                if label1.contains("captain"){
                    value11.isSelect = true
                }else{
                    value11.isSelect = false
                }
            }
        }
        
        configureCollectionView()

        
        //clousers?("1")
      //  getNoShowPlayers()
    }
    
    var checkValuue = false
    //MARK: - Configure CollectionView
    func configureCollectionView() {

        lblVoteTime?.text = "left for voting Man".localized
        // status == true   ManOfMatchCollectionViewCell2 is coming with percent bar
        
        if L102Language.isRTL{
            lblSelectCaptain?.text = "اختر 2 كابتن"
        }else{
            lblSelectCaptain?.text = "Select Captains".localized + " 2"
        }

        collectionView.contentInset = .init(top: 4, left: 0, bottom: 16, right: 0)

        collectionView.registerNibCollectionCell(nibName: FlagPlayerCollectionViewCell.className)

        collectionDataSourcePlayerList = CollectionViewDataSource(items: arrDataSource,
                                                                  collectionView: collectionView ,
                                                                  cellIdentifier:  FlagPlayerCollectionViewCell.className ,
                                                                  headerIdentifier: "",
                                                                  cellHeight: CGFloat(156),
                                                                  cellWidth: ((Screen.WIDTH - 48) / 2),
                                                                  configureCellBlock: {[weak self] (cell, item, indexPath) in

            if let cell = cell as? FlagPlayerCollectionViewCell , let item = item as?  PlayerIdData , let indexPath = indexPath {

                cell.configureCellSelectCaptain(model: item, indexPath: indexPath,count:self?.dataSelectedIndex.count)
                cell.imageViewProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                

            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
//
            guard let model = item as? PlayerIdData else {return}

//            if model.playerId?.isMyProfile == true {
//                return
//            }
//            
//            if (^model.noShow || ^model.voted || ^model.rated){
//                return
//            }
            var indexPathsToReload:[IndexPath] = []
            if self?.dataSelectedIndex.count == 2{
                if let array = self?.dataSelectedIndex{
                  //  array.forEach { value in
                        
                        for (indexxx,valueee) in array.enumerated(){
                        if valueee == indexPath.item{
                            self?.dataSelectedIndex.remove(at: indexxx)
                            model.isSelect = !model.isSelect
                            indexPathsToReload.append(indexPath)
                            self?.collectionView?.reloadItems(at: indexPathsToReload)
                           /// self?.collectionView.reloadData()
                        }
                    }
                }
                return
            }else if self?.dataSelectedIndex.count == 1{
                if let array = self?.dataSelectedIndex{
                    for (indexxx,valueee) in array.enumerated(){
                    if valueee == indexPath.item{
                            self?.checkValuue = true
                            self?.dataSelectedIndex.remove(at: indexxx)
                            model.isSelect = !model.isSelect
                            indexPathsToReload.append(indexPath)
                            self?.collectionView?.reloadItems(at: indexPathsToReload)
                       // self?.collectionView.reloadData()
                        }
                    }
                    if self?.checkValuue != true{
                        self?.dataSelectedIndex.append(indexPath.item)
                        model.isSelect = !model.isSelect
                        indexPathsToReload.append(indexPath)
                        self?.collectionView?.reloadItems(at: indexPathsToReload)
                      ///  self?.collectionView.reloadData()
                    }else{
                        self?.checkValuue = false
                    }
                }
            }else{
                self?.dataSelectedIndex.append(indexPath.item)
                model.isSelect = !model.isSelect
                indexPathsToReload.append(indexPath)
                self?.collectionView?.reloadItems(at: indexPathsToReload)
                //self?.collectionView.reloadData()
            }


        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in

        })

        collectionView.delegate   = collectionDataSourcePlayerList
        collectionView.dataSource = collectionDataSourcePlayerList

        collectionView.reloadData()
    }

    @IBAction func didTapMarkNoShow(_ sender: Any) {
        var ids = arrDataSource.filter({^$0.isSelect}).map({^$0._id})
        if ids.count == 2{
            viewPopup.isHidden = false
        }
    }
    
    @IBAction func didTapConfirm(_ sender: Any) {
        var ids = arrDataSource.filter({^$0.isSelect}).map({^$0._id})
        var jsonOfIds = convertArrayIntoJson(array: ids ?? [])
        captainsSelectApi(playerId: ^jsonOfIds)
        viewPopup.isHidden = true
    }
    
    @IBAction func didTapCancel(_ sender: Any) {
        viewPopup.isHidden = true
    }
}


extension SelectCaptainVC{
    
//    func getNoShowPlayers() {
//        guard let gameId = gameId else { return }
//        
//        APIManager.shared.request(with: GameEndPoint.getNoShowList(gameId: gameId), completion: { [weak self] (response) in
//            self?.handleNoShowDataResponse(response: response)
//        }, loader: true)
//    }
    
//    func handleNoShowDataResponse(response: Response) {
//        switch response {
//        case .success(let data):
//            guard let list = data as? [PlayerNoShowInfo] else {
//                return
//            }
//            
//            arrDataSource = list
//            collectionDataSourcePlayerList?.items = list
//            collectionView.reloadData()
//
//            
//        case .failure(let errorMsg, _):
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
//        }
//    }
    
    func captainsSelectApi(playerId: String) {
       
        APIManager.shared.request(with: GameEndPoint.selectCaptains(gameId: ^gameId, playerIds: playerId), completion: { [weak self] (response) in
            
            self?.handleSelectCaptainResponse(response: response)
            
        }, loader: true)
        
    }
    
    func handleSelectCaptainResponse(response: Response) {
        switch response {
        case .success(_):
            self.popVC()
            clouserUpdateSelectCaptainBtn?()
            break
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
}
