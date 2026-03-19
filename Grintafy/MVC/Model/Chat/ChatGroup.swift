//
//  ChatGroup.swift
//  Grintafy
//
//  Created by sandeep on 19/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class ChatGroup: Mappable {
    var _id : String?
    var lastMessage : String?
    var date : Int64 = 0
    var unreadCount : Int = 0
    var isRead : Bool = false
    var isCreator : Bool = false
    var groupName : String?
    var disableChat : Bool?
    var creator : GroupMember?
    var lastMsg: InfoMessage?
    var groupImage: ProfilePicURL?
    var type: MessageType = .text
    var chatId: GroupInfo? //used in chat list 
    var playData: String? //name of user
    var info: InfoMessage?
    var mediaMsg: InfoMessage?
    var isSelected: Bool = false
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    var isAllowedParticipants:Bool?

    required init?( map: Map) {
    }
    
    func mapping(map: Map) {
        
        isAllowedParticipants <- map["isAllowedParticipants"]
        
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        _id <- map["_id"]
        date <- map["date"]
        isRead <- map["isRead"]
        lastMessage <- map["lastMessage"]
        unreadCount <- map["unreadCount"]
        groupName <- map["groupName"]
        disableChat <- map["disableChat"]
        creator <- map["creator"]
        groupImage <- map["groupImage"]
        chatId <- map["chatId"]
        playData <- map["playData"]
        info <- map["info"]
        lastMsg <- map["lastMsg"]
        mediaMsg <- map["languageMsg"]
        
        var value: Bool?
        value <- map["isCreator"]
        if let value = value {
            isCreator = value
        } else {
            isCreator = creator?._id == UserSingleton.shared.loggedInUser?.data?._id
        }
        
        var msgType: String?
        msgType <- map["type"]
        if let msgType = msgType {
            type = MessageType(rawValue: msgType) ?? .text
        }
    }
}

class GroupCreator: Mappable {
    var profilePicURL: Profilepicurl?
    var _id: String?
    var fullName: String?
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

        profilePicURL <- map["profilePicURL"]
        _id <- map["_id"]
        fullName <- map["fullName"]
    }
}

