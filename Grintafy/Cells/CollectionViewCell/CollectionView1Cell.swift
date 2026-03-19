////
////  CollectionView1Cell.swift // 76 104 53
////  Grintafy
////
////  Created by Gagandeep Singh on 04/06/20.
////  Copyright © 2020 com.example. All rights reserved.
////
//
//import UIKit
//import IBAnimatable
//import AVKit
//
//class CollectionView1Cell: UICollectionViewCell {
//
//    @IBOutlet weak var imageViewGif: UIImageView!
//    @IBOutlet weak var gifLoaderView: GIFLoaderView!
//
//    @IBOutlet weak var imgAd: AnimatableImageView!
//    @IBOutlet weak var num: UILabel!
//    @IBOutlet weak var imgPlay: UIImageView!
//    //    @IBOutlet weak var imgAd: AnimatableImageView!
//    @IBOutlet weak var playerView: VideoPlayerView!
//    @IBOutlet weak var loader: UIActivityIndicatorView!
//
//    //    var imgThumbUrl: String?
//    //    var imgOrigUrl: String?
//    //
//    @IBOutlet weak var cHeight: NSLayoutConstraint!
//    @IBOutlet weak var lblDuration: UILabel!
//    @IBOutlet weak var cWidth: NSLayoutConstraint!{
//        didSet{
//            cWidth.constant = UIScreen.main.bounds.size.width - 20
//        }
//    }
//    @IBOutlet weak var playIconCenterAxis: NSLayoutConstraint!
//    @IBOutlet weak var iconView: UIView!
//
//    var imgThumbUrl: String?
//    var imgOrigUrl: String?
//    var player:AVQueuePlayer?
//    var activityImgModel: ActivityImage?
//    var isVisible:Bool = true
//    var gradient:CAGradientLayer?
//    var gradientForPlayer:CAGradientLayer?
//    var pageType:ENUM_FEED_TAB = .foryou
//
//    //    lazy var playerView1 = VideoPlayerView()
//
//    private var playbackLikelyToKeepUpContext = 0
//
//    //    func configureCell (str: String?) {
//    //        imgAd.image = UIImage(named: str ?? "messi")
//    //    }
//
//    deinit {
//
//
//
//        //        player?.removeObserver(self, forKeyPath: "currentItem.playbackLikelyToKeepUp")
//
//    }
//
//    override func awakeFromNib() {
//        super.awakeFromNib()
//
//
//        addGradient()
//
//        NotificationCenter.default.addObserver(self, selector: #selector(stopVideo), name: Notification.Name("StopVideo"), object: nil)
//    }
//
//    override func layoutSubviews() {
//        super.layoutSubviews()
//
//        gradient?.frame = UIScreen.main.bounds
//        gradientForPlayer?.frame = UIScreen.main.bounds
//
//    }
//
//    override func prepareForReuse() {
//        super.prepareForReuse()
//
//        player = nil
//        imgAd?.image = nil
//        playerView.isHidden = !(^player?.isPlaying)
//        iconView.isHidden = true
//        imgPlay.isHidden = true
//    }
//
//    func addGradient(){
//
//    }
//
//    func stopVideoEvents(){
//        self.lblDuration.text = "0:00"
//
//        imgPlay.isHidden = true
//        player = nil
//        player?.pause()
//        loader.isHidden = true
//        GIFLoader.shared.hideGIFLoaderXib()
//        iconView.isHidden = true
//        removeAllObservers()
//    }
//
//
//    func configureCell (model : ActivityImage , isVideo : Bool ,index:IndexPath , mediaCount:Int) {
//
//
//        imgAd.sd_imageTransition = .fade
//        self.activityImgModel = model
//
//
//        self.stopVideo()
//
//        imgPlay.isHidden = true
//        player = nil
//        player?.pause()
//        loader.isHidden = true
//
//        iconView.isHidden = true
//        loader.isHidden = true
//
//        if let imageUrlOrg = model.original , let imageThumb = model.thumbnail {
//            self.imgThumbUrl = imageThumb
//            self.imgOrigUrl = imageUrlOrg
//
//            if isVideo {
//
//                imgAd?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
//
//                imgAd?.loadImageWithUrl(with: URL(string: imageThumb))
//
//                UIView.animate(withDuration: 0.2) {
//
//                    self.imgPlay.isHidden = true
//                    self.iconView.isHidden = true
//                    self.lblDuration.isHidden = true
//
//                }
//
//                print("playurl \(^model.original)")
//                if isVisible || ^playerView.playerURL?.absoluteString != imgOrigUrl{
//
//                    self.imageViewGif.isHidden = false
//                    self.imageViewGif.image = UIImage.gifImageWithName(AppMode.isDarkMode ? "lgog_majdi" : "lgog_majdi_old")
//
//                    self.imageViewGif.startAnimating()
//
//                    playVideo(url: URL(string: ^model.original) ?? nil, data: nil)
//
//                }else{
//
//                    stopVideo()
//
//                }
//
//            } else {
//                imgAd?.image = nil
//
//                imgAd.loadImageWithUrl(with: URL(string: imageUrlOrg)) { [weak self] (image, error, cachetype, url) in
//
//                    self?.imgAd.image = image
//
//                }
//
//                if model.type == "vertical" {
//
//                }
//                imgAd?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
//                iconView.isHidden = true
//                imgPlay.isHidden = true
//                lblDuration.isHidden = true
//
//
//            }
//
//        } else {
//
//            iconView.isHidden = true
//            imgPlay.isHidden = true
//            imgAd?.image = nil
//
//
//        }
//
//    }
//
//
//    ////////////////////// For testing purpose////////////////
//    var counter = 0
//    var timer = Timer()
//
//    // called every time interval from the timer
//    @objc func timerAction() {
//        counter += 1
//        print("\(counter)")
//    }
//    //////////////////////////////////////////////////////////////////////
//
//    func playVideo(url:URL?,data:Data? = nil){
//
//
//        guard let url = url else { return }
//
//        if playerView.state == .none || ^playerView.playerURL?.absoluteString != imgOrigUrl{
//
//
//            self.imgAd.isHidden = false
//
//
//
//            playerView.contentMode = self.activityImgModel?.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
//            playerView.play(for: url)
//
//
//
//            playerView.stateDidChanged = { [weak self] state in
//
//
//                let onfeedTab = ^(UserDefaults.standard.value(forKey: "isInFeedView") as? Bool) || self?.pageType == .items
//
//
//                switch state {
//
//                case .none:
//                    print("none")
//
//                case .error(let error):
//                    print("error - \(error.localizedDescription)")
//
//                case .loading:
//
//                    if !(^onfeedTab){
//
//                        self?.stopVideo()
//
//                    }
//
//
//                    print("loading")
//
//
//                case .paused(let playing, let buffering):
//                    print("paused - progress \(Int(playing * 100))% buffering \(Int(buffering * 100))%")
//
//                    if !(^onfeedTab){
//
//                        self?.stopVideo()
//
//                    }
//
//                case .playing:
//
//                    self?.playerView.isHidden = false
//                    self?.playerView.alpha = 1.0
//
//                    self?.imageViewGif.stopAnimating()
//                    self?.imageViewGif.isHidden = true
//
//                    if !(^onfeedTab){
//
//                        self?.stopVideo()
//
//                    }
//
//                    print("playing")
//                }
//            }
//
//
//            imgPlay.isHidden = true
//
//        }
//
//
//        else if playerView.state == .playing{
//
//            self.imageViewGif.stopAnimating()
//            self.imageViewGif.isHidden = true
//
//            stopVideo(isShowPlayIcon: true)
//
//        }
//        else{
//
//            resumeVideo()
//
//        }
//
//    }
//
//
//    @objc func stopVideo(isShowPlayIcon:Bool = false){
//
//        if player != nil{
//
//            imgPlay.isHidden = false
//            iconView.isHidden = false
//
//            player?.pause()
//
//
//            debugPrint("Pausing Video-------------")
//
//        }
//
//        if playerView.state == .playing{
//
//            imgPlay.isHidden = false
//            iconView.isHidden = false
//            playerView.pause(reason: .userInteraction)
//
//        }
//
//    }
//
//    func resumeVideo(){
//
//        iconView.isHidden = true
//        imgPlay.isHidden = true
//        let seekTime = activityImgModel?.videoCurrentTime == nil ? CMTime.zero : CMTime(seconds: /activityImgModel?.videoCurrentTime, preferredTimescale: .zero)
//        //        player?.seek(to: seekTime)
//        player?.playImmediately(atRate: 1.0)
//        playerView.resume()
//    }
//
//    private func removeAllObservers(){
//        player?.replaceCurrentItem(with: nil)
//
//        player?.removeObserver(self, forKeyPath: "status")
//        player?.removeObserver(self, forKeyPath: "timeControlStatus")
//        player?.removeObserver(self, forKeyPath: "rate")
//        player?.removeTimeObserver(self)
//    }
//}


