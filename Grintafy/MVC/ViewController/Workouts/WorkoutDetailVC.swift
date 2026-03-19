//
//  WorkoutDetailVC.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 24/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import AVKit

class WorkoutDetailVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var tblWorkouts: UITableView!{
        didSet{
            tblWorkouts.register(UINib(nibName: "ExcerciseNewCell", bundle: nil), forCellReuseIdentifier: "ExcerciseNewCell")
        }
    }
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var lblTotalWorkouts: UILabel!
    @IBOutlet weak var lblWorkoutName: UILabel!
    @IBOutlet weak var imgCover: UIImageView!
    @IBOutlet weak var btnFeatured: UIButton!
    
    var workoutData:Workouts?
    var dataSource:TableViewDataSource?
    var shouldShowFeatured = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if shouldShowFeatured{
            btnFeatured.isHidden = false
        }else{
            btnFeatured.isHidden = true
        }
        if L102Language.isRTL{
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnFeatured.setTitle("التمارين المقترحة", for: .normal)
        }
        imgCover.loadImageWithUrl(with: URL(string : ^workoutData?.coverImage), placeholderImage: nil, options: .highPriority, completed: nil)
        lblWorkoutName.text = L102Language.isRTL ? ^workoutData?.nameAr : ^workoutData?.name
        if L102Language.isRTL{
            if ^workoutData?.workouts?.count == 1{
                lblTotalWorkouts.text = "\(^workoutData?.workouts?.count)" + " تمرين"
            }else{
                lblTotalWorkouts.text = "\(^workoutData?.workouts?.count)" + " تمرين"
            }
            
        }else{
            if ^workoutData?.workouts?.count == 1{
                lblTotalWorkouts.text = "\(^workoutData?.workouts?.count)" + " Excercise"
                
            }else{
                lblTotalWorkouts.text = "\(^workoutData?.workouts?.count)" + " Excercises"
            }
        }
        
        configureTable()
    }
    
    func configureTable(){
        dataSource = TableViewDataSource(items: workoutData?.workouts, tableView: tblWorkouts, cellIdentifier: "ExcerciseNewCell", configureCellBlock: { (cell, item, indexPath) in
            guard let mCell = cell as? ExcerciseNewCell else { return }
            mCell.item = item
            mCell.reloadBlock = {
                self.tblWorkouts.reloadData()
            }
        }, aRowSelectedListener: { (index, cell) in
            self.play(identifier: ^self.workoutData?.workouts?[index.row].videoLink)
        }, willDisplayCell: {(index,cell,item) in
             guard let mCell = cell as? ExcerciseNewCell else { return }
             mCell.item = item
        }, viewforHeaderInSection: nil)
        tblWorkouts.dataSource = dataSource
        tblWorkouts.delegate = dataSource
    }
    
    @IBAction func btnActionback(_ sender: Any) {
        popVC()
    }
    
    
    func play(identifier:String){

        
        UIApplication.shared.beginIgnoringInteractionEvents()
        XCDYouTubeClient.default().getVideoWithIdentifier(identifier) { (video, error) in
            UIApplication.shared.endIgnoringInteractionEvents()
                guard error == nil else {
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^error?.localizedDescription, type: .info)

                    return
                }
                AVPlayerViewControllerManager.shared.lowQualityMode = true
                AVPlayerViewControllerManager.shared.video = video
                self.present(AVPlayerViewControllerManager.shared.controller, animated: true) {
                    AVPlayerViewControllerManager.shared.controller.player?.play()
                }
            }
    }
  

}

@objcMembers class AVPlayerViewControllerManager: NSObject {
    //MARK: - Public
    public static let shared = AVPlayerViewControllerManager()
    public var lowQualityMode = false
    public dynamic var duration: Float = 0
    
    public var video: XCDYouTubeVideo? {
        didSet {
            guard let video = video else { return }
            guard lowQualityMode == false else {
                guard let streamURL = video.streamURLs[XCDYouTubeVideoQualityHTTPLiveStreaming] ?? video.streamURLs[XCDYouTubeVideoQuality.medium360.rawValue] ?? video.streamURLs[XCDYouTubeVideoQuality.small240.rawValue] else { return }
                
                self.player = AVPlayer(url: streamURL)
                self.controller.player = self.player
                return
            }
            
            if let url = video.streamURL{
                self.player = AVPlayer(url: url)
            }
            self.controller.player = self.player
            
        }
    }

    public var player: AVPlayer? {
        didSet {
            if let playerRateObserverToken = playerRateObserverToken {
                playerRateObserverToken.invalidate()
                self.playerRateObserverToken = nil
            }
            
            self.playerRateObserverToken = player?.observe(\.rate, changeHandler: { (item, value) in
                self.updatePlaybackRateMetadata()
            })
            
            guard let video = self.video else { return }
            if let token = timeObserverToken {
                oldValue?.removeTimeObserver(token)
                timeObserverToken = nil
            }
            self.setupRemoteTransportControls()
            self.updateGeneralMetadata(video: video)
            self.updatePlaybackDuration()
        }
    }
    
