//
//  MapClusteringModel.swift
//  Grintafy
//
//  Created by Aseem 14 on 01/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import GoogleMaps
import GooglePlaces

class MapClusteringModel: NSObject , GMUClusterItem {
    
    var view: UIView!
    var icon: UIImage!
    var position: CLLocationCoordinate2D
    
    init(position: CLLocationCoordinate2D, icon: UIImage , view : UIView) {
        self.position = position
        self.icon = icon
        self.view = view
    }
}
