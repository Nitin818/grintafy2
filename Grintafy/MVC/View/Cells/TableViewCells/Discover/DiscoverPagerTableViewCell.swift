//
//  DiscoverPagerTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 26/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import FirebaseAnalytics

class DiscoverPagerTableViewCell: UITableViewCell {
    
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var lblRight: LabelRadioTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    
    @IBOutlet weak var btnMore: UIButton!
    @IBOutlet weak var fsPagerView: FSPagerView!{
        didSet{
            
            setupPagerView()
            
        }
    }
    
    var items:[Any] = []{
        didSet{
            fsPagerView.reloadData()
        }
    }
    
    func setupPagerView(){
        
        fsPagerView.delegate = self
        fsPagerView.dataSource = self
        
        let nib = UINib(nibName: GrintaCardsCollectionViewCell.className, bundle: nil)
        let nib2 = UINib(nibName: AdvertisementDiscoverCollectionViewCell.className, bundle: nil)
        
        self.fsPagerView?.register(nib, forCellWithReuseIdentifier: GrintaCardsCollectionViewCell.className)
        self.fsPagerView.register(nib2, forCellWithReuseIdentifier: AdvertisementDiscoverCollectionViewCell.className)
        
    }
    
    var sectionData:DiscoverSectionData?{
        didSet{
            
            lblRight?.isHidden = true
            pageControl?.isHidden = true
            
            switch ^sectionData?.type{
                
            case "playerToWatch":
                
                let width = 244
                let height = 260
                
                fsPagerView.collectionView.clipsToBounds = false
                //interitem spacing not working so i added spacing in cell leading and trailing
                fsPagerView?.itemSize = CGSize(width: width, height: height)
                fsPagerView?.transformer = FSPagerViewTransformer(type: .linear)
                fsPagerView.collectionViewLayout.leadingSpaceOffset = nil
                btnMore.isHidden = false
                lblTitle.text = "Players to watch".localized
                items = sectionData?.topPlayers ?? []
                
                break
            case "club":
                
                let width = 244
                let height = 260
                
                fsPagerView.collectionView.clipsToBounds = false
                //interitem spacing not working so i added spacing in cell leading and trailing
                fsPagerView?.itemSize = CGSize(width: width, height: height)
                fsPagerView?.transformer = FSPagerViewTransformer(type: .linear)
                fsPagerView.collectionViewLayout.leadingSpaceOffset = nil
                btnMore.isHidden = true
                lblTitle.text = "Clubs".localized
                items = sectionData?.clubs ?? []
                
                break
            case "playerNearMe":
                
                let width = 244
                let height = 260
                
                fsPagerView.collectionView.clipsToBounds = false
                //interitem spacing not working so i added spacing in cell leading and trailing
                fsPagerView?.itemSize = CGSize(width: width, height: height)
                fsPagerView?.transformer = FSPagerViewTransformer(type: .linear)
                fsPagerView.collectionViewLayout.leadingSpaceOffset = nil

                btnMore.isHidden = false
                lblTitle.text = "Players near me".localized
                items = sectionData?.players ?? []
                
                lblRight.isHidden = true
                break
                
            case "advertisement":
                 
                let totalWidthOfView = UIScreen.main.bounds.width - 32
                let finalImageHeight = (((items.first as? Advertisement)?.media?.first?.ratio ?? 0.32) * totalWidthOfView) //calculation of ratio is from admin side now multiple with width then get the actual height

                let width = totalWidthOfView //(sectionData?.ads ?? []).count == 1 ? totalWidthOfView : (totalWidthOfView * 80/100)
                let heightOfBottomPortion = 122
                let cellHeight = finalImageHeight + CGFloat(heightOfBottomPortion) //230.0
                
                fsPagerView.collectionView.clipsToBounds = false
                //interitem spacing not working so i added spacing in cell leading and trailing
                fsPagerView?.itemSize = CGSize(width: width, height: cellHeight)
                fsPagerView.transformer = nil
                //fsPagerView.collectionViewLayout.leadingSpaceOffset = 16
                
                btnMore.isHidden = true
                lblTitle.text = "Advertisements".localized
                items = sectionData?.ads ?? []
                
                if let first = items.first as? Advertisement {
                    apiAdsView(modelAds: first)
                }
                
                //lblRight.isHidden = items.count <= 1
                let currentIndex = fsPagerView.centermostIndexPath.row
                lblRight.text = "\(currentIndex + 1)/\(items.count)"
                
                pageControl.isHidden = items.count <= 1
                pageControl.numberOfPages = items.count
                pageControl.currentPage = currentIndex
                
                break
              
            case "grintafyPlus":
                
                let totalWidthOfView = UIScreen.main.bounds.width - 32
                let finalImageHeight = ((sectionData?.aspectRatio ?? 0.32) * totalWidthOfView) //calculation of ratio is from admin side now multiple with width then get the actual height

                let width = totalWidthOfView //(sectionData?.ads ?? []).count == 1 ? totalWidthOfView : (totalWidthOfView * 80/100)
                let cellHeight = finalImageHeight
                
                fsPagerView.collectionView.clipsToBounds = false
                //interitem spacing not working so i added spacing in cell leading and trailing
                fsPagerView?.itemSize = CGSize(width: width, height: cellHeight)
                fsPagerView.transformer = nil
                //fsPagerView.collectionViewLayout.leadingSpaceOffset = 16
                
//                btnMore.isHidden = true
//                lblTitle.text = "Advertisements".localized
                items = sectionData?.urls ?? []
                
                //lblRight.isHidden = items.count <= 1
                let currentIndex = fsPagerView.centermostIndexPath.row
//                lblRight.text = "\(currentIndex + 1)/\(items.count)"
                
                pageControl.isHidden = items.count <= 1
                pageControl.numberOfPages = items.count
                pageControl.currentPage = currentIndex
                
                break
                
            default:
                break
            }
            
            
        }
    }
    
