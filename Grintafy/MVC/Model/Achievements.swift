
// Sonu


import Foundation
import ObjectMapper


class AchievementsDataModel : Mappable {
    var statusCode : Int?
    var message : String?
    var data : AchievementsData?

    required init?(map: Map) {
    }

    func mapping(map: Map) {

        statusCode <- map["statusCode"]
        message <- map["message"]
        data <- map["data"]
    }

}

class AchievementsData : Mappable {
    var tasks : AchievementTasks?
    var xp : AchievementXp?
    var journey : [AchievementJourney]?
    var categories : [AchievementCategories]?
    var gameForRate:String?
    var gameForScoreCard:String?
    var gameForInvite:String?
    var gameForVote:String?
    
    required init?(map: Map) {
    }

    func mapping(map: Map) {

        gameForRate <- map["gameForRate"]
        gameForScoreCard <- map["gameForScoreCard"]
        gameForInvite <- map["gameForInvite"]
        gameForVote <- map["gameForVote"]
        tasks <- map["tasks"]
        xp <- map["xp"]
        journey <- map["journey"]
        categories <- map["categories"]
    }
    
    func compareData(data:AchievementsData)-> Bool{
        
        if (data.tasks?.achieved != ^tasks?.achieved){
            return true
        }
        
        if (data.tasks?.total != ^tasks?.total){
            return true
        }
        
        if (data.xp?.total != ^xp?.total){
            return true
        }
        
        if (data.xp?.achieved != ^xp?.achieved){
            return true
        }
        
        
        var isAnythingChange = false
        
        for item in categories ?? []{
            
            if let comObj = data.categories?.first(where: {$0.title == item.title}){
                
                if (item.compareObjects(data: comObj)){
                    
                    isAnythingChange = true
                    break
                }
            }
            
        }
        
        if (isAnythingChange){
            return true
        }
                
        for item in journey ?? []{
            
            if let comObj = data.journey?.first(where: {$0._id == item._id}){
                
                if (item.compareObjects(data: comObj)){
                    
                    isAnythingChange = true
                    break
                }
            }
            
        }
        
        return isAnythingChange
        
        
    }
    
    

}

class AchievementTasks : Mappable {
    var total : Int?
    var achieved : Int?

    required init?(map: Map) {
    }

    func mapping(map: Map) {

        total <- map["total"]
        achieved <- map["achieved"]
    }

}

class AchievementXp : Mappable {
    var total : Int?
    var achieved : Int?

    required init?(map: Map) {
    }

    func mapping(map: Map) {

        total <- map["total"]
        achieved <- map["achieved"]
    }

}

class AchievementJourney : Mappable {
    
    var _id : String?
    var title : String?
    var logo : String?
    var target : Int?
    var achieved : Bool?
    var infoLogo : String?
    
    required init?(map: Map) {

    }
    
    init() {
        
    }

    func mapping(map: Map) {

        _id <- map["_id"]
        title <- map["title"]
        logo <- map["logo"]
        target <- map["target"]
        achieved <- map["achieved"]
        infoLogo <- map["infoLogo"]

    }
    
    func compareObjects(data:AchievementJourney)-> Bool{
        
        if (data.title != title){
            return true
        }
        
        if (data._id != _id){
            return true
        }
        
        if (data.logo != logo){
            return true
        }
        
        if (data.target != target){
            return true
        }
        
        if (data.achieved != achieved){
            return true
        }
        
        return false
        
    }

}

class AchievementCategories : Mappable {
    var title : String?
    var info : String?
    var xp : AchievementXp?
    var subCategory : [AchievementSubCategory]?

    required init?(map: Map) {

    }

    func mapping(map: Map) {
        info <- map["info"]
        title <- map["title"]
        xp <- map["xp"]
        subCategory <- map["subCategory"]
    }
    
    func compareObjects(data:AchievementCategories)-> Bool{
        
        if (data.title != title){
            return true
        }
        
        if (data.info != info){
            return true
        }
        
        if (^data.xp?.achieved != xp?.achieved){
            return true
        }
        
        if (^data.xp?.total != xp?.total){
            return true
        }
        
        var isAnythingChange = false
        
        for item in subCategory ?? []{
            
            if let comObj = data.subCategory?.first(where: {$0.title == item.title}){
                
                if (item.compareObjects(data: comObj)){
                    
                    isAnythingChange = true
                    break
                }
            }
            
        }
        
        return isAnythingChange
                
    }

}

class AchievementSubCategory : Mappable {
    
    var title : String?
    var achievements : [Achievements]?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        title <- map["title"]
        achievements <- map["achievements"]
    }
    
    
    func compareObjects(data:AchievementSubCategory)-> Bool{

        var isAnythingChange = false
        
        for item in achievements ?? []{
            
            if let comObj = data.achievements?.first(where: {$0._id == item._id}){
                
                if (item.compareObjects(data: comObj)){
                    
                    isAnythingChange = true
                    break
                }
            }
            
        }
        
        return isAnythingChange

    }
}

class Achievements: Mappable{
    
    var _id : String?
    var title : String?
    var description : String?
    var category : String?
    var logo : String?
    var type : String?
    var points : Int?
    var subCategory : String?
    var achieved : Int?
    var percent : Int?
    var xp : AchievementXp?
    var target : Int?
    
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        _id <- map["_id"]
        title <- map["title"]
        description <- map["description"]
        category <- map["category"]
        logo <- map["logo"]
        type <- map["type"]
        points <- map["points"]
        subCategory <- map["subCategory"]
        achieved <- map["achieved"]
        percent <- map["percent"]
        xp <- map["xp"]
        target <- map["target"]
    }
    
    func compareObjects(data:Achievements)-> Bool{

        if (data.title != title){
            return true
        }

        if (data.points != points){
            return true
        }
        
        if (data.achieved != achieved){
            return true
        }
        
        if (data.percent != percent){
            return true
        }
        
        if (data.target != target){
            return true
        }
        
        if (^data.xp?.achieved != xp?.achieved){
            return true
        }

        if (^data.xp?.total != xp?.total){
            return true
        }


        return false

    }
    
}
