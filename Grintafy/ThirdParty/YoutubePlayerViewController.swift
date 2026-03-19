//
//  YoutubePlayerViewController.swift
//  Grintafy
//
//  Created by admin on 24/06/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import AVKit

class YoutubePlayerViewController: UIViewController {

    @IBOutlet weak var playerView: YoutubePlayerView!
    
    var id:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.post(name: Notification.Name("StopVideo"),object:nil)

        let playerVars: [String: Any] = [
            "controls": 1,
            "modestbranding": 1,
            "playsinline": 0,
            "origin": "https://youtube.com",
            "autoplay":1,
            "showinfo":0
        ]
        playerView.delegate = self
        playerView.loadWithVideoId(/id, with: playerVars)
        playerView.backgroundColor = UIColor.black
    }
}

extension YoutubePlayerViewController: YoutubePlayerViewDelegate {
    func playerViewDidBecomeReady(_ playerView: YoutubePlayerView) {
        print("Ready")
        playerView.fetchPlayerState { (state) in
            print("Fetch Player State: \(state)")
        }
    }
    
    func playerView(_ playerView: YoutubePlayerView, didChangedToState state: YoutubePlayerState) {
        print("Changed to state: \(state)")
//        if (state == "paused")
        
        if (!(/ez.topMostVC?.debugDescription.contains("AVFullScreenViewController")) && state == .paused) {
            
            self.dismiss(animated: true, completion: nil)
            
        }
        
        
    }
    
    func playerView(_ playerView: YoutubePlayerView, didChangeToQuality quality: YoutubePlaybackQuality) {
        print("Changed to quality: \(quality)")
    }
    
    func playerView(_ playerView: YoutubePlayerView, receivedError error: Error) {
        print("Error: \(error)")
    }
    
    func playerView(_ playerView: YoutubePlayerView, didPlayTime time: Float) {
        print("Play time: \(time)")
    }
    
    func playerViewPreferredInitialLoadingView(_ playerView: YoutubePlayerView) -> UIView? {
        let view = UIView()
        view.backgroundColor = .black
        return view
    }
}

