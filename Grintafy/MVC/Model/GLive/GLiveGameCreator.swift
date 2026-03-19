/* 
Copyright (c) 2019 Swift Models Generated from JSON powered by http://www.json4swift.com

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

For support, please feel free to contact me at https://www.linkedin.com/in/syedabsar

*/

import Foundation
import ObjectMapper

class GLiveGameCreator: Mappable {
	var isOnline : Bool?
	var lastSeen : Int?
	var mobileNo : String?
	var profilePicURL : ProfilePicURL?
	var countryCode : String?
	var _id : String?
	var fullName : String?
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

		isOnline <- map["isOnline"]
		lastSeen <- map["lastSeen"]
		mobileNo <- map["mobileNo"]
		profilePicURL <- map["profilePicURL"]
		countryCode <- map["countryCode"]
		_id <- map["_id"]
		fullName <- map["fullName"]
	}

}
