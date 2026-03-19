//
//  VideoTrimVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 15/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import VideoTrim
import Photos
import MobileCoreServices
import EZSwiftExtensions

class VideoTrimVc: UIViewController {
    
    // MARK: - Outlets
    
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var buttonSave: UIButton!
    @IBOutlet weak var viewVideoTrim: UIView!
    @IBOutlet weak var viewPlayerContainer: UIView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var buttonPlay: UIButton!
    
    // MARK: - Properties
    var selectedAsset: PHAsset?
    var isFromCamera = false
    private var timer: Timer?
    var selectedAVAsset: AVAsset?
    var selectedUrl: URL?
    var cropDelegate: VideoCropDelegate?
    private var startTime: CMTime = .zero
    private var endTime: CMTime = .zero
    private var durationTime: CMTime = .zero
    
    private let playerLayer: AVPlayerLayer = {
        return AVPlayerLayer()
    }()

    private var player: AVPlayer? {
        return self.playerLayer.player
    }

    private var isPlaying: Bool {
        guard let player = self.player else { return false }
        return player.rate != 0 && player.error == nil
    }

    private var url: URL? {
        didSet {
            if let url = self.url {
                self.playerLayer.player = AVPlayer(url: url)
                self.playerLayer.frame = self.viewPlayerContainer.bounds
                
            }
        }
    }

    private var asset: AVAsset? {
        didSet {
            if let asset = self.asset {
                self.playerLayer.player = AVPlayer(playerItem: AVPlayerItem(asset: asset))
                self.playerLayer.frame = self.viewPlayerContainer.bounds
                
            }
        }
    }

    private let videoTrim: VideoTrim = {
        let videoTrim = VideoTrim()
     //   videoTrim.trimReaminWidth = 10
      //  videoTrim.translatesAutoresizingMaskIntoConstraints = false
        if L102Language.isRTL{
            videoTrim.semanticContentAttribute = .forceRightToLeft
        }
        return videoTrim
    }()

    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
        let options: PHVideoRequestOptions = PHVideoRequestOptions()
        options.version = .original
        if !isFromCamera, let asset = selectedAsset {
            PHImageManager.default().requestAVAsset(forVideo: asset, options: options, resultHandler: { (asset, audioMix, info) in
                DispatchQueue.main.async {
                    if let urlAsset = asset as? AVURLAsset {
                        self.url = urlAsset.url
                        self.selectedAVAsset = AVAsset(url: urlAsset.url)
                        self.videoTrim.asset = AVAsset(url: urlAsset.url)
                        self.updateTrimTime()
                    } else if let asset = asset {
                        self.asset = asset
                        self.selectedAVAsset = asset
                        self.videoTrim.asset = asset
                        self.updateTrimTime()
                    }
                }
            })
        } else {
            if let url = selectedUrl {
                self.url = url
                self.selectedAVAsset = AVAsset(url:url)
                self.videoTrim.asset = AVAsset(url: url)
                self.updateTrimTime()
            }
        }
    }
    
    deinit {
        playerLayer.player = nil
        timer?.invalidate()
    }
    
}

// MARK: - Action
extension VideoTrimVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionPlay(_ sender: UIButton) {
        if self.isPlaying {
            self.pause()
        } else {
            self.play()
        }
    }
    
    @IBAction func actionSave(_ sender: UIButton) {
        self.pause()
        cropVideo()
    }
    
    @objc private func timerAction(_ sender: Timer) {
        self.videoTrim.currentTime = self.player?.currentTime()
        if let player = self.player {
            let current = player.currentTime()
            let currentTime = CGFloat(current.value) / CGFloat(current.timescale)
            let endTime = CGFloat(self.endTime.value) / CGFloat(self.endTime.timescale)
            if currentTime >= endTime {
                sender.invalidate()
                self.pause()
                self.player?.seek(to: self.startTime, completionHandler: { (_) in
                    self.videoTrim.currentTime = self.player?.currentTime()
                })
            }
        }
    }
    
}


// MARK: - Custom Methods
extension VideoTrimVc {
    
