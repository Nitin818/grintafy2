//
//  LocationModal.swift
//  Grintafy
//
//  Created by Sierra 4 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class LocationModal: Mappable {
    
    var message: String?
    var data: [LanguageHandlerString]?
    var statusCode: Int?

    
    required init?(map: Map) {
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]

    }
}

class LanguageHandlerString : Hashable , Mappable {
    
//    static func == (lhs: LanguageHandlerString, rhs: LanguageHandlerString) -> Bool {
//        lhs._id == rhs._id
//    }
//    
//    func hash(into hasher: inout Hasher) {
//        hasher.combine(_id)
//    }
    
    static func == (lhs: LanguageHandlerString, rhs: LanguageHandlerString) -> Bool {
        return lhs._id == rhs._id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(_id ?? UUID().uuidString) // Fallback to UUID if nil
    }
    
    @objc var _id: String?
    @objc var ar:  String?
    @objc var en : String?
    @objc var es : String?
    var codeAr : String?
    var codeEn : String?
    var clubName:String?
    var emoji:String?
    var iso:String?
    var isSelected:Bool?
    var code:String?
    var fieldSize:String?
    var isSelected1: Bool = false
    
    init(clubName:String?) {
        self.clubName = clubName
    }
    
    init(ar:String?,en:String?){
        self.ar = ar
        self.en = en
    }
    
    init(en:String?){
        self.en = en
    }
    
    init(_id:String?,ar:String?,en:String?){
        self.ar = ar
        self.en = en
        self._id = _id
    }
    
    init(_id:String?,ar:String?,en:String?,emoji:String?,iso:String?){
        self.ar = ar
        self.en = en
        self._id = _id
        self.emoji = emoji
        self.iso = iso
    }
    
    init(){
        
    }

    required init?(map: Map){
    }
    func mapping(map: Map){
        fieldSize <- map["fieldsize"]
        code <- map["code"]
        _id <- map["_id"]
        en <- map["en"]
        ar <- map["ar"]
        es <- map["es"]
        codeAr <- map["codeAr"]
        codeEn <- map["codeEn"]
        clubName <- map["clubName"]
        emoji <- map["emoji"]
        if (fieldSize != "" && fieldSize != nil){
            ar = fieldSize
            en = fieldSize
        }
    }
}


