//
//  GiftSubCategoryVC.swift
//  Grintafy
//
//  Created by admin on 19/12/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GiftSubCategoryVC: UIViewController {
    
    @IBOutlet weak var btnBck: UIButton!
    @IBOutlet weak var giftSubCategoryImgView: UIImageView!
    @IBOutlet weak var girftSubCategoryDescLbl: UILabel!
    @IBOutlet weak var lblSelectedCategory: UILabel!
    @IBOutlet weak var subCategoryCV: UICollectionView!
    
    private var collectionSubCategoryDataSource:CollectionViewDataSource?
    var arrGiftSubCategoryData = [GiftMainCategory]()
    var pageNo = 1
    var parentId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureSubCategoryollectionView()
        getGiftSubCategory()
    }
    
    //MARK: SetupUI
    func setUpUi(model:GiftParentCategory?){
        giftSubCategoryImgView.loadImageWithUrl(with: URL(string: model?.image ?? ""))
        girftSubCategoryDescLbl?.text = model?.description
        lblSelectedCategory?.text = model?.name
        if L102Language.isRTL{
            btnBck?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }

    func configureSubCategoryollectionView() {
        subCategoryCV.contentInset = UIEdgeInsets(top: 0, left: 16, bottom: 100, right: 16)
        
        subCategoryCV.registerNibCollectionCell(nibName: BuyCoinsCVC.reuseIdentifier)
        collectionSubCategoryDataSource = CollectionViewDataSource.init(items: arrGiftSubCategoryData,
                                                             collectionView: subCategoryCV,
                                                             cellIdentifier:"BuyCoinsCVC",
                                                             headerIdentifier: nil,
                                                             cellHeight: 177,
                                                             cellWidth: UIScreen.main.bounds.size.width/3.5, configureCellBlock: { [weak self] (cell, item, indexPath) in
            guard let _ = self else {return}
            guard let cell = cell as? BuyCoinsCVC else { return }
            _ = item as? CoinsModel
            cell.comeFromSubCategory = true
            cell.buttonBuy.tag = indexPath?.item ?? 0
          
            cell.arrGiftModel = self?.arrGiftSubCategoryData[indexPath?.item ?? 0]
            
            if self?.arrGiftSubCategoryData[indexPath?.item ?? 0].premium == true && UserSingleton.shared.isGrintafyPlus == false{
                cell.buttonBuy?.setTitle("".localized, for: .normal)
            }else{
                cell.buttonBuy?.setTitle("redeem".localized, for: .normal)
            }
            
            //cell.delegate = self
            cell.buyCoins = { [weak self] in
                
                guard let _ = self else {return}

            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            //                self.addPullUpController(animated: true)
            if self.arrGiftSubCategoryData[indexPath.item].premium == true{
                if UserSingleton.shared.isGrintafyPlus == false {
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.cashSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            }
            
            if self.arrGiftSubCategoryData[indexPath.item].childs == true{
                let vc = GiftSubCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = self.arrGiftSubCategoryData[indexPath.item].id ?? ""
                ez.topMostVC?.pushVC(vc)
            }else{
                let vc = GiftProductCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = self.arrGiftSubCategoryData[indexPath.item].id ?? ""
                ez.topMostVC?.presentVC(vc)
            }
            
        }, willDisplayCell: { [weak self] (indexPath) in
            guard let _ = self else {return}
        })
        
        self.subCategoryCV.dataSource = collectionSubCategoryDataSource
        self.subCategoryCV.delegate   = collectionSubCategoryDataSource
    }

    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    
    
}

extension GiftSubCategoryVC{
    func getGiftSubCategory(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getGiftCategories(pageNo: pageNo, parentId: parentId), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                guard let data = responseValue as? GiftCategoryModel, let list = data.data?.categories else {
                    return
                }
                print(list.count)
                if self?.pageNo == 1{
                    self?.arrGiftSubCategoryData.removeAll()
                    self?.arrGiftSubCategoryData = list
                    self?.setUpUi(model: data.data?.parentCategory)
                }else{
                    self?.arrGiftSubCategoryData = (self?.arrGiftSubCategoryData ?? [GiftMainCategory]()) + list
                }
                self?.collectionSubCategoryDataSource?.items = self?.arrGiftSubCategoryData
                self?.subCategoryCV.reloadData()
                
                if list.isEmpty{
                    self?.subCategoryCV.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.subCategoryCV.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    self?.subCategoryCV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                        self?.pageNo += 1
                        self?.getGiftSubCategory(isLoader: false)
                    }
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
}