    func initialSetup() {
        viewVideoTrim.addSubview(videoTrim)
        videoTrim.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            videoTrim.leadingAnchor.constraint(equalTo: viewVideoTrim.leadingAnchor),
            videoTrim.trailingAnchor.constraint(equalTo: viewVideoTrim.trailingAnchor),
            videoTrim.topAnchor.constraint(equalTo: viewVideoTrim.topAnchor),
            videoTrim.bottomAnchor.constraint(equalTo: viewVideoTrim.bottomAnchor)
        ])
        
        
        self.view.addConstraints([
            NSLayoutConstraint(item: self.videoTrim, attribute: .top, relatedBy: .equal, toItem: self.viewVideoTrim, attribute: .top, multiplier: 1, constant: 0),
            NSLayoutConstraint(item: self.videoTrim, attribute: .leading, relatedBy: .equal, toItem: self.viewVideoTrim, attribute: .leading, multiplier: 1, constant: 0),
            NSLayoutConstraint(item: self.videoTrim, attribute: .trailing, relatedBy: .equal, toItem: self.viewVideoTrim, attribute: .trailing, multiplier: 1, constant: 5),
            NSLayoutConstraint(item: self.videoTrim, attribute: .bottom, relatedBy: .equal, toItem: self.viewVideoTrim, attribute: .bottom, multiplier: 1, constant: 0),
        ])
        
        self.videoTrim.delegate = self
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.viewPlayerContainer.layer.addSublayer(self.playerLayer)
            self.playerLayer.frame = self.viewPlayerContainer.bounds
        }
        self.videoTrim.trimLineViewColor = UIColor.colorLightGreen.cgColor
        self.videoTrim.frameHeight = 48
        self.videoTrim.leadingMargin = 10
        self.videoTrim.trailingMargin = 10
        self.videoTrim.backgroundColor = .clear
        
        if L102Language.isRTL {
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        labelHeaderTitle?.text = "Trim Video".localized
        buttonSave?.setTitle("ContinueSave".localized, for: .normal)
    }
    
    private func play() {
        guard let player = self.playerLayer.player else { return }
        player.play()
        self.timer = Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(self.timerAction(_:)), userInfo: nil, repeats: true)
        self.videoTrim.currentTime = self.player?.currentTime()
        self.buttonPlay.isSelected = true
    }

    private func pause() {
        guard let player = self.playerLayer.player else { return }
        player.pause()
        self.timer?.invalidate()
        self.timer = nil
        self.buttonPlay.isSelected = false
    }

    private func updateTrimTime() {
        self.startTime = self.videoTrim.startTime
        self.endTime = self.videoTrim.endTime
        self.durationTime = self.videoTrim.durationTime
    }
    
    func checkDurationValidation(duration:Double) -> Bool {
        let durationTime = duration
        if (durationTime > Constants.videoDurationAllowed) {
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than 2 mins".localized, type: .info)
            
            return false
        }
        
        if durationTime > Constants.basicUserVideoDurationAllowed && (^UserSingleton.shared.menuModal?.gplus?.grintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && UserSingleton.shared.isGrintafyPlusAvail{
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.video
            ez.topMostVC?.present(vc, animated: false)
            
            return false
        }
        return true
    }
    
    func cropVideo() {
//        DispatchQueue.main.async {
            
//        }
        
        let manager = FileManager.default
        guard let documentDirectory = try? manager.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: true) else {return}
        let mediaType = "mp4"
        if mediaType == kUTTypeMovie as String || mediaType == "mp4" as String {
            guard let asset = selectedAVAsset else {return}
            let length = Float(asset.duration.value) / Float(asset.duration.timescale)
            print("video length: \(length) seconds")
            
//            let start = statTime
//            let end = endTime

            GIFLoader.shared.showGIFLoaderXib()
            var outputURL = documentDirectory.appendingPathComponent("output")
            do {
                try manager.createDirectory(at: outputURL, withIntermediateDirectories: true, attributes: nil)
                outputURL = outputURL.appendingPathComponent("\(UUID().uuidString).\(mediaType)")
            }catch let error {
                print(error)
            }
            
            //Remove existing file
            _ = try? manager.removeItem(at: outputURL)
            
            
            guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetHighestQuality) else {return}
            exportSession.outputURL = outputURL
            exportSession.outputFileType = .mp4
            
//            let startTime = CMTime(seconds: Double(start ), preferredTimescale: 1000)
//            let endTime = CMTime(seconds: Double(end ), preferredTimescale: 1000)
            let timeRange = CMTimeRange(start: startTime, end: endTime)
            print("video length: \(timeRange.duration.seconds) seconds")
            if  !checkDurationValidation(duration:timeRange.duration.seconds) {
                GIFLoader.shared.hideGIFLoaderXib()
                return
            }
            
            exportSession.timeRange = timeRange
            exportSession.exportAsynchronously{
                switch exportSession.status {
                case .completed:
                    print("exported at \(outputURL)")
                    self.cropDelegate?.cropVideo(url: outputURL)
                    GIFLoader.shared.hideGIFLoaderXib()
                case .failed:
                    print("failed \(exportSession.error)")
                    GIFLoader.shared.hideGIFLoaderXib()
                    
                case .cancelled:
                    print("cancelled \(exportSession.error)")
                    GIFLoader.shared.hideGIFLoaderXib()
                    
                default: break
                }
            }
        }
    }
    
}

// MARK: - VideoTrimDelegate
extension VideoTrimVc: VideoTrimDelegate {
    func videoTrimStartTrimChange(_ videoTrim: VideoTrim) {
        self.pause()
       
    }

    func videoTrimEndTrimChange(_ videoTrim: VideoTrim) {
        self.updateTrimTime()
    }

    func videoTrimPlayTimeChange(_ videoTrim: VideoTrim) {
        self.player?.seek(to: CMTime(value: CMTimeValue(videoTrim.playTime.value + videoTrim.startTime.value), timescale: videoTrim.playTime.timescale))
        self.updateTrimTime()
    }
}
