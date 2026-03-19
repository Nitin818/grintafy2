//
//  SubscriptionTypeCollectionViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 16/02/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import IBAnimatable
import StoreKit
import ActiveLabel

enum ENUM_PACKAGE_DURATION{
    case monthly
    case yearly
    
    func getProduct(data:SubscriptionModelData?)->SKProduct? {
        
        switch self{
        case .monthly:
            return data?.skProduct
                
        case .yearly:
            return data?.skProductYearly
        }
        
    }
}

class SubscriptionTypeCollectionViewCell: FSPagerViewCell {
    
    @IBOutlet weak var lblOffMonthly: UILabel!
    @IBOutlet weak var lblOffYearly: UILabel!
    
    @IBOutlet weak var lblCuttedYearlyPrice: UILabel!
    @IBOutlet weak var lblCuttedMonthlyPrice: UILabel!
    
    @IBOutlet weak var lblOriginalDiscountedYearlyPrice: UILabel!
    @IBOutlet weak var lblOriginalDiscountedMonthlyPrice: UILabel!
    
    @IBOutlet weak var viewDiscountedYearly: UIView!
    @IBOutlet weak var viewDiscountedMonthly: UIView!
    @IBOutlet weak var viewYearly: UIView!
    @IBOutlet weak var viewMonthly: UIView!
    
    @IBOutlet weak var lblPriceYearly: UILabel!
    @IBOutlet weak var lblPriceMonthly: UILabel!
    
    @IBOutlet weak var lblJoinText: ActiveLabel!
    
    @IBOutlet weak var imageViewTickYearlyDiscounted: UIImageView!
    @IBOutlet weak var imageViewTickMonthlyDiscounted: UIImageView!
    @IBOutlet var lblsPackageDurationType: [UILabel]!
    @IBOutlet weak var imageViewTickYearly: UIImageView!
    @IBOutlet weak var imageViewTickMonthly: UIImageView!
    @IBOutlet weak var btnSubscribe: AnimatableButton!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var lblPrize: UILabel!
    @IBOutlet weak var lblType: UILabel!
    @IBOutlet weak var imageViewLogo: UIImageView!
    var autoScrollTimer: Timer?
    var isAutoScrolling = false
    var lastScrollIndex: Int = 0  // ✅ Store last scrolled index
    
