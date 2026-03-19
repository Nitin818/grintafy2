//
//  PopupAdCell.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 11/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import AVKit


class PopupAdCell: UICollectionViewCell {
//    @IBOutlet weak var num: UILabel!
    
    //MARK: - IBOutlets
    @IBOutlet weak var imgPlay: UIImageView!
    @IBOutlet weak var imgAd: AnimatableImageView!
    @IBOutlet weak var playerView: UIView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    
    var imgThumbUrl: String?
    var imgOrigUrl: String?
    
    @IBOutlet weak var cHeight: NSLayoutConstraint!
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var cWidth: NSLayoutConstraint!{
        didSet{
            cWidth.constant = UIScreen.main.bounds.size.width - 20
        }
    }
    @IBOutlet weak var playIconCenterAxis: NSLayoutConstraint!
    @IBOutlet weak var iconView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        NotificationCenter.default.addObserver(self, selector: #selector(stopVideoIfAny), name: Notification.Name("StopVideo"), object: nil)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imgAd?.image = nil
        playerView.isHidden = true
        iconView.isHidden = true
    }
    
    func stopVideoEvents(){
        self.lblDuration.text = "0:00"
        for layer in playerView.layer.sublayers ?? []{
            layer.removeFromSuperlayer()
        }
        imgPlay.isHidden = true
        player = nil
        player?.pause()
        loader.isHidden = true
        imgPlay.isHidden = false
        //iconView.isHidden = false
        removeAllObservers()
    }
    
    func configureCell (model : ActivityImage , isVideo : Bool ,width:CGFloat,height:CGFloat ,index:IndexPath , mediaCount:Int) {
        for layer in playerView.layer.sublayers ?? []{
            layer.removeFromSuperlayer()
        }
        imgPlay.isHidden = true
        player = nil
        player?.pause()
        loader.isHidden = true
        //iconView.isHidden = true
        removeAllObservers()
        loader.isHidden = true
        //iconView.isHidden = true
        cHeight.constant = height
        //cWidth.constant = width
        //   playIconCenterAxis.constant = -(height/4) + 20
        
        if let imageUrlOrg = model.original , let imageThumb = model.thumbnail {
            self.imgThumbUrl = imageThumb
            self.imgOrigUrl = imageUrlOrg
            
            if isVideo {
                
                imgAd?.loadImageWithUrl(with: URL(string: imageThumb))
                imgAd.contentMode = .scaleAspectFill//^model.ratio == 0 ? .scaleAspectFit : .scaleAspectFill
                imgPlay.isHidden = false
                iconView.isHidden = false
                lblDuration.isHidden = false
                playerView.isHidden = false
                
                if L102Language.isRTL{

                    print("asldfkjsdf \(index.row)")
                    index.row == mediaCount-1 ? playVideo(url: URL(string: ^model.original) ?? nil,needAspectFit: ^model.ratio == 0) : print("idx is >0")

                }else{

                    index.row == 0 ? playVideo(url: URL(string: ^model.original) ?? nil,needAspectFit: ^model.ratio == 0) : print("idx is >0")

                }

            } else {
                imgAd?.image = nil
                imgAd?.loadImageWithUrl(with: URL(string: imageUrlOrg))
                iconView.isHidden = true
                imgPlay.isHidden = true
                lblDuration.isHidden = true
            }
        } else {
            imgPlay.isHidden = true
            imgAd?.image = nil
        }
    }
    
    var player:AVPlayer?
    
    
    ////////////////////// For testing purpose////////////////
    var counter = 0
    var timer = Timer()
    
    // called every time interval from the timer
    @objc func timerAction() {
        counter += 1
        print("\(counter)")
    }
    //////////////////////////////////////////////////////////////////////
    
    func playVideo(url:URL?,needAspectFit:Bool = false){
        
//        // uncomment to test whether play video runnig while not in active view
//        timer.invalidate() // just in case this button is tapped multiple times
//
//        // start the timer
//        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
        
        guard let url = url else { return }
        if player == nil{
            loader.isHidden = false
            loader.startAnimating()
            player = AVPlayer(url: url)
            let playerLayer = AVPlayerLayer(player: player)
//            playerLayer.contentsGravity = .resizeAspect
            playerLayer.videoGravity = needAspectFit ? .resizeAspect : .resizeAspectFill
            //    playerLayer.contentsGravity = .resizeAspectFill
            playerLayer.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width - 20, height: self.bounds.height)
//            playerLayer.frame.origin.x = 0
            
            print("playerLayer.frame \(playerLayer.frame)")
            
            self.playerView.layer.addSublayer(playerLayer)
            imgPlay.isHidden = true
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
        imgPlay.isHidden = true
        player = nil
        imgPlay.isHidden = false
        loader.isHidden = true
        //                 iconView.isHidden = false
        removeAllObservers()
    }
    
    func stopVideo(){
        if player != nil{
            imgPlay.isHidden = false
            iconView.isHidden = false
            player?.pause()
        }
    }
    
    func resumeVideo(){
        imgPlay.isHidden = true
        player?.play()
    }
    
    private func removeAllObservers(){
        player?.removeObserver(self, forKeyPath: "status")
        player?.removeObserver(self, forKeyPath: "timeControlStatus")
        player?.removeObserver(self, forKeyPath: "rate")
        player?.removeTimeObserver(self)
    }
    
    @objc func playerDidFinishPlaying(note: NSNotification){
        if player != nil{
            player?.seek(to: CMTime.zero)
            player?.play()
            player?.pause()
            imgPlay.isHidden = false
            iconView.isHidden = false
        }
    }
    
    private func setupAVPlayer() {
        player?.addObserver(self, forKeyPath: "status", options: [.old, .new], context: nil)
        NotificationCenter.default.addObserver(self, selector:#selector(self.playerDidFinishPlaying(note:)),name: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: player?.currentItem)
        
        if #available(iOS 10.0, *) {
            player?.addObserver(self, forKeyPath: "timeControlStatus", options: [.old, .new], context: nil)
        } else {
            player?.addObserver(self, forKeyPath: "rate", options: [.old, .new], context: nil)
        }
        self.player?.addPeriodicTimeObserver(forInterval: CMTimeMakeWithSeconds(1, preferredTimescale: 1), queue: DispatchQueue.main, using: { [weak self] (time) in
            guard let self = self else { return }
            guard let player = self.player else { return }
            if player.currentItem?.status == .readyToPlay {
                let currentTime = CMTimeGetSeconds(self.player!.currentTime())
                
                let secs = Int(currentTime)
                self.lblDuration.text = NSString(format: "%02d:%02d", secs/60, secs%60) as String//"\(secs/60):\(secs%60)"
                
            }
            
            
        })
        
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        guard let avPlayer = player else { return }
        if object as AnyObject? === avPlayer {
            if keyPath == "status" {
                if avPlayer.status == .readyToPlay {
                    self.imgAd.isHidden = true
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
