//
//  BuyCoinsCVC.swift
//  Grintafy
//
//  Created by Admin on 07/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import StoreKit

class BuyCoinsCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet var vwBuy:UIView!
    @IBOutlet var vwVideo:UIView!
    @IBOutlet weak var labelWatchAndEarn: UILabel!
    @IBOutlet weak var buttonBuy: UIButton!
    @IBOutlet weak var imageViewCoin: UIImageView!
    @IBOutlet weak var labelCoin: LabelRadioTitle!
    @IBOutlet weak var viewBackground: UIView!
    @IBOutlet weak var imageViewLoaderCoins: UIImageView!
    @IBOutlet weak var btnGiftCoinn: UIButton!
    @IBOutlet weak var btnBuyHeightConstraint: NSLayoutConstraint! //40
    @IBOutlet weak var imgViewGPlus: UIImageView!
    @IBOutlet weak var imgViewProductWidthConstraint: NSLayoutConstraint! //40
    @IBOutlet weak var imgViewProductHeightConstraint: NSLayoutConstraint! //40
    @IBOutlet weak var imgViewPremiumLock: UIImageView!
    @IBOutlet weak var imgViewGPremiumLike: UIImageView!
    @IBOutlet weak var viewPremiumBg: UIView!
    @IBOutlet weak var viewPremiumBorder: UIView!
    
    // MARK: - Properties
    var delegate:GrintafyPremiumSubscriptionViewControllerDelegate?
    var player: AVAudioPlayer?
    var arrModels:CoinsIAPDataModel?{
        didSet{
            buttonBuy?.setTitle("Buy".localized, for: .normal)
            if comeFromRedeem == true{
                labelCoin.text = arrModels?.IAPText
                labelWatchAndEarn.text = ""
                btnBuyHeightConstraint.constant = 28
                imgViewProductWidthConstraint.constant = 82
                imgViewProductHeightConstraint.constant = 61
            }else{
                imageViewCoin.contentMode = .scaleAspectFit
                imageViewCoin.layer.cornerRadius = 0
                labelCoin.text = arrModels?.IAPText?.toInt()?.roundedWithAbbreviations
                labelWatchAndEarn.text = arrModels?.IAPPrice
                btnBuyHeightConstraint.constant = 40
                imgViewProductWidthConstraint.constant = 40
                imgViewProductHeightConstraint.constant = 40
            }
          
            imageViewCoin.loadImageWithUrl(with: URL(string: arrModels?.IAPCoinImage ?? ""))
            self.handleAudioFile()
        }
    }
    
    var arrRedeemModel:ResalProductDataModel?{
        didSet{
            imageViewCoin.contentMode = .scaleAspectFit
            imageViewCoin.layer.cornerRadius = 8
            buttonBuy?.setTitle("Buy".localized, for: .normal)
            labelCoin.text = arrRedeemModel?.title
            labelWatchAndEarn.text = ""
            imageViewCoin.loadImageWithUrl(with: URL(string: arrRedeemModel?.photo ?? ""))
            btnBuyHeightConstraint.constant = 28
            imgViewProductWidthConstraint.constant = 82
            imgViewProductHeightConstraint.constant = 61

        }
    }
    
    var arrGiftModel:GiftMainCategory?{
        didSet{
            imageViewCoin.contentMode = .scaleAspectFit//.scaleAspectFill
            imageViewCoin.layer.cornerRadius = 8
            buttonBuy?.setTitle("Buy".localized, for: .normal)
            labelCoin.text = arrGiftModel?.name
            labelWatchAndEarn.text = ""
            imageViewCoin.loadImageWithUrl(with: URL(string: arrGiftModel?.image ?? ""))
            btnBuyHeightConstraint.constant = 28
            imgViewProductWidthConstraint.constant = 82
            if comeFromSubCategory == true{
                imgViewProductHeightConstraint.constant = 67
            }else{
                imgViewProductHeightConstraint.constant = 61
            }
            
            if arrGiftModel?.premium == true && UserSingleton.shared.isGrintafyPlus == false{
              //  buttonBuy?.setTitle("".localized, for: .normal)
                imgViewPremiumLock?.isHidden = false
                viewPremiumBg.isHidden = false
               // viewBackground.borderColor = UIColor(hexString: "FEE661")
                viewPremiumBorder.isHidden = false
                viewPremiumBorder.isUserInteractionEnabled = true
                imgViewGPremiumLike?.isHidden = false
                imgViewGPremiumLike?.contentMode = .scaleAspectFit
            }else if arrGiftModel?.premium == true && UserSingleton.shared.isGrintafyPlus == true{
                imgViewPremiumLock?.isHidden = true
                viewPremiumBg.isHidden = true
                viewPremiumBorder.isHidden = false
                viewPremiumBorder.isUserInteractionEnabled = false
                imgViewGPremiumLike?.isHidden = true
            } else{
                imgViewPremiumLock?.isHidden = true
                viewPremiumBg.isHidden = true
                viewPremiumBorder.isHidden = true
                viewPremiumBorder.isUserInteractionEnabled = false
              //  viewBackground.borderColor = UIColor.clear
                imgViewGPremiumLike?.isHidden = true
            }

        }
    }
    
    
    
    var comeFromRedeem = false
    var comeFromSubCategory = false
    var buyGiftCoins: ((Int)-> Void)?
    var buyCoins: (()-> Void)?
    var object: CoinsModel? {
        didSet {
//            imageViewCoin.loadImageWithUrl(with: URL(string: object?.coinsUrl ?? ""))
//            labelCoin.text = "\(object?.coins as? CVarArg ?? "0") \("coinDetail.gCoins".localized)"
//            labelWatchAndEarn.text = "\(object?.amount as? CVarArg ?? "0") SAR"
        }
    }
    
    var objectGift: CoinsModel? {
        didSet {
            imageViewCoin.loadImageWithUrl(with: URL(string: objectGift?.imageUrl ?? ""))
            let coinValue = "\((objectGift?.coinsValue as? CVarArg ?? "0"))".toInt()?.roundedWithAbbreviations ?? ""
            labelWatchAndEarn.text = "\(coinValue) \("coinDetail.gCoins".localized)"
            labelCoin.text = objectGift?.name ?? ""
            buttonBuy?.setTitle("Buy".localized, for: .normal)
            viewBackground.borderColor = objectGift?.selectGift == 1 ? UIColor.colorLightGreen : UIColor.clear
        }
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    @IBAction func btnGiftCoin(_ sender: UIButton) {
        buyGiftCoins?(sender.tag)
    }
}

