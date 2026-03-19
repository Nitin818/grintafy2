//
//  ChallengeDetailVideoPlayerVC.swift
//  Grintafy
//
//  Created by admin on 25/07/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ChallengeDetailVideoPlayerVC: UIViewController {
    
    @IBOutlet weak var viewBG: UIView!
    
    var identifier = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //self.view.backgroundColor = .black
       // DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            //playVideo(identifier: identifier)
       // }
       
//        viewBG.addTapGesture { gesture in
//            self.dismiss(animated: true)
//        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let playerScreenshowww = UserDefaults.standard.value(forKey: "playerScreenshowww") as? Bool
        if playerScreenshowww == true{
            UserDefaults.standard.removeObject(forKey: "playerScreenshowww")
            UserDefaults.standard.synchronize()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                ez.topMostVC?.dismiss(animated: true)
            }
//            self.dismiss(animated: true)
        }else{
            playVideo(identifier: identifier)
        }
    }

}
