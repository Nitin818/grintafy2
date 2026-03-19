//
//  GrintafyPremiumSubscriptionViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 16/02/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import StoreKit

enum ENUM_SUBSCRIPTION_TYPE:String{
    case dreamer = "dreamer"
    case organizer = "organizer"
    case goat = "thegoat"
    case none = "none"
    
    func getTitle()-> String{
        
        switch self{
        case .dreamer:
            return "Dreamers".localized
        case .organizer:
            return "Organizers".localized
        case .goat:
            return "The GOAT".localized
            
        default:
            return ""
        }
        
    }
    
    func getSidemenuTitle()-> String{
        
        switch self{
            
        case .dreamer:
            
            return L102Language.isRTL ? "\u{200F}" + "G+ " + "\("Dreamer")".localized : "G+ " + "\("Dreamer")".localized
                        
        case .organizer:
            
            return L102Language.isRTL ? "\u{200F}" + "G+ " + "\("Organizer")".localized : "G+ " + "\("Organizer")".localized
            
            
        case .goat:
            
            return L102Language.isRTL ? "\u{200F}" + "G+ " + "\("The GOAT")".localized : "G+ " + "\("The GOAT")".localized
            
        default:
            return ""
        }
        
    }
}

struct SubscriptionModelData {
    var type:String
    var title:String
    var logo:UIImage?
    var skProduct:SKProduct?
    var skProductYearly:SKProduct?
    var skCoinFirst:SKProduct?
    var skCoinSecond:SKProduct?
    var skCoinThird:SKProduct?
    var skCoinFourth:SKProduct?
    var skCoinFive:SKProduct?
    var skCoinSix:SKProduct?
    var mainBackgroundImage:UIImage?
    var arrayFeatures:[SubscriptionFeaturesData] = []
}

struct SubscriptionFeaturesData {
    var title:String
    var subtitle:String
    var image:UIImage?
}

protocol GrintafyPremiumSubscriptionViewControllerDelegate:class{
    func didCompletePayment()
}

class GrintafyPremiumSubscriptionViewController: BaseViewController {
    
    @IBOutlet weak var viewSegments: UIView!
    @IBOutlet var imageViewCurrentPlanLogos: [UIImageView]!
    @IBOutlet var lblsCurrentPlan: [UILabel]!
    @IBOutlet weak var btnGoat: UIButton!
    @IBOutlet var btnSliders: [UIView]!
    @IBOutlet weak var btnOrganizer: UIButton!
    @IBOutlet weak var btnDreamer: UIButton!
    @IBOutlet weak var headerEnglish: UIView!
    @IBOutlet weak var headerArabic: UIView!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var lblCurrentPlanLogo: UIImageView!
    @IBOutlet weak var lblCurrentPlan: LabelTitleGreen!
    @IBOutlet weak var bckBtnNew: UIButton!
    @IBOutlet weak var subscriptionTypePagerView: FSPagerView!{
        
        didSet{
            
            subscriptionTypePagerView.delegate = self
            subscriptionTypePagerView.dataSource = self
            
            let nib = UINib(nibName: SubscriptionTypeCollectionViewCell.className, bundle: nil)
            
            self.subscriptionTypePagerView.register(nib, forCellWithReuseIdentifier: SubscriptionTypeCollectionViewCell.className)
            
        }
    }
    
