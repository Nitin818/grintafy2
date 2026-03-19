//
//  ChatModel.swift
//  Grintafy
//
//  Created by OSX on 07/08/18.
//  Copyright © 2018 com.example. All rights reserved.
//

//Change

import Foundation
import ObjectMapper


class ChatMessageModel: NSObject , Mappable {
    
    var data : ChatMessage?
    var message : String?
    var statusCode : Int?
    
    required init?( map: Map){
    }
    
    func mapping(map: Map){
        
        data <- map["data"]
        message <- map["message"]
        statusCode <- map["statusCode"]
    }
}

class ChatMessage: Mappable {
    
    var tryOut:Bool?
    var id : String?
    var date : Int64?
    var dateStr : String?
    var receiverId : String?
    var myMessage : Bool?
    var senderId : PlayerLoginData?
    var senderId2 : String?
    var text : String?
    var msgId : String?
    var isRead : Bool?
    var lastMessage : String?
    var unreadCount : Int?
    var fullName : String?
    var gameId : GameId?
    var gropGameId : String?
    var type: MessageType = .text
    var requestId: String?
    var color: UIColor?
    var groupId: String?
    var info: InfoMessage?
    var audioUrl: String?
    var locationUrl: String?
    var lat: Double = 0.0
    var lng: Double = 0.0
    var image: ProfilePicURL?
    var video: ProfilePicURL?
    var audioDuration: Int64 = 0
    var isAudioPlaying = false
    var currentAudioProgress: Float = 0.0
    var localMediaUrl: URL?
    var messageStatus: MessageStatus = .sent
    var members: [String]? //used in socket
    var subType: String? // used in socket
    var leftMemberId: String?// used in socekt
    var groupInfoData: GroupInfoEditData?
    var profilePicURL: ProfilePicURL?//used in audio msg socket
    var memberCount: Int = 0 //in add left group socket
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    init() {
        
    }
    
    required init?( map: Map){
    }
    
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        tryOut <- map["tryOut"]
        msgId <- map["msgId"]
        id <- map["_id"]
        date <- map["date"]
        dateStr <- map["date"]
        receiverId <- map["receiverId"]
        myMessage <- map["myMessage"]
        senderId <- map["senderId"]
        senderId2 <- map["senderId"]
        text <- map["text"]
        fullName <- map["fullName"]
        isRead <- map["isRead"]
        lastMessage <- map["lastMessage"]
        unreadCount <- map["unreadCount"]
        gameId <- map["gameId"]
        gropGameId <- map["gameId"]
        groupId <- map["groupId"]
        info <- map["info"]
        audioUrl <- map["audio"]
        image <- map["image"]
        video <- map["video"]
        lat <- map["lat"]
        lng <- map["long"]
        locationUrl <- map["url"]
        audioDuration <- map["audioDuration"]
        members <- map["members"]
        subType <- map["subType"]
        leftMemberId <- map["leftMemberId"]
        groupInfoData <- map["groupInfoData"]
        profilePicURL <- map["profilePicURL"]
        memberCount <- map["membersCount"]
        requestId <- map["requestId"]
        
        var msgType: String?
        msgType <- map["type"]
        if let msgType = msgType {
            type = MessageType(rawValue: msgType) ?? .text
        }
        
        if date == nil {
            date = Int64(/dateStr)
        }
        
        if msgId == nil {
            msgId = id
        }
        
        if audioDuration == 0 {
            var durationStr: String?
            durationStr <- map["audioDuration"]
            audioDuration = (/durationStr as NSString).longLongValue
        }
        
        var status: Int = 1
        status <- map["msgStatus"]
        messageStatus = MessageStatus(rawValue: status) ?? .sent
    }
}

class GroupInfoEditData: Mappable {
    
    var images: ProfilePicURL?
    var name: String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map){
    }
    
    func mapping(map: Map){
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        images <- map["images"]
        name <- map["name"]
    }
}

class ChatMessages: Mappable {
    
    var id : String?
    var chatId: String?
    var date : Int64?
    var dateStr : String?
    var receiverId : String?
    var myMessage : Bool?
    var senderId : PlayerLoginData?
    var senderId2 : String?
    var text : String?
    var msgId : String?
    var isRead : Bool?
    var lastMessage : String?
    var unreadCount : Int?
    var gameId : GameId?
    var gropGameId : String?
    var isWithdrawn : Bool?
    var expiryTime: Int64 = 0
    var type: MessageType = .text
    var info: InfoMessage?
    var isExpired : Bool = false
    var isTimer : Bool = false
    var timeLeft: Int = 0
    var playData: String? //name of user
    var mediaMsg: InfoMessage?
    var messageId: String?
    var languageMsg: InfoMessage?
    var isAllowedParticipants:Bool?
    var isCreator:Bool?
    
    required init?( map: Map){
    }
    
    func mapping(map: Map){
        
        isCreator <- map["isCreator"]
        isAllowedParticipants <- map["isAllowedParticipants"]
        msgId <- map["msgId"]
        id <- map["_id"]
        chatId <- map["chatId"]
        date <- map["date"]
        dateStr <- map["date"]
        receiverId <- map["receiverId"]
        myMessage <- map["myMessage"]
        senderId <- map["senderId"]
        senderId2 <- map["senderId"]
        text <- map["text"]
        isRead <- map["isRead"]
        lastMessage <- map["lastMessage"]
        unreadCount <- map["unreadCount"]
        gameId <- map["gameId"]
        gropGameId <- map["gameId"]
        isWithdrawn <- map["isWithdrawn"]
        expiryTime <- map["expiryTime"]
        info <- map["info"]
        isExpired <- map["gameId.isExpired"]
        isTimer <- map["gameId.isTimer"]
        playData <- map["playData"]
        mediaMsg <- map["languageMsg"]
        messageId <- map["messageId"]
        languageMsg <- map["languageMsg"]
        
        var msgType: String?
        msgType <- map["type"]
        if let msgType = msgType {
            type = MessageType(rawValue: msgType) ?? .text
        }
        
        if date == nil {
            date = Int64(/dateStr)
        }
        
        if msgId == nil {
            msgId = id
        }
        
        var secondsLeft: Int = 0
        secondsLeft <- map["gameId.timeLeft"]
        timeLeft = CLong(secondsLeft)/1000
    }
}


///For Chat LIst
class GetIndividualChatModel: Mappable {
    
    var message: String?
    var data: [ChatMessages]?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping (map: Map) {
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class GameId: Mappable {
    
    var id : String?
    var coverPic : ProfilePicUrl?
    var title : String?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    
    required init?( map: Map){
    }
    
    func mapping(map: Map){
        
        id <- map["_id"]
        coverPic <- map["coverPic"]
        title <- map["title"]
        gender <- map["gender"]
    }
}

class InfoMessage: Mappable {
    
    var en: String?
    var ar: String?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        en <- map["en"]
        ar <- map["ar"]
    }
}
