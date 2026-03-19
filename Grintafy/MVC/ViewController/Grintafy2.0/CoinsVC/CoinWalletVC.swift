//
//  CoinWalletVC.swift
//  Grintafy
//
//  Created by Admin on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import PullUpController
import ESPullToRefresh
import EZSwiftExtensions
import Alamofire
import SwiftyJSON
import ObjectMapper

class CoinWalletVC: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var tableView: UITableView!{
        didSet{
            tableView.register(UINib(nibName: "SpendCoinTVC", bundle: nil), forCellReuseIdentifier: "SpendCoinTVC")
        }
    }
    @IBOutlet weak var collectionViewRedeem: UICollectionView!
    @IBOutlet var btnCollectionSegments: [UIButton]!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var labelNoResults: UILabel!
    @IBOutlet weak var lblNoDataTxt: UILabel!
    
    // MARK: - Properties
    private var originalPullUpControllerViewSize: CGSize = .zero
    private var collectionDataSource:CollectionViewDataSource?
    private var collectionRedeemDataSource:CollectionViewDataSource?
    var tableDataSource : TableViewDataSource?
    var point : CGPoint?
    var currentSegment = 0
    var arrayCoins: [CoinsModel]?
    var arrayHistory: [CoinsModel]?
    var pageNo = 1
    var paymentCallBack: ((String)->Void)?
    var clouserInfoIcon: ((Int)->())?
    var arraySubsciptions:[SubscriptionModelData] = []{
        didSet{
           
        }
    }
    
    var clouserUpdateCoinss: (()->())?
    
    var arrModels = [CoinsIAPDataModel]()
    var arrRedeemModels = [CoinsIAPDataModel]()
    var arrResalProductData = [ResalProductDataModel]()
    var arrGiftCategoryData = [GiftMainCategory]()
    var resalPageNo: Int = 1
    var pagination = false
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.isHidden =  false
        collectionViewRedeem.isHidden = true
        tableView.isHidden =  true
        arraySubsciptions = [getGoatData()]
        lblNoDataTxt?.text = "No Results Found".localized
        
        for i in 0..<6 {
            if i == 0{
                let data = CoinsIAPDataModel()
                let firstCoinTitle = arraySubsciptions.first?.skCoinFirst?.localizedTitle
                let firstCoinPrice = "\(^arraySubsciptions.first?.skCoinFirst?.localizedPrice)"
                data?.IAPText = firstCoinTitle
                data?.IAPPrice = firstCoinPrice
                data?.skproductID = arraySubsciptions.first?.skCoinFirst
                data?.IAPCoinImage = "https://cdn-assets.grintafy.com/assets/coins/1x.png"
                arrModels.append(data!)
            }else if i == 1{
                let data = CoinsIAPDataModel()
                let firstCoinTitle = arraySubsciptions.first?.skCoinSecond?.localizedTitle
                let firstCoinPrice = "\(^arraySubsciptions.first?.skCoinSecond?.localizedPrice)"
                data?.IAPText = firstCoinTitle
                data?.IAPPrice = firstCoinPrice
                data?.skproductID = arraySubsciptions.first?.skCoinSecond
                data?.IAPCoinImage = "https://cdn-assets.grintafy.com/assets/coins/2x.png"
                arrModels.append(data!)
            }else if i == 2{
                let data = CoinsIAPDataModel()
                let firstCoinTitle = arraySubsciptions.first?.skCoinThird?.localizedTitle
                let firstCoinPrice = "\(^arraySubsciptions.first?.skCoinThird?.localizedPrice)"
                data?.IAPText = firstCoinTitle
                data?.IAPPrice = firstCoinPrice
                data?.skproductID = arraySubsciptions.first?.skCoinThird
                data?.IAPCoinImage = "https://cdn-assets.grintafy.com/assets/coins/3x.png"
                arrModels.append(data!)
            }else if i == 3{
                let data = CoinsIAPDataModel()
                let firstCoinTitle = arraySubsciptions.first?.skCoinFourth?.localizedTitle
                let firstCoinPrice = "\(^arraySubsciptions.first?.skCoinFourth?.localizedPrice)"
                data?.IAPText = firstCoinTitle
                data?.IAPPrice = firstCoinPrice
                data?.skproductID = arraySubsciptions.first?.skCoinFourth
                data?.IAPCoinImage = "https://cdn-assets.grintafy.com/assets/coins/4x.png"
                arrModels.append(data!)
            }else if i == 4{
                let data = CoinsIAPDataModel()
                let firstCoinTitle = arraySubsciptions.first?.skCoinFive?.localizedTitle
                let firstCoinPrice = "\(^arraySubsciptions.first?.skCoinFive?.localizedPrice)"
                data?.IAPText = firstCoinTitle
                data?.IAPPrice = firstCoinPrice
                data?.skproductID = arraySubsciptions.first?.skCoinFive
                data?.IAPCoinImage = "https://cdn-assets.grintafy.com/assets/coins/4x.png"
                arrModels.append(data!)
            }else if i == 5{
                let data = CoinsIAPDataModel()
                let firstCoinTitle = arraySubsciptions.first?.skCoinSix?.localizedTitle
                let firstCoinPrice = "\(^arraySubsciptions.first?.skCoinSix?.localizedPrice)"
                data?.IAPText = firstCoinTitle
                data?.IAPPrice = firstCoinPrice
                data?.skproductID = arraySubsciptions.first?.skCoinSix
                data?.IAPCoinImage = "https://cdn-assets.grintafy.com/assets/coins/4x.png"
                arrModels.append(data!)
            }
            
            collectionDataSource?.items = arrModels
            collectionView.reloadData()
            
        }
        
        for i in 0..<6 {
            if i == 0{
                let data = CoinsIAPDataModel()
                data?.IAPText = "Noon"
                data?.IAPPrice = ""
                data?.IAPCoinImage = "https://s3.amazonaws.com/inventoryms-prod/images/inventory_image_cfjcejjxrp_25-04-2022_at_10-09_AM.png"
                arrRedeemModels.append(data!)
            }else if i == 1{
                let data = CoinsIAPDataModel()
                data?.IAPText = "Amazon"
                data?.IAPPrice = ""
                data?.IAPCoinImage = "https://s3.amazonaws.com/inventoryms-prod/images/inventory_image_cfjcejjxrp_25-04-2022_at_10-09_AM.png"
                arrRedeemModels.append(data!)
            }else if i == 2{
                let data = CoinsIAPDataModel()
                data?.IAPText = "Pubg"
                data?.IAPPrice = ""
                data?.IAPCoinImage = "https://s3.amazonaws.com/inventoryms-prod/images/inventory_image_cfjcejjxrp_25-04-2022_at_10-09_AM.png"
                arrRedeemModels.append(data!)
            }else if i == 3{
                let data = CoinsIAPDataModel()
                data?.IAPText = "iTunes"
                data?.IAPPrice = ""
                data?.IAPCoinImage = "https://s3.amazonaws.com/inventoryms-prod/images/inventory_image_cfjcejjxrp_25-04-2022_at_10-09_AM.png"
                arrRedeemModels.append(data!)
            }else if i == 4{
                let data = CoinsIAPDataModel()
                data?.IAPText = "Google Play"
                data?.IAPPrice = ""
                data?.skproductID = arraySubsciptions.first?.skCoinFive
                data?.IAPCoinImage = "https://s3.amazonaws.com/inventoryms-prod/images/inventory_image_cfjcejjxrp_25-04-2022_at_10-09_AM.png"
                arrRedeemModels.append(data!)
            }else if i == 5{
                let data = CoinsIAPDataModel()
                data?.IAPText = "Careem"
                data?.IAPPrice = ""
                data?.IAPCoinImage = "https://s3.amazonaws.com/inventoryms-prod/images/inventory_image_cfjcejjxrp_25-04-2022_at_10-09_AM.png"
                arrRedeemModels.append(data!)
            }
            
//            collectionRedeemDataSource?.items = arrRedeemModels
           // collectionViewRedeem.reloadData()
            
        }
        configureCollectionView()
        if gamePlayData?.showRedeemTab == true{
            configureRedeemCollectionView()
            getGiftCategory()
        }else{
            collectionViewRedeem.isHidden = true
        }
      // previous code getResalProduct()
      //  latest code
  
     //   getResalSingleProduct()
        handleLocalization()
        configureTableVieDataSource()
       
        
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        clouserUpdateCoinss?()
    }
    
    func getGoatData()-> SubscriptionModelData{
        
        let goatMonthly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.goat.grintafy"})
        let goatYearly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.grintafy.goatyearly"})
        
        let goatFirstCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_first"})
        let goatSecondCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_second"})
        let goatThirdCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_third"})
        let goatForthCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fourth"})
        let goatFiveCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fifth"})
        let goatSixCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_sixth"})
        
//        var goat = SubscriptionModelData(type: "thegoat", title: "The Goat".localized, logo: nil,skProduct: goatMonthly, skProductYearly: goatYearly,mainBackgroundImage: UIImage(named: "dreamer_subscribtion_feature_background"))
        
        var goat = SubscriptionModelData(type: "thegoat", title: "The Goat".localized, logo: nil,skProduct: goatMonthly, skProductYearly: goatYearly,skCoinFirst: goatFirstCoin,skCoinSecond: goatSecondCoin,skCoinThird: goatThirdCoin,skCoinFourth: goatForthCoin,skCoinFive: goatFiveCoin,skCoinSix: goatSixCoin,mainBackgroundImage: UIImage(named: "dreamer_subscribtion_feature_background"))
        
        goat.arrayFeatures = [
            
            SubscriptionFeaturesData(title: "The GOAT package".localized, subtitle: "Introducing our new G.O.A.T. package - now get the best of both worlds in one subscription".localized, image: UIImage(named: "package_goat_en".localized)),
            
            SubscriptionFeaturesData(title: "Special Cards".localized, subtitle: "Show the loyalty for your favorite team with our new football themed Grinta card! Dreamer".localized, image: UIImage(named: "dreamer_2".localized)),
            
            SubscriptionFeaturesData(title: "Priority access to tryouts".localized, subtitle: "Get early access to upcoming tryouts before official registration and join exclusive tryouts.".localized, image: UIImage(named: "dreamer_4".localized)),
            
            SubscriptionFeaturesData(title: "Exclusive promo codes".localized, subtitle: "Get exclusive discounts with promo codes on football games!".localized, image: UIImage(named: "organizer_6".localized)),
            
            SubscriptionFeaturesData(title: "Chat with clubs".localized, subtitle: "The ability to connect with your favorite clubs.".localized, image: UIImage(named: "dreamer_3".localized)),
            
            SubscriptionFeaturesData(title: "Profile Visits".localized, subtitle: "Full access to the list of users who viewed your profile.".localized, image: UIImage(named: "dreamer_5".localized)),
            
            SubscriptionFeaturesData(title: "Upload longer videos".localized, subtitle: "Show off all of your football skills with ability of uploading up to 2 minutes videos!".localized, image: UIImage(named: "dreamer_9".localized)),
            
            SubscriptionFeaturesData(title: "Premium Badge Dreamer".localized, subtitle: "Stand out from the crowd with a golden premium badge on your profile.".localized, image: UIImage(named: "dreamer_6".localized)),
            
            SubscriptionFeaturesData(title: "Unlock Football Dashboard".localized, subtitle: "Maximize your football performance with our football analytics section.".localized, image: UIImage(named: "dreamer_8".localized)),
            
            SubscriptionFeaturesData(title: "Pin Games".localized, subtitle: "Pin your games at the top of the game page.".localized, image: UIImage(named: "organizer_4".localized)),
            SubscriptionFeaturesData(title: "Invite More Players".localized, subtitle: "Invite players within 10km to join your football games and expand your team for an exciting match.".localized, image: UIImage(named: "organizer_8".localized)),
            SubscriptionFeaturesData(title: "Verified Badge".localized, subtitle: "Earn their trust! Get verified and have them join you".localized, image: UIImage(named: "organizer_3".localized)),
            SubscriptionFeaturesData(title: "Organizer Spiderweb".localized, subtitle: "Improve football organizing skills with spiderweb tool insights.".localized, image: UIImage(named: "organizer_7".localized))
        ]
        
        return goat
    }
    
    @objc func reloadApp() {
        
        //TO DO Phase 3
          if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
              
              
              UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
              UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
              UserDefaults.standard.setValue(true, forKey: "checkChildTab")
              UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
              UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
              UserDefaults.standard.removeObject(forKey:  "checkIndexx")
              UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
              UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
              UserDefaults.standard.synchronize()
              
              
              NotificationCenter.default.removeObserver(vc)
              NotificationCenter.default.removeObserver(vc.leftVc as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC as Any)
              
              for index in  0...4 {
                  NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC?.viewControllers?[index] as Any)
              }
              
              if  let bookVc = vc.leftVc?.homeTabVC?.viewControllers?[1] as? BookingViewController {
                  NotificationCenter.default.removeObserver(bookVc.segmentedViewController)
              }
              
              if  let MyGameVc = vc.leftVc?.homeTabVC?.viewControllers?[3] as? BookingViewController {
                  NotificationCenter.default.removeObserver(MyGameVc.segmentedViewController)
              }
              
              NotificationCenter.default.removeObserver(vc.leftVc?.settingVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.profileVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.promotionVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.LikedFiledVC as Any)
              
