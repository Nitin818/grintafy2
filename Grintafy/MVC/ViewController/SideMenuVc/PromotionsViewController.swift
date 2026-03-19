//
//  PromotionsViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 18/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

enum promoType : String {
    
    case PERCENT = "PERCENT"
    case FIXED = "FIXED"
}

class PromotionsViewController: BaseViewController , HWSwiftyViewPagerDelegate , UICollectionViewDataSource, PromotionsDelegate, fieldDetailViewControllerDelegate {
    
    //MARK: - Outlets
    @IBOutlet weak var pager: HWSwiftyViewPager!
    @IBOutlet weak var imageViewProfilePic: GrintafyPlayerCardImageView!
    @IBOutlet weak var vwHeader: UIView!

    //MARK: - Properties
    var collectionDataSource : CollectionViewDataSource?
    var arrPromotions        =  [PromoCodeData]()
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        }

    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpTheme()

        self.pager.dataSource = self
        self.pager.pageSelectedDelegate   = self

        configureHWViewPager()
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        getPromoCode()
        
        if let model = UserSingleton.shared.loggedInUser?.data {
            imageViewProfilePic.data = model
            imageViewProfilePic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            imageViewProfilePic?.shield = ^model.shield
            imageViewProfilePic?.isFemale = ^model.isFemale
        }
    }
    
    //MARK: - Configure HWSwiftyViewPager
    func configureHWViewPager() {
        
        self.pager.isPromotion = true
        self.pager.flowLayout.sectionInset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
        self.pager.flowLayout.minimumLineSpacing = 8
        self.pager.layoutSubviews()
    }
    
    // MARK: - API Get promoCode
    
    func getPromoCode() {
        
        APIManager.shared.request(with: HomeEndPoint.getPromoCode, completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let model = responseValue  as? GetPromoCodeModel else {return}
                guard let promotionList = model.data else {return}
                self.arrPromotions = promotionList
                self.pager.reloadData()
                
                if self.arrPromotions.count == 0 {
                    
                    self.pager.isHidden = true
                } else {
                    self.pager.isHidden = false
                }
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }

    
    //MARK: - HWSwiftyViewPagerDelegate
    func pagerDidSelecedPage(_ selectedPage: Int) {
        
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrPromotions.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.PromotionsCollectionViewCell.rawValue, for: indexPath) as? PromotionsCollectionViewCell
        cell?.indexPath = indexPath
        cell?.delegate = self
        cell?.item = arrPromotions[indexPath.item]
        return cell!
    }
    
    //MARK: - Promotions delegate
    func openField(fieldId: String?, indexPath: IndexPath?,promoCode:String?) {
        guard let fieldId = fieldId, let indexPath = indexPath else { return }
        
//        let vc = StoryboardScene.BookAField.initialScene.instantiate()
//        vc.isFromDiscoverTab = false
//        vc.isRequiredToShowGliveSlots = true
//        pushVC(vc)
        
        let dateJson = self.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
        self.getFieldDetails(promoCode:promoCode, grpId: fieldId , index: indexPath.item , dates : dateJson ,  isFromDiscoverTab : true , bookingDetail: (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil), delegate: self , indexPath : indexPath, isHideBottomBtn: false) // definition in Base Class
    }
    
    func fieldLike(indexPath: IndexPath, isLiked: Bool?) {
        
    }
}


