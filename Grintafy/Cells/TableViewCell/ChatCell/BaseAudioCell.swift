//
//  BaseReceiverCell.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class BaseAudioCell: BaseMessageCell {

    @IBOutlet weak var imgViewSender: GrintafyPlayerCardImageView?
    @IBOutlet weak var btnPlay: UIButton?
    @IBOutlet weak var progressView: UIProgressView?
    @IBOutlet weak var lblDuration: SRCopyableLabel?
    @IBOutlet weak var stackViewSentStatus: UIStackView?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        if L102Language.isRTL && UserSingleton.shared.isLanguageChangedInAppSession == false {
            
            // Assume stackView is a reference to your UIStackView object
            guard let lastSubview = stackViewSentStatus?.arrangedSubviews.last else {
                return // No subviews to move
            }

            stackViewSentStatus?.removeArrangedSubview(lastSubview)
            stackViewSentStatus?.insertArrangedSubview(lastSubview, at: 0)
//            progressView?.transform = CGAffineTransform(scaleX: -1, y: 1)
//            subViewChatSender2Bubble?.transform = CGAffineTransform(scaleX: -1, y: 1)
//            subViewChatSenderBubble?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }else{
            subViewChatSenderBubble?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgViewSender?.image = nil
        imgViewSender?.imageData = nil
    }
    
    override func configureCellUI() {
        super.configureCellUI()
        
        resetAudioUI()
        progressView?.progress = ^item?.currentAudioProgress
        
        if ^item?.isAudioPlaying {
            btnPlay?.isSelected = true
            
        }
        
        imgViewSender?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgViewSender?.data = item

        if let thmbNail = item?.senderId?.profilePicURL?.thumbnail {
            imgViewSender?.loadImageWithUrl(with: URL(string: thmbNail), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
            imgViewSender?.shield = ^item?.senderId?.shield
            imgViewSender?.isFemale = ^item?.senderId?.isFemale
            
        } else if let thmbNail = item?.profilePicURL?.thumbnail {
            imgViewSender?.loadImageWithUrl(with: URL(string: thmbNail), placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
            imgViewSender?.shield = ^item?.shield
            imgViewSender?.isFemale = ^item?.isFemale
        }else{
            imgViewSender?.shield = ^item?.shield
            imgViewSender?.isFemale = ^item?.isFemale
        }
        
        
    }
    
    func resetAudioUI() {
      //  DispatchQueue.main.async { [self] in
            btnPlay?.isSelected = false
            progressView?.progress = 0.0    //also check in chatviewcontroller
            lblDuration?.text = audioDurationString()
      //  }
    }
    
    func resetAudioDurationString() {
        lblDuration?.text = audioDurationString()
    }
    
    func setElapsedTime(seconds: Int) {
        let minutes = seconds/60
        let remainingSeconds = seconds%60
        
        lblDuration?.text = String.init(format: "%02d:%02d", minutes,remainingSeconds)
    }
    
    @IBAction func playPauseAction(sender: UIButton) {
        sender.isSelected = !sender.isSelected
        if sender.isSelected {
            item?.isAudioPlaying = true
            UserDefaults.standard.set(true, forKey: "playAudio")
            UserDefaults.standard.synchronize()
            delegate?.playAudio(indexPath: self.indexPath, item: self.item, sender: sender)
        } else {
            item?.isAudioPlaying = false
            delegate?.pauseAudio(indexPath: self.indexPath)
            resetAudioDurationString()
        }
    }
    
    func audioDurationString() -> String {
        guard let message = item else { return "00:00" }
        let seconds = message.audioDuration/1000 //milliseconds to seconds
        let minutes = seconds/60
        let remainingSeconds = seconds%60
        return String.init(format: "%02d:%02d", minutes,remainingSeconds)
    }
}