//              vc.leftVc?.homeTabVC?.selectedIndex = 3
              vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
              
              
              vc.leftVc = nil
              vc.leftVc?.homeTabVC = nil
              vc.leftVc?.settingVC = nil
              vc.leftVc?.profileVC = nil
              vc.leftVc?.promotionVC = nil
              vc.leftVc?.paymentHistory = nil
              vc.leftVc?.LikedFiledVC = nil
              vc.leftVc?.eliteVC = nil
              vc.leftVc?.displayModeVC = nil
              vc.contentViewController = nil
              
          }
          
          self.navigationController?.popToRootViewController(animated: false)
          let rootviewcontroller: UIWindow = ((UIApplication.shared.delegate?.window)!)!
          
          rootviewcontroller.rootViewController = StoryboardScene.Home.initialScene.instantiate()
          
          let mainwindow = (UIApplication.shared.delegate?.window!)!
          mainwindow.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //UIColor(hue: 0.6477, saturation: 0.6314, brightness: 0.6077, alpha: 0.8)
          
          mainwindow.makeKeyAndVisible()
          
          UIView.transition(with: mainwindow, duration: 0.2, options: .transitionCrossDissolve, animations: { () -> Void in
          }) { (finished) -> Void in
          }
          
      //    self.tabBarController?.tabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.95) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
          
          if #available(iOS 13.0, *) {
              let tag = 3848245
              
              let keyWindow = UIApplication.shared.connectedScenes
                  .map({$0 as? UIWindowScene})
                  .compactMap({$0})
                  .first?.windows.first
              
                keyWindow?.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            
              if let statusBar = keyWindow?.viewWithTag(tag) {
                  statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
              } else {
                  let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                  let statusBarView = UIView(frame: height)
                  statusBarView.tag = tag
                  statusBarView.layer.zPosition = 999999
                  statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                  keyWindow?.addSubview(statusBarView)
                  
              }
              
          }else{
              UIApplication.shared.statusBarStyle = .lightContent
              let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
              statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
          }
          
      }
    

}

