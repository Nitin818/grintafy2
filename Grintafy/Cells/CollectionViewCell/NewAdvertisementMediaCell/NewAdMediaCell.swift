//
//  FeedCollectionImagesCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 21/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import AVKit


class NewAdMediaCell: UICollectionViewCell {
    
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var iconView: UIView!
    
    @IBOutlet weak var imageViewPostPhotos : UIImageView?
    @IBOutlet weak var imgVideoIcon: UIImageView!
    
    var imgThumbUrl: String?
    var imgOrigUrl: String?
    
    @IBOutlet weak var constraintWidth: NSLayoutConstraint!{
        didSet{
            constraintWidth.constant = UIScreen.main.bounds.size.width - 32
        }
    }
    @IBOutlet weak var playerView: UIView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        NotificationCenter.default.addObserver(self, selector: #selector(stopVideoIfAny), name: Notification.Name("StopVideo"), object: nil)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageViewPostPhotos?.image = nil
        playerView.isHidden = true
        iconView.isHidden = true
       
    }
    
    func stopVideoEvents(){
        self.lblDuration.text = "0:00"
        for layer in playerView.layer.sublayers ?? []{
                       layer.removeFromSuperlayer()
               }
               imgVideoIcon.isHidden = true
                                       
               player = nil
               player?.pause()
               loader.isHidden = true
               iconView.isHidden = true
               removeAllObservers()
    }
    
    func configureCell (model : ActivityImage , isVideo : Bool ) {
      for layer in playerView.layer.sublayers ?? []{
                            layer.removeFromSuperlayer()
                    }
                    imgVideoIcon.isHidden = true
                                            
                    player = nil
                    player?.pause()
                    loader.isHidden = true
                    iconView.isHidden = true
                    removeAllObservers()
        if let imageUrlOrg = model.original , let imageThumb = model.thumbnail {
            self.imgThumbUrl = imageThumb
            self.imgOrigUrl = imageUrlOrg
            
            if  isVideo {
                imageViewPostPhotos?.loadImageWithUrl(with: URL(string: imageThumb))
                iconView.isHidden = true
                imgVideoIcon.isHidden = false
                lblDuration.isHidden = false
                playerView.isHidden = false
                playVideo(url: URL(string: ^model.original) ?? nil)
            } else {
                
                imageViewPostPhotos?.image = nil
//                imageViewPostPhotos?.image = UIImage(named: "dummy")
                imageViewPostPhotos?.contentMode = .scaleAspectFit//.scaleAspectFill
                imageViewPostPhotos?.loadImageWithUrl(with: URL(string: imageUrlOrg))
       
                iconView.isHidden = true
                imgVideoIcon.isHidden = true
                lblDuration.isHidden = true
                
            }
        } else {
            imgVideoIcon.isHidden = true
            imageViewPostPhotos?.image = nil
        }
    }
    
    var player:AVPlayer?
    func playVideo(url:URL?){
            guard let url = url else { return }
            if player == nil{
                loader.isHidden = false
                loader.startAnimating()
                player = AVPlayer(url: url)
                let playerLayer = AVPlayerLayer(player: player)
                playerLayer.videoGravity = .resizeAspectFill
            //    playerLayer.contentsGravity = .resizeAspectFill
                       playerLayer.frame = self.playerView.frame
                       self.playerView.layer.addSublayer(playerLayer)
                imgVideoIcon.isHidden = true
                setupAVPlayer()
            }else{
                if player?.isPlaying ?? false{
                    stopVideo()
                }else{
                    resumeVideo()
                }
            }
        }
    
        @objc func stopVideoIfAny(){
            self.lblDuration.text = "0:00"
          for layer in playerView.layer.sublayers ?? []{
                     layer.removeFromSuperlayer()
                 }
          imgVideoIcon.isHidden = true
          player = nil
          loader.isHidden = true
          iconView.isHidden = true
          removeAllObservers()
        }

        func stopVideo(){
            if player != nil{
                imgVideoIcon.isHidden = false
                iconView.isHidden = false
                player?.pause()
            }
        }
        
        func resumeVideo(){
            imgVideoIcon.isHidden = true
            player?.play()
        }

        @objc func playerDidFinishPlaying(note: NSNotification){
            if player != nil{
                player?.seek(to: CMTime.zero)
                player?.play()
                player?.pause()
                
                iconView.isHidden = false
                imgVideoIcon.isHidden = false
            
            }
        }
    
    private func removeAllObservers(){
        player?.removeObserver(self, forKeyPath: "status")
        player?.removeObserver(self, forKeyPath: "timeControlStatus")
        player?.removeObserver(self, forKeyPath: "rate")
        player?.removeTimeObserver(self)
    }
        
        private func setupAVPlayer() {
            player?.addObserver(self, forKeyPath: "status", options: [.old, .new], context: nil)
            NotificationCenter.default.addObserver(self, selector:#selector(self.playerDidFinishPlaying(note:)),name: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: player?.currentItem)
            
            if #available(iOS 10.0, *) {
                player?.addObserver(self, forKeyPath: "timeControlStatus", options: [.old, .new], context: nil)
            } else {
                player?.addObserver(self, forKeyPath: "rate", options: [.old, .new], context: nil)
            }
            self.player?.addPeriodicTimeObserver(forInterval: CMTimeMakeWithSeconds(1, preferredTimescale: 1), queue: DispatchQueue.main, using: { (time) in
            guard let player = self.player else { return }
            if player.currentItem?.status == .readyToPlay {
                let currentTime = CMTimeGetSeconds(self.player!.currentTime())

                let secs = Int(currentTime)
                self.lblDuration.text = NSString(format: "%02d:%02d", secs/60, secs%60) as String//"\(secs/60):\(secs%60)"

            }})
        }

        override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
            guard let avPlayer = player else { return }
            if object as AnyObject? === avPlayer {
                if keyPath == "status" {
                    if avPlayer.status == .readyToPlay {
                        loader.isHidden = true
                        loader.stopAnimating()
                        avPlayer.play()
                    }
                } else if keyPath == "timeControlStatus" {
    //                if #available(iOS 10.0, *) {
    //                    if avPlayer.timeControlStatus == .playing {
    //                        videoCell?.muteButton.isHidden = false
    //                    } else {
    //                        videoCell?.muteButton.isHidden = true
    //                    }
    //                }
                } else if keyPath == "rate" {
    //                if avPlayer.rate > 0 {
    //                    videoCell?.muteButton.isHidden = false
    //                } else {
    //                    videoCell?.muteButton.isHidden = true
    //                }
                }
            }
        }
}
