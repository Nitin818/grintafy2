//
//  WorkoutPlayer.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 25/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class WorkoutPlayer: UIViewController {
    
    
   
    
    var videoId:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let id = videoId else { return}
        
        
    }
    


    @IBAction func btnActionBack(_ sender: Any) {
       
        self.dismiss(animated: true, completion: nil)
    }
    
}