    public lazy var controller: AVPlayerViewController = {
        let controller = AVPlayerViewController()
        if #available(iOS 10.0, *) {
            controller.updatesNowPlayingInfoCenter = false
        }
       
        return controller
    }()
    
    override init() {
        super.init()
        
        NotificationCenter.default.addObserver(forName: AVAudioSession.interruptionNotification, object:  AVAudioSession.sharedInstance(), queue: .main) { (notification) in
            
            guard let userInfo = notification.userInfo,
                let typeValue = userInfo[AVAudioSessionInterruptionTypeKey] as? UInt,
                let type = AVAudioSession.InterruptionType(rawValue: typeValue) else {
                    return
            }
            
            if type == .began {
                self.player?.pause()
            } else if type == .ended {
                guard ((try? AVAudioSession.sharedInstance().setActive(true)) != nil) else { return }
                guard let optionsValue = userInfo[AVAudioSessionInterruptionOptionKey] as? UInt else { return }
                let options = AVAudioSession.InterruptionOptions(rawValue: optionsValue)
                guard options.contains(.shouldResume) else { return }
                self.player?.play()
            }
        }
    }
    
    public func disconnectPlayer() {
        self.controller.player = nil
    }
    
    public func reconnectPlayer(rootViewController: UIViewController) {
        let viewController = rootViewController.topMostViewController()
        guard let playerViewController = viewController as? AVPlayerViewController else {
            if rootViewController is UINavigationController {
                guard let vc = (rootViewController as! UINavigationController).visibleViewController else { return }
                for childVC in vc.children  {
                    guard let playerViewController = childVC as? AVPlayerViewController else { continue }
                    playerViewController.player = self.player
                    break
                }
            }
            return
        }
        playerViewController.player = self.player
    }
    
    //MARK: Private
    
    fileprivate var playerRateObserverToken: NSKeyValueObservation?
    fileprivate var timeObserverToken: Any?
    fileprivate let nowPlayingInfoCenter = MPNowPlayingInfoCenter.default()
    
    fileprivate func setupRemoteTransportControls() {
        let commandCenter = MPRemoteCommandCenter.shared()
        commandCenter.playCommand.addTarget { [unowned self] event in
            if self.player?.rate == 0.0 {
                self.player?.play()
                return .success
            }
            return .commandFailed
        }

        commandCenter.pauseCommand.addTarget { event in
            if self.player?.rate == 1.0 {
                self.player?.pause()
                return .success
            }
            return .commandFailed
        }
    }
    
    fileprivate func updateGeneralMetadata(video: XCDYouTubeVideo) {
        guard player?.currentItem != nil else {
            nowPlayingInfoCenter.nowPlayingInfo = nil
            return
        }
        
        var nowPlayingInfo = nowPlayingInfoCenter.nowPlayingInfo ?? [String: Any]()
        let title = video.title
        
        if let thumbnailURL = video.thumbnailURL {
            URLSession.shared.dataTask(with: thumbnailURL) { (data, _, error) in
                guard error == nil else { return }
                guard data != nil else { return }
                guard let image = UIImage(data: data!) else { return }
                
                let artwork = MPMediaItemArtwork(image: image)
                nowPlayingInfo[MPMediaItemPropertyArtwork] = artwork
                self.nowPlayingInfoCenter.nowPlayingInfo = nowPlayingInfo
            }.resume()
        }
        
        nowPlayingInfo[MPMediaItemPropertyTitle] = title
        nowPlayingInfoCenter.nowPlayingInfo = nowPlayingInfo
    }
    
    fileprivate func updatePlaybackDuration() {
        let interval = CMTime(seconds: 1.0, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
        
        timeObserverToken = self.player?.addPeriodicTimeObserver(forInterval: interval, queue: .main, using: {  [weak self] (time) in
            guard let player = self?.player else { return }
            guard player.currentItem != nil else { return }
            
            var nowPlayingInfo = self!.nowPlayingInfoCenter.nowPlayingInfo ?? [String: Any]()
            self!.duration = Float(CMTimeGetSeconds(player.currentItem!.duration))
            nowPlayingInfo[MPMediaItemPropertyPlaybackDuration] = self!.duration
            nowPlayingInfo[MPNowPlayingInfoPropertyElapsedPlaybackTime] = CMTimeGetSeconds(player.currentItem!.currentTime())
            self!.nowPlayingInfoCenter.nowPlayingInfo = nowPlayingInfo
        })
    }
    
    fileprivate func updatePlaybackRateMetadata() {
        guard player?.currentItem != nil else {
            duration = 0
            nowPlayingInfoCenter.nowPlayingInfo = nil
            return
        }
        
        var nowPlayingInfo = nowPlayingInfoCenter.nowPlayingInfo ?? [String: Any]()
        nowPlayingInfo[MPNowPlayingInfoPropertyPlaybackRate] = player!.rate
        nowPlayingInfo[MPNowPlayingInfoPropertyDefaultPlaybackRate] = player!.rate
    }
}