// MARK: - Action
extension CoinWalletVC {
    
    @IBAction func actionBuyCoins(_ sender: UIButton) {
        collectionView.isHidden =  false
        collectionViewRedeem.isHidden = true
        tableView.isHidden =  true
        viewNoData.isHidden = true
        scrollViewAnimate(sender)
        clouserInfoIcon?(sender.tag)
    }
    
    @IBAction func actionSpendCoins(_ sender: UIButton) {
        collectionView.isHidden =  true
        collectionViewRedeem.isHidden = true
        viewNoData.isHidden = (arrayHistory?.count ?? 0 > 0)
        tableView.isHidden =  !viewNoData.isHidden
        scrollViewAnimate(sender)
        clouserInfoIcon?(sender.tag)
    }
    
    @IBAction func actionRedeem(_ sender: UIButton) {
        collectionView.isHidden =  true
        collectionViewRedeem.isHidden = false
        tableView.isHidden =  true
        viewNoData.isHidden = true
        scrollViewAnimate(sender)
        clouserInfoIcon?(sender.tag)
    }
}

// MARK: - Custom Methods
extension CoinWalletVC {
    
    func reloadCollection() {
//        collectionDataSource?.items = arrModels//arrayCoins
//        collectionView.reloadData()
    }
    
    func reloadTable() {
        tableDataSource?.items = arrayHistory
        tableView.reloadData()
    }
    
