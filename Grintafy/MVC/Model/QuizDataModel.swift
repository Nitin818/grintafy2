//
//  QuizDataModel.swift
//  Grintafy
//
//  Created by Balkaran singh on 29/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class QuizDataModel:Mappable{
    
    var data:QuizModel?
    var message:String?
    var statusCode:Int?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        data <- map["data"]
        message <- map["message"]
        statusCode <- map["statusCode"]
    }
    
}


class QuizModel:Mappable{
    
    var correct:[QuizCorrectIncorrectModel]?
    var incorrect:[QuizCorrectIncorrectModel]?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        correct <- map["correct"]
        incorrect <- map["incorrect"]
    }
    
}

class QuizCorrectIncorrectModel:Mappable{
    
    var text:SurveyNameModel?
    var isCorrect:Bool?
    var _id: String?
   
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        text <- map["text"]
        isCorrect <- map["isCorrect"]
        _id <- map["_id"]
    }
    
}
