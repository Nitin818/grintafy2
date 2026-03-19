//
//  CommentReply.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/20/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class CommentReply: Mappable {
    var repliedOn: String?
    var reply: String?
    var _id: String?
    var senderData: SenderData?
    var isDeleted: Bool = false
    var taggedUsers: [TagedUsers]?
    var replyLike: AnyObject?
    var isreply: Bool?
    var likedReplyUser: [String]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map) {
        repliedOn <- map["repliedOn"]
        reply <- map["reply"]
        _id <- map["_id"]
        senderData <- map["userId"]
        isDeleted <- map["isDeleted"]
        taggedUsers <- map["tagedUsers"]
        replyLike <- map["replyLike"]
        isreply <- map["isreply"]
        likedReplyUser <- map["likedReplyUser"]
    }
}

