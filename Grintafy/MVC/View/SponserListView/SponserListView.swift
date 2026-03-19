//
//  SponserListView.swift
//  Grintafy
//
//  Created by NAVEEN on 03/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

protocol SponserListViewDelegate {
    func didDataLoaded(data:SponsorData?)
   // func didDataLoaded()
}

class SponserListView: UIView {
    

    @IBOutlet weak var imageViewSponsor: UIImageView!
    @IBOutlet var imageViewSponserList: [UIImageView]!
    @IBOutlet weak var lcHorizontalImageConstraints: NSLayoutConstraint!
    @IBOutlet weak var lblSponserList: UILabel!
    
    var shouldShowList = false
    var isHaveChallengeLogo = false
    var sponsorData:SponsorData?
    var delegate:SponserListViewDelegate?
    
    override func awakeFromNib () {
        
        self.imageViewSponsor.isHidden = true
        imageViewSponserList.forEach { (imgView) in
            imgView.isHidden = true
        }
        lblSponserList.isHidden = true
    //    self.delegate?.didDataLoaded()
        
        self.apiSponserList()
    }
    
    class func instanceFromNib() -> SponserListView {
        return UINib(nibName: "SponserListView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! SponserListView
    }
    
    // Set Sponser Image
    func setSponserImage (model : [SponserListData]?) {
        
        
        if let arr = model {
            
            if let challengeSponsor = arr.filter({/$0.challenge == true}).first{
                
                self.isHaveChallengeLogo = true
                self.imageViewSponsor.isHidden = false
                self.imageViewSponsor.loadImageWithUrl(with: URL(string: ^challengeSponsor.sponsorsImage?.thumbnail))
                
            }
            
            lblSponserList.isHidden = arr.count == 0
            
            if L102Language.isRTL {
                
                lcHorizontalImageConstraints?.constant = -4

            } else {
                
                lcHorizontalImageConstraints?.constant = -4
                
            }
            
            self.updateConstraintsIfNeeded()
            
            var sponsorsList = arr.filter({/$0.challenge == false})
            
//            if sponsorsList.count > 1 {
                
                for ( i , sponserImagemodel) in sponsorsList.enumerated() {
                    
                    if let imageUrl = sponserImagemodel.sponsorsImage?.thumbnail {
                        
                        self.imageViewSponserList[i].isHidden = false
                        self.imageViewSponserList[i].loadImageWithUrl(with: URL(string: imageUrl))
                        
                    }
                }
                
//            } else {
//
//                if sponsorsList.count == 1 {
//
//                    if let imageUrl = arr[0].sponsorsImage?.thumbnail {
//
//                        self.imageViewSponserList[1].isHidden = false
//                        self.imageViewSponserList[1].loadImageWithUrl(with: URL(string: imageUrl))
//                    }
//                }
//            }
        }
        
    }
    
    
    //MARK: - Api's Sponser List
    func apiSponserList () {
    
        let time = TimeZone.current
        
        APIManager.shared.request(with: LoginEndpoint.sponsorslist(app: "1", locale: time.identifier) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? SponserListModel else {return}
                
              //  DispatchQueue.main.async {
                    
                    UserSingleton.shared.showLiveStream = responses.data?.showLiveStream ?? false
                    UserSingleton.shared.isShowAchievements = responses.data?.showAchievement ?? false
                    UserSingleton.shared.packagesData = responses.data?.packages ?? []
                    UserSingleton.shared.onboardingBanners = responses.data?.banners ?? []
                    UserSingleton.shared.splashData = responses.data
                    self?.sponsorData = responses.data
                    
                    self?.lblSponserList.text = L102Language.isRTL ? ^responses.data?.sponsorTitleAr : ^responses.data?.sponsorTitleEn
                    
                    self?.setSponserImage(model : responses.data?.sponsors)
                    
                    self?.shouldShowList = !(^responses.data?.sponsors?.isEmpty)
                    if !(^self?.shouldShowList) {
                        debugPrint("should hide..",^self?.shouldShowList)
                        self?.isHidden = true
                    }else{
                        self?.isHidden = false
                    }
                    
                    self?.delegate?.didDataLoaded(data: responses.data)
                    
                //}
                
                
                
            case.failure(_):
                self?.isHidden = true
            }
        }, loader: false)
    
    }

}
