
// Sonu

import Foundation
import ObjectMapper

class AchievedPointsModel : Mappable {
	var data : AchievedPoints?
	var statusCode : Int?
	var message : String?

    required init?(map: Map) {

	}

	func mapping(map: Map) {

		data <- map["data"]
		statusCode <- map["statusCode"]
		message <- map["message"]
	}

}

class AchievedPoints : Mappable {
    var count : Int?
    var points : Int?
    var achievements : [PointAchievements]?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        count <- map["count"]
        points <- map["points"]
        achievements <- map["achievements"]
    }

}

class AchievementId : Mappable {
    var _id : String?
    var description : String?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        _id <- map["_id"]
        description <- map["description"]
    }

}

class PointAchievements : Mappable {
    var _id : String?
    var points : Int?
    var achievementId : AchievementId?
    var createdOn : String?

    required init?(map: Map) {

    }

    func mapping(map: Map) {

        _id <- map["_id"]
        points <- map["points"]
        achievementId <- map["achievementId"]
        createdOn <- map["createdOn"]
    }

}