// MARK: - Action
extension BuyCoinsCVC {
    @IBAction func actionWatchVideo(_ sender: UIButton) {
        
    }
    
    
    
    @IBAction func actionBuyCoin(_ sender: UIButton) {
//        buyCoins?()
        
        //EventsManager.logEvent(withNameString: "packages_without_subscribe", infoDictionary: nil)
//        debugPrint(IAPManager.shared.expirationDateFor("com.dreamer.grintafy"))
        
        if comeFromSubCategory == true{
            if arrGiftModel?.childs == true{
                let vc = GiftSubCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = arrGiftModel?.id ?? ""
                ez.topMostVC?.pushVC(vc)
            }else{
                let vc = GiftProductCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = arrGiftModel?.id ?? ""
                ez.topMostVC?.presentVC(vc)
            }
            return
        }
        
        if comeFromRedeem == true{
           // let vc = StoryboardScene.Coins.redeemCodeVC.instantiate()
            
//            if let premiumStores = UserSingleton.shared.menuModal?.premiumResalStores as? [Int]{
//                if premiumStores.contains(self.arrRedeemModel?.id ?? 0) {
//                    if UserSingleton.shared.isGrintafyPlus == false {
//                        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
//                        vc.popUpType = .grintafyPlusOrPremiumAccountAlert
//                        vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.cashSubscribe
//                        ez.topMostVC?.present(vc, animated: false)
//                        return
//                    }
//                }
//            }
            
//            
//            if let stores = UserSingleton.shared.menuModal?.stores.id as? [Int] {
//                if !stores.contains(self.arrRedeemModel?.id ?? 0) {
//                    return
//                }
//            }
            
          /*  UserSingleton.shared.menuModal?.stores?.forEach({ value in
                if value.id == arrRedeemModel?.id{
                    if value.premium == true{
                        if UserSingleton.shared.isGrintafyPlus{
                            //  cell.viewBackground?.alpha = 1
                        }else{
                            openGrintafyPopup()
                        }
                    }else{
                        //cell.viewBackground?.alpha = 1
                    }
                }else{
                    return
                }
            })*/
            
           /* if let storess = UserSingleton.shared.menuModal?.stores{
                for (indexx,value11) in storess.enumerated(){
                    if value11.id == arrRedeemModel?.id{
                        if value11.premium == true{
                            if UserSingleton.shared.isGrintafyPlus{
                             //   cell.viewBackground?.alpha = 1
                            }else{
                                openGrintafyPopup()
                            }
                        }else{
                           // cell.viewBackground?.alpha = 1
                        }
                        break;
                    }
                }
            }*/
            
          /* previousCode
            switch self.arrRedeemModel?.clickStatus {
            case .NotOpen:
                break
            case .Open:
                let vc = StoryboardScene.Coins.redeemProductDetailVC.instantiate()
                vc.modalPresentationStyle = .overFullScreen
                vc.selectedProductID = "/\(arrRedeemModel?.id ?? 0)"
                ez.topMostVC?.present(vc, animated: true)
                break
            case .Popup:
                openGrintafyPopup()
                break
            default:
                break
            } */
            
           // latest code
            
            if arrGiftModel?.childs == true{
                let vc = GiftSubCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = arrGiftModel?.id ?? ""
                ez.topMostVC?.pushVC(vc)
            }else{
                let vc = GiftProductCategoryVC()
                vc.modalPresentationStyle = .overFullScreen
                vc.parentId = arrGiftModel?.id ?? ""
                ez.topMostVC?.presentVC(vc)
            }
            
            
//            let vc = StoryboardScene.Coins.redeemProductDetailVC.instantiate()
//            vc.modalPresentationStyle = .overFullScreen
//            vc.selectedProductID = "/\(arrRedeemModel?.id ?? 0)"
//            ez.topMostVC?.present(vc, animated: true)
            return
        }
        
        if coinData?.inAppCoinsEnabled == false{
            return
        }
        
        guard let product = arrModels?.skproductID else {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Internal server error, try again later".localized, type: .info)
            return
            
        }
        GIFLoader.shared.showGIFLoaderXib()

        
        
        
        UserDefaults.standard.set(Int(arrModels?.IAPText ?? ""), forKey: "Coin_Price")
        UserDefaults.standard.synchronize()
//        linkPackage(product: product) { (isContinue,discountOffer)  in
//            
//            if !isContinue{
//                
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Sorry the subscription is already active on another account".localized, type: .info)
//                GIFLoader.shared.hideGIFLoaderXib()
//
//                return
//            }
          //  let discount:SKPaymentDiscount = SKPaymentDiscount()
            IAPManager.shared.purchaseProduct(product: product, discountOffer: nil) { [weak self] in

                debugPrint("Purchased successfully")
                GIFLoader.shared.hideGIFLoaderXib()
                
           //     if (UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.subcribtionBrought == nil){
                    
                 //   UserSingleton.shared.subcribtionBrought = self?.subscription
//                    UserSingleton.shared.isShowGrintafyPlusActiveLabel = true
                    self?.delegate?.didCompletePayment()
                self?.handleCoinsAnimation(isAnimation: true)
                
              //  }

            } failure: {  (error) in

                GIFLoader.shared.hideGIFLoaderXib()

            }
            
      //  }

    }
    
