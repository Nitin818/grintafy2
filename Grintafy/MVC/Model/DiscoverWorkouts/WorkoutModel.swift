//
//  WorkoutModel.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 24/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import Foundation

class WorkoutModel:Codable{
    var categories:[Workouts]?
}
class Workouts:Codable{
    var id:String?
    var name:String?
    var nameAr:String?
    var coverImage:String?
    var workouts:[WorkoutDetail]?
}

class WorkoutDetail:Codable{
    var title:String?
    var titleAr:String?
    var videoLink:String?
    var thumbnail:String?
    var duration:String?
    var description:[String]?
    var descriptionAr:[String]?
}

