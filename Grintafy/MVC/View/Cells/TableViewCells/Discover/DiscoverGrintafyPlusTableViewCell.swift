//
//  DiscoverGrintafyPlusTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 02/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

protocol DiscoverGrintafyPlusTableViewCellDelegate{
    func didClickGrintafyPlusBanner()
}

class DiscoverGrintafyPlusTableViewCell: DiscoverPagerTableViewCell {
    
    var delegate:DiscoverGrintafyPlusTableViewCellDelegate?
    
    override func awakeFromNib() {
        fsPagerView?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        
        pageControl?.pageIndicatorTintColor = UIColor.white
        pageControl.currentPageIndicatorTintColor = Color.colorGrintafyPlusYellow
        
        if (UserSingleton.shared.isLanguageChangedInAppSession){
            pageControl.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    override func setInitialPosition() {
        
        if (^sectionData?.isFirstTime){
            
            if (^items.count > 1) && (fsPagerView.numberOfItems > 0) {
                
                fsPagerView.scrollToItem(at: 0, animated: false)
                
            }
            
            sectionData?.isFirstTime = false
        }
        
    }
    
    override func setupPagerView() {
        
        fsPagerView.delegate = self
        fsPagerView.dataSource = self
        
        let nib = UINib(nibName: DiscoverImageCollectionViewCell.className, bundle: nil)
        self.fsPagerView?.register(nib, forCellWithReuseIdentifier: DiscoverImageCollectionViewCell.className)
        self.fsPagerView.interitemSpacing = 0
  
    }
    
    override var sectionData: DiscoverSectionData?{
        didSet{

            
            switch ^sectionData?.type{
           
            case "gplus":
                
                fsPagerView.collectionView.clipsToBounds = true
                ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
                    self?.fsPagerView?.itemSize = CGSize(width: ^self?.fsPagerView.frame.size.width, height: ^self?.fsPagerView.frame.size.height)
                }
                
                fsPagerView.transformer = nil

                items = [^sectionData?.image]
                
                let currentIndex = fsPagerView.centermostIndexPath.row
                
                pageControl.isHidden = items.count <= 1
                pageControl.numberOfPages = items.count
                pageControl.currentPage = currentIndex
                
                break
                
            default:
                break
            }
        }
    }


    
    override func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
                
        switch ^sectionData?.type{
        
        case "gplus":
            
            if let url = self.items[index] as? String {
                let cell = pagerView.dequeueReusableCell(withReuseIdentifier: DiscoverImageCollectionViewCell.className, at: index) as! DiscoverImageCollectionViewCell
                cell.configureCell(url: url)
                cell.contentView.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
                
                return cell
            }
            break
            
        default:
            break
        }
        
        
        return pagerView.dequeueReusableCell(withReuseIdentifier: GrintaCardsCollectionViewCell.className, at: index) as! GrintaCardsCollectionViewCell
        
    }
    
    override func pagerView(_ pagerView: FSPagerView, didSelectItemAt index: Int) {
        
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
        delegate?.didClickGrintafyPlusBanner()
        apiClickBanner()
    }
    
    override func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
        
        let currentIndex = fsPagerView.centermostIndexPath.row
        pageControl.currentPage = currentIndex
        
    }
    
    func apiClickBanner(){
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.clickBanner, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                break
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
        
    }
}
