//
//  ChatLogModel.swift
//  Grintafy
//
//  Created by OSX on 10/08/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import Foundation
import ObjectMapper


class ChatSummaryModel: Mappable {
    
    var message: String?
    var data: ChatLogData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping (map: Map) {
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ChatNewRoomModel: Mappable {
    
    var message: String?
    var data: ChatRoomData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    
    func mapping (map: Map) {
        
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class ChatRoomData: Mappable {
    var rooms : ChatRoomsData?
    var notification:ChatNotificationData?
    
    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        
        rooms <- map["rooms"]
        notification <- map["notification"]
    
    }
}


class ChatRoomsData: Mappable {
    var data : [RoomData]?
    var count:Int?
    
    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        
        data <- map["data"]
        count <- map["count"]
    
    }
}

class ChatNotificationData: Mappable {
    var data : NotificationNewData?
    var count:Int?
    
    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        
        data <- map["data"]
        count <- map["count"]
    }
}

class NotificationNewData: Mappable {
   
    var _id:String?
    var timeStamp:String?
    var message: Message?
    
    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        
        _id <- map["_id"]
        timeStamp <- map["timeStamp"]
        message <- map["message"]
    }
}

class RoomData: Mappable{
    
    var chatId: GroupInfo?
    var date : Int64?
    var roomType: String?
    var isRead:Bool?
    var unreadCount:Int?
    var playData:String?
    var senderId : PlayerLoginData?
    var id:String?
    var text:String?
    var type: MessageType = .text
    var lastMessage:String?
    var dateStr : String?
    var receiverId : String?
    var myMessage : Bool?
    var senderId2 : String?
    var msgId : String?
    var gameId : GameId?
    var gropGameId : String?
    var isWithdrawn : Bool?
    var expiryTime: Int64 = 0
    var info: InfoMessage?
    var isExpired : Bool = false
    var isTimer : Bool = false
    var timeLeft: Int = 0
    var mediaMsg: InfoMessage?
    var messageId: String?
    var languageMsg: InfoMessage?
    var isAllowedParticipants:Bool?
    var isCreator:Bool?
    
    required init?(map: Map) {
    }
    
    
    func mapping (map: Map) {
        roomType <- map["roomType"]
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


class ChatIdImageData: Mappable{
    var groupName:String?
    var id:String?
    var groupImage: ProfilePicUrl?
     
    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        groupName <- map["groupName"]
        id <- map["_id"]
        groupImage <- map["groupImage"]
    }
}


class ChatLogData: Mappable {
    
    var chatEnabled:Bool? = true
    var basicTryout:Bool?
    var heBlock : Bool?
    var iBlock : Bool?
    var messages : [ChatMessage]?
    
    var isExpired : Bool = false
    var isMute : Bool = false
    var isTimer : Bool = false
    var isWithdrawn : Bool?
    var timeLeft : Int?
    
    var keyType : Int?
    var isCreator: Bool = false
    var isCancelled: Bool = false
    var group : GroupInfo?
    var hasLeftTheGroup: Bool = false
    var isDeleted: Bool = false
    var members: Int = 0
    var isOnline: Bool = false
    var lastSeen: String?
    var disableChat:Bool?
    var gender:String?
    var shield:Int?
    var isPlayerDeleted:Bool?
    var fullName:String?
    var _id:String?
    var profilePicURL:Profilepicurl?
    var clubAccount:Bool?
    var frame:String?
    var isFemale:Bool{
        return ^gender == "female"
    }

    required init?(map: Map) {
    }
    
    func mapping (map: Map) {
        
        chatEnabled <- map["chatEnabled"]
        basicTryout <- map["basicTryout"]
        clubAccount <- map["clubAccount"]
        profilePicURL <- map["profilePicURL"]
        fullName <- map["fullName"]
        _id <- map["_id"]
        isPlayerDeleted <- map["isDeleted"]
        shield <- map["shield"]
        frame <- map["frame"]

        gender <- map["gender"]
        disableChat <- map["disableChat"]
        
        heBlock <- map["heBlock"]
        iBlock <- map["iBlock"]
        messages <- map["messages"]
        isWithdrawn <- map["isWithdrawn"]
        isExpired <- map["isExpired"]
        isMute <- map["isMute"]
        isTimer <- map["isTimer"]
        messages <- map["messages"]
        timeLeft <- map["timeLeft"]
        keyType <- map["keyType"]
        isCreator <- map["isCreator"]
        isCancelled <- map["isCancelled"]
        group <- map["group"]
        hasLeftTheGroup <- map["hasLeft"]
        isDeleted <- map["deleted"]
        members <- map["members"]
        isOnline <- map["isOnline"]
        lastSeen <- map["lastSeen"]
    }
}