    func handleLocalization() {
        labelNoResults.text = "global_noResultFound".localized
        btnCollectionSegments[0].setTitle("coinDetail.buyCoins".localized, for: .normal)
        btnCollectionSegments[1].setTitle("coinDetail.spendCoins".localized, for: .normal)
        if gamePlayData?.showRedeemTab == true{
            btnCollectionSegments[2].setTitle("Redeem".localized, for: .normal)
            btnCollectionSegments[2].isHidden = false
        }else{
            btnCollectionSegments[2].isHidden = true
        }
    }
}

extension CoinWalletVC {
    
    //MARK: -  configureCollectionView()
    func configureCollectionView() {
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        
        collectionView.registerNibCollectionCell(nibName: BuyCoinsCVC.reuseIdentifier)
        collectionDataSource = CollectionViewDataSource.init(items: arrModels,
                                                             collectionView: collectionView,
                                                             cellIdentifier:"BuyCoinsCVC",
                                                             headerIdentifier: nil,
                                                             cellHeight: 180,
                                                             cellWidth: UIScreen.main.bounds.size.width/3.5, configureCellBlock: { [weak self] (cell, item, indexPath) in
            guard let _ = self else {return}
            guard let cell = cell as? BuyCoinsCVC else { return }
            _ = item as? CoinsModel
           // cell.object = object
            cell.comeFromRedeem = false
            cell.arrModels = self?.arrModels[indexPath?.item ?? 0]
            cell.delegate = self
            
            if coinData?.inAppCoinsEnabled == true{
                cell.viewBackground.alpha = 1
            }else{
                cell.viewBackground.alpha = 0.3
            }
            
            cell.buyCoins = { [weak self] in
             //   CoinData
                guard let _ = self else {return}
                
                
                
                
//                let vc = StoryboardScene.BookAField.onlinePaymentViewController.instantiate()
//                vc.amountToPay = Double("\(object?.amount as? CVarArg ?? "0")") ?? 0.0
//                vc.coins = "\(object?.coins as? CVarArg ?? "0")"
//                vc.checkoutType = .coinBuy
//                vc.delegate = self
//                vc.modalPresentationStyle = .fullScreen
//                ez.topMostVC?.present(vc, animated: true, completion: nil)
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            //                self.addPullUpController(animated: true)
        }, willDisplayCell: { [weak self] (indexPath) in
            guard let _ = self else {return}
        })
        
        self.collectionView.dataSource = collectionDataSource
        self.collectionView.delegate   = collectionDataSource
    }
    
    func configureRedeemCollectionView() {
        collectionViewRedeem.contentInset = UIEdgeInsets(top: 0, left: 16, bottom: 100, right: 16)
        
        collectionViewRedeem.registerNibCollectionCell(nibName: BuyCoinsCVC.reuseIdentifier)
        collectionRedeemDataSource = CollectionViewDataSource.init(items: arrGiftCategoryData,
                                                             collectionView: collectionViewRedeem,
                                                             cellIdentifier:"BuyCoinsCVC",
                                                             headerIdentifier: nil,
                                                             cellHeight: 171,
                                                             cellWidth: UIScreen.main.bounds.size.width/3.5, configureCellBlock: { [weak self] (cell, item, indexPath) in
            guard let _ = self else {return}
            guard let cell = cell as? BuyCoinsCVC else { return }
            _ = item as? CoinsModel
           // cell.object = object
            cell.comeFromRedeem = true
            cell.buttonBuy.tag = indexPath?.item ?? 0
                //   previous code   cell.arrRedeemModel = self?.arrResalProductData[indexPath?.item ?? 0]
           // latest code
            cell.arrGiftModel = self?.arrGiftCategoryData[indexPath?.item ?? 0]
            
            
            if self?.arrGiftCategoryData[indexPath?.item ?? 0].premium == true && UserSingleton.shared.isGrintafyPlus == false{
                cell.buttonBuy?.setTitle("".localized, for: .normal)
            }else if self?.arrGiftCategoryData[indexPath?.item ?? 0].childs == false{
                cell.buttonBuy?.setTitle("redeem".localized, for: .normal)
            }else{
                cell.buttonBuy?.setTitle("View".localized, for: .normal)
            }

//            if let stores = UserSingleton.shared.menuModal?.stores as? [Int] {
//                if stores.contains(cell.arrRedeemModel?.id ?? 0) {
//                    cell.viewBackground?.alpha = 1
//                }else{
//                    cell.viewBackground?.alpha = 0.3
//                }
//            }
        //    print(indexPath?.item ?? 0)
         //   print("idResal",self?.arrGiftCategoryData[indexPath?.item ?? 0].id)
            
        /* previous code   if let storess = UserSingleton.shared.menuModal?.stores{
                if storess.count == 0 {
                    cell.imgViewGPlus?.isHidden = true
                    cell.viewBackground?.alpha = 0.3
                    self?.arrResalProductData[indexPath?.item ?? 0].clickStatus = .NotOpen
                    return
                }
                for (indexx,value11) in storess.enumerated(){
                    if value11.id == self?.arrResalProductData[indexPath?.item ?? 0].id{
                        if value11.premium == true{
                            if UserSingleton.shared.isGrintafyPlus{
                                cell.imgViewGPlus?.isHidden = true
                                cell.viewBackground?.alpha = 1
                                self?.arrResalProductData[indexPath?.item ?? 0].clickStatus = .Open
                            }else{
                                cell.imgViewGPlus?.isHidden = false
                                cell.viewBackground?.alpha = 0.95//0.3
                                self?.arrResalProductData[indexPath?.item ?? 0].clickStatus = .Popup
                            }
                        }else{
                            cell.imgViewGPlus?.isHidden = true
                            cell.viewBackground?.alpha = 1
                            self?.arrResalProductData[indexPath?.item ?? 0].clickStatus = .Open
                        }
                        break;
                    }else{
                        cell.imgViewGPlus?.isHidden = true
                        cell.viewBackground?.alpha = 0.3
                        self?.arrResalProductData[indexPath?.item ?? 0].clickStatus = .NotOpen
                    }
                }
            }*/
            
            
            
            
            cell.delegate = self
            cell.buyCoins = { [weak self] in
                
                guard let _ = self else {return}

            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            //                self.addPullUpController(animated: true)
            
    
            
            if self.arrGiftCategoryData[indexPath.item].premium == true{
                if UserSingleton.shared.isGrintafyPlus == false {
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.cashSubscribe
                    ez.topMostVC?.present(vc, animated: false)
                    return
                }
            }
            
            if self.arrGiftCategoryData[indexPath.item].childs == true{
                let vc = GiftSubCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = self.arrGiftCategoryData[indexPath.item].id ?? ""
                ez.topMostVC?.pushVC(vc)
            }else{
                let vc = GiftProductCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = self.arrGiftCategoryData[indexPath.item].id ?? ""
                ez.topMostVC?.presentVC(vc)
            }
            
            
            
        }, willDisplayCell: { [weak self] (indexPath) in
            guard let _ = self else {return}
        })
        
        self.collectionViewRedeem.dataSource = collectionRedeemDataSource
        self.collectionViewRedeem.delegate   = collectionRedeemDataSource
    }
    
    //MARK: - Table View Configure Function
    func configureTableVieDataSource() {
        tableView.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getCoinHistory(isLoader: false)
        }
        
        tableView.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getCoinHistory(isLoader: false)
        }
        
        tableDataSource = TableViewDataSource.init(items: DummyModel.getArray(), tableView: tableView, cellIdentifier: "SpendCoinTVC", configureCellBlock: { (cell, item, indexpath) in
            let cell =  (cell as? SpendCoinTVC)
            cell?.object = item as? CoinsModel
            
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            guard let _ = self else {return}
            //self?.addPullUpController(animated: true)
            //                self?.addPayDeatilsController(animated: true)
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableView?.delegate   = tableDataSource
        tableView?.dataSource = tableDataSource
    }
    
    private func addPullUpController(animated: Bool) {
        let pullUpController = makeSearchViewControllerIfNeeded()
        _ = pullUpController.view
        self.addPullUpController(pullUpController,
                                 initialStickyPointOffset: pullUpController.initialPointOffset,
                                 animated: animated)
    }
    
    private func makeSearchViewControllerIfNeeded() -> CoinPayVC {
        let pullUpController: CoinPayVC = StoryboardScene.Coins.CoinPayVC.instantiate()
        
        if self.originalPullUpControllerViewSize == .zero {
            self.originalPullUpControllerViewSize = pullUpController.view.bounds.size
        }
        
        return pullUpController
    }
    
    
    private func addPayDeatilsController(animated: Bool) {
        let pullUpController = makePayDeatilsIfNeeded()
        _ = pullUpController.view
        self.addPullUpController(pullUpController,
                                 initialStickyPointOffset: pullUpController.initialPointOffset,
                                 animated: animated)
    }
    private func makePayDeatilsIfNeeded() -> CoinPayDetailsVC {
        let pullUpController: CoinPayDetailsVC = StoryboardScene.Coins.CoinPayDetailsVC.instantiate()
        if self.originalPullUpControllerViewSize == .zero {
            self.originalPullUpControllerViewSize = pullUpController.view.bounds.size
        }
        
        return pullUpController
    }

    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        UIView.animate(withDuration: 0.25) {
            
            let btn = self.btnCollectionSegments[sender.tag]
            
            UIView.animate(withDuration: 0.25) { [weak self] in
                self?.point = self?.viewSlider?.center
                self?.point?.x = (btn.center.x)
                self?.viewSlider?.center = (self?.point!)!
            }
            self.viewSlider?.layoutIfNeeded()
            
        }
    }
    
   
}

// MARK: - Service Implementation
extension CoinWalletVC {
    func getCoinHistory(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getCoinsHistory(pageNo: pageNo), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsHistoryDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayHistory = data.data?.coins
                    } else {
                        data.data?.coins?.forEach({ detail in
                            weakSelf.arrayHistory?.append(detail)
                        })
                    }
                    weakSelf.tableDataSource?.items = weakSelf.arrayHistory
                    weakSelf.tableView.reloadData()
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.tableView.es.stopPullToRefresh()
            weakSelf.tableView.es.stopLoadingMore()
            
        }, loader: isLoader)
    }
    
    func getResalProduct(){
        let headers: HTTPHeaders = [
            "Authorization": HelperNames.resalDevelopmentKey.get(),
            "Accept": "application/json"
        ]
        let language = L102Language.isRTL ? "ar" : "en"
        let param = ["page":"\(resalPageNo)",
                     "per_page" : "21",
                     "locale":language]
        let url = APIConstants.basePath.resalPath() + APIConstants.eGiftproducts
       
        AF.request(url, method: .get, parameters: param, encoding: URLEncoding.default, headers: headers).responseJSON { [self] (response) in
            
            if let url = response.request?.url {
                  print("Request URL: \(url)")
              }

            
            if response.response?.statusCode == 502 {
              //  failure("jsonFormatFailure".localized)
                return // Handle Json
            }
            
            switch response.result {
            case .success(let data):
                
              //  let data1 = data as? AnyObject
                self.pagination = false
             let data1 = Mapper<ResalProductModel>().map(JSONObject: data)
                
                let json = JSON(data)
                
                print("Json response : \(response.request?.url ?? URL(fileURLWithPath: ""))" , json)
                
                
                guard let resalProductData = data1, let list = resalProductData.data else {
                    return
                    
                }
                
                print(list.count)
                if self.resalPageNo == 1{
                    arrResalProductData.removeAll()
                    arrResalProductData = list
                }else{
                    arrResalProductData = arrResalProductData + list
                }
                collectionRedeemDataSource?.items = arrResalProductData
                collectionViewRedeem.reloadData()
                
                if list.isEmpty{
                    collectionViewRedeem.switchRefreshFooter(to: .noMoreData)
                }else{
                    collectionViewRedeem.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    collectionViewRedeem.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                        self?.resalPageNo += 1
                        self?.pagination = true
                        self?.getResalProduct()
                    }
                }

                break
            case .failure(let error):
                print(error.localizedDescription)
                var str = error.localizedDescription
                if error._code == -999 {//cancelled
                    str = "cancelled"
                } else if error._code == -1004 || error._code == -1005 || error._code == -1001 || error._code == 53 {//tcp connection failed
                    str = "connectionFailed"
                }
                
               // failure(str)
            }
        }
    }
    
    func getGiftCategory(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getGiftCategories(pageNo: resalPageNo, parentId: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                guard let data = responseValue as? GiftCategoryModel, let list = data.data?.categories else {
                    return
                }
                print(list.count)
                if self?.resalPageNo == 1{
                    self?.arrGiftCategoryData.removeAll()
                    self?.arrGiftCategoryData = list
                }else{
                    self?.arrGiftCategoryData = (self?.arrGiftCategoryData ?? [GiftMainCategory]()) + list
                }
                self?.collectionRedeemDataSource?.items = self?.arrGiftCategoryData
                self?.collectionViewRedeem.reloadData()
                
                if list.isEmpty{
                    self?.collectionViewRedeem.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.collectionViewRedeem.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    self?.collectionViewRedeem.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                        self?.resalPageNo += 1
                        self?.pagination = true
                        self?.getGiftCategory(isLoader: false)
                    }
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: isLoader)
    }
}

// MARK: - Payment Delegate
extension CoinWalletVC: OnlinePaymentViewControllerDelegate {
    func didCompleteOnlinePayment(data: Any?, notificationModel: NotificationListModel?, notificationListIndexPath: IndexPath?, tranaction: TransactionData?, paymentType: ENUM_ONLINE_PAYMENT_TYPE?) {
        ez.topMostVC?.dismissVC(completion: nil)
        paymentCallBack?("onlinePayment")
    }
    
    
}

extension CoinWalletVC:GrintafyPremiumSubscriptionViewControllerDelegate{
    
    func didCompletePayment() {
        paymentCallBack?("onlinePayment")
//        self.reloadApp()
//        NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
    }
    
}
