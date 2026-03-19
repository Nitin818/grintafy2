//
//  MarketPlaceTutorialVideoViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 20/10/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import GSPlayer

class MarketPlaceTutorialVideoViewController: UIViewController {

    @IBOutlet weak var iconPlay: UIImageView!
    @IBOutlet weak var playerView: VideoPlayerView!
    
    var isPlaying = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        guard let url = URL(string: "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4") else { return }
        
        playerView.contentMode = .scaleAspectFit
        playerView.play(for: url)
        playerView.isAutoReplay = true
        playerView.addTapGesture(target: self, action: #selector(self.didTapPlayPause(sender:)))
    }
    
    @objc func didTapPlayPause(sender:UITapGestureRecognizer){

        isPlaying = !isPlaying
        
        if (isPlaying){
            
            playerView.pause(reason: .userInteraction)
            iconPlay.isHidden = false
            
        }else{
            
            playerView.resume()
            iconPlay.isHidden = true
        }
        
    }
 
    @IBAction func didTapClose(_ sender: UIButton) {
        
        self.dismiss(animated: false)
        
    }
}
