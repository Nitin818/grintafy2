//
//  ClubCampDetailVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 02/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import MXSegmentedPager
import EZSwiftExtensions

class CoinDetailVc: MXSegmentedPagerController {
    
    // MARK: - Outlets
    @IBOutlet weak var viewHeaderCamp: UIView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var labelHeaderDesc: UILabel!
    @IBOutlet weak var labelYourWallet: LabelRadioTitle!
    @IBOutlet weak var labelCoins: LabelRadioTitle!
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var imgViewInfo: UIImageView!
    @IBOutlet weak var imgViewCoinExpiryarrow: UIImageView!
    
    @IBOutlet weak var infoImgViewWidthConstraint: NSLayoutConstraint! //25
    
    @IBOutlet weak var infoImgViewHeightConstraint: NSLayoutConstraint! //25
    
    // MARK: - Properties
    var coinBuySpend = StoryboardScene.Coins.objCoinWalletVC.instantiate()
    var paymentCallBack: (()->Void)?
    var selectedTag = 0

    // MARK: - View Life Cycles
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        configureSegmentation()
        localizationSetup()
        pagerControllerManage()
        getCoinPack()
        getCoinHistory()
        getCoinDetail()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let numberValue = formatPoints(num: coinsValue ?? 0)
        
        let sepearteValue = coinsValue?.delimiter
        labelCoins.text = "\(sepearteValue ?? "0") \("coinDetail.gCoins".localized)"
    }
}

// MARK: - Custom Methods
extension CoinDetailVc {
    
    func configureSegmentation() {
        segmentedPager.parallaxHeader.view = viewHeaderCamp
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        segmentedPager.pager.backgroundColor = UIColor.black
        
        segmentedPager.parallaxHeader.height = CGFloat(350)
        segmentedPager.parallaxHeader.mode = .topFill
        segmentedPager.parallaxHeader.minimumHeight = UIScreen.main.safeAreaHeightTop
        segmentedPager.bounces = false
       
        segmentedPager.segmentedControl.selectionIndicatorHeight = 0.0
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = UIColor.appColor1A1A1A
    
        segmentedPager.segmentedControl.segmentWidthStyle = .fixed
        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 20, bottom: 0, right: 20)
        
    }
    
    func localizationSetup() {
        labelHeaderTitle.text = "coinDetail.gCoins".localized
        labelHeaderDesc.text = "coin.headerDesc".localized
        labelYourWallet.text = "coin.yourWallet".localized
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            imgViewCoinExpiryarrow.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func changeInfoIcon(){
     //   imgViewInfo.image = UIImage(named: "Info")
        //imgViewInfo.image = UIImage(named: "ic_redeem_history")
    }

    func pagerControllerManage() {
        coinBuySpend.paymentCallBack = { [weak self] type in
//            self?.handleCoinsAnimation(isAnimation: true)
            self?.getCoinDetail(isLoader: false)
            if type == "onlinePayment" {
                self?.getCoinPack(isLoader: false)
                self?.getCoinHistory(isLoader: false)
            }
        }
    }
}



// MARK: - Action
extension CoinDetailVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionInfo(_ sender: UIButton) {
        if self.selectedTag == 2{
            let vc = StoryboardScene.Coins.redeemInfoVC.instantiate()
            self.pushVC(vc)
        }else{
            let vc = StoryboardScene.Coins.EarnCoinInfoVc.instantiate()
            self.pushVC(vc)
        }
    }
    
    @IBAction func coinDetailClicked(_ sender: UIButton) {
        
        let vc = StoryboardScene.Coins.coinsExpiryDetailVC.instantiate()
        self.pushVC(vc)
    }
}


// MARK: - Segment Delegate
extension CoinDetailVc {
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        // COINS
        let arr =  [""] //["coinDetail.buyCoins".localized,"coinDetail.buyCoins".localized,]
        return L102Language.isRTL ? arr.reversed()[index] : arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {

    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return 1
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {
        
        let controllers = [coinBuySpend]
        controllers[index].clouserInfoIcon = {[weak self] value in
            self?.selectedTag = value
            if value == 2{
                self?.infoImgViewWidthConstraint?.constant = 35
                self?.infoImgViewHeightConstraint?.constant = 35
                self?.imgViewInfo.image = UIImage(named: "redeemPromotionNewIcon")
            }else{
                self?.infoImgViewWidthConstraint?.constant = 25
                self?.infoImgViewHeightConstraint?.constant = 25
                self?.imgViewInfo.image = UIImage(named: "Info")
            }
            
        }
        controllers[index].clouserUpdateCoinss = {
            let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
            let numberValue = formatPoints(num: coinsValue ?? 0)
            
            let sepearteValue = coinsValue?.delimiter
            self.labelCoins.text = "\(sepearteValue ?? "0") \("coinDetail.gCoins".localized)"
        }
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    }
    
}

// MARK: - Service implementation
extension CoinDetailVc {
    
    func getCoinPack(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getCoinPack, completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
          
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsDataModel {
                    weakSelf.coinBuySpend.arrayCoins = data.data
                    weakSelf.coinBuySpend.reloadCollection()
                    
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
    
    func getCoinHistory(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getCoinsHistory(pageNo: 1), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
          
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsHistoryDataModel {
                    weakSelf.coinBuySpend.arrayHistory = data.data?.coins
                    weakSelf.coinBuySpend.reloadTable()
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
    
    func getCoinDetail(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getUserCoins, completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
          
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsHistoryDataModel {
                    
                    let coinsValue = Int("\(data.data?.coinsSingle as? CVarArg ?? "0")")

                    let sepearteValue = coinsValue?.delimiter
                  //  self?.lblCoins.text = "\(sepearteValue ?? "0")"
                    weakSelf.labelCoins.text = "\(sepearteValue ?? "0") \("coinDetail.gCoins".localized)"

//                    weakSelf.labelCoins.text = "\(data.data?.coinsSingle as? CVarArg ?? "0") \("coinDetail.gCoins".localized)"
                    if let user = UserSingleton.shared.loggedInUser {
                        user.data?.coins = data.data?.coinsSingle
                        UserSingleton.shared.loggedInUser = user
                    }
                    weakSelf.paymentCallBack?()
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
}
