//
//  DiscoverAdsNewTVCell.swift
//  Grintafy
//
//  Created by admin on 27/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import FirebaseAnalytics

class DiscoverAdsNewTVCell: UITableViewCell {
    
    @IBOutlet weak var discoverAdsCV: UICollectionView!
    @IBOutlet weak var discoverAdsPageControl: UIPageControl!
    
    let discoverCellIdentifier = "DiscoverAdsNewCVCell"
    var autoScrollTimer: Timer?
    var isAutoScrolling = false
    var lastScrollIndex = 0
    
    var modelAds : [Advertisement]?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        registerCell()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    func registerCell(){
        discoverAdsCV.register(UINib(nibName: discoverCellIdentifier, bundle: nil), forCellWithReuseIdentifier: discoverCellIdentifier)
        discoverAdsCV.delegate = self
        discoverAdsCV.dataSource = self
        
        if L102Language.isRTL{
            discoverAdsCV.semanticContentAttribute = .forceRightToLeft
        }
        
        discoverAdsCV.reloadData()
        
        
        
        //  if clubs?.count ?? 0 > 0{
        if L102Language.isRTL{
          //  let indexPath = IndexPath(item: 0, section: 0)
          // discoverAdsCV.scrollToItem(at: indexPath, at: .left, animated: false)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [self] in
            discoverAdsPageControl.numberOfPages = modelAds?.count ?? 0
            discoverAdsPageControl.currentPage = 0
        }
    
        //  }
//        discoverAdsCV?.borderColor = UIColor.colorRed
//        discoverAdsCV?.borderWidth = 1
        startAutoScroll()
    }
    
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
    
    func apiNewAdsClick(modelAds : Advertisement) {
        
     //   Analytics.logEvent("discover_ad_click", parameters: nil)
        
        APIManager.shared.request(with: NotificationEndPoint.clickNewAd(adId: modelAds._id ?? "", viewId: modelAds.viewId ?? ""), completion: {
            (response) in
            
            switch response {
                
            case .success(_): print("success")
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: true)
    }
    
    func startAutoScroll() {
        stopAutoScroll() // Ensure only one timer is running
        isAutoScrolling = true
        autoScrollTimer = Timer.scheduledTimer(timeInterval: 6.0, target: self, selector: #selector(scrollToNextItem), userInfo: nil, repeats: true)
    }
    
    func stopAutoScroll() {
        isAutoScrolling = false
        autoScrollTimer?.invalidate()
        autoScrollTimer = nil
    }
    
    @objc func scrollToNextItem() {
        guard isAutoScrolling else { return }
        
        if modelAds?.count ?? 0 > 0 {
            
            let totalItems = discoverAdsCV.numberOfItems(inSection:0)
            guard totalItems > 0 else { return }
            
            let nextIndex = (lastScrollIndex + 1)
            
            if nextIndex >= totalItems {
                // Animate to last item, then jump to 0 without animation (for illusion of infinite loop)
                let lastIndexPath = IndexPath(item: totalItems - 1, section: 0)
                discoverAdsCV.scrollToItem(at: lastIndexPath, at: .centeredHorizontally, animated: true)
                
              //  DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    let firstIndexPath = IndexPath(item: 0, section: 0)
                    self.discoverAdsCV.scrollToItem(at: firstIndexPath, at: .centeredHorizontally, animated: false)
                    self.lastScrollIndex = 0
                    self.discoverAdsPageControl.currentPage = 0
              //  }
            } else {
                scrollToIndex(nextIndex, animated: true)
            }
            
        }
        
        
        // ✅ Function to scroll to last saved index
        func scrollToIndex(_ index: Int, animated: Bool = false) {
            lastScrollIndex = index
            let indexPath = IndexPath(item: index, section: 0)
            discoverAdsCV.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: animated)
            discoverAdsPageControl.currentPage = index
        }
        
        
        func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
            stopAutoScroll()
        }
        
        func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
            startAutoScroll()
        }
        
    }
}

extension DiscoverAdsNewTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return modelAds?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: discoverCellIdentifier, for: indexPath) as? DiscoverAdsNewCVCell else {return UICollectionViewCell()}
       // cell.selectionStyle = .none
        if modelAds?.count ?? 0 > 0 {
            cell.modelAds = modelAds?[indexPath.item]
        }
        
//        if indexPath.row == 0{
//            cell.discoverAdsImgView?.backgroundColor = .yellow
//        }else if indexPath.row == 1{
//            cell.discoverAdsImgView?.backgroundColor = .blue
//        }else if indexPath.row == 2{
//            cell.discoverAdsImgView?.backgroundColor = .green
//        }else if indexPath.row == 3{
//            cell.discoverAdsImgView?.backgroundColor = .orange
//        }else if indexPath.row == 3{
//            cell.discoverAdsImgView?.backgroundColor = .red
//        }else{
//            cell.discoverAdsImgView?.backgroundColor = .brown
//        }
        return cell
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth =  self.frame.size.width
        let totalWidthOfView = UIScreen.main.bounds.width - 32
        let cellHeight = (modelAds?.first?.media?.first?.ratio ?? 0.32) * totalWidthOfView
     //   ((dataDiscover.ad?.first?.media?.first?.ratio ?? 0) * self.view.frame.width) - 32
        return CGSize(width: collectionView.frame.width, height: cellHeight)
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if modelAds?.count ?? 0 > 0 {
            if let adss = modelAds?[indexPath.item]{
                actionViewMore(model: adss)
            }
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageWidth = scrollView.frame.size.width
        let page = Int(scrollView.contentOffset.x / pageWidth)
        lastScrollIndex = page
        discoverAdsPageControl.currentPage = page
    }
    
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//        let pageWidth = scrollView.frame.size.width
//        let page = Int(scrollView.contentOffset.x / pageWidth)
//        lastScrollIndex = page
//        discoverAdsPageControl.currentPage = page
//    }
}
