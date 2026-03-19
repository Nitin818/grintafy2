//
//  LiveComment.swift
//  Grintafy
//
//  Created by Apple on 29/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class LiveComment: Mappable {
    var gameId: String?
    var fieldId: String?
    var senderId: String?
    var text: String?
    var date: UnixTime? //in milliseconds
    var commentId: String?
    var fullName: String?
    var profilePicURL: ProfilePicUrl?
    
    var isMyMessage: Bool = false
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    init(senderId: String?, gameId: String?, fieldId: String?, commentText: String?, sendMsgTime: String?, profilePicURL: ProfilePicUrl?, fullName: String?) {
        self.senderId = senderId
        self.gameId = gameId
        self.fieldId = fieldId
        self.text = commentText
        self.date = Int(/sendMsgTime)
        self.profilePicURL = profilePicURL
        self.fullName = fullName
    }
    
    init(data: [String : Any]) {
        self.senderId = data["senderId"] as? String
        self.gameId = data["gameId"] as? String
        self.fieldId = data["fieldId"] as? String
        self.text = data["text"] as? String
        self.date = data["date"] as? Int
        self.profilePicURL = Mapper<ProfilePicUrl>().map(JSON: (data["profilePicURL"] as? [String : Any] ?? [:]))
        self.fullName = data["fullName"] as? String
        self.commentId = data["commentId"] as? String
    }
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        shield <- map["shield"]
        frame <- map["frame"]

        gender <- map["gender"]
        gameId <- map["gameId"]
        fieldId <- map["fieldId"]
        senderId <- map["senderId._id"]
        text <- map["text"]
        date <- map["date"]
        commentId <- map["_id"]
        fullName <- map["senderId.fullName"]
        profilePicURL <- map["senderId.profilePicURL"]
        isMyMessage <- map["myMessage"]
    }
}

