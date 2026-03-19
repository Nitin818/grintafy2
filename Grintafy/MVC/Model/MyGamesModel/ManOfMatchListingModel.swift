//
//  ManOfMatchListingModel.swift
//  Grintafy
//
//  Created by NAVEEN on 26/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper
import EZSwiftExtensions

class ManOfMatchListingModel: NSObject , Mappable{

    var message: String?
    var data: ManOfMatchData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ManOfMatchData : NSObject ,Mappable {
    
    var playerListing : [ManOfMatchListingData]?
    var players: [ManOfMatchListingData2]?
    var timeLeft : Double?
    var status : String?
    var totalUsersVoted : Int = 0
    var voters: [Voter]?
    var manOfTheMatch:ManOfMatchListingData2?
    var iVoted:Bool?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        manOfTheMatch <- map["manOfTheMatch"]
        players <- map["players"]
        playerListing <- map["data"]
        timeLeft <- map["timeLeft"]
        status <- map["status"]
        totalUsersVoted <- map["totalVotes"]
        voters <- map["voters"]
        iVoted <- map["iVoted"]
    }
}

class ManOfMatchListingData2: NSObject , Mappable{
    
    var playerId : PlayerIdData?
    var votes:Int?
    var isSelect = false

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        votes <- map["votes"]
        playerId <- map["playerId"]

    }

}

class ManOfMatchListingData: NSObject , Mappable{
    
    var _id : String?
    var position : LanguageHandlerString?
    var positionType : Position?

    var userName : String?
    var fullName : String?
    var createdBy : Bool?
    var liveAvgRating: String?
    var profilePic : ProfilePicURL?
    var profilePicURL:ProfilePicURL?
    var avgRating : String?
    var isSelect = false
    var totalVotesReceived : Int?
    var voteStatus : Bool?
    
    var myProfile : Bool?
    var votedBy: [Voter]?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?
    var votes:Int?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        
        votes <- map["votes"]
        profilePicURL <- map["profilePicURL"]
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        _id <- map["_id"]
        position <- map["position"]
        positionType <- map["position"]
        userName <- map["userName"]
        fullName <- map["fullName"]
        createdBy <- map["createdBy"]
        profilePic <- map["profilePicURL"]
        avgRating <- map["avgRating"]
        totalVotesReceived <- map["totalVotesReceived"]
        voteStatus <- map["voteStatus"]
        myProfile <- map["myProfile"]
        votedBy <- map["votedBy"]
        liveAvgRating <- map["liveAvgRating"]
        
        
        if avgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["avgRating"]
            avgRating = floatValue.toString
        }
        
        if liveAvgRating?.isEmpty ?? true {
            var floatValue: Double = 0.0
            floatValue  <- map["liveAvgRating"]
            liveAvgRating = floatValue.toString
        }
        
    }
    
    func openOtherUserProfile() {
        guard let id = _id else {return}
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        let navigationController = UINavigationController(rootViewController: vc)
        navigationController.isNavigationBarHidden = true
        navigationController.modalPresentationStyle = .overFullScreen
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
}

extension ManOfMatchListingData2 {
    
    func apiToVotePlayer(gameId: String?, isOwner: Bool, success: @escaping (_ status: Bool) -> ()) {
        
        let isOwnerString = isOwner ? "true" : "false"
        APIManager.shared.request(with: GameEndPoint.manOfTheMatchVoting(gameId: ^gameId, playerId: ^playerId?._id, createdBy: nil, gameOwner:  isOwnerString) , completion: { (response) in
            
            switch response {
                
            case .success(let responses) :
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                }
                
                // appstore review popup
//                StoreReviewHelper.shared.rateTheApp()
                success(true)
                
            case.failure(let str, let msg):
                success(false)
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
            }
            }, loader: true)
    }
}

extension ManOfMatchListingData {
    
    func apiToVotePlayer(gameId: String?, isOwner: Bool, success: @escaping (_ status: Bool) -> ()) {
        
        let isOwnerString = isOwner ? "true" : "false"
        APIManager.shared.request(with: GameEndPoint.manOfTheMatchVoting(gameId: /gameId, playerId: /_id, createdBy: createdBy == true ? "true" : "false", gameOwner:  isOwnerString) , completion: { (response) in
            
            switch response {
                
            case .success(let responses) :
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                }
                
                // appstore review popup
//                StoreReviewHelper.shared.rateTheApp()
                success(true)
                
            case.failure(let str, let msg):
                success(false)
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
            }
            }, loader: true)
    }
}
