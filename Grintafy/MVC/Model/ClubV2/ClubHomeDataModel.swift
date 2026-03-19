//
//  ClubHomeDataModel.swift
//  Grintafy
//
//  Created by CBL-MacMini on 02/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class ClubHomeDataModel : Mappable {
    var data : ClubHomeModel?
    var statusCode : Int?
    var message : String?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
    }

}

class ClubHomeModel : Mappable {
    var tryOuts : [GameDetailData]?
    var clubs : [ClubModel]?
    var challenges : [ChallengeModel]?
    var challengesV2 : [ChallengeModel]?
    var list : [ChallengeModel]?
    var camps : [CampData]?
    var club : ClubProfileModel?
    var videos: [Feeds]?
    var past : [GameDetailData]?
    var upcoming : [GameDetailData]?
    var pasts : [ChallengeModel]?
    var successStory : [Feeds]?
    var upcomings : [ChallengeModel]?
    var winners : [ChallengeModel]?
    var challenge: ChallengeModel?
    var count: AnyObject?
    var ad :Advertisement?
    var id:String?
    var title:String?
    var description:String?
    var image:String?
    var titles:titles?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        tryOuts <- map["tryOuts"]
        clubs <- map["clubs"]
        challenges <- map["challenges"]
        challengesV2 <- map["challengesV2"]
        list <- map["list"]
        camps <- map["camps"]
        club <- map["club"]
        videos <- map["videos"]
        past <- map["past"]
        pasts <- map["past"]
        successStory <- map["successStory"]
        upcoming <- map["upcoming"]
        upcomings <- map["upcoming"]
        winners <- map["winners"]
        challenge <- map["challenge"]
        count <- map["count"]
        ad <- map["ad"]
        id <- map["_id"]
        title <- map["title"]
        description <- map["description"]
        image <- map["image"]
        titles <- map["titles"]
    }

}

class titles : Mappable {
    var expired :String?
    var upcoming :String?
    var successStory : String?

    required init?(map: Map) {

    }

    func mapping(map: Map) {
        expired <- map["expired"]
        upcoming <- map["upcoming"]
        successStory <- map["successStory"]
    }
}

class ClubModel : Mappable {
    var dot: Bool = false
    var isFollowing:Bool = false
    var clubName : String?
    var _id : String?
    var profilePicURL : ProfilePicURL?
    var userName: String?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        dot <- map["dot"]
        isFollowing <- map["isFollowing"]
        clubName <- map["clubName"]
        _id <- map["_id"]
        profilePicURL <- map["profilePicURL"]
        userName <- map["userName"]
    }

}

class ChallengeModel : Mappable {
    var totalFriends : AnyObject?
    var _id : String?
    var image : String?
    var title: String?
    var videos: AnyObject?
    var friends: [JoinedPeopleProfilePicURL]?
    var extraFriends : Int?
    var subChallenges :Int?
    var video: String?
    var votes: AnyObject?
    var screen: String?
    var description: String?
    var timer: Int?
    var seconds: Int?
    var premium :Bool?
    var winner: JoinedPeopleProfilePicURL?
    var winners: [JoinedPeopleProfilePicURL]?
    
    required init?(map: Map) {

    }

    func mapping(map: Map) {

        totalFriends <- map["totalFriends"]
        _id <- map["_id"]
        image <- map["image"]
        title <- map["title"]
        videos <- map["videos"]
        friends <- map["friends"]
        extraFriends <- map["extraFriends"]
        subChallenges <- map["subChallenges"]
        video <- map["video"]
        votes <- map["votes"]
        screen <- map["screen"]
        description <- map["description"]
        timer <- map["timer"]
        premium <- map["premium"]
        winner <- map["winner"]
        winners <- map["winners"]
    }

}

class FriendsModel : Mappable {
    var shield : Int?
    var _id : String?
    var grintafyPlus : Bool?
    var gender: String?
    var frame: String?
    var package: String?
    var profilePicURL: ProfilePicURL?
    var userName:String?
    var isFemale:Bool{
        return gender == "female"
    }

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        shield <- map["shield"]
        _id <- map["_id"]
        grintafyPlus <- map["grintafyPlus"]
        gender <- map["gender"]
        frame <- map["frame"]
        package <- map["package"]
        profilePicURL <- map["profilePicURL"]
        userName <- map["userName"]
    }

}


class ClubProfileModel : Mappable {
    var followers : AnyObject?
    var isfollowing : Bool?
    var following : AnyObject?
    var description: String?
    var coverPic: ProfilePicURL?
    var userName: String?
    var _id: String?
    var profilePicURL: ProfilePicURL?
    var clubName: String?
    var tryouts: Bool?
    var challenges: Bool?
    var camps: Bool?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        followers <- map["followers"]
        isfollowing <- map["isfollowing"]
        following <- map["following"]
        description <- map["description"]
        coverPic <- map["coverPic"]
        userName <- map["userName"]
        _id <- map["_id"]
        profilePicURL <- map["profilePicURL"]
        clubName <- map["clubName"]
        tryouts <- map["tryouts"]
        challenges <- map["challenges"]
        camps <- map["camps"]
    }

}


class ClubCampDataModel : Mappable {
    var data : ClubCampModel?
    var statusCode : Int?
    var message : String?
   

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
    }

}

class ClubCampModel : Mappable {
    var past : [CampData]?
    var upcoming : [CampData]?
    var list : [CampData]?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        past <- map["past"]
        upcoming <- map["upcoming"]
        list <- map["list"]
    }

}

class ClubChallengeDataModel : Mappable {
    var data : ClubChallengeModel?
    var statusCode : Int?
    var message : String?
   

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        data <- map["data"]
        statusCode <- map["statusCode"]
        message <- map["message"]
    }

}

class ClubChallengeModel : Mappable {
    var past : [ChallengeModel]?
    var upcoming : [ChallengeModel]?
    var list : [ChallengeModel]?
    var idV2: String?
    var votes: Int?
    var winner : Bool?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        past <- map["past"]
        upcoming <- map["upcoming"]
        list <- map["list"]
        idV2 <- map["idV2"]
        votes <- map["votes"]
        winner <- map["winner"]
    }

}
