//  AppDelegateExtension.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 16/02/17.
//  Copyright © 2017 Taran. All rights reserved.
//

import UIKit
import Firebase
import UserNotifications
import FirebaseMessaging
import SwiftyJSON
import EZSwiftExtensions
//import ISMessages

extension AppDelegate  {
    
    

    
    //MARK: - APi's PLayer Status in game
    func apiPlayerStatusInGame (gameId : String?) {

        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
       /* APIManager.shared.request(with: GameEndPoint.userInGameStatus(gameId : gameId , offset : String(format:"%i", dateOffset)) , completion: {[weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? PlayerGameStatusModel else {return}
                
                if let model = response.data {
                
                    self?.apiGetGameDetails(gameId: ^gameId , gameType: self?.getGameType(keyType : model.keyType) , isCreator: model.isCreator == true ? "true" : "false" )
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)*/
        
        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
     //   vc.gameSectionType = gameType
        vc.gameId = ^gameId
      //  vc.isCreator = response.data?.isCreator == true ? true : false
        DispatchQueue.main.async {
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [vc]
            ez.topMostVC?.presentVC(navigationController)
     //   }
    }
        
       /* self.apiGetGameDetails(gameId: ^gameId)*/
    }
    
    //MARK: - APi's Get Detail Of A Game
//    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
    func apiGetGameDetails(gameId: String?) {
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        //MARK:- Convert date into ******* Format
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType?.rawValue.toString, isCreator: isCreator, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
             /*   if gameType == .Played {
                    
                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                    vc.gameDetailModel = response
                    vc.gameSectionType = gameType
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    
                    DispatchQueue.main.async {
                        let navigationController = UINavigationController.init()
                        navigationController.isNavigationBarHidden = true
                        navigationController.viewControllers = [vc]
                        ez.topMostVC?.presentVC(navigationController)
                    }
                    
                } else {*/
                 //   let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                   // let vc =  R.storyboard.play.gameDetailPlayerViewController()!//StoryboardScene.MyGames.gameDetailPlayerViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
                 //   vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                  //  vc.isCreator = response.data?.isCreator == true ? true : false
                    DispatchQueue.main.async {
                        let navigationController = UINavigationController.init()
                        navigationController.isNavigationBarHidden = true
                        navigationController.viewControllers = [vc]
                        ez.topMostVC?.presentVC(navigationController)
                 //   }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func getAcademyDetails(isFromDiscoverTab : Bool,id:String?) {
        
        //MARK: - Convert date into ******* Format
        APIManager.shared.request(with: BookAFieldEndPoint.academiesDetail(_id: id, lat: LocationManager.shared.latitude, lng: LocationManager.shared.longitude), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? AcademyListModel else {return}
                
                DispatchQueue.main.async {
                    
                    let vc = StoryboardScene.BookAField.academyDetailViewController.instantiate()
                    vc.detailData = response.detailData
                    vc.isFromDiscoverTab = isFromDiscoverTab
                    
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    ez.topMostVC?.presentVC(navigationController)
                    
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    
    //MARK: - Api FieldDetail
    func getFieldDetail(fieldId : String ,_ isFromNoti : Bool = false) {
        
        let dates = UtilityFunctions.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
        
        APIManager.shared.request(with: BookAFieldEndPoint.getFieldDetails(groundId: fieldId, date: dates ?? "" , bookingType:  nil , frequency: nil , period: nil), completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                // Advertisement
                
//                let appDelegate = UIApplication.shared.delegate as!  AppDelegate
//
//                if appDelegate.adsFieldsId.contains(fieldId) {
//
//                } else {
//
//                    appDelegate.adsFieldsId.append(fieldId)
//                    self.apiAdvertisement(type: 2, fieldId:fieldId)
//                }
                
                if AdsManager.shared.adsFieldsId.contains(fieldId) {
                    
                } else {
                    
                    AdsManager.shared.adsFieldsId.append(fieldId)
                    AdsManager.shared.apiAdvertisement(type: 2, fieldId:fieldId)
                }
                
                guard let response = responseValue  as? FieldDescriptionModal else {return}
                
                DispatchQueue.main.async {
//                    let vc = StoryboardScene.BookAField.fieldDetailViewController.instantiate()
                    let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
                    vc.fieldDetailModel = response.data
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    ez.topMostVC?.presentVC(navigationController)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK : - API's Advertiement
    func apiAdvertisement (type : Double , fieldId : String?) {
//
//        APIManager.shared.request(with:  NotificationEndPoint.getAds(fieldId: fieldId ?? nil, adShowState: type) , completion: {
//            (response) in
//
//            switch response {
//
//            case .success(let responseValue):
//
//                guard let model = responseValue  as? AdvertisementModel else {return}
//
//                if  let adsData = model.data   {
//
//                    if adsData.id != nil {
//
//                        let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
//                        vc.popUpType = adsData.adsType == 1 ? .AdsPopUp : .AdsBannerPopUp
//                        vc.adsTitle = adsData.adsTitle ?? ""
//                        vc.adsDescr = adsData.descr ?? ""
//                        vc.adId = adsData.id
//                        vc.webUrl = adsData.adsUrl
//                        ez.topMostVC?.presentVC(vc)
//                    }
//                }
//
//            case.failure(_): break
////                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//            }
//        }, loader: true)
    }
    
    
    //MARK: - API's Advertiement
    func apiAdsInFeeds (type : Double , fieldId : String?) {
//
//        APIManager.shared.request(with:  NotificationEndPoint.getAds(fieldId: fieldId ?? nil, adShowState: type) , completion: {
//            (response) in
//
//            switch response {
//
//            case .success(let responseValue):
//
//                guard let model = responseValue  as? AdvertisementModel else {return}
//                if  let adsData = model.data   {
//
//                    if adsData.id != nil {
//
//                        let feedModel = Feeds()
//
//                        feedModel.adsDesc   = adsData.descr
//                        feedModel.adsImage  = adsData.AdsImage
//                        feedModel.webUrl    = adsData.adsUrl
//                        feedModel.adsId     = adsData.id
//                        feedModel.adsTitle  = adsData.adsTitle
//                        feedModel.feedType  = "Ads"
//                        AdsManager.shared.feedsAdsModel = feedModel
////                        self?.feedsAdsModel = feedModel
//                    }
//                }
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//            }
//            }, loader: false)
    }
    
    //MARK: - updateDeviceToken
    func apiUpdateDeviceToken (deviceToken : String?) {
        
        let savedToken = UserDefaults.standard.value(forKey: "deviceToken") as? String
        
        if (^savedToken == deviceToken || ^deviceToken == "" || UserSingleton.shared.loggedInUser?.data?._id == nil){
            return
        }
        
//        if (isTokenUpdated || ^savedToken == deviceToken || ^deviceToken == "" || UserSingleton.shared.loggedInUser?.data?._id == nil){
//            return
//        }
        
     //   isTokenUpdated = true
        
        APIManager.shared.request(with:  LoginEndpoint.accesstokenlogIn(deviceToken: ^deviceToken) , completion: { (response) in
            
            switch response {
                
            case .success(_):
                
                UserDefaults.standard.set(^deviceToken, forKey: "deviceToken")
                
                break
                
            case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
        
    }
    
    //MARK: - openPostDetailVC
    func openPostDetailVC(productId :  String?,feed:Bool=true) {
        
        DispatchQueue.main.async {
            
            APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: productId,feed: feed) , completion:  { (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    guard let responses = responseValue  as? PostDetailModel else {return}
                    guard let data = responses.data else {return}
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in
                        
                        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
                        vc.arrDataSource = [data]
                        vc.selectedIndex = 0
                        
                        
                        let navigationController = UINavigationController.init()
                        navigationController.isNavigationBarHidden = true
                        navigationController.viewControllers = [vc]
                        navigationController.modalPresentationStyle = .fullScreen
                        ez.topMostVC?.presentVC(navigationController)
                      
                        
    //                        vc.isComingFromVC = IsComingFrom.successStories
//                        ez.topMostVC?.pushVC(vc)
//                        let vc = StoryboardScene.Feed2.feedViewController.instantiate()
//                        vc.feed = data
//                        vc.pageType = .items
//                        vc.shouldBackBtnHide = false
//                        ez.topMostVC?.pushVC(vc)

                    })
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
            }, loader: true)
            
//            let vc = StoryboardScene.Home.postDetailViewController.instantiate()
//            vc.postId = productId
//
//            let navigationController = UINavigationController(rootViewController: vc)
//            navigationController.isNavigationBarHidden = true
//            ez.topMostVC?.presentVC(navigationController)
        }
    }
    
    //top ranking
    func openTopRanking(postId: String, isForMonth: Bool) {
        if let teamVC = R.storyboard.sideMenu.teamOfTheMonthViewController() {
            teamVC.isForMonth = isForMonth
            teamVC.postId = postId
            let navigationController = UINavigationController()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [teamVC]
            ez.topMostVC?.presentVC(navigationController)
        }
    }
    
    func openLiveStream(gameId:String,expiryTime:String){
        
        if let liveStreamingViewController = R.storyboard.gLive.liveGameStreamingViewController() {
            
            /*
            let navigationController = UINavigationController()
            navigationController.isNavigationBarHidden = true
            navigationController.modalPresentationStyle = .fullScreen
            navigationController.viewControllers = [liveStreamingViewController]
            liveStreamingViewController.gameId = gameId
            
            let isPassed = Date(milliseconds: Int64(/expiryTime.toDouble())) < Date()
            
            if isPassed{
                
                self.apiPlayerStatusInGame(gameId: gameId)
                
            }else{
                
                ez.topMostVC?.presentVC(navigationController)
                
            }
        */
        }
    }
}

extension Date {
  

    init(milliseconds:Int64) {
        self = Date(timeIntervalSince1970: TimeInterval(milliseconds) / 1000)
    }
}