    var scrollIndex: Int {
        set {
            
            if items.count > newValue{
                fsPagerView.scrollToItem(at: newValue, animated: false)
            }
            
        }
        get { return fsPagerView.currentIndex }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        fsPagerView?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        
        btnMore?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_next_discover_new") : #imageLiteral(resourceName: "ic_next_discover_white_new") , for: .normal)
        
        
        btnMore?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        
        lblTitle?.textAlignment = L102Language.isRTL ? .right : .left
        
        btnMore?.addTarget(self, action: #selector(self.didTapMore(sender:)), for: .touchUpInside)
        
        pageControl?.pageIndicatorTintColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.darkGray
        pageControl.currentPageIndicatorTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    func setInitialPosition(){
        
        if (^sectionData?.isFirstTime){
            
            if (^items.count > 1) && (fsPagerView.numberOfItems > 0) {
                
                if (sectionData?.type == "advertisement"){
                    
                    fsPagerView.scrollToItem(at: 0, animated: false)
                    
                }else{
                    
                    fsPagerView.scrollToItem(at: 1, animated: false)
                }

            }
            
            sectionData?.isFirstTime = false
        }
    }
    
    @objc func didTapMore(sender:UIButton){
        
        switch ^sectionData?.type{
            
        case "playerToWatch":
            
            let  topVC = StoryboardScene.SideMenu.topViewController.instantiate()
            topVC.titleNav = "eliteTopMan".localized
            topVC.topListViewController.isFromDiscover = true
            topVC.isFromDiscover = true
            topVC.type = .Motm
            ez.topMostVC?.pushVC(topVC)
            
            break
            
        case "club":
            
            
            break
            
        case "playerNearMe":
            
            Analytics.logEvent("discover_players", parameters: nil)
            EventsManager.logEvent(withNameString: "discover_players", infoDictionary: nil)
            
            let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
            if ^UserSingleton.shared.isTryoutEnabled{
                vc.selectedIndex = 3
            }else{
                vc.selectedIndex = 2
            }
            
            ez.topMostVC?.pushVC(vc)
            
            break
            
        default:
            break
        }
        
        
        
    }
    
}

extension DiscoverPagerTableViewCell:FSPagerViewDelegate,FSPagerViewDataSource{
    
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return self.items.count
    }
    
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
            
        let indexPath = IndexPath.init(row: index, section: 0)
        
        switch ^sectionData?.type{
            
        case "playerToWatch":
            
            if let item  = self.items[index] as? PlayerData {
                
                let cell = pagerView.dequeueReusableCell(withReuseIdentifier: GrintaCardsCollectionViewCell.className, at: index) as! GrintaCardsCollectionViewCell
                cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
                cell.configureGrintaCard(obj: item, indexPath: indexPath,isTopPlayers:true)
                return cell
            }
            break
        case "club":
            
            if let item  = self.items[index] as? PlayerData {
                let cell = pagerView.dequeueReusableCell(withReuseIdentifier: GrintaCardsCollectionViewCell.className, at: index) as! GrintaCardsCollectionViewCell
                cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
                cell.configureClubCard(obj: item)
                return cell
            }
            break
        case "playerNearMe":
            
            if let item  = self.items[index] as? PlayerData {
                let cell = pagerView.dequeueReusableCell(withReuseIdentifier: GrintaCardsCollectionViewCell.className, at: index) as! GrintaCardsCollectionViewCell
                cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
                cell.configureGrintaCard(obj: item, indexPath: indexPath)
                return cell
            }
            break
            
        case "advertisement":
            
            if let item  = self.items[index] as? Advertisement {
                let cell = pagerView.dequeueReusableCell(withReuseIdentifier: AdvertisementDiscoverCollectionViewCell.className, at: index) as! AdvertisementDiscoverCollectionViewCell
                cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
                cell.modelAds = item
                cell.delegate = self
                cell.index = indexPath
                cell.layer.cornerRadius = 4
                cell.layer.masksToBounds = true
                return cell
            }
            break
            
        default:
            break
        }
        
        
        return pagerView.dequeueReusableCell(withReuseIdentifier: GrintaCardsCollectionViewCell.className, at: index) as! GrintaCardsCollectionViewCell
        
    }
    
    
    func pagerView(_ pagerView: FSPagerView, didSelectItemAt index: Int) {
        
        if let model = items[index] as? PlayerData  {
            
            self.openOtherUserProfile2(userId: model._id)
            
        }
        
    }
    
    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
        