//
//  CollectionView1Cell.swift // 76 104 53
//  Grintafy
//
//  Created by Gagandeep Singh on 04/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import AVKit
import GSPlayer

class CollectionView1Cell: UICollectionViewCell {
    
    @IBOutlet weak var imageViewGif: UIImageView!
    @IBOutlet weak var gifLoaderView: GIFLoaderView!
    
    @IBOutlet weak var imgAd: AnimatableImageView!
    @IBOutlet weak var num: UILabel!
    @IBOutlet weak var imgPlay: UIImageView!
    //    @IBOutlet weak var imgAd: AnimatableImageView!
    @IBOutlet weak var playerView: VideoPlayerView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    
    //    var imgThumbUrl: String?
    //    var imgOrigUrl: String?
    //
    @IBOutlet weak var cHeight: NSLayoutConstraint!
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var cWidth: NSLayoutConstraint!{
        didSet{
            cWidth.constant = UIScreen.main.bounds.size.width - 20
        }
    }
    @IBOutlet weak var playIconCenterAxis: NSLayoutConstraint!
    @IBOutlet weak var iconView: UIView!
    
    var imgThumbUrl: String?
    var imgOrigUrl: String?
    var activityImgModel: ActivityImage?
    var isVisible:Bool = true
    var gradient:CAGradientLayer?
    var gradientForPlayer:CAGradientLayer?
    var pageType:ENUM_FEED_TAB = .foryou
    
