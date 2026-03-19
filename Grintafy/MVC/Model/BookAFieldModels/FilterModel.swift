//
//  FilterModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 30/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class Filtermodel: Mappable{
    
    var message: String?
    var data: FilterData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
    
}

class FilterData : Mappable{
    
    var groundtypes: [LanguageHandlerString]?
    var amenities: [LanguageHandlerString]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        groundtypes <- map["groundtypes"]
        amenities <- map["amenities"]
    }
}

class IndividualFilter {
    var filter: Int?
}

struct IndividualFilterSelected{
    static let noFilter = 0
    static let cityFilter = 1
    static let ageFilter = 2
    static let cityAgeFilter = 3
}

enum IndividualFilterText: Int {
    
    case noFilter = 0
    case cityFilter = 1
    case ageFilter = 2
    case cityAgeFilter = 3

    func tomMessage(city: String, age: String) -> String {
        switch self {
            case .noFilter:
                return "if_tom_noFilter_text".localized
            case .cityFilter:
                return "if_tom_cityFilter_first_text".localized + city + "if_tom_cityFilter_last_text".localized
            case .ageFilter:
                return "if_tom_ageFilter_first_text".localized + age + "if_tom_ageFilter_last_text".localized
            case .cityAgeFilter:
                return "if_tom_cityAgeFilter_first_text".localized + city + "if_tom_cityAgeFilter_middle_text".localized + age + "if_tom_cityAgeFilter_last_text".localized
        }
    }
    
    func towMessage(city: String, age: String) -> String {
        switch self {
            case .noFilter:
                return "if_tow_noFilter_text".localized
            case .cityFilter:
                return "if_tow_cityFilter_first_text".localized + city + "if_tow_cityFilter_last_text".localized
            case .ageFilter:
                return "if_tow_ageFilter_first_text".localized + age + "if_tow_ageFilter_last_text".localized
            case .cityAgeFilter:
                return "if_tow_cityAgeFilter_first_text".localized + city + "if_tow_cityAgeFilter_middle_text".localized + age + "if_tow_cityAgeFilter_last_text".localized
        }
    }
}
