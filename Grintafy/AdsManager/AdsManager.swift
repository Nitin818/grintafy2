//
//  AdsManager.swift
//  Grintafy
//
//  Created by OSX on 19/12/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class AdsManager: NSObject {
    
    static let shared = AdsManager()

    var feedsAdsModel : Feeds?
    var adsFieldsId = [String]()
    var isShowProfileAds = true
    
    
    private override init () {
        super.init()
        
    
    }
    
    //MARK : - API's Advertiement
    func apiAdvertisement (type : Double , fieldId : String?) {
        
//        APIManager.shared.request(with:  NotificationEndPoint.getAds(fieldId: fieldId ?? nil, adShowState: type) , completion: {
//            (response) in
//
//            switch response {
//            case .success(let responseValue):
//                guard let model = responseValue  as? AdvertisementModel else {return}
//
//                if  let adsData = model.data   {
//
//                    if adsData.id != nil {
//
//
//
//                        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//                        vc.popUpType = adsData.adsType == 1 ? .AdsPopUp : .AdsBannerPopUp
//                        vc.adsTitle = adsData.adsTitle ?? ""
//                        vc.adsDescr = adsData.descr ?? ""
//                        vc.adId = adsData.id
//                        vc.webUrl = adsData.adsUrl
//                        vc.imageUrl = adsData.AdsImage?.original
//
//
//                        ez.topMostVC?.presentVC(vc)
//                    }
//                }
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: /str, type: .info)
//            }
//        }, loader: false)
    }
}
