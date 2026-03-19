/* 
Copyright (c) 2019 Swift Models Generated from JSON powered by http://www.json4swift.com

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

For support, please feel free to contact me at https://www.linkedin.com/in/syedabsar

*/

import Foundation
import ObjectMapper

struct Players : Mappable {
    
    var profilePicURL : ProfilePicURL?
    var position : Position?
    var userName : String?
    var fullName : String?
    var avgRating : String?
    var liveAvgRating : String?
    var _id : String?
    
    
	var playerId : PlayerId?
	var x : Int?
	var y : Int?
    var gender:String?
    var isFemale:Bool{
        return gender == "female"
    }
    var shield:Int?
    var frame:String?

	init?(map: Map) {

	}

	mutating func mapping(map: Map) {
        gender <- map["gender"]
        shield <- map["shield"]
        frame <- map["frame"]

        profilePicURL <- map["profilePicURL"]
        position <- map["position"]
        userName <- map["userName"]
        fullName <- map["fullName"]
        avgRating <- map["avgRating"]
        liveAvgRating <- map["liveAvgRating"]
        _id <- map["_id"]
        
		playerId <- map["playerId"]
		x <- map["x"]
		y <- map["y"]
	}

}


struct PlayerSave : Mappable {
    var playerId : String?
    var x : Int?
    var y : Int?
    
    init(playerId: String, x: Int, y: Int) {
        self.playerId = playerId
        self.x = x
        self.y = y
    }
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        
        playerId <- map["playerId"]
        x <- map["x"]
        y <- map["y"]
    }
    
}