        switch ^sectionData?.type{
            
        case "advertisement":
            
            if let model = self.items[pagerView.centermostIndexPath.item] as? Advertisement,^model.viewId == "",model.isRequestSent == false{
                
                model.isRequestSent = true
                apiAdsView(modelAds: model)
                
            }
            
            let currentIndex = fsPagerView.centermostIndexPath.row
            lblRight.text = "\(currentIndex + 1)/\(items.count)"
            pageControl.currentPage = currentIndex
            
            break
            
        default:
            break
        }
        
    }
    
    

}

extension DiscoverPagerTableViewCell:FeedsCellDelegate{
    
    func actionViewMore(model:Advertisement){
        
        let url  = URL(string: model.url ?? "")
        if let URL = url,UIApplication.shared.canOpenURL(URL) {
            
            self.apiNewAdsClick(modelAds : model)
            
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate),URL.absoluteString.contains(branchIOlinkBase){
                
                _ = appDelegate.application(UIApplication.shared, open:URL, options: [:])
                
            }else{
                
                UIApplication.shared.open(url!, options: [:], completionHandler: nil)
                
            }
            
        } else {
            
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "InValidWebUrl".localized, type: .info)
            
        }
    }
    
    func apiAdsView(modelAds:Advertisement) {
                
        APIManager.shared.request(with:  DiscoverPlayerEndPoint.viewAd(adId: modelAds._id), completion: {
            (response) in
            
            switch response {
                
            case .success(let response):
                
                guard let data = (response as? Advertisement) else {return}
                modelAds.viewId = data.viewId
                
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
    }
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
        Analytics.logEvent("discover_ad_click", parameters: nil)
        
        APIManager.shared.request(with: NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: {
            (response) in
            
            switch response {
                
            case .success(_): print("success")
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: true)
    }
    
}









