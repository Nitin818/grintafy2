//
//  PlayVideoNewVC.swift
//  Grintafy
//
//  Created by admin on 06/03/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import AVKit
import AVFoundation

class PlayVideoNewVC: UIViewController {

    @IBOutlet weak var viewBg: UIView!
    
    var playVideoUrl = ""
    var playerViewController: AVPlayerViewController?
    var playVideoBool = false
    
//    deinit {
//        NotificationCenter.default.removeObserver(self)
//    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        playVideo1(from: playVideoUrl)
       // self.playVideo(identifier: playVideoUrl)
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        //self.popVC()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        if playVideoBool == true{
            self.popVC()
        }
    }
    
    override func viewDidLayoutSubviews() {
           super.viewDidLayoutSubviews()
          // playerLayer?.frame = viewBg.bounds // Ensure it resizes correctly
       }
    
    func playVideo1(from urlString: String) {
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }

        let player = AVPlayer(url: url)
        playerViewController = AVPlayerViewController()
        playerViewController?.player = player
        //playerViewController?.delegate = self  // Set delegate
        playVideoBool = true
        // Present the player
        present(playerViewController!, animated: true) {
            player.play()
        }
    }
    
    @objc func playerDidDismiss() {
       // self.popVC()
//          DispatchQueue.main.async {
//              self.view.setNeedsLayout()
//              self.view.layoutIfNeeded()
//          }
      }


    @IBAction func backClicked(_ sender: UIButton) {
       // pauseVideo()
        self.popVC()
    }
}

//extension PlayVideoNewVC: AVPlayerViewControllerDelegate {
//    func playerViewControllerDidEndDismissalTransition(_ playerViewController: AVPlayerViewController) {
//        print("AVPlayerViewController was dismissed")
//        playerDidDismiss()
//    }
//}
