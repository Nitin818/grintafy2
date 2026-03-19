//
//  AllSearchData.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/17/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class AllSearchData: Mappable {

    var fieldCount: Int?
    var fields: [Field]?
    var gameCount: Int?
    var games: [GamesListModel]?
    var camps: [CampData]?
    var campLength:Int?
    var playerCount: Int?
    var players: [UserDetails]?
    var totalCount: Int?
    var posts: [Feeds]?
    var postCount: Int?
    var allResults: [Any]?
    private var allData: [[String: Any]]?
    
    required init?(map: Map){
    }
    
    func mapping(map: Map) {
        
        campLength <- map["campLength"]
        camps <- map["camps"]
        fieldCount <- map["count"]
        fields <- map["field"]
        gameCount <- map["gameCount"]
        games <- map["game"]
        playerCount <- map["playerLength"]
        players <- map["player"]
        totalCount <- map["totalCount"]
        allData <- map["allData"]
        postCount <- map["feedLength"]
        posts <- map["feed"]
        allResults = self.transformFromJSON(allData)
    }
    
    func transformFromJSON(_ value: Any?) -> [Any]? {
        
        if let responseArray = value as? [[String: Any]] {
            
            var results = [Any]()
            
            for responseObj in responseArray {
                
                if let type = (responseObj["type"]) as? String{
                    
                    switch type{
                        
                    case "field":
                        
                        if let field =  Field(JSON: responseObj) {
                            results.append(field)
                            
                        }
                        
                    case "post","feed":
                        
                        if let post = Feeds(JSON: responseObj) {
                            results.append(post)
                        }
                        
                    case "game":
                        
                        if let game = GamesListModel(JSON: responseObj) {
                            results.append(game)
                        }
                        
                    case "player":
                        
                        if let player = UserDetails(JSON: responseObj){
                            results.append(player)
                        }
                        
                    case "camp":
                        
                        if let camp =  CampData(JSON: responseObj) {
                            results.append(camp)
                        }
                        
                    default:
                        break
                    }
                    
                }
                
//                if let player = UserDetails(JSON: responseObj) {
//                    results.append(player)
//
//                }else if let camp =  CampData(JSON: responseObj) {
//                    results.append(camp)
//
//                } else if let field =  Field(JSON: responseObj) {
//                    results.append(field)
//
//                } else if let game = GamesListModel(JSON: responseObj) {
//                    results.append(game)
//                }
//                else if let post = Feeds(JSON: responseObj) {
//                    results.append(post)
//                }
            }
            return results
        }
        return nil
    }
}
