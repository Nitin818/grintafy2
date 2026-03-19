//
//  CameraDetails.swift
//  Grintafy
//
//  Created by Apple on 24/05/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class CameraDetails: Mappable {
    var channelUrl:String?
    var channelId:Int?
    var pictures:LiveGamePictures?
    var description:String?
    var title:String?
    
    required init?(map: Map) { }
    
    func mapping(map: Map) {
        channelUrl <- map["channelUrl"]
        channelId <- map["channelId"]
        pictures <- map["pictures"]
        description <- map["description"]
        title <- map["title"]
    }
}


//class CameraDetail: NSObject, Mappable {
//    
//    var channelUrl:String?
//    var channelId:Int?
//    var pictures:LiveGamePictures?
//    var cameraDescription:String?
//    var title:String?
//    
//    required init?(map: Map) { }
//    
//    func mapping(map: Map) {
//        channelUrl <- map["channelUrl"]
//        channelId <- map["channelId"]
//        pictures <- map["pictures"]
//        cameraDescription <- map["description"]
//        title <- map["title"]
//    }
//}