    //    lazy var playerView1 = VideoPlayerView()
    
    private var playbackLikelyToKeepUpContext = 0
    
    //    func configureCell (str: String?) {
    //        imgAd.image = UIImage(named: str ?? "messi")
    //    }
    
    deinit {
        
        
        
        //        player?.removeObserver(self, forKeyPath: "currentItem.playbackLikelyToKeepUp")
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        
        addGradient()
        
        NotificationCenter.default.addObserver(self, selector: #selector(stopVideo), name: Notification.Name("StopVideo"), object: nil)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        gradient?.frame = UIScreen.main.bounds
        gradientForPlayer?.frame = UIScreen.main.bounds
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()

//        player = nil
        imgAd?.image = nil
//        playerView.isHidden = !(^player?.isPlaying)
        iconView.isHidden = true
        imgPlay.isHidden = true
    }
    
    func addGradient(){

    }
    
    func stopVideoEvents(){
        self.lblDuration.text = "0:00"

        imgPlay.isHidden = true
//        player = nil
//        player?.pause()
        loader.isHidden = true
        GIFLoader.shared.hideGIFLoaderXib()
        iconView.isHidden = true
        removeAllObservers()
    }
    
    
    func configureCell (model : ActivityImage , isVideo : Bool ,index:IndexPath , mediaCount:Int) {
        
        
        imgAd.sd_imageTransition = .fade
        self.activityImgModel = model
        
        
//        self.stopVideo()
        
        imgPlay.isHidden = true
//        player = nil
//        player?.pause()
        loader.isHidden = true
        
        iconView.isHidden = true
        loader.isHidden = true
        
        if let imageUrlOrg = model.original , let imageThumb = model.thumbnail {
            self.imgThumbUrl = imageThumb
            self.imgOrigUrl = imageUrlOrg
            
            if isVideo {
                
                imgAd?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
                
                imgAd?.loadImageWithUrl(with: URL(string: imageThumb))
                
                UIView.animate(withDuration: 0.2) {
                    
                    self.imgPlay.isHidden = true
                    self.iconView.isHidden = true
                    self.lblDuration.isHidden = true
                    
                }
                
                print("playurl \(^model.original)")
//                if isVisible || ^playerView.playerURL?.absoluteString != imgOrigUrl{
                    
//                    self.imageViewGif.isHidden = false
//                    self.imageViewGif.image = UIImage.gifImageWithName(AppMode.isDarkMode ? "lgog_majdi" : "lgog_majdi_old")
                    
//                    self.imageViewGif.startAnimating()
                    
//                    playVideo(url: URL(string: ^model.original) ?? nil, data: nil)
                    
//                }else{
                    
//                    stopVideo()
                    
//                }
                
            } else {
                imgAd?.image = nil
                
                imgAd.loadImageWithUrl(with: URL(string: imageUrlOrg)) { [weak self] (image, error, cachetype, url) in
                    
                    self?.imgAd.image = image
                    
                }
                
                if model.type == "vertical" {
                    
                }
                imgAd?.contentMode = model.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
                iconView.isHidden = true
                imgPlay.isHidden = true
                lblDuration.isHidden = true
                
                
            }
            
        } else {
            
            iconView.isHidden = true
            imgPlay.isHidden = true
            imgAd?.image = nil
            
            
        }
        
    }
    
    
    ////////////////////// For testing purpose////////////////
    var counter = 0
    var timer = Timer()
    var playerLayer:AVPlayerLayer?
    // called every time interval from the timer
    @objc func timerAction() {
        counter += 1
        print("\(counter)")
    }
    //////////////////////////////////////////////////////////////////////
    
    func playVideo(url:URL?,data:Data? = nil){
        
        
        guard let url = url else { return }
        
        self.imgAd.isHidden = false
        
        
//        let url = URL(string:url)
//        if (playerLayer != nil){
//            playerLayer?.removeFromSuperlayer()
//        }
//        let player = AVPlayer(url: url)
//        playerLayer = AVPlayerLayer(player: player)
//        playerLayer?.frame = playerView.bounds
//        self.playerView.layer.addSublayer(playerLayer!)
//        player.play()
        
//        playerView.pause(reason: .userInteraction)
        playerView.contentMode = self.activityImgModel?.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
        playerView.play(for: url)
        
//        if playerView.state == .none || ^playerView.playerURL?.absoluteString != imgOrigUrl{
//
//
//            self.imgAd.isHidden = false
//
//
//
//            playerView.contentMode = self.activityImgModel?.type == "vertical" ? .scaleAspectFill : .scaleAspectFit
//            playerView.play(for: url)
            
            
            
//            playerView.stateDidChanged = { [weak self] state in
//
//
//                let onfeedTab = ^(UserDefaults.standard.value(forKey: "isInFeedView") as? Bool) || self?.pageType == .items
//
//
//                switch state {
//
//                case .none:
//                    print("none")
//
//                case .error(let error):
//                    print("error - \(error.localizedDescription)")
//
//                case .loading:
//
//                    if !(^onfeedTab){
//
//                        self?.stopVideo()
//
//                    }
//
//
//                    print("loading")
//
//
//                case .paused(let playing, let buffering):
//                    print("paused - progress \(Int(playing * 100))% buffering \(Int(buffering * 100))%")
//
//                    if !(^onfeedTab){
//
//                        self?.stopVideo()
//
//                    }
//
//                case .playing:
//
//                    self?.playerView.isHidden = false
//                    self?.playerView.alpha = 1.0
//
//                    self?.imageViewGif.stopAnimating()
//                    self?.imageViewGif.isHidden = true
//
//                    if !(^onfeedTab){
//
//                        self?.stopVideo()
//
//                    }
//
//                    print("playing")
//                }
//            }
            
            
//            imgPlay.isHidden = true
//
//        }
//
//
//        else if playerView.state == .playing{
//
//            self.imageViewGif.stopAnimating()
//            self.imageViewGif.isHidden = true
//
//            stopVideo(isShowPlayIcon: true)
//
//        }
//        else{
//
//            resumeVideo()
//
//        }
        
    }
    
    
    
   
    
    @objc func stopVideo(isShowPlayIcon:Bool = false){
        
//        if player != nil{
//
//            imgPlay.isHidden = false
//            iconView.isHidden = false
//
//            player?.pause()
//
//
//            debugPrint("Pausing Video-------------")
//
//        }

        if playerView.state == .playing{

            imgPlay.isHidden = false
            iconView.isHidden = false
            playerView.pause(reason: .userInteraction)

        }
        
    }
    
    func resumeVideo(){
        
        iconView.isHidden = true
        imgPlay.isHidden = true
//        let seekTime = activityImgModel?.videoCurrentTime == nil ? CMTime.zero : CMTime(seconds: /activityImgModel?.videoCurrentTime, preferredTimescale: .zero)
        //        player?.seek(to: seekTime)
//        player?.playImmediately(atRate: 1.0)
        playerView.resume()
    }
    
    private func removeAllObservers(){
//        player?.replaceCurrentItem(with: nil)
//
//        player?.removeObserver(self, forKeyPath: "status")
//        player?.removeObserver(self, forKeyPath: "timeControlStatus")
//        player?.removeObserver(self, forKeyPath: "rate")
//        player?.removeTimeObserver(self)
    }
}
