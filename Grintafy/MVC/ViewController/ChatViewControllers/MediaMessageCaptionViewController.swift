//
//  MediaMessageCaptionViewController.swift
//  Grintafy
//
//  Created by sandeep on 25/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
//import GrowingTextView
import IQKeyboardManagerSwift
import AVKit
import AVFoundation
import SDWebImage
import EZSwiftExtensions

class MediaMessageCaptionViewController: ChatBaseViewController {
    
    @IBOutlet weak var imgViewMain: UIImageView!
    @IBOutlet weak var txtViewMessage: GrowingTextView!
    @IBOutlet weak var btnPlay: UIButton!
    @IBOutlet weak var btnCrop: UIButton!
    
    weak var delegate: MediaCaptionDelegate?
    var imageMain: UIImage?
    var video: Data?
    var videoUrl: URL?
    var msgType: MessageType = .image
    var recieverData : (id : String?, name : String? , profilePicURL : String?)? // Other users data for sending message, id is customGroupId in case of custom group
    var chatType: ChatType = .individual
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if L102Language.isRTL {
            self.txtViewMessage?.semanticContentAttribute = .forceRightToLeft
            if let btn = btnSendMsg {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        imgViewMain.image = imageMain
        btnCrop.isHidden = false
        
        if msgType == .video {
            btnCrop.isHidden = true
        }
            
        else{
            btnCrop.isHidden = false
            btnPlay.setImage(nil, for: .normal)
            
        }
        setupGrowingTextView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(dismissKeyBoard(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        IQKeyboardManager.shared.enable = false
        IQKeyboardManager.shared.enableAutoToolbar = false
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        NotificationCenter.default.removeObserver(self)
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.enableAutoToolbar = true
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.txtViewMessage?.updatePlaceholderFrame()
    }
    
    //MARK:- Setup Growing textField
    func setupGrowingTextView() {
        txtViewMessage?.delegate = self
        txtViewMessage?.textAlignment = ^L102Language.isRTL ?  .right : .left
        txtViewMessage?.maxHeight =  (25 * 5) + 1
        txtViewMessage?.setPlaceholder(str: NSLocalizedString("TypeMessage", comment: ""), fontSize: 14)
    }
    
    //MARK:- Actions
    @IBAction func sendBtnAction(_ sender: Any) {
        let txt = ^txtViewMessage?.text.trim()
        delegate?.sendMediaMessageAfterCaption(image: imgViewMain.image, video: video, videoExtensions: [^videoUrl?.pathExtension], caption: txt, localMediaUrl: videoUrl, msgType: msgType)
        self.popVC()
    }
    
    @IBAction func playBtnAction(_ sender: Any) {
        if msgType == .video {
            playVideo()
            
        } else {
            showImageViewer()
        }
    }
    
    func playVideo() {
        guard let url = videoUrl  else { return}
        
        let player = AVPlayer(url: url)
        let playerViewController = AVPlayerViewController()
        
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print(error)
        }
        playerViewController.player = player
        player.play()
        
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
    }
    
    func showImageViewer() {
        let img = INSPhoto.init(image: imgViewMain.image, thumbnailImage: imgViewMain.image)
        img.thumbnailImage = imageMain
        
        let galleryPreview = INSPhotosViewController(photos: [img], initialPhoto: img, referenceView: imgViewMain)
        self.present(galleryPreview, animated: true, completion: nil)
    }
    
    @IBAction func actionCrop(_ sender: Any) {
        if let img = self.imgViewMain.image{
            self.cropImage(image: img)
        }
    }
    
    func cropImage(image : UIImage){
        
        let vc = TOCropViewController(image:image)
        vc.delegate = self
        
        vc.cropView.aspectRatio = CGSize.init(width: Screen.WIDTH, height: Screen.HEIGHT - 60.0)
        vc.cropView.cropBoxResizeEnabled = true
        vc.aspectRatioPickerButtonHidden = false
        vc.resetAspectRatioEnabled = true
        vc.rotateButtonsHidden = false
        
        vc.aspectRatioPreset = TOCropViewControllerAspectRatioPreset.presetOriginal
        ez.runThisAfterDelay(seconds: 0.80) {
            ez.topMostVC?.presentVC(vc)
            
        }
    }
    
    
}

//MARK:- KeyBoard Notifications
extension MediaMessageCaptionViewController: TOCropViewControllerDelegate {
    
    func cropViewController(_ cropViewController: TOCropViewController, didCropTo image: UIImage, with cropRect: CGRect, angle: Int) {
        imgViewMain.image = image
        ez.topMostVC?.dismiss(animated: true, completion: nil)
    }
    
    //keyBoard Will Show
    @objc func keyboardWillShow(_ notification: NSNotification) {
        
        if let userInfo = notification.userInfo {
            if let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                UIView.animate(withDuration: 0.1, animations: { [weak self] in
                    self?.sendMsgViewBottomConstraint?.constant = keyboardSize.height
                    self?.view.layoutIfNeeded()
                })
            }
        }
    }
    
    //hide Keyword
    @objc func dismissKeyBoard(_ notification: NSNotification) {
        
        UIView.animate(withDuration: 0.20) { [weak self] in
            self?.sendMsgViewBottomConstraint?.constant = 0
            self?.view.layoutIfNeeded()
        }
    }
}

//MARK:- Growing Text View Delegate
extension MediaMessageCaptionViewController :  GrowingTextViewDelegate {
    
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.view.layoutIfNeeded()
        }
    }
}
