/* 
Copyright (c) 2019 Swift Models Generated from JSON powered by http://www.json4swift.com

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

For support, please feel free to contact me at https://www.linkedin.com/in/syedabsar

*/

import Foundation
import ObjectMapper

class LiveGameData: Mappable {
	var fieldMainImage : ProfilePicURL?
	var fieldName : String?
	var fieldId : String?
	var date : String?
	var price : Int?
	var title : String?
	var expiryTime : Double?
	var fieldRating : Int?
	var matchType : LanguageHandlerString?
	var fieldAddress : String?
	var enableGLive : Bool?
	var address : String?
	var dateWithTime : String?
	var time : String?
	var _id : String?
	var duration : String?
	var description : String?
	var createdBy : GLiveGameCreator?
	var fieldAvgRating : String?
    
    var daCastId:String?
    var cameraDetail:[CameraDetails]?
    var selfLike:Bool = false
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

    required init?(map: Map) {
	}

    func mapping(map: Map) {
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

		fieldMainImage <- map["fieldMainImage"]
		fieldName <- map["fieldName"]
		fieldId <- map["fieldId"]
		date <- map["date"]
		price <- map["price"]
		title <- map["title"]
		expiryTime <- map["expiryTime"]
		fieldRating <- map["fieldRating"]
		matchType <- map["matchType"]
		fieldAddress <- map["fieldAddress"]
		enableGLive <- map["enableGLive"]
		address <- map["address"]
		dateWithTime <- map["dateWithTime"]
		time <- map["time"]
		_id <- map["_id"]
		duration <- map["duration"]
		description <- map["description"]
		createdBy <- map["createdBy"]
		fieldAvgRating <- map["fieldAvgRating"]
        
        daCastId <- map["daCastId"]
        cameraDetail <- map["cameraDetails"]
        selfLike <- map["selfLike"]
	}
}


class LiveGamePictures: NSObject, Mappable {
    
    var thumbnail:String?
    var splashscreen:String?
    
    required init?(map: Map) { }
    
    func mapping(map: Map) {
        thumbnail <- map["thumbnail.0"]
        splashscreen <- map["splashscreen.0"]
    }
}