    @IBOutlet weak var pagerViewFeatures: FSPagerView!{
        
        didSet{
            
            pagerViewFeatures.delegate = self
            pagerViewFeatures.dataSource = self
            
            let nib = UINib(nibName: SubsciptionFeatureCollectionViewCell.className, bundle: nil)
            
            self.pagerViewFeatures.register(nib, forCellWithReuseIdentifier: SubsciptionFeatureCollectionViewCell.className)
            ez.runThisAfterDelay(seconds: 0.01) { [weak self] in
                
                guard let self = self else {return}
                
                self.pagerViewFeatures.collectionView.clipsToBounds = false
//                let imagesCardRatio = 0.78
                let imagesCardRatio = 0.6
                self.pagerViewFeatures?.itemSize = CGSize(width: Screen.WIDTH, height: self.pagerViewFeatures.bounds.height)  // CGSize(width: self.pagerViewFeatures.bounds.width - 52, height:
//                self.pagerViewFeatures?.itemSize = CGSize(width: imagesCardRatio * self.pagerViewFeatures.bounds.height, height: self.pagerViewFeatures.bounds.height)  // CGSize(width: self.pagerViewFeatures.bounds.width - 52, height: self.pagerViewFeatures.bounds.height)
            //    self.pagerViewFeatures?.itemSize =  CGSize(width: self.pagerViewFeatures.bounds.width - 52, height: self.pagerViewFeatures.bounds.height)
                self.pagerViewFeatures.interitemSpacing = 0//26
                self.pagerViewFeatures.transformer = nil
                self.pagerViewFeatures.shadowRadius = 0
                self.pagerViewFeatures.collectionViewLayout.leadingSpaceOffset = nil
                self.pagerViewFeatures.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
            }
            
            
        }
    }
    var subscription:SubscriptionModelData?{
        didSet{
            
            /*
            var package = UserSingleton.shared.packagesData.first(where: {$0.name == subscription?.type})
                        
            viewDiscountedYearly.isHidden = package?.yearlyDiscount == nil
            viewDiscountedMonthly.isHidden = package?.monthlyDiscount == nil
            
            viewYearly.isHidden = !viewDiscountedYearly.isHidden
            viewMonthly.isHidden = !viewDiscountedMonthly.isHidden
            lblOffYearly.superview?.isHidden = viewDiscountedYearly.isHidden
            lblOffMonthly.superview?.isHidden = viewDiscountedMonthly.isHidden
            
            lblOffYearly.text = "Save \(^package?.yearlyDiscount)%"
            lblOffMonthly.text = "Save \(^package?.monthlyDiscount)%"
            lblCuttedYearlyPrice.text = "SAR \(^package?.yearlyPrice)"
            lblCuttedMonthlyPrice.text = "SAR \(^package?.monthlyPrice)"
            lblOriginalDiscountedYearlyPrice.text = "\(^subscription?.skProductYearly?.localizedPrice)"
            lblOriginalDiscountedMonthlyPrice.text = "\(^subscription?.skProduct?.localizedPrice)"
            
            lblType.text = ^subscription?.title
            pageControl.numberOfPages = subscription?.arrayFeatures.count ?? 0
            pagerViewFeatures.reloadData()
            lblPriceMonthly.text = "\(^subscription?.skProduct?.localizedPrice)"
            lblPriceYearly.text = "\(^subscription?.skProductYearly?.localizedPrice)"
            btnSubscribe.setTitle("\("Subscribe".localized)", for: .normal)

            */
            
            let yearlyDiscount = subscription?.skProductYearly?.introductoryPrice ?? subscription?.skProductYearly?.discounts.first
            let monthlyDiscount = subscription?.skProduct?.introductoryPrice ?? subscription?.skProduct?.discounts.first
            
            
            viewDiscountedYearly.isHidden = yearlyDiscount == nil
            viewDiscountedMonthly.isHidden = monthlyDiscount == nil
            
            viewYearly.isHidden = !viewDiscountedYearly.isHidden
            viewMonthly.isHidden = !viewDiscountedMonthly.isHidden
            lblOffYearly.superview?.isHidden = viewDiscountedYearly.isHidden
            lblOffMonthly.superview?.isHidden = viewDiscountedMonthly.isHidden
            
            if (yearlyDiscount == nil){//not discount
                
                lblOriginalDiscountedYearlyPrice.text = "\(^subscription?.skProductYearly?.localizedPrice)"
                
            }else{ //have discount
                
                let originalPrice = subscription?.skProductYearly?.price.doubleValue ?? 0.0
                let offPrice = yearlyDiscount?.price.doubleValue ?? 0.0

                let percentageOff = ((originalPrice - offPrice) / originalPrice * 100.0).rounded()
                
                lblOriginalDiscountedYearlyPrice.text = "\(^yearlyDiscount?.localizedPrice)"
                lblOffYearly.text = "Save \(^percentageOff)%"
                lblCuttedYearlyPrice.text = "\(^subscription?.skProductYearly?.localizedPrice)"
            }
            
            if (monthlyDiscount == nil){ //not discount
                
                lblOriginalDiscountedMonthlyPrice.text = "\(^subscription?.skProduct?.localizedPrice)"
                
            }else{ //have discount
                
                let originalPrice = subscription?.skProduct?.price.doubleValue ?? 0.0
                let offPrice = monthlyDiscount?.price.doubleValue ?? 0.0

                let percentageOff = ((originalPrice - offPrice) / originalPrice * 100.0).rounded()
                
                lblOriginalDiscountedMonthlyPrice.text = "\(^monthlyDiscount?.localizedPrice)"
                lblOffMonthly.text = "Save \(^percentageOff)%"
                lblCuttedMonthlyPrice.text = "\(^subscription?.skProduct?.localizedPrice)"

            }
            
            //Hiding views if user already subscribed
            if UserSingleton.shared.isGrintafyPlus{
                btnSubscribe.isHidden = UserSingleton.shared.isGrintafyPlus
                viewMonthly.superview?.isHidden = UserSingleton.shared.isGrintafyPlus
                lblOffMonthly.superview?.isHidden = UserSingleton.shared.isGrintafyPlus
                lblOffYearly.superview?.isHidden = UserSingleton.shared.isGrintafyPlus
            }
            
            lblType.text = ^subscription?.title
            pageControl.numberOfPages = subscription?.arrayFeatures.count ?? 0
            pagerViewFeatures.reloadData()
            lblPriceMonthly.text = "\(^subscription?.skProduct?.localizedPrice)"
            lblPriceYearly.text = "\(^subscription?.skProductYearly?.localizedPrice)"
//            btnSubscribe.setTitle("\("Subscribe to Grintafy+".localized)", for: .normal)
            btnSubscribe.setTitle("Subscribe to Grintafy+".localized, for: .normal)
        }
    }
    var selectedType:ENUM_PACKAGE_DURATION = .monthly
    var delegate:GrintafyPremiumSubscriptionViewControllerDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        
        didTapMonthly(UIButton())
        customizeLabel()
        if (UserSingleton.shared.isLanguageChangedInAppSession){
            pageControl.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
//        pageControl.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        lblType.setGrintafyPlusGradient()
        pageControl.currentPage = 0
        pageControl?.pageIndicatorTintColor = UIColor.darkGray
        pageControl.currentPageIndicatorTintColor = UIColor.colorGrintafyPlusYellow
        
        self.lblPrize.setGrintafyPlusGradient()
    }
    
//    func resetScrollPosition() {
//        pagerViewFeatures.scrollToItem(at: 0, animated: false) // Reset to first item
//        pageControl.currentPage = 0
//    }
    