    func openGrintafyPopup(){
        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
        vc.popUpType = .grintafyPlusOrPremiumAccountAlert
        vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.resalSubscribe
        ez.topMostVC?.present(vc, animated: false)
        return
    }
    
    func linkPackage(product : SKProduct,completion:@escaping((Bool,SKPaymentDiscount?)->())) {
        
        var receiptData:String? = nil
        if let receiptUrl = Bundle.main.appStoreReceiptURL {
            receiptData = try? Data(contentsOf: receiptUrl).base64EncodedString()
        }
        
        
        let uniqueDeviceId = UIDevice.current.getUUID()?.lowercased()
        let offerIdentifier = product.discounts.first(where: {$0.type == .subscription})?.identifier
        
        APIManager.shared.request(with: HomeEndPoint.linkPackage(signedPayload: receiptData, name: product.productIdentifier, price: product.price.doubleValue, currency: ^Locale.current.currencySymbol,offerIdentifier:  offerIdentifier,applicationUsername: uniqueDeviceId) , completion:  { (response) in
            
            switch response {
                
            case .success(let data):
                
                if let data = data as? SubscriptionActive{
                    if (data.active == false){
                        
                        if let sign = (data.sign),let nounce = data.nounce,let timeStamp1 = data.timeStamp {
                            
                            let uuid = UUID(uuidString: nounce)!
                            let signature = sign
                            let timestamp = NSNumber(value: Int(timeStamp1))
                            
                            let discountOffer = SKPaymentDiscount(identifier:^offerIdentifier, keyIdentifier: "M4B4Q8YZ2X", nonce: uuid, signature: signature, timestamp: timestamp)
                            
                            completion(true, discountOffer)
                            
                        }else{
                            
                            completion(true,nil)
                        }
                    }else{
                        completion(false,nil)
                    }
                }else{
                    completion(false,nil)
                    
                }
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
        
//        if #available(iOS 16, *) {
//
//
//
//        } else {
//            // Fallback on earlier versions
//
//            var receiptData:String? = nil
//            if let receiptUrl = Bundle.main.appStoreReceiptURL {
//                receiptData = try? Data(contentsOf: receiptUrl).base64EncodedString()
//            }
//
//            let uniqueDeviceId = UIDevice.current.getUUID()?.lowercased()
//            let offerIdentifier = product.discounts.first(where: {$0.type == .subscription})?.identifier
//
//            let currencyIdentifier = Locale.current.currencySymbol
//
//            APIManager.shared.request(with: HomeEndPoint.linkPackage(signedPayload: receiptData, name: product.productIdentifier, price: product.price.doubleValue, currency: ^currencyIdentifier,offerIdentifier:  offerIdentifier,applicationUsername: uniqueDeviceId) , completion:  { (response) in
//
//                switch response {
//
//                case .success(let data):
//
//                    if let data = data as? SubscriptionActive{
//                        if (data.active == false && UserSingleton.shared.isGrintafyPlus == false){
//
//                            if let sign = (data.sign),let nounce = data.nounce,let timeStamp1 = data.timeStamp {
//
//                                let uuid = UUID(uuidString: nounce)!
//                                let signature = sign
//                                let timestamp = NSNumber(value: Int(timeStamp1))
//
//                                let discountOffer = SKPaymentDiscount(identifier:^offerIdentifier, keyIdentifier: "M4B4Q8YZ2X", nonce: uuid, signature: signature, timestamp: timestamp)
//
//                                completion(true, discountOffer)
//
//                            }else{
//
//                                completion(true,nil)
//                            }
//                        }else{
//                            completion(false,nil)
//                        }
//                    }else{
//                        completion(false,nil)
//
//                    }
//
//
//                case.failure(let str, let msg):
//                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//                }
//
//            }, loader: false)
//        }

    }
    
}

// MARK: - Custom Methods
extension BuyCoinsCVC {
    
    func handleCoinsAnimation(isAnimation:Bool=false) {
        if isAnimation {
            imageViewLoaderCoins.isHidden = false
            imageViewLoaderCoins.image = UIImage.gifImageWithName("BUYINGCOINSANIMATION")
            player?.play()
        } else {
            imageViewLoaderCoins.isHidden = true
            imageViewLoaderCoins.image = nil
            player?.stop()
        }
    }
    
    func handleAudioFile() {
        
        guard let path = Bundle.main.path(forResource: "STICKERSNOTIFICATIONSOUND", ofType:"wav") else {
            return }
        let url = URL(fileURLWithPath: path)
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.delegate = self
            
        } catch let error {
            print(error.localizedDescription)
        }
        
    }
}

// MARK: - AudioPlayer Delegate
extension BuyCoinsCVC:AVAudioPlayerDelegate {
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        handleCoinsAnimation()
    }
    
}
