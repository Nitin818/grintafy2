//
//  ClubCampDetailVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 02/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import MXSegmentedPager

class CoinsProfileDetails: MXSegmentedPagerController {
    // MARK: - Outlets
    @IBOutlet weak var viewHeaderCamp: UIView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    
    // MARK: - Properties
    var coinBuy = StoryboardScene.Coins.ProfilePlayerVC.instantiate()
    var coinSpend = StoryboardScene.Coins.ProfilePlayerVC.instantiate()
    var coinSpend1 = StoryboardScene.Coins.ProfilePlayerVC.instantiate()
   
    
    // MARK: - View Life Cycles
    override func viewDidLoad() {
        super.viewDidLoad()
        configureSegmentation()
        localizationSetup()
        pagerControllerManage()
    }

}

// MARK: - Custom Methods
extension CoinsProfileDetails {
    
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
        //        segmentedPager.segmentedControl.selectionIndicatorEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: -2, right: 0)
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = UIColor.appColor1A1A1A
        
        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
        segmentedPager.segmentedControl.selectionIndicatorColor = UIColor.colorLightGreen
        segmentedPager.segmentedControl.segmentWidthStyle = .fixed
        segmentedPager.segmentedControl.segmentEdgeInset = UIEdgeInsets(top:0, left: 20, bottom: 0, right: 20)
        
    }
    
    func localizationSetup() {
       // labelHeaderTitle.text = "club.campDetail".localized
    }
    
    func pagerControllerManage() {
      //  coinSpend.comeFrom = .coinDetailVc
    }
}

// MARK: - Action
extension CoinsProfileDetails {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
   
}


// MARK: - Segment Delegate
extension CoinsProfileDetails {
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        // COINS
        let arr =  ["Stats","Posts","Dashboard"] //["coinDetail.buyCoins".localized,"coinDetail.buyCoins".localized,]
        return L102Language.isRTL ? arr.reversed()[index] : arr[index]
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {

    }
    
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        return 3
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, viewControllerForPageAt index: Int) -> UIViewController {

        let controllers = [coinBuy,coinSpend,coinSpend1]
                
        return L102Language.isRTL ? controllers.reversed()[index] : controllers[index]
    }
    
}