    func resetScrollPosition(to index: Int = 0) {
        pagerViewFeatures.scrollToItem(at: index, animated: false) // Scroll to last saved index
        pageControl.currentPage = index
    }
    
    func startAutoScroll() {
          stopAutoScroll() // Ensure only one timer is running
          isAutoScrolling = true
          autoScrollTimer = Timer.scheduledTimer(timeInterval: 4.0, target: self, selector: #selector(scrollToNextItem), userInfo: nil, repeats: true)
      }

      func stopAutoScroll() {
          isAutoScrolling = false
          autoScrollTimer?.invalidate()
          autoScrollTimer = nil
      }
    
//    @objc func scrollToNextItem() {
//        guard isAutoScrolling else { return }
//        let nextIndex = (pagerViewFeatures.currentIndex + 1) % (subscription?.arrayFeatures.count ?? 0) // Ensure looped scrolling
//        pagerViewFeatures.scrollToItem(at: nextIndex, animated: true)
//       }
    
    @objc func scrollToNextItem() {
          guard isAutoScrolling else { return }
          let nextIndex = (lastScrollIndex + 1) % (subscription?.arrayFeatures.count ?? 0)
          scrollToIndex(nextIndex)
      }

      // ✅ Function to scroll to last saved index
      func scrollToIndex(_ index: Int, animated: Bool = false) {
          lastScrollIndex = index
          pagerViewFeatures.scrollToItem(at: index, animated: animated)
          pageControl.currentPage = index
      }
    
    func customizeLabel() {

        let termsText = "Purchase Terms and Conditions".localized
        let customType = ActiveType.custom(pattern: termsText)

        lblJoinText?.enabledTypes = [customType]
        lblJoinText?.urlMaximumLength = 31
        
        if L102Language.isRTL{
            lblJoinText?.textAlignment = .right
        }else{
            lblJoinText?.textAlignment = .left
        }

        lblJoinText?.customize { label in
            let selectedLanguage = UserDefaults.standard.value(forKey: "SelectedLanguage") as? String
//            if selectedLanguage == "ar"{
//                label.text = "By joining subscribing, you agree to our".localized + " " +  "Purchase Terms and Conditions".localized //"By using Kidzapp you agree to our".localizedString +  " " + "Terms & Conditions".localizedString + " " +  "and".localizedString + " " + "Privacy policy".localizedString + " " + "اكتشف كل شيء يحدث في عالم Kidzapp"
//                
//            }else{
//                label.text = "By using Kidzapp you agree to our".localizedString +  " " + "Terms & Conditions".localizedString + " " +  "and".localizedString + " " + "Privacy policy".localizedString
//            }
            
            label.text = "By joining subscribing, you agree to our".localized + " " +  "Purchase Terms and Conditions".localized
            label.numberOfLines = 2
            label.lineSpacing = 4
            
            
            if L102Language.isRTL{
                label.textAlignment = .right
            }else{
                label.textAlignment = .left
            }

            
            label.textColor = UIColor(hexString: "E6E6E6")
//                  label.hashtagColor = UIColor(red: 85.0/255, green: 172.0/255, blue: 238.0/255, alpha: 1)
//                  label.mentionColor = UIColor(red: 238.0/255, green: 85.0/255, blue: 96.0/255, alpha: 1)
//                  label.URLColor = UIColor(red: 85.0/255, green: 238.0/255, blue: 151.0/255, alpha: 1)
//                  label.URLSelectedColor = UIColor(red: 82.0/255, green: 190.0/255, blue: 41.0/255, alpha: 1)


                  //Custom types

            label.customColor[customType] = UIColor(hexString: "FEE661")
            label.customSelectedColor[customType] = UIColor(hexString: "FEE661")
        

            
            label.configureLinkAttribute = { (type, attributes, isSelected) in
                var atts = attributes
                atts[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.thick.rawValue
                return atts
            }
            
            label.handleCustomTap(for: customType) { _ in
                print("text")
                self.openTerms()
            }
            
          
        }
        
    }
    
    func openTerms() {
        
        let termVC = StoryboardScene.SideMenu.termsOfServiceViewController.instantiate()
        termVC.isFromLogin = true
        ez.topMostVC?.presentVC(termVC)

    }

    @IBAction func didTapSubscribe(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }

        EventsManager.logEvent(withNameString: "packages_without_subscribe", infoDictionary: nil)
//        debugPrint(IAPManager.shared.expirationDateFor("com.dreamer.grintafy"))
        
        guard let product = selectedType.getProduct(data: subscription) else {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Internal server error, try again later".localized, type: .info)
            return
            
        }
        GIFLoader.shared.showGIFLoaderXib()

        
        linkPackage(product: product) { (isContinue,discountOffer)  in
            
            if !isContinue{
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Sorry the subscription is already active on another account".localized, type: .info)
                GIFLoader.shared.hideGIFLoaderXib()

                return
            }
            
            IAPManager.shared.purchaseProduct(product: product, discountOffer: discountOffer) { [weak self] in

                debugPrint("Purchased successfully")
                GIFLoader.shared.hideGIFLoaderXib()
                
                if (UserSingleton.shared.isGrintafyPlus == false && UserSingleton.shared.subcribtionBrought == nil){
                    
                    UserSingleton.shared.subcribtionBrought = self?.subscription
//                    UserSingleton.shared.isShowGrintafyPlusActiveLabel = true
                    self?.delegate?.didCompletePayment()
                }

            } failure: {  (error) in

                GIFLoader.shared.hideGIFLoaderXib()

            }
            
        }
       
    }
    
    @IBAction func didTapYearly(_ sender: Any) {
        
        selectedType = .yearly
        
        imageViewTickYearly.image = UIImage(named: "ic_package_tick_selected1")
        imageViewTickMonthly.image = UIImage(named: "premiumPriceUnSelectRadio")
        
        imageViewTickYearly.superview?.backgroundColor = UIColor(hexString: "604C11")
        imageViewTickMonthly.superview?.backgroundColor = UIColor.clear
        
        imageViewTickYearlyDiscounted.image = UIImage(named: "ic_package_tick_selected1")
        imageViewTickMonthlyDiscounted.image = UIImage(named: "premiumPriceUnSelectRadio")
        
        imageViewTickYearlyDiscounted.superview?.backgroundColor = UIColor(hexString: "604C11")
        imageViewTickMonthlyDiscounted.superview?.backgroundColor = UIColor.clear
        
        lblsPackageDurationType.forEach { lbl in
            lbl.textColor = lbl.tag == 1 ? UIColor.white : UIColor.white
        }
        
        lblCuttedMonthlyPrice.addStrikethroughWithColor(UIColor.white, textColor: UIColor.white, font: R.font.circularStdBold(size: 9)!)
        lblCuttedYearlyPrice.addStrikethroughWithColor(UIColor.white, textColor: UIColor.white, font: R.font.circularStdBold(size: 9)!)
        
        viewMonthly.layer.borderColor = UIColor(hexString: "604C11").cgColor
        viewDiscountedMonthly.layer.borderColor = UIColor(hexString: "604C11").cgColor
        viewYearly.layer.borderColor = UIColor(hexString: "E0BC55").cgColor
        viewDiscountedYearly.layer.borderColor = UIColor(hexString: "E0BC55").cgColor
    }
    
    @IBAction func didTapMonthly(_ sender: Any) {
        
        selectedType = .monthly
        imageViewTickMonthly.image = UIImage(named: "ic_package_tick_selected1")
        imageViewTickYearly.image = UIImage(named: "premiumPriceUnSelectRadio")
        imageViewTickMonthly.superview?.backgroundColor = UIColor(hexString: "604C11")
        imageViewTickYearly.superview?.backgroundColor = UIColor.clear
        
        imageViewTickYearlyDiscounted.image = UIImage(named: "premiumPriceUnSelectRadio")
        imageViewTickMonthlyDiscounted.image = UIImage(named: "ic_package_tick_selected1")
        
        imageViewTickYearlyDiscounted.superview?.backgroundColor = UIColor.clear
        imageViewTickMonthlyDiscounted.superview?.backgroundColor = UIColor(hexString: "604C11")
        
        lblsPackageDurationType.forEach { lbl in
            lbl.textColor = lbl.tag == 0 ? UIColor.white : UIColor.white
        }
        
        lblCuttedMonthlyPrice.addStrikethroughWithColor(UIColor.white, textColor: UIColor.white, font: R.font.circularStdBold(size: 9)!)
        lblCuttedYearlyPrice.addStrikethroughWithColor(UIColor.white, textColor: UIColor.white, font: R.font.circularStdBold(size: 9)!)
        viewMonthly.layer.borderColor = UIColor(hexString: "E0BC55").cgColor
        viewDiscountedMonthly.layer.borderColor = UIColor(hexString: "E0BC55").cgColor
        viewYearly.layer.borderColor = UIColor(hexString: "604C11").cgColor
        viewDiscountedYearly.layer.borderColor = UIColor(hexString: "604C11").cgColor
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
                    if (data.active == false && UserSingleton.shared.isGrintafyPlus == false){
                        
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

extension SubscriptionTypeCollectionViewCell:FSPagerViewDelegate,FSPagerViewDataSource{
    
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return subscription?.arrayFeatures.count ?? 0
    }
    
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: SubsciptionFeatureCollectionViewCell.className, at: index) as! SubsciptionFeatureCollectionViewCell
        cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        cell.imageViewBackground.image = subscription?.arrayFeatures[index].image
        //subscription?.mainBackgroundImage
        //        cell.imageViewFeature.image = subscription?.arrayFeatures[index].image
        cell.lblTitle.text = ^subscription?.arrayFeatures[index].title
        cell.lblSubtitle.text = ^subscription?.arrayFeatures[index].subtitle
        
        // Add Gesture Recognizer to Detect Touch
        let longPressGesture = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        cell.addGestureRecognizer(longPressGesture)
        
        
        return cell
    }
    
    func pagerViewDidScroll(_ pagerView: FSPagerView) {
        lastScrollIndex = pagerView.currentIndex
        pageControl.currentPage = pagerView.currentIndex
    }
    
    // MARK: - Gesture Handling

       @objc func handleLongPress(_ gesture: UILongPressGestureRecognizer) {
           switch gesture.state {
           case .began:
               stopAutoScroll() // Stop scrolling when finger touches
           case .ended, .cancelled:
               startAutoScroll() // Resume scrolling when finger lifts
           default:
               break
           }
       }
    
//    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
//        
//        let currentIndex = pagerView.centermostIndexPath.row
//        pageControl.currentPage = currentIndex
//    }
    
}