    var arraySubsciptions:[SubscriptionModelData] = []{
        didSet{
            subscriptionTypePagerView.reloadData()
            ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
                self?.subscriptionTypePagerView.scrollToItem(at: 0, animated: false)
            }
           
        }
    }
    var selectedRowIndex: Int?
    var rowIndex: Int?
    var lastScrollIndexes: [Int: Int] = [:] // Stores last index for each row

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if L102Language.isRTL{
//            headerEnglish.isHidden = true
//            headerArabic.isHidden = false
        }else{
//            headerEnglish.isHidden = false
//            headerArabic.isHidden = true
        }
        bckBtnNew?.transform = CGAffineTransform(scaleX: 1, y: 1)
        view.isHidden = true
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            self?.configurePagerView()
            self?.setData()
        }
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        if let prevCell = subscriptionTypePagerView.cellForItem(at: rowIndex ?? 0) as? SubscriptionTypeCollectionViewCell {
            prevCell.stopAutoScroll()
        }
    }
    
    @IBAction func didTapPackageType(_ sender: UIButton) {
        
      slideTo(button: sender)
        
    }
    
    func slideTo(button:UIButton,isAnimate:Bool = true){
        
        btnSliders.forEach { view in
            view.isHidden = button.tag != view.tag
        }

        if (button.tag == 0){ //All
            subscriptionTypePagerView.scrollToItem(at:2, animated: isAnimate)
            rowIndex = 2
        }//Dreamer
        else if button.tag == 1{
            
            subscriptionTypePagerView.scrollToItem(at:0, animated: isAnimate)
            rowIndex = 0
            
        }else{ //Organizer
            
            subscriptionTypePagerView.scrollToItem(at:1, animated: isAnimate)
            rowIndex = 1
            
        }
        
        
        if selectedRowIndex != rowIndex { // Stop previous row scroll
            if let previousIndex = selectedRowIndex, let prevCell = subscriptionTypePagerView.cellForItem(at: previousIndex) as? SubscriptionTypeCollectionViewCell {
                lastScrollIndexes[previousIndex] = prevCell.lastScrollIndex
                prevCell.stopAutoScroll()
            }
            selectedRowIndex = rowIndex // Update active row
        }
        
        DispatchQueue.main.asyncAfter(wallDeadline: .now() + 0.5) { [self] in
            if let cell = self.subscriptionTypePagerView.cellForItem(at: self.rowIndex ?? 0) as? SubscriptionTypeCollectionViewCell {
                //                cell.resetScrollPosition() // Reset to first item
                //                let lastIndex = lastScrollIndexes[self.rowIndex ?? 0] ?? 0 // Restore last index or default to 0
                //                cell.resetScrollPosition(to: lastIndex)
                let savedIndex = lastScrollIndexes[self.rowIndex ?? 0] ?? 0 // ✅ Restore last saved index (default 0)
                cell.scrollToIndex(savedIndex)
                cell.startAutoScroll() // Start auto-scrolling for the selected row
            }
        }
    }
    
    func configurePagerView(){
        
        pageControl.currentPage = 0
        pageControl?.pageIndicatorTintColor = UIColor.darkGray
        pageControl.currentPageIndicatorTintColor = UIColor(hexString: "#F9C924")
        
        subscriptionTypePagerView.collectionView.clipsToBounds = false
        //interitem spacing not working so i added spacing in cell leading and trailing
        subscriptionTypePagerView?.itemSize = CGSize(width: Screen.WIDTH, height: subscriptionTypePagerView.bounds.height)
        subscriptionTypePagerView.transformer = nil
        subscriptionTypePagerView.collectionViewLayout.leadingSpaceOffset = nil
        subscriptionTypePagerView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        subscriptionTypePagerView.isScrollEnabled = false
        subscriptionTypePagerView?.interitemSpacing = 0
      //  subscriptionTypePagerView?.collectionViewLayout?.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
//        subscriptionTypePagerView.collectionViewLayout.traili = nil
   //     subscriptionTypePagerView?.collectionViewLayout?.leadingSpacing = 30
        
        if (UserSingleton.shared.isLanguageChangedInAppSession){
            pageControl.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    
    }
    
    func getDreamerTesting()-> SubscriptionModelData{
        
        let goatMonthly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.dreamer.grintafytest"})
        let goatYearly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.grintafy.goatyearly"})
        
        let goatFirstCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_first"})
        let goatSecondCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_second"})
        let goatThirdCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_third"})
        let goatForthCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fourth"})
        let goatFiveCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fifth"})
        let goatSixCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_sixth"})
        
        var goat = SubscriptionModelData(type: "thegoat", title: "The Goat".localized, logo: nil,skProduct: goatMonthly, skProductYearly: goatYearly,skCoinFirst:goatFirstCoin,mainBackgroundImage: UIImage(named: "dreamer_subscribtion_feature_background"))
        goat.arrayFeatures = [
            
            
            SubscriptionFeaturesData(title: "The GOAT package".localized, subtitle: "Introducing our new G.O.A.T. package - now get the best of both worlds in one subscription".localized, image: UIImage(named: "package_goat_en".localized)),
            
            SubscriptionFeaturesData(title: "Special Cards".localized, subtitle: "Show the loyalty for your favorite team with our new football themed Grinta card! Dreamer".localized, image: UIImage(named: "dreamer_2".localized)),
            
            SubscriptionFeaturesData(title: "Priority access to tryouts".localized, subtitle: "Get early access to upcoming tryouts before official registration and join exclusive tryouts.".localized, image: UIImage(named: "dreamer_4".localized)),
            
            SubscriptionFeaturesData(title: "Exclusive promo codes".localized, subtitle: "Get exclusive discounts with promo codes on football games!".localized, image: UIImage(named: "organizer_6".localized)),
            
            SubscriptionFeaturesData(title: "Chat with clubs".localized, subtitle: "The ability to connect with your favorite clubs.".localized, image: UIImage(named: "dreamer_3".localized)),
            
            SubscriptionFeaturesData(title: "Profile Visits".localized, subtitle: "Full access to the list of users who viewed your profile.".localized, image: UIImage(named: "dreamer_5".localized)),
            
            SubscriptionFeaturesData(title: "Upload longer videos".localized, subtitle: "Show off all of your football skills with ability of uploading up to 2 minutes videos!".localized, image: UIImage(named: "dreamer_9".localized)),
            
//            SubscriptionFeaturesData(title: "Premium Badge Dreamer".localized, subtitle: "Stand out from the crowd with a golden premium badge on your profile.".localized, image: UIImage(named: "dreamer_6".localized)),
            
            SubscriptionFeaturesData(title: "Unlock Football Dashboard".localized, subtitle: "Maximize your football performance with our football analytics section.".localized, image: UIImage(named: "dreamer_8".localized)),
            
            SubscriptionFeaturesData(title: "Pin Games".localized, subtitle: "Pin your games at the top of the game page.".localized, image: UIImage(named: "organizer_4".localized)),
            SubscriptionFeaturesData(title: "Invite More Players".localized, subtitle: "Invite players within 10km to join your football games and expand your team for an exciting match.".localized, image: UIImage(named: "organizer_8".localized)),
            SubscriptionFeaturesData(title: "Verified Badge".localized, subtitle: "Earn their trust! Get verified and have them join you".localized, image: UIImage(named: "organizer_3".localized)),
            SubscriptionFeaturesData(title: "Organizer Spiderweb".localized, subtitle: "Improve football organizing skills with spiderweb tool insights.".localized, image: UIImage(named: "organizer_7".localized))
        ]
        
        return goat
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
            
            SubscriptionFeaturesData(title: "The GOAT package".localized, subtitle: "Introducing our new G.O.A.T. package - now get the best of both worlds in one subscription".localized, image: UIImage(named: "packages_New_goat_ar")),
            
            SubscriptionFeaturesData(title: "Special Cards".localized, subtitle: "Show the loyalty for your favorite team with our new football themed Grinta card! Dreamer".localized, image: UIImage(named: "dreamer_2".localized)),
            
            SubscriptionFeaturesData(title: "Priority access to tryouts".localized, subtitle: "Get early access to upcoming tryouts before official registration and join exclusive tryouts.".localized, image: UIImage(named: "dreamer_4".localized)),
            
            SubscriptionFeaturesData(title: "Exclusive promo codes".localized, subtitle: "Get exclusive discounts with promo codes on football games!".localized, image: UIImage(named: "organizer_6".localized)),
            
            SubscriptionFeaturesData(title: "Chat with clubs".localized, subtitle: "The ability to connect with your favorite clubs.".localized, image: UIImage(named: "dreamer_3".localized)),
            
            SubscriptionFeaturesData(title: "Profile Visits".localized, subtitle: "Full access to the list of users who viewed your profile.".localized, image: UIImage(named: "dreamer_5".localized)),
            
            SubscriptionFeaturesData(title: "Upload longer videos".localized, subtitle: "Show off all of your football skills with ability of uploading up to 2 minutes videos!".localized, image: UIImage(named: "dreamer_9".localized)),
            
//            SubscriptionFeaturesData(title: "Premium Badge Dreamer".localized, subtitle: "Stand out from the crowd with a golden premium badge on your profile.".localized, image: UIImage(named: "dreamer_6".localized)),
            
            SubscriptionFeaturesData(title: "Unlock Football Dashboard".localized, subtitle: "Maximize your football performance with our football analytics section.".localized, image: UIImage(named: "dreamer_8".localized)),
            
            SubscriptionFeaturesData(title: "Pin Games".localized, subtitle: "Pin your games at the top of the game page.".localized, image: UIImage(named: "organizer_4".localized)),
            SubscriptionFeaturesData(title: "Invite More Players".localized, subtitle: "Invite players within 10km to join your football games and expand your team for an exciting match.".localized, image: UIImage(named: "organizer_8".localized)),
            SubscriptionFeaturesData(title: "Verified Badge".localized, subtitle: "Earn their trust! Get verified and have them join you".localized, image: UIImage(named: "organizer_3".localized)),
            SubscriptionFeaturesData(title: "Modify and change player rate".localized, subtitle: "Ability to modify the player's stats and edit their personal card".localized, image: UIImage(named: "dreamer_9_new".localized)),
            SubscriptionFeaturesData(title: "Specific stores to redeem coins".localized, subtitle: "Exclusive and customized stores just for you".localized, image: UIImage(named: "dreamer_10_new".localized)),
            SubscriptionFeaturesData(title: "Join cash games".localized, subtitle: "Enabling the players to join cash games".localized, image: UIImage(named: "dreamer_11_new".localized)),
            SubscriptionFeaturesData(title: "Team sorting".localized, subtitle: "The organizer can sort the participating players before the game begins".localized, image: UIImage(named: "organizer_8_new".localized))]
        
        return goat
    }
    
    func getDreamerData()-> SubscriptionModelData{
        
        let dreamerMonthly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.dreamer.grintafy"})
        let dreamerYearly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.grintafy.dreameryearly"})
        
        
        let goatFirstCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_first"})
        let goatSecondCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_second"})
        let goatThirdCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_third"})
        let goatForthCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fourth"})
        let goatFiveCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fifth"})
        let goatSixCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_sixth"})
        
        var dreamer = SubscriptionModelData(type: "dreamer", title: "Dreamer".localized, logo: nil,skProduct: dreamerMonthly, skProductYearly: dreamerYearly,skCoinFirst: goatFirstCoin,skCoinSecond: goatSecondCoin,skCoinThird: goatThirdCoin,skCoinFourth: goatForthCoin,skCoinFive: goatFiveCoin,skCoinSix: goatSixCoin,mainBackgroundImage: UIImage(named: "dreamer_subscribtion_feature_background"))
        dreamer.arrayFeatures = [
            SubscriptionFeaturesData(title: "Dreamer Package".localized, subtitle: "Unlock pro football features with Dreamer package.".localized, image: UIImage(named: "package_goat_en".localized)),
            
            SubscriptionFeaturesData(title: "Special Cards".localized, subtitle: "Show the loyalty for your favorite team with our new football themed Grinta card! Dreamer".localized, image: UIImage(named: "dreamer_2".localized)),
            
            SubscriptionFeaturesData(title: "Priority access to tryouts".localized, subtitle: "Get early access to upcoming tryouts before official registration and join exclusive tryouts.".localized, image: UIImage(named: "dreamer_4".localized)),
            
            SubscriptionFeaturesData(title: "Exclusive promo codes".localized, subtitle: "Get exclusive discounts with promo codes on football games!".localized, image: UIImage(named: "organizer_6".localized)),
            
            SubscriptionFeaturesData(title: "Chat with clubs".localized, subtitle: "The ability to connect with your favorite clubs.".localized, image: UIImage(named: "dreamer_3".localized)),
            
            SubscriptionFeaturesData(title: "Profile Visits".localized, subtitle: "Full access to the list of users who viewed your profile.".localized, image: UIImage(named: "dreamer_5".localized)),
            
            SubscriptionFeaturesData(title: "Upload longer videos".localized, subtitle: "Show off all of your football skills with ability of uploading up to 2 minutes videos!".localized, image: UIImage(named: "dreamer_9".localized)),
            
//            SubscriptionFeaturesData(title: "Premium Badge Dreamer".localized, subtitle: "Stand out from the crowd with a golden premium badge on your profile.".localized, image: UIImage(named: "dreamer_6".localized)),
            
            SubscriptionFeaturesData(title: "Unlock Football Dashboard".localized, subtitle: "Maximize your football performance with our football analytics section.".localized, image: UIImage(named: "dreamer_8".localized)),
            
            SubscriptionFeaturesData(title: "Modify and change player rate".localized, subtitle: "Ability to modify the player's stats and edit their personal card".localized, image: UIImage(named: "dreamer_9_new".localized)),
            
            SubscriptionFeaturesData(title: "Specific stores to redeem coins".localized, subtitle: "Exclusive and customized stores just for you".localized, image: UIImage(named: "dreamer_10_new".localized)),
            
            SubscriptionFeaturesData(title: "Join cash games".localized, subtitle: "Enabling the players to join cash games".localized, image: UIImage(named: "dreamer_11_new".localized))
        ]
        
        return dreamer
    }
    
    func getOrganizerData()-> SubscriptionModelData{
        
        let organizerMonthly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.organizer.grintafy"})
        let organizerYearly = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "com.grintafy.organizeryearly"})
        
        let goatFirstCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_first"})
        let goatSecondCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_second"})
        let goatThirdCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_third"})
        let goatForthCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fourth"})
        let goatFiveCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_fifth"})
        let goatSixCoin = (IAPManager.shared.products ?? []).first(where: {$0.productIdentifier == "coins_sixth"})
        
        
