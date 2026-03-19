//
//  DummyFeddViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 21/11/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import GSPlayer

class DummyFeedViewController: UIViewController {

    @IBOutlet weak var lblMainNo: UILabel!
    @IBOutlet weak var playerView: VideoPlayerView!
    
    var url:String = ""
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }

    func playVideo(){
        playerView.play(for: URL(string: url)!)
    }
    
    func stop(){
        playerView.pause()
    }
}