//        var organizer = SubscriptionModelData(type: "organizer", title: "Organizer".localized, logo: nil,skProduct: organizerMonthly, skProductYearly: organizerYearly,mainBackgroundImage: UIImage(named: "organizer_background_package"))
        
        
        var organizer = SubscriptionModelData(type: "organizer", title: "Organizer".localized, logo: nil,skProduct: organizerMonthly, skProductYearly: organizerYearly,skCoinFirst: goatFirstCoin,skCoinSecond: goatSecondCoin,skCoinThird: goatThirdCoin,skCoinFourth: goatForthCoin,skCoinFive: goatFiveCoin,skCoinSix: goatSixCoin,mainBackgroundImage: UIImage(named: "organizer_background_package"))
        
        
        organizer.arrayFeatures = [
            SubscriptionFeaturesData(title: "Organizer Package".localized, subtitle: "Elevate football games management.".localized, image: UIImage(named: "Grintafy-Plus---Organizers-1".localized)),
            SubscriptionFeaturesData(title: "Special Cards".localized, subtitle: "Show the loyalty for your favorite team with our new football themed Grinta card!".localized, image: UIImage(named: "Grintafy-Plus---Organizers-5")),
            SubscriptionFeaturesData(title: "Pin Games".localized, subtitle: "Pin your games at the top of the game page.".localized, image: UIImage(named: "organizer_4".localized)),
            SubscriptionFeaturesData(title: "Invite More Players".localized, subtitle: "Invite players within 10km to join your football games and expand your team for an exciting match.".localized, image: UIImage(named: "organizer_8".localized)),
            SubscriptionFeaturesData(title: "Verified Badge".localized, subtitle: "Earn their trust! Get verified and have them join you".localized, image: UIImage(named: "Grintafy-Plus---Organizers-2".localized)),
            SubscriptionFeaturesData(title: "Profile Visits".localized, subtitle: "Full access to the list of users who viewed your profile.".localized, image: UIImage(named: "dreamer_5".localized)),
            SubscriptionFeaturesData(title: "Premium Badge".localized, subtitle: "Stand out from the crowd with a golden premium badge on your profile.".localized, image: UIImage(named: "dreamer_6".localized)),
            SubscriptionFeaturesData(title: "Organizer Spiderweb".localized, subtitle: "Improve football organizing skills with spiderweb tool insights.".localized, image: UIImage(named: "organizer_7".localized)),
            SubscriptionFeaturesData(title: "Team sorting".localized, subtitle: "The organizer can sort the participating players before the game begins".localized, image: UIImage(named: "organizer_8_new".localized)),
            SubscriptionFeaturesData(title: "Organize cash games".localized, subtitle: "Enabling the organizer to create cash games".localized, image: UIImage(named: "dreamer_11_new".localized))
        ]
        
        return organizer

    }
    
    func setData(){
        
        
        if (^IAPManager.shared.products?.count < 4){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Internal server error, try again later".localized, type: .info)
            self.btnBack(btnBack)
            return
        }
        
        if (UserSingleton.shared.isGrintafyPlus){
            
            lblsCurrentPlan.forEach { lbl in
                lbl.text = UserSingleton.shared.menuModal?.packageEnum.getTitle()
            }
            
            imageViewCurrentPlanLogos.forEach { imageView in
                
                imageView.image = UIImage(named: "GrintafyPlusIconSmall")
            }
            
            viewSegments?.isHidden = true

            if (UserSingleton.shared.menuModal?.packageEnum == .dreamer){
                
                arraySubsciptions = [getDreamerData()]

            }else if (UserSingleton.shared.menuModal?.packageEnum == .organizer){
                
                arraySubsciptions = [getOrganizerData()]

            }else{
                
                arraySubsciptions = [getGoatData()]
                
            }
            
        }else{
            
            viewSegments?.isHidden = false
            
            if (APIConstants.basePath == BasePath.dev){
                
                arraySubsciptions = [getDreamerData(),getOrganizerData(),getGoatData()]

//                arraySubsciptions = [getDreamerTesting(),getOrganizerData(),getGoatData()]//,getDreamerTesting()]

            }else{
                
                arraySubsciptions = [getDreamerData(),getOrganizerData(),getGoatData()]

            }
        }
        
        
        pageControl.numberOfPages = arraySubsciptions.count
        
        subscriptionTypePagerView.reloadData()

        if (UserSingleton.shared.isGrintafyPlus == false){
            
            ez.runThisAfterDelay(seconds: 0.5) { [weak self] in
                
                guard let self = self else {return}
                
                if (^UserSingleton.shared.menuModal?.gplus?.gameCreated >= 1 && ^UserSingleton.shared.menuModal?.gplus?.gamePlayed == 0){ //Organizer
                    
                    self.slideTo(button: self.btnOrganizer,isAnimate: false)
                    
                }else if (^UserSingleton.shared.menuModal?.gplus?.gameCreated == 1 && ^UserSingleton.shared.menuModal?.gplus?.gamePlayed >= 1){ //Dreamer
                    
                    self.slideTo(button: self.btnDreamer,isAnimate: false)
                    
                }else if(^UserSingleton.shared.menuModal?.gplus?.gameCreated >= 1 && ^UserSingleton.shared.menuModal?.gplus?.gamePlayed >= 1){ //Goat
                    
                    self.slideTo(button: self.btnGoat,isAnimate: false)

                }else{
                    self.slideTo(button: self.btnDreamer,isAnimate: false)
                }
                
                self.view.isHidden = false

            }
            
//            ez.runThisAfterDelay(seconds: 0.5) {
//            }
        }else{
            self.view.isHidden = false
        }

    }
    
    @objc override func reloadApp() {
        
        //TO DO Phase 3
          if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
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

    @IBAction func didTapInfo(_ sender: Any) {
        
        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
        vc.popUpType = .grintafyPlusInfo
        ez.topMostVC?.present(vc, animated: false)
        
    }
    
}
extension GrintafyPremiumSubscriptionViewController:FSPagerViewDelegate,FSPagerViewDataSource{
    
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return arraySubsciptions.count
    }
    
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: SubscriptionTypeCollectionViewCell.className, at: index) as! SubscriptionTypeCollectionViewCell
        cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        cell.subscription = arraySubsciptions[index]
        cell.delegate = self
        return cell
        
    }
    
    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
        
        let currentIndex = pagerView.centermostIndexPath.row
        pageControl.currentPage = currentIndex
        
    }
}

extension GrintafyPremiumSubscriptionViewController:GrintafyPremiumSubscriptionViewControllerDelegate{
    
    func didCompletePayment() {
        UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
        UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
        UserDefaults.standard.setValue(true, forKey: "checkChildTab")
        UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
        UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
        UserDefaults.standard.removeObject(forKey:  "checkIndexx")
        UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
        UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
        UserDefaults.standard.setValue(true, forKey: "PurchaseDataGrintafyy")
        UserDefaults.standard.synchronize()
        self.reloadApp()
        NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)
        
    }
    
}

