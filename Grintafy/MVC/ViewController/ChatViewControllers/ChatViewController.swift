//
//  ChatViewController.swift
//  ArabLife
//
//  Created by OSX on 14/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
//import GrowingTextView
import ObjectMapper
import EZSwiftExtensions
import IQKeyboardManagerSwift
import SDWebImage
import AVKit
import AVFoundation
import MobileCoreServices
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

//MARK:- Protocol
protocol DelegateMsgRead {
    func readAllMsg(indexPath : IndexPath?)
}

protocol MediaCaptionDelegate: class {
    func sendMediaMessageAfterCaption(image: UIImage?, video: Data?, videoExtensions: [String]?, caption: String?, localMediaUrl: URL?, msgType: MessageType)
}

class ChatViewController: ChatBaseViewController, EditGroupDelegate, CheckInPlacePickerViewControllerDelegate {
    
    @IBOutlet weak var lblNewMessageCount: UILabel!
    @IBOutlet weak var btnArrowShowNewMessage: UIButton!
    @IBOutlet weak var containerView: UIStackView!
    @IBOutlet weak var lblAdminMessage: UILabel!
    @IBOutlet weak var viewAdminMessage: UIView!
    @IBOutlet weak var viewWriteMessage: UIView!
    @IBOutlet var lblTimeLeft: UILabel?
    @IBOutlet weak var txtViewWriteText: GrowingTextView?
    @IBOutlet var imgWave: UIImageView?
    @IBOutlet weak var lblStatus: UILabel! //also used for typing indicator, online last seen
    @IBOutlet weak var btnLocation: UIButton!
    @IBOutlet weak var btnAudio: UIButton!
    @IBOutlet weak var btnImage: UIButton!
    @IBOutlet weak var profileImageContainer: UIStackView!
    @IBOutlet weak var widthImgSender: NSLayoutConstraint!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var txtViewBg: UIView!
    
    var delegate : DelegateMsgRead?
    var indexPath : IndexPath?
    
    //Timer
    var totalMessagesCount = 0
    var timer = Timer()
    var isTimerRunning = false
    var timeLeft : CLongLong?
    var seconds = 60
    var isChatApiPending = false
    var shouldShowLoader = true
    var arrChatList = [ChatMessage]()
    var chatColors = [ChatColor]()
    var chatType: ChatType = .individual
    var isGameDetailOpen = false
    var isFemale:Bool = false
    var isRecievedMessageFromGrintafy = false
    var isAutoMessageTimerStarted = false
    var recieverData : (id : String?, name : String? , profilePicURL : String?)? // Other users data for sending message, id is customGroupId in case of custom group
    var messageId  : String?
    var model : ChatLogData?{
        didSet{
            
            lblSenderName?.text = ^model?.fullName
            imgSender.data = model
            imgSender.shield = ^model?.shield
            imgSender.isFemale = ^model?.gender == "female"
            updateDisableChatLyout()
            
        }
    }
    var sendMsgTime : String = String(format: "%.0f" ,(Date().millisecondsSince1970))
    var limit = 30
    let userData = UserSingleton.shared.loggedInUser?.data
    var shouldJoinLeaveGroup = true
    var isTyping = false
    var timeLastEmitForTyping: TimeInterval = 0.0
    
    //Recorder
    var audioRecorder: AVAudioRecorder?
    var player : AVPlayer?
    var timeObserver: Any?
    var currentAudioIndexPath: IndexPath?
    var currentAudioMessageId: String?
    
    //stc pay support
    var isAskedForSupport:Bool = false
    var isGrintaSupport:Bool = false
    var isFromDiscover:Bool = false
    var isFromCamp:Bool? = nil
    var isFirstTimeOpeningSupport:Bool = false
    var gameId:GameDetailData?
    var blockChatSupportMessageCompletion:(()->())?
    var isNeedReload:Bool = false
    var isKeyboardShow:Bool = false
    var keyboardHeight:CGFloat = 0.0
    var lastScrollOffsetOfNewMessage = 0.0
    var clouserBack:(()->())?
    var observerPlayer: NSObjectProtocol?
    
    override func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        imgSender.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
//        themeService.rx
//            .bind({ $0.yellowColor }, to: (viewAdminMessage.rx.backgroundColor))
//            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.discoverCreateGameBackgoundColor }, to: (txtViewBg.rx.backgroundColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: ((txtViewWriteText?.rx.textColor)!))
//            .bind({ $0.headerViewTitleColor }, to: (lblSenderName.rx.textColor))
//            //            .bind({ $0.headerProfilePicBorderColor }, to: (imageViewProfilePic.rx.borderColor))
//            .disposed(by: self.disposeBag)
        
        
        lblAdminMessage.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.6797759533, green: 0.6091520786, blue: 0.5098599792, alpha: 1)
        
        btnArrowShowNewMessage.setImage(AppMode.isDarkMode ? UIImage(named: "ic_arrow_dark") : UIImage(named: "ic_arrow_light"), for: .normal)
        lblNewMessageCount.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnArrowShowNewMessage.superview?.superview?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        btnArrowShowNewMessage.superview?.superview?.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
    }
    
    var askedSupport:Bool{
        get{
            return ^gameId?.askedSupport
        }set{
            gameId?.askedSupport = newValue
        }
    }
    
    
    
    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        UserDefaults.standard.removeObject(forKey: "playAudio")
        UserDefaults.standard.synchronize()
        lblNewMessageCount.text = "0"
        setUpTheme()
        
        btnArrowShowNewMessage.superview?.superview?.isHidden = true
        
        if L102Language.isRTL {
            self.txtViewWriteText?.semanticContentAttribute = .forceRightToLeft
            if let btn = btnSendMsg {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        chatColors.append(ChatColor(userId: UserSingleton.shared.loggedInUser?.data?._id))
        registerMessageCells()
        configureChatTableView()
        
        containerView.isHidden = true
        NotificationCenter.default.addObserver(self, selector: #selector(self.playerDidFinishPlaying(note:)), name: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: player?.currentItem)
        onDidViewLoad()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.enableAutoToolbar = true
        
        onViewWillDisappear()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        timer.invalidate()
        isTimerRunning = false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(dismissKeyBoard(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        IQKeyboardManager.shared.enable = false
        IQKeyboardManager.shared.enableAutoToolbar = false
        
        initializeChatListners()
        if shouldJoinLeaveGroup {
            if chatType == .gameGroup {
                let sendMessageParam : [String : Any] = [SocketKeys.gameId.rawValue : ^recieverData?.id]
                SocketIOManager.sharedInstance.joinGroupChat(chatType: self.chatType, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                })
            } else if chatType == .customGroup {
                if let model = model, !(model.hasLeftTheGroup), !(model.isDeleted) {
                    let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^recieverData?.id]
                    SocketIOManager.sharedInstance.joinGroupChat(chatType: self.chatType, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                    })
                }
            }
        } else {
            shouldJoinLeaveGroup = true
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.txtViewWriteText?.updatePlaceholderFrame()
    }
    
    deinit {
        debugPrint("DEINIT: ChatViewController")
        NotificationCenter.default.removeObserver(self)
        NotificationCenter.default.removeObserver(self,
                                                  name: .AVPlayerItemDidPlayToEndTime,
                                                  object: player?.currentItem)
    }
    
    //MARK:- onViewDidLoad
    func onDidViewLoad() {
        
        
        
        lblStatus.text = ""
        self.progressBar?.isHidden = true
        setUpOtherUserInfo()
        
        configureChatTableView()
        setupGrowingTextView()
        
        if isFromDiscover && isGrintaSupport{
            getSupportChat()
            //Do code for support chat
        }else{
            apiGetIndividualChat(nil)
            headerRefresh()
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(internetResumed), name: NSNotification.Name(rawValue:NotificationNames.internetonnected.get()), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(internetDisconnected), name: NSNotification.Name(rawValue:NotificationNames.internetDisconnected.get()), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(socketDidConnect), name: NSNotification.Name(rawValue:NotificationNames.socketDidConnect.get()), object: nil)
        NotificationCenter.default.addObserver(self, selector:  #selector(msgACKRecieved(_:)), name: NSNotification.Name(rawValue: NotificationNames.msgACKRecieved.get() ), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(internetResumed), name: UIApplication.didBecomeActiveNotification, object: nil)
    //    NotificationCenter.default.removeObserver(self, name: .AVPlayerItemDidPlayToEndTime, object: player?.currentItem)

     
        
//        NotificationCenter.default.addObserver(self,
//                                                     selector: #selector(handlePlayerDidReachEnd(notification:)),
//                                                     name: .AVPlayerItemDidPlayToEndTime,
//                                                     object: player?.currentItem)
        
        
       /* if let observer = observerPlayer {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPlayer = NotificationCenter.default.addObserver(forName: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: nil, queue: .main) { [weak self] notification in
            guard let indexPath = self?.currentAudioIndexPath else { return }
            
            if (indexPath.row > (self?.arrChatList.count ?? 0) - 1){
                return
            }
            
            self?.arrChatList[indexPath.row].isAudioPlaying = false
            (self?.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.isAudioPlaying = false
            self?.arrChatList[indexPath.row].currentAudioProgress = 0.0
            (self?.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.currentAudioProgress = 0.0
            self?.player?.seek(to: CMTime(seconds: 0.0, preferredTimescale: 1))
            
            guard let cell = self?.tableView.cellForRow(at: indexPath) as? BaseAudioCell  else { return }
            cell.resetAudioUI()
            cell.item?.isAudioPlaying = false
        }*/
        
        DispatchQueue.main.async { [weak self] in
            self?.initializeChat()
        }
        
        imgWave?.image = UIImage.gifImageWithName("wadeAudio")
        imgWave?.isHidden = true
        
        imgSender?.addTapGesture(action: {[weak self] (gesture) in
            guard let imgUrl = self?.recieverData?.profilePicURL, !imgUrl.isEmpty else { return }
            self?.showImageViewer(original: imgUrl, thumbnail: imgUrl, refernceView: (self?.imgSender)!, thumbnailImg: self?.imgSender?.image, caption: nil)
        })
        imgGroup?.addTapGesture(action: {[weak self] (gesture) in
            guard let imgUrl = self?.recieverData?.profilePicURL, !imgUrl.isEmpty else { return }
            self?.showImageViewer(original: imgUrl, thumbnail: imgUrl, refernceView: (self?.imgGroup)!, thumbnailImg: self?.imgGroup?.image, caption: nil)
        })
        
        btnMore?.isHidden = isGrintaSupport
//        if isFromDiscover && isGrintaSupport{
//
//
//        }
        disableChatSocket()
        
    }
    
    @IBAction func didTapShowNewMessage(_ sender: UIButton) {
        btnArrowShowNewMessage.superview?.superview?.isHidden = true
        lblNewMessageCount.text = "0"
        
//        tableView.scrollToBottom()
        scrollChatTableToLast()
        
    }
    
    func updateDisableChatLyout(){
        
        if !(^model?.isCreator) && (chatType == .gameGroup || chatType == .customGroup){
            
            self.view.endEditing(true)
            
            viewWriteMessage?.isHidden = (^model?.disableChat)
            viewAdminMessage?.isHidden = !(^model?.disableChat)
            
            sendMsgViewBottomConstraint?.constant = (^model?.disableChat ? -74 : 0)
            
        }else if !(^model?.isCreator) && (chatType == .individual){
            
            self.view.endEditing(true)
            viewWriteMessage?.isHidden = !(^model?.chatEnabled)
            viewAdminMessage?.isHidden = (^model?.chatEnabled)
            lblAdminMessage.text = "Grintafy support changed their account from \" Grintafy Support\" to a new account \" Grintafy\". For help, use the updated account name.".localized
            
        }else{
            
            sendMsgViewBottomConstraint?.constant = ^model?.isPlayerDeleted ? -74 : isKeyboardShow ?  keyboardHeight : 0.0
            viewWriteMessage?.isHidden = model?.isPlayerDeleted ?? false
            viewAdminMessage?.isHidden = !((model?.isPlayerDeleted ?? false) ? true : false)
            lblAdminMessage.text = "No Longer Data Available".localized
            
        }
        
        if self.viewAdminMessage.isHidden == false{
            tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
        }
    }
    
    func disableChatSocket(){
        
        SocketIOManager.sharedInstance.disableChat = { [weak self] (disableChat) in
            
            self?.model?.disableChat = disableChat
            
            self?.updateDisableChatLyout()
            
        }
        
    }
    
    func setUpOtherUserInfo() {
        lblSenderName?.text = recieverData?.name
        var placeHolderImage = R.image.ic_place_holder()
        switch chatType {
        case .gameGroup:
            imgSender?.superview?.isHidden = true
            widthImgSender?.constant = 0.0
            imgSender.superview?.isHidden = true
            placeHolderImage = R.image.gameBg()
            imgGroup?.image = placeHolderImage
            
            
        case .customGroup:
            imgSender?.superview?.isHidden = true
            placeHolderImage = R.image.ic_chat_group1()
            imgGroup?.layer.cornerRadius = 5.0
            imgGroup?.clipsToBounds = true
            imgGroup?.image = placeHolderImage
            widthImgSender?.constant = 0.0
            imgSender.superview?.isHidden = true
            
        default:
            
            imgSender?.superview?.isHidden = false
            imgSender?.image = placeHolderImage
            widthImgSender?.constant = 28.0
            imgSender.superview?.isHidden = false
            imgGroup?.isHidden = true
            break
        }
        
        imgSender.data = model
        if let imgUser = recieverData?.profilePicURL, !imgUser.isEmpty {
            imgSender?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: placeHolderImage, options: .highPriority, completed: nil)
        }
        if let imgUser = recieverData?.profilePicURL, !imgUser.isEmpty {
            imgGroup?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: placeHolderImage, options: .highPriority, completed: nil)
        }
        
        imgSender.shield = ^model?.shield
        imgSender.isFemale = ^model?.gender == "female"
        
    }
    
    func registerMessageCells() {
        tableView.register(UINib.init(nibName: "InfoMessageCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.infoMessageCell.rawValue)
        
        tableView.register(UINib.init(nibName: "TextReceiverCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.textRecieverTableViewCell.rawValue)
        tableView.register(UINib.init(nibName: "TextSenderCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.textSenderTableViewCell.rawValue)
        
        tableView.register(UINib.init(nibName: "ImageReceiverCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.imageReceiverCell.rawValue)
        tableView.register(UINib.init(nibName: "ImageSenderCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.imageSenderCell.rawValue)
        
        tableView.register(UINib.init(nibName: "LocationReceiverCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.locationReceiverCell.rawValue)
        tableView.register(UINib.init(nibName: "LocationSenderCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.locationSenderCell.rawValue)
        
        tableView.register(UINib.init(nibName: "AudioReceiverCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.audioReceiverCell.rawValue)
        tableView.register(UINib.init(nibName: "AudioSenderCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.audioSenderCell.rawValue)
    }
    
    func setupStatusLabel() {
        
        switch chatType {
        case .individual:
            if ^model?.iBlock || ^model?.heBlock || ^model?.isPlayerDeleted {
                self.lblStatus.text = ""
                
            } else if ^model?.isOnline {
                lblStatus.text = "Online".localized
                
            } else if let lastSeenDate = model?.lastSeen?.stringToFullDateFormatForChat() {
                if L102Language.isRTL {
                    lblStatus.text = "Last seen".localized + " " + lastSeenDate.timeElapsedAr()
                } else {
                    lblStatus.text = "Last seen".localized + " " + lastSeenDate.timeElapsed()
                }
                
            } else {
                lblStatus.text = ""
            }
            
        case .gameGroup, .customGroup:
            let memberCount = chatType == .customGroup ? ^model?.group?.members : ^model?.members
            lblStatus.text = memberCount == 1 ? "\(memberCount) \("member".localized)" : "\(memberCount) \("members".localized)"
        }
    }
    
    @objc func internetResumed() {
        
        DispatchQueue.main.async { [weak self] in
            self?.initializeChat()
            
            if ^self?.isFromDiscover && ^self?.isGrintaSupport{
                
                //Do code for support chat
            }else{
                self?.apiGetIndividualChat(nil)
            }
        }
    }
    
    @objc func internetDisconnected() {
        
        if chatType == .individual {
            lblStatus.text = ""
        }
    }
    
    @objc func socketDidConnect() {
        if chatType == .gameGroup {
            let sendMessageParam : [String : Any] = [SocketKeys.gameId.rawValue : ^recieverData?.id]
            SocketIOManager.sharedInstance.joinGroupChat(chatType: self.chatType, data: sendMessageParam as! [String : String], completionHandler: { (_) in
            })
        } else if chatType == .customGroup {
            if let model = model, !(model.hasLeftTheGroup), !(model.isDeleted) {
                let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^recieverData?.id]
                SocketIOManager.sharedInstance.joinGroupChat(chatType: self.chatType, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                })
            }
        }
        
        initializeChat()
    }
    
    //MARK:- onViewWillDisappear
    func onViewWillDisappear() {
        sendStopTyping()
        isTyping = false
        delegate?.readAllMsg(indexPath: indexPath)
        
        if shouldJoinLeaveGroup, let timeObserver =  timeObserver {
            player?.removeTimeObserver(timeObserver)
            player?.replaceCurrentItem(with: nil)
            player = nil
        }
    }
    
    ///MARK:- Setup Progress Of Slider - progress is shown , when 24 hours will be left in start of a game. and progress will be divided into 24 hours and red color progress will represent how much time passed .
    func setupGameProgress(_ timeLeft : Double?) {
        
        self.progressBar?.isHidden = false
        let totalSeconds : Double = (60 * 60) * 24
        let leftPercentage : Double = (1 - (^timeLeft / totalSeconds))
        self.progressBar?.setProgress(Float(CGFloat(leftPercentage)), animated: true)
    }
    
    //MARK:- Setup Growing textField
    func setupGrowingTextView() {
        //        txtViewWriteText?.pasteDelegate = self
        txtViewWriteText?.delegate = self
        txtViewWriteText?.textAlignment = ^L102Language.isRTL ?  .right : .left
        txtViewWriteText?.maxHeight =  (25 * 5) + 1
        txtViewWriteText?.setPlaceholder(str: NSLocalizedString("TypeMessage", comment: ""), fontSize: 14)
    }
    
    ///MARK:- Setting up GroupChat Cases
    func setupGrpChatTxtField() {
        
        if(^self.model?.isExpired ) {
            self.txtViewSetUp("GameOverMessage".localized, false, false, true)
            return
            
        } else if (^self.model?.isWithdrawn) {
            self.txtViewSetUp("GameLeftMessage".localized, false, false, true)
            return
            
        } else if (^self.model?.isCancelled) {
            self.txtViewSetUp("Game has been cancelled".localized, false, false, true)
            return
            
        } else if( ^self.model?.isTimer ) {
            self.setupGameProgress(^self.model?.timeLeft?.toDouble)
            return
            
        } else {
            self.txtViewSetUp("", true, true, false)
        }
    }
    
    func setupCustomGroupTextField() {
        if (^self.model?.hasLeftTheGroup) {
            self.txtViewSetUp("You are no longer a participant".localized, false, false, true)
            return
            
        } else if ^self.model?.isDeleted {
            self.txtViewSetUp("This group has been deleted".localized, false, false, true)
            return
            
        } else {
            self.txtViewSetUp("", true, true, false)
        }
    }
    
    ///MARK:- Set up TextView
    func txtViewSetUp(_ txt : String? , _ isEnabled : Bool? , _ isUserIntraction : Bool? , _ isHideMoreBtn : Bool?) {
        
        txtViewWriteText?.text = ^txt
        self.btnMore?.isHidden = ^isHideMoreBtn
        txtViewWriteText?.checkPlaceholder()
        btnSendMsg?.isEnabled = ^isEnabled
        btnLocation.isEnabled = ^isEnabled
        btnAudio.isEnabled = ^isEnabled
        btnImage.isEnabled = ^isEnabled
        txtViewWriteText?.isUserInteractionEnabled = ^isUserIntraction
        
    }
    
    ///MARK:- Block USer
    func blockUser (_ isBlock : Bool?) {
        
        if(^isBlock) {
            let message = L102Language.isRTL ? "متاكد من حجب اللاعب؟" : "Are you sure you want to block this user?".localized
            UtilityFunctions.show(alert: "Confirm".localized , message: message, buttonText: L102Language.isRTL ? "حجب" :"Block".localized) { [weak self] in
                self?.apiBlockUser(^isBlock)
            }
        } else {
            self.apiBlockUser(^isBlock)
        }
    }
    
    ///MARK:- Mute UnMute Chat
    func muteGroup(_ isMute : Bool?) {
        
        self.apiMuteGroup(^isMute)
    }
    
    //MARK:- Add Message to the chat
    func addNewMessageToChat(msg : ChatMessage?,allowBlank:Bool = false,isDoNotCheckAutoMessage:Bool = false) {
        
        guard let message = msg  else {return}
        let msg = message.text?.replacingOccurrences(of: "\u{ef}", with: "", options:  NSString.CompareOptions.literal, range: nil)
        if(message.type == .text && ^msg ==  "") && !allowBlank{
            return
        }
        
        let results: [ChatMessage] = self.arrChatList.filter() { (/$0.msgId == ^message.msgId && !((^message.msgId).isEmpty)) }
        
        guard results.isEmpty else { return }
        
        let senderId = message.senderId?._id ?? message.senderId2
        let filterResults = (self.chatColors.filter() { senderId == $0.userId })
        if !filterResults.isEmpty {
            message.color = filterResults.first?.color
            
        } else {
            let colorObj = ChatColor(userId: senderId)
            self.chatColors.append(colorObj)
            message.color = colorObj.color
        }
       
        
        self.arrChatList.append(message)
        tableDatasource?.items = self.arrChatList
        tableView?.beginUpdates()
        let index = IndexPath(row: self.arrChatList.count - 1, section: 0)
        tableView?.insertRows(at: [index], with: .bottom)
        tableView?.endUpdates()
        
        if (self.lastScrollOffsetOfNewMessage - Double(tableView.contentOffset.y) >= 56  && ^message.senderId?._id != ^UserSingleton.shared.loggedInUser?.data?._id){
                       
            lblNewMessageCount.text = (^lblNewMessageCount.text?.toInt() + 1).toString
            btnArrowShowNewMessage.superview?.superview?.isHidden = false
            
        }else {
            
            scrollChatTableToLast()
            
        }
        
        if (isGrintaSupport && isFromDiscover && isDoNotCheckAutoMessage == false && ^isFromCamp == false){
            //other user message
            if (^message.senderId?._id != ^UserSingleton.shared.loggedInUser?.data?._id){
                
                isRecievedMessageFromGrintafy = true
                
            }else if ((^message.senderId?._id == ^UserSingleton.shared.loggedInUser?.data?._id) && isAutoMessageTimerStarted == false){
                
                self.isAutoMessageTimerStarted = true
                
                ez.runThisAfterDelay(seconds: 10) {
                    
                    if (^self.isRecievedMessageFromGrintafy == false){
                        
                        
                        self.sendAutoSupportMessage()
                        
                        
                    }
                    
                }
                
            }
        }
        
//        scrollChatTableToLast()
    }
    
    func sendAutoSupportFirstMessage(){
        
        let messageObj = ChatMessage()
       messageObj.senderId = PlayerLoginData(_id: ^UserSingleton.shared.supportChatData?._id, userName: ^UserSingleton.shared.supportChatData?.fullName, profilePicURL: nil)
        messageObj.type = .text
        messageObj.text = L102Language.isRTL ? "حياك يا كابتن في قرنتافاي 👋 هذه خدمة الرد الالي إذا كنت بحاجة إلى أي مساعدة أرسل استفسارك هنا وسنعاود الرد في أقرب وقت ممكن" : "Welcome to Grintafy Captain! 👋 This is Grintafy live chat, if you need any help or inquiry send us a message and we will get back to you as soon as possible!"
        messageObj.date = Int64((Date().millisecondsSince1970))
        addNewMessageToChat(msg: messageObj,isDoNotCheckAutoMessage: true)
        
    }
    
    func sendAutoSupportMessage(){
        
        let messageObj = ChatMessage()
       messageObj.senderId = PlayerLoginData(_id: ^UserSingleton.shared.supportChatData?._id, userName: ^UserSingleton.shared.supportChatData?.fullName, profilePicURL: nil)
        messageObj.type = .text
        messageObj.text = L102Language.isRTL ?
        "حياك يا كابتن في قرنتافاي 👋 هذه خدمة الرد الالي، إذا كنت بحاجة إلى أي مساعدة أرسل استفسارك هنا وسنعاود الرد في أقرب وقت!"
        : "Welcome to Grintafy Captain! 👋 This is Grintafy live chat, we got your message and will get back to you as soon as possible!"
        messageObj.date = Int64((Date().millisecondsSince1970))
        addNewMessageToChat(msg: messageObj)
        
        
    }
    
    @IBAction func attachImageButtonAction(_ sender: Any) {
        
        
        
        if ((^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^model?.clubAccount && UserSingleton.shared.isGrintafyPlusAvail && ^model?.basicTryout == false){
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.chat_club
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        
        let isGroup = (chatType == .gameGroup || chatType == .customGroup)
        if ^model?.heBlock && !(isGroup)  {
            self.view.endEditing(true)
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "BlockedByOtherMessage".localized, type: .info)
            return
            
        } else if ^model?.iBlock  &&  !(isGroup)  {
            self.view.endEditing(true)
            Alerts.shared.show(alert: "alertTitle.alert".localized, message: "BlockMessage".localized, type: .info)
            return
        }
        
        shouldJoinLeaveGroup = false
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        CameraGalleryPickerBlock.sharedInstance.isCropRequiredForMessage = false
        CameraGalleryPickerBlock.sharedInstance.pickerImageVideo( pickedListner: {[weak self] (img, video, type, videoUrl) in
            
            guard let captionVC = R.storyboard.chat.mediaMessageCaptionViewController() else { return }
            
            captionVC.recieverData = self?.recieverData
            captionVC.chatType = self?.chatType ?? .individual
            captionVC.delegate = self
            
            if (type == "image") {
                captionVC.imageMain = img
                captionVC.msgType = .image
                
            } else if(type == "video") {
                captionVC.imageMain = img
                captionVC.video = video
                captionVC.videoUrl = videoUrl
                captionVC.msgType = .video
            }
            
            CameraGalleryPickerBlock.sharedInstance.isCropRequiredForMessage = true
            self?.pushVC(captionVC)
            
        }) {}
    }
    
    @IBAction func addLocationBtnAction(_ sender: Any) {
        
        if ((^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^model?.clubAccount && UserSingleton.shared.isGrintafyPlusAvail && ^model?.basicTryout == false){
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.chat_club
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        
        shouldJoinLeaveGroup = false
        ez.runThisInMainThread {
            guard let vc = R.storyboard.pickupGame.checkInPlacePickerViewController() else{return}
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
            
        }
        
        //        Utility.shared.getPlacePicker {[weak self] (coordinates, address, name, _,_,_) in
        //            self?.didSelectLocation(latitude: coordinates.latitude, longitude: coordinates.longitude)
        //        }
    }
    
    func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        self.didSelectLocation(latitude: coordinates.latitude, longitude: coordinates.longitude)
    }
    
    @IBAction override func btnBack(_ sender: UIButton) {
        commonGameId = ""
        if (chatType == .gameGroup || chatType == .customGroup) && shouldJoinLeaveGroup {
            let key = (chatType == .gameGroup ? SocketKeys.gameId.rawValue : SocketKeys.groupId.rawValue)
            let sendMessageParam : [String : Any] = [key : ^recieverData?.id]
            SocketIOManager.sharedInstance.leaveGroupChat(chatType: self.chatType, data: sendMessageParam as! [String : String], completionHandler: { (_) in
            })
        }
        
        if (totalMessagesCount != arrChatList.count){
            
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : self.chatType])
            
        }
        clouserBack?()
        super.btnBack(sender)
    }
    
    func didSelectLocation(latitude: Double, longitude: Double) {
        let isGroup = (chatType == .gameGroup || chatType == .customGroup)
        if ^model?.heBlock && !(isGroup)  {
            self.view.endEditing(true)
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "BlockedByOtherMessage".localized, type: .info)
            
        } else if ^model?.iBlock  &&  !(isGroup)  {
            self.view.endEditing(true)
            Alerts.shared.show(alert: "alertTitle.alert".localized, message: "BlockMessage".localized, type: .info)
            
        } else  {
            sendLocationMessage(latitude: latitude, longitude: longitude)
        }
    }
}

//MARK:- Button Action - Chat Side Menu , Send Message
extension ChatViewController {
    
    @IBAction func actionShowChatOptions(_ sender: UIButton) {
        self.view.endEditing(true)
        
        sender.ownExclusiveTouch()
        
        let shareOption = chatType == .customGroup ? ["Share group link".localized] : []

        if (chatType == .gameGroup || chatType == .customGroup) {
            
            let isAllowed = !(^model?.disableChat)
            let isCreator = ^model?.isCreator
            let chatAllowOptions = isCreator ? (isAllowed ? ["Disable participant to chat".localized] : ["Enable participant to chat".localized]) : []
            let options = !(^model?.isMute) ? [(L102Language.isRTL ? "اغلق التنبيهات" : "Mute".localized)] : [(L102Language.isRTL ? "فعل التنبيهات" : "UnMute".localized)]
            
            UtilityFunctions.showActionSheetWithStringButtons(buttons: chatAllowOptions + options + shareOption) { [weak self] (str) in
                
                if str == (L102Language.isRTL ? "اغلق التنبيهات" : "Mute".localized) {
                    self?.muteGroup(true)
                } else if str == (L102Language.isRTL ? "فعل التنبيهات" :"UnMute".localized) {
                    self?.muteGroup(false)
                }
                
                if (str == "Enable participant to chat".localized) {
                    self?.apiDisableChatForParticipants(isDisable: false)
                } else if (str == "Disable participant to chat".localized) {
                    self?.apiDisableChatForParticipants(isDisable: true)
                    
                }else if str == ("Share group link".localized) {
                    self?.didTapShareGroupLink()
                }
                
            }
        } else {
            let options =  !(^model?.iBlock) ? [(L102Language.isRTL ? "حجب" : "Block".localized)] : [(L102Language.isRTL ? "الغاء الحجب" : "UnBlock".localized)]
            UtilityFunctions.showActionSheetWithStringButtons(buttons: options) { [weak self] (str) in
                
                if str == (L102Language.isRTL ? "حجب" :"Block".localized) {
                    self?.blockUser(true)
                }
                else if str == (L102Language.isRTL ? "الغاء الحجب" :"UnBlock".localized) {
                    self?.blockUser(false)
                }
            }
        }
    }
    
    func didTapShareGroupLink(){
        
        DispatchQueue.main.async {
                GIFLoader.shared.showGIFLoaderXib()
        }
        
        switch chatType {
        
        case .customGroup:
            
            self.CreateBranchIOLink(type: DeeplinkType.chatCustomGroup.rawValue , id : ^model?.group?._id, txt: ^model?.group?.groupName)
            
        case .gameGroup:
            
            self.CreateBranchIOLink(type: DeeplinkType.chatGameGroup.rawValue , id : ^model?.group?._id, txt: ^model?.group?.groupName)
            
        default:
            
            break
            
        }
        
    }
    
    
    @IBAction func actionSendMessage(_ sender: UIButton) {
        
        if ((^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^model?.clubAccount && UserSingleton.shared.isGrintafyPlusAvail && ^model?.basicTryout == false){
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.chat_club
            ez.topMostVC?.present(vc, animated: false)
            return
        }
        
        let isGroup = (chatType == .gameGroup || chatType == .customGroup)
        if ^model?.heBlock && !(isGroup)  {
            self.view.endEditing(true)
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "BlockedByOtherMessage".localized, type: .info)
            
        } else if ^model?.iBlock  &&  !(isGroup)  {
            self.view.endEditing(true)
            Alerts.shared.show(alert: "alertTitle.alert".localized, message: "BlockMessage".localized, type: .info)
            
        } else  {
            if(^txtViewWriteText?.text.trim() != "") {
                sendStopTyping()
                isTyping = false
                socketEmitTextMessage(txt: ^txtViewWriteText?.text.trim())
            }
        }
    }
    
    @IBAction func clickedImageAndTitle(_ sender: Any) {
        switch chatType {
        case .individual:
            shouldJoinLeaveGroup = false
            
            let isGroup = (chatType == .gameGroup || chatType == .customGroup)
            if ^model?.heBlock && !(isGroup) || ^model?.iBlock  &&  !(isGroup)  {
              
                let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
                vc.otherUserId = recieverData?.id
                self.pushVC(vc)
                
            }else{
                
                let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
                vc.otherUserId = recieverData?.id
                self.pushVC(vc)
            }
            
        case .gameGroup:
            if(^self.isGameDetailOpen) {
                self.popVC()
            } else {
                self.apiGetGameDetails(gameId: self.recieverData?.id, gameType: gameSelectionType(keyType: self.model?.keyType), isCreator: (^self.model?.isCreator) ? "true" : "false")
            }
            
        case .customGroup:
            if let chatGroupInfoVC = R.storyboard.chat.chatGroupInfoViewController() {
                chatGroupInfoVC.groupId = recieverData?.id
                chatGroupInfoVC.groupName = recieverData?.name
                chatGroupInfoVC.groupImageUrl = recieverData?.profilePicURL
                chatGroupInfoVC.delegateEditGroup = self
                chatGroupInfoVC.hasLeftTheGroup = ^model?.hasLeftTheGroup
                chatGroupInfoVC.isDeleted = ^model?.isDeleted
                shouldJoinLeaveGroup = false
                self.pushVC(chatGroupInfoVC)
            }
        }
    }
    
    func gameSelectionType(keyType: Int?) -> GameSectionType {
        guard let keyType = keyType else {
            return .Played
        }
        
        switch keyType {
        case 1:
            return .Created
            
        case 2:
            return .Requested
            
        case 3:
            return .SendRequest
            
        case 5:
            return .Upcoming
            
        default:
            return .Played
        }
    }
    
    //MARK: - EditGroupDelegate
    func didEditInfo(imageUrl: String?, name: String?) {
        recieverData?.name = name
        recieverData?.profilePicURL = imageUrl
        
        lblSenderName?.text = recieverData?.name
        imgSender.data = model
        if let imgUser = recieverData?.profilePicURL, !imgUser.isEmpty {
            imgSender?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: imgSender?.image, options: .highPriority, completed: nil)
            imgGroup?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: imgGroup?.image, options: .highPriority, completed: nil)
            
        }
        
        imgSender.shield = model?.shield
        imgSender.isFemale = model?.gender == "female"
    }
    
    func didAddPlayers(playerCount: Int) {
        model?.group?.members = playerCount
        setupStatusLabel()
    }
    
    func didRemoveOtherPlayer() {
        //now handled by socket
        //model?.group?.members -= 1
        //setupStatusLabel()
    }
    
    func didLeftGroup() {
        model?.hasLeftTheGroup = true
        setupCustomGroupTextField()
    }
}

//MARK: -   Chat table View Handling functions
extension ChatViewController {
    
    //Header Refresh
    func headerRefresh() {
        
        let header = tableView?.setUpHeaderRefresh { [weak self] in
            
            if(^self?.arrChatList.count != 0) {
                self?.messageId = ^self?.arrChatList[0].id
                ^self?.messageId == "" ? print("") : self?.apiGetIndividualChat(self?.messageId)
            }
            
            ez.dispatchDelay(0.8, closure: {
                                self?.tableView?.endHeaderRefreshing()})
        }
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
}

//MARK:- API Functions For Chat history or listing
extension ChatViewController {
    
    func apiGetIndividualChat(_ messageId : String?) {
        if isChatApiPending {
            return
        }
        isChatApiPending = true
        if chatType == .customGroup {
            apiGetCustomGroupChat(messageId)
            return
        }
        commonGameId = ^recieverData?.id

        APIManager.shared.request(with: HomeEndPoint.getIndividualChat(userId: (chatType == .gameGroup ? nil : ^recieverData?.id), messageId: messageId, limit: ^limit.toString, gameId: (chatType == .gameGroup ?  ^recieverData?.id :  nil)), completion: {[weak self] (response) in
            self?.isChatApiPending = false
            self?.shouldShowLoader = false
            
            switch response {
            
            case .success(let responseValue ):
                
                self?.handleChatApi(response: responseValue, messageId: messageId)
                self?.containerView.isHidden = false
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: shouldShowLoader)
    }
    
    func getSupportChat() {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getSupportAccount(camp: isFromCamp), completion: { [weak self] (response) in
            
            switch response {
            case .success(let data):
                
                guard let supportData = data as? ChatLogData else {
                    return
                }
               
                
                UserSingleton.shared.supportChatData = supportData
                self?.setDataOfChatSupport()
                
            case .failure(let errorMsg, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
            }
            
            
        }, loader: false)
        
    }
    
    func apiDisableChatForParticipants(isDisable:Bool){
        
        let isDisableStr =  isDisable ? "true" : "false"
        APIManager.shared.request(with: GameEndPoint.disableChat(gameId: (chatType == .gameGroup ? ^recieverData?.id : nil), groupId: (chatType == .customGroup ? ^recieverData?.id : nil), status: isDisableStr) , completion: {[weak self] (response) in
            
            switch response {
            case .success( _) :
                
                self?.model?.disableChat = ^isDisable
                
                let sendMessageParam : [String : Any] = [
                    "roomId" : ^self?.recieverData?.id,
                    "status" : isDisable
                ]
                
                SocketIOManager.sharedInstance.disableChat(data: sendMessageParam) { (response) in
                    
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiGetCustomGroupChat(_ messageId : String?) {
        
        APIManager.shared.request(with: HomeEndPoint.getGroupMessages(groupId: self.recieverData?.id, messageId: messageId, limit: limit), completion: {[weak self] (response) in
            self?.isChatApiPending = false
            self?.shouldShowLoader = false
            
            switch response {
            
            case .success(let responseValue ):
                
                self?.handleChatApi(response: responseValue, messageId: messageId)
                self?.containerView.isHidden = false
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: shouldShowLoader)
    }
    
    func handleChatApi(response: AnyObject?, messageId: String?) {
        
        self.containerView.isHidden = false
        self.isChatApiPending = false
        self.shouldShowLoader = false
        
        guard let model = response as? ChatSummaryModel , let chatModel = model.data?.messages else {return}
        self.model =  model.data
        self.setupStatusLabel()
        if(^self.arrChatList.count == 0 || messageId == nil) {
            self.arrChatList = chatModel
            
        } else {
            let arrayChatList = self.arrChatList
            let arrChat =  chatModel.map{$0}
            self.arrChatList = arrChat + arrayChatList
            
            //remove duplicates
            var msgIDArray = [String]()
            var results = [ChatMessage]()
            for msgObj in self.arrChatList {
                if let msgId = msgObj.msgId, !msgIDArray.contains(msgId) {
                    msgIDArray.append(msgId)
                    results.append(msgObj)
                }
            }
            self.arrChatList = results
            //
        }
        self.refreshCurrentAudioIndex()
        self.addColorToMessages()
        
        self.tableDatasource?.items = self.arrChatList
        self.tableView.reloadData()
        self.emitSeenAckForLastMsgAfterApi()
        
        if chatType == .gameGroup {
            if !(model.data?.isExpired ?? true), ^(model.data?.isTimer) {
                self.timeLeft  = CLongLong(Date().millisecondsSince1970/1000 ) -  abs(CLongLong(model.data?.timeLeft ?? 0))
                self.seconds = CLong((model.data?.timeLeft ?? 0)) / 1000 //- NSTimeZone.local.secondsFromGMT()
                self.runTimer()
                
            } else {
                self.setupGrpChatTxtField()
            }
            
        } else if chatType == .customGroup {
            recieverData?.name = model.data?.group?.groupName
            recieverData?.profilePicURL = model.data?.group?.groupImage?.thumbnail
            setUpOtherUserInfo()
            self.setupCustomGroupTextField()
        }
        
        ^messageId == "" ? self.scrollChatTableToLast() : print("")
        
        if messageId?.isBlank ?? true {
            
            if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
                vc.getLatestUnreadChatCount()
            }
            
            if chatType == .customGroup {
                if !(^model.data?.hasLeftTheGroup), !(^model.data?.isDeleted) {
                    
                    let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^recieverData?.id]
                    
                    SocketIOManager.sharedInstance.joinGroupChat(chatType: self.chatType, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                        
                    })
                    
                }
            }
            
        }
        
        self.totalMessagesCount = self.arrChatList.count
    }
    
    func setDataOfChatSupport(){
        
        
        self.containerView.isHidden = false
        self.isChatApiPending = false
        self.shouldShowLoader = false
    
        self.model = UserSingleton.shared.supportChatData
        self.recieverData = (id : ^self.model?._id , name : ^self.model?.fullName, profilePicURL : ^self.model?.profilePicURL?.thumbnail)
        self.setupStatusLabel()
        self.arrChatList = []
        setUpOtherUserInfo()

        self.refreshCurrentAudioIndex()
        self.addColorToMessages()
        
        self.tableDatasource?.items = self.arrChatList
        self.tableView.reloadData()
//        self.emitSeenAckForLastMsgAfterApi()
        

//        /messageId == "" ? self.scrollChatTableToLast() : print("")
        
        self.totalMessagesCount = self.arrChatList.count
        
        if isFirstTimeOpeningSupport{
            sendAutoSupportFirstMessage()
        }
    }
    
    func emitSeenAckForLastMsgAfterApi() {
        for (_, msg) in arrChatList.enumerated().reversed() {
            if !(^msg.myMessage) {
                
                switch chatType {
                case .individual:
                    sendSeenAckForIndividual(message: msg)
                    
                case .gameGroup:
                    sendSeenAckForGame(message: msg)
                    
                case .customGroup:
                    sendSeenAckForGroup(message: msg)
                }
                
                break
            }
        }
        
    }
    
    //MARK: - Block User
    func apiBlockUser(_ isBlock : Bool?) {
        
        let isBlock = ^isBlock ? "true" : "false"
        
        APIManager.shared.request(with: GameEndPoint.blockPlayer(playerId : ^recieverData?.id, isBlock : isBlock) , completion: {[weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)

                guard let resDict = responseValue as? NSDictionary else { return }
                if let dict = resDict["data"] as? Dictionary<AnyHashable, Any> {
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: ^(dict["customMessage"] as? String), type: .info)
                }
                self?.popVC()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    ///Mute Group
    func apiMuteGroup(_ isMute : Bool?) {
        
        let isMuteStr = ^isMute ? "true" : "false"
        APIManager.shared.request(with: HomeEndPoint.muteChat(gameId: (chatType == .gameGroup ? ^recieverData?.id : nil), groupId: (chatType == .customGroup ? ^recieverData?.id : nil), status: isMuteStr) , completion: {[weak self] (response) in
            
            switch response {
            case .success( _) :
                self?.model?.isMute = ^isMute
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
        
    }
}

//MARK:- Growing Text View Delegate
extension ChatViewController :  GrowingTextViewDelegate {
    
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.scrollChatTableToLast()
            self?.view.layoutIfNeeded()
        }
    }
    
    override func textViewDidChange(_ textView: UITextView) {
        textView.checkPlaceholder()
        if textView.text.isEmpty {
            sendStopTyping()
            isTyping = false
        } else if !isTyping && textView.text.count > 1 {
            isTyping = true
            sendStartTyping()
        }
        timeLastEmitForTyping = Date().timeIntervalSince1970
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {[weak self] in
            if Date().timeIntervalSince1970 > (^self?.timeLastEmitForTyping + 1.0) {
                self?.sendStopTyping()
                self?.isTyping = false
            }
        }
    }
}

//MARK:- extension Socket for Chat
extension ChatViewController: MediaCaptionDelegate {
    //MARK: MediaCaptionDelegate
    func sendMediaMessageAfterCaption(image: UIImage?, video: Data?, videoExtensions: [String]?, caption: String?, localMediaUrl: URL?, msgType: MessageType) {
        if msgType == .image, let img = image {
            apiUploadMediaToServer(img: [img], video: nil, videoExtensions: videoExtensions, audio: nil, audioDuration: nil, localMediaUrl: localMediaUrl, caption: caption, type: msgType)
            
        } else if msgType == .video, let img = image, let video = video {
            
            
            let compressedURL = NSURL.fileURL(withPath: NSTemporaryDirectory() + UUID().uuidString + ".mp4")
            DispatchQueue.main.async {
                    GIFLoader.shared.showGIFLoaderXib()
            }
            
            
            guard let mediaUrl = localMediaUrl else {
                return
            }
            
            self.compressVideo(inputURL: (mediaUrl) as URL,
                               outputURL: compressedURL) { exportSession in
                
                guard let session = exportSession else {
                    
                    GIFLoader.shared.hideGIFLoaderXib()
                    
                    return
                }
                
                switch session.status {
                
                case .unknown:
                    break
                    
                case .waiting:
                    break
                    
                case .exporting:
                    break
                    
                case .completed:
                    guard let compressedData = try? Data(contentsOf: compressedURL) else {
                        GIFLoader.shared.hideGIFLoaderXib()

                        return
                    }
                    
                    
                    print("File size after compression: \(Double(compressedData.count / 1048576)) mb")
                    
                    
                    DispatchQueue.main.async {
                        
                        self.apiUploadMediaToServer(img: [img], video: [compressedData], videoExtensions: videoExtensions, audio: nil, audioDuration: nil, localMediaUrl: localMediaUrl, caption: caption, type: msgType)
                        
                        
                    }
                case .failed:
                    GIFLoader.shared.hideGIFLoaderXib()
                    
                    break
                case .cancelled:
                    GIFLoader.shared.hideGIFLoaderXib()
                    
                    break
                }
            }
            
            //            apiUploadMediaToServer(img: [img], video: [video], videoExtensions: videoExtensions, audio: nil, audioDuration: nil, localMediaUrl: localMediaUrl, caption: caption, type: msgType)
        }
    }
    
    func compressVideo(inputURL: URL,
                       outputURL: URL,
                       handler:@escaping (_ exportSession: AVAssetExportSession?) -> Void) {
        
        let urlAsset = AVURLAsset(url: inputURL, options: nil)
        guard let exportSession = AVAssetExportSession(asset: urlAsset,
                                                       presetName: AVAssetExportPresetMediumQuality) else {
            handler(nil)
            
            return
        }
        
        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = true
        exportSession.exportAsynchronously {
            handler(exportSession)
        }
    }
    
    //MARK: initializeChat
    @objc func initializeChat() {
        
        switch chatType {
        case .individual:
            addIndividualChatHandlers()
            
        case .gameGroup:
            addGameChatHandlers()
            
        case .customGroup:
            addCustomGroupChatHandlers()
        }
        
        addTypingHandlers()
    }
    
    func addIndividualChatHandlers() {
        SocketIOManager.sharedInstance.messageFromServer({[weak self] (message) in
            guard let receivedMsg = message  else {return}
            let id = receivedMsg.senderId != nil ? receivedMsg.senderId?._id :  receivedMsg.senderId2
            if id == self?.recieverData?.id {
                self?.addNewMessageToChat(msg: message)
                
                self?.sendSeenAckForIndividual(message: receivedMsg)
            }
        })
        
        SocketIOManager.sharedInstance.blockActionHandler = { [weak self] (hasBlocked, blockedById) in
            if self?.recieverData?.id == blockedById {
                self?.model?.heBlock = hasBlocked
                self?.setupStatusLabel()
            }
        }
        
        SocketIOManager.sharedInstance.messageSeenListner {[weak self] (ackObj) in
            if ackObj?.senderId == self?.recieverData?.id {
                self?.handleMessageSeenCallback(messageId: ackObj?.messageId, messageStatus: ackObj?.messageStatus)
            }
        }
        
        SocketIOManager.sharedInstance.lastSeenListner {[weak self] (statusObj) in
            if statusObj?.senderId == self?.recieverData?.id {
                self?.model?.lastSeen = statusObj?.lastSeen
                self?.model?.isOnline = ^statusObj?.isOnline
                self?.setupStatusLabel()
            }
        }
    }
    
    func handleMessageSeenCallback(messageId: String?, messageStatus: MessageStatus?) {
        //make all messages status seen above this message
        var indexesToReload = [IndexPath]()
        for (index, msg) in (self.arrChatList).enumerated() {
            if messageStatus == .seen && msg.messageStatus != .seen {
                msg.messageStatus = .seen
                indexesToReload.append(IndexPath(row: index, section: 0))
                
                if msg.msgId == messageId {
                    break
                }
            } else if messageStatus == .delivered && msg.messageStatus != .seen {
                msg.messageStatus = .delivered
                indexesToReload.append(IndexPath(row: index, section: 0))
                
                if msg.msgId == messageId {
                    break
                }
            }
        }
        self.tableDatasource?.items = self.arrChatList
        if !indexesToReload.isEmpty {
            self.tableView.reloadRows(at: indexesToReload, with: .none)
        }
    }
    
    func sendSeenAckForIndividual(message: ChatMessage) {
        let id = message.senderId != nil ? message.senderId?._id :  message.senderId2
        let sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^self.userData?._id ,
            SocketKeys.messageId.rawValue : ^message.msgId,
            SocketKeys.receiverId.rawValue : ^id,
            SocketKeys.date.rawValue : ^self.sendMsgTime,
        ]
        SocketIOManager.sharedInstance.sendReadMessageACK(data:  sendMessageParam as! [String : String], confirmation: { (_, _,_)  in
        })
    }
    
    func addGameChatHandlers() {
        SocketIOManager.sharedInstance.groupMessageFromServer({[weak self] (message) in
            guard let receivedMsg = message  else {return}
            let id = receivedMsg.senderId != nil ? receivedMsg.senderId?._id :  receivedMsg.senderId2
            guard receivedMsg.gropGameId == self?.recieverData?.id else { return }
            if (id != self?.userData?._id  ) {
                self?.addNewMessageToChat(msg: message)
                
                self?.sendSeenAckForGame(message: receivedMsg)
            }
        })
        
        SocketIOManager.sharedInstance.messageSeenListner {[weak self] (ackObj) in
            if ackObj?.gameId == self?.recieverData?.id {
                self?.handleMessageSeenCallback(messageId: ackObj?.messageId, messageStatus: ackObj?.messageStatus)
            }
        }
    }
    
    func sendSeenAckForGame(message: ChatMessage) {
        
        let sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^self.userData?._id ,
            SocketKeys.messageId.rawValue : ^message.msgId,
            SocketKeys.gameId.rawValue : ^self.recieverData?.id,
            SocketKeys.date.rawValue : ^self.sendMsgTime,
        ]
        SocketIOManager.sharedInstance.sendReadMessageACK(data:  sendMessageParam as! [String : String], confirmation: { (_, _,_) in
        })
    }
    
    func addCustomGroupChatHandlers() {
        SocketIOManager.sharedInstance.customGroupMessageFromServer({[weak self] (message) in
            guard let receivedMsg = message  else {return}
            let id = receivedMsg.senderId != nil ? receivedMsg.senderId?._id :  receivedMsg.senderId2
            
            guard receivedMsg.groupId == self?.recieverData?.id else { return }
            
            if receivedMsg.type == .info {
                self?.addNewMessageToChat(msg: message)
                
                if receivedMsg.subType == MessageSubType.left.rawValue {
                    self?.model?.group?.members = receivedMsg.memberCount
                    self?.setupStatusLabel()
                    
                    if receivedMsg.leftMemberId == self?.userData?._id {
                        //admin removed you
                        self?.model?.hasLeftTheGroup = true
                        self?.setupCustomGroupTextField()
                        let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^self?.recieverData?.id]
                        SocketIOManager.sharedInstance.leaveGroupChat(chatType: .customGroup, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                        })
                    }
                    
                } else if receivedMsg.subType == MessageSubType.add.rawValue {
                    self?.model?.group?.members = receivedMsg.memberCount
                    self?.setupStatusLabel()
                    
                    if (^self?.model?.hasLeftTheGroup) && ^(receivedMsg.members?.contains(^self?.userData?._id)) {
                        //admin added you
                        self?.model?.hasLeftTheGroup = false
                        self?.setupCustomGroupTextField()
                        self?.model?.group?.members = receivedMsg.memberCount
                        self?.setupStatusLabel()
                        let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^self?.recieverData?.id]
                        SocketIOManager.sharedInstance.joinGroupChat(chatType: .customGroup, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                        })
                    }
                } else if receivedMsg.subType == MessageSubType.delete.rawValue {
                    //admin deleted group
                    self?.model?.isDeleted = true
                    self?.setupCustomGroupTextField()
                    let sendMessageParam : [String : Any] = [SocketKeys.groupId.rawValue : ^self?.recieverData?.id]
                    SocketIOManager.sharedInstance.leaveGroupChat(chatType: .customGroup, data: sendMessageParam as! [String : String], completionHandler: { (_) in
                    })
                } else if receivedMsg.subType == MessageSubType.groupInfoChanged.rawValue {
                    
                    if let name = receivedMsg.groupInfoData?.name {
                        self?.recieverData?.name = name
                    }
                    if let image = receivedMsg.groupInfoData?.images?.original {
                        self?.recieverData?.profilePicURL = image
                    }
                    self?.setUpOtherUserInfo()
                }
                
            } else if (id != self?.userData?._id  ) {
                //handle normal message
                self?.addNewMessageToChat(msg: message)
                self?.sendSeenAckForGroup(message: receivedMsg)
            }
        })
        
        SocketIOManager.sharedInstance.messageSeenListner {[weak self] (ackObj) in
            if ackObj?.groupId == self?.recieverData?.id {
                self?.handleMessageSeenCallback(messageId: ackObj?.messageId, messageStatus: ackObj?.messageStatus)
            }
        }
    }
    
    func sendSeenAckForGroup(message: ChatMessage) {
        
        let sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^self.userData?._id ,
            SocketKeys.messageId.rawValue : ^message.msgId,
            SocketKeys.groupId.rawValue : ^self.recieverData?.id,
            SocketKeys.date.rawValue : ^self.sendMsgTime,
        ]
        SocketIOManager.sharedInstance.sendReadMessageACK(data:  sendMessageParam as! [String : String], confirmation: { (_, _,_) in
        })
    }
    
    func addTypingHandlers() {
        SocketIOManager.sharedInstance.startTypingListen { [weak self] (typingInfo) in
            guard let chatType = self?.chatType else { return }
            
            switch chatType {
            case .individual:
                if typingInfo?.senderId == self?.recieverData?.id, typingInfo?.senderId != self?.userData?._id {
                    self?.setTypingStatus(typingInfo?.senderName)
                }
                
            case .gameGroup:
                if typingInfo?.gameId == self?.recieverData?.id, typingInfo?.senderId != self?.userData?._id {
                    self?.setTypingStatus(typingInfo?.senderName)
                }
                
            case .customGroup:
                if typingInfo?.groupId == self?.recieverData?.id, typingInfo?.senderId != self?.userData?._id {
                    self?.setTypingStatus(typingInfo?.senderName)
                }
            }
        }
        
        SocketIOManager.sharedInstance.stopTypingListen { [weak self] (typingInfo) in
            
            guard let chatType = self?.chatType else { return }
            
            switch chatType {
            case .individual:
                if typingInfo?.senderId == self?.recieverData?.id, typingInfo?.senderId != self?.userData?._id {
                    self?.setupStatusLabel()
                }
                
            case .gameGroup:
                if typingInfo?.gameId == self?.recieverData?.id, typingInfo?.senderId != self?.userData?._id {
                    self?.setupStatusLabel()
                }
                
            case .customGroup:
                if typingInfo?.groupId == self?.recieverData?.id, typingInfo?.senderId != self?.userData?._id {
                    self?.setupStatusLabel()
                }
            }
        }
    }
    
    func setTypingStatus(_ fullname: String?) {
        if chatType == .individual {
            if ^model?.iBlock || ^model?.heBlock {
                self.lblStatus.text = ""
                
            } else {
                self.lblStatus.text = "Typing...".localized
            }
        } else {
            self.lblStatus.text = "\(^fullname) \("is typing...".localized)"
        }
    }
    
    //MARK: Send message to server
    func socketEmitTextMessage(txt : String?) {
        
        if(^txt != ""  && ^txt != "\u{ef}") {
            
            if isFromDiscover == false && !askedSupport && isGrintaSupport && chatType == .individual{
                
                sendChatSupportFirstMessage { [weak self] in
                    self?.isNeedReload = true
                    self?.socketEmitTextMessage(txt: txt)
                }
                return
            }
            
            sendMsgTime = String(format: "%.0f" ,(Date().millisecondsSince1970) )
            
//            self.addNewMessageToChat(msg: self.messageObjectForText(msg:^txt))
            self.txtViewWriteText?.text = ""
            txtViewWriteText?.checkPlaceholder()
            let language = L102Language.isRTL ? "AR" : L102Language.isSpanish ? "ES" : "EN"

            var sendMessageParam : [String : Any] = [
                SocketKeys.senderId.rawValue : ^userData?._id,
                SocketKeys.type.rawValue : MessageType.text.rawValue,
                SocketKeys.message.rawValue : ^txt,
                SocketKeys.date.rawValue : ^self.sendMsgTime,
                SocketKeys.language.rawValue: language
            ]
            
            switch chatType {
            
            case .individual:
                
                if !(^gameId?.askedSupport) && isGrintaSupport && isFromDiscover == false {
                    
                    sendMessageParam[SocketKeys.gameId.rawValue] = gameId?._id
                }
                
                sendMessageParam[SocketKeys.receiverId.rawValue] = ^recieverData?.id
                sendMessageParam[SocketKeys.online.rawValue] = ^self.model?.isOnline
                
            case .gameGroup:
                sendMessageParam[SocketKeys.gameId.rawValue] = ^recieverData?.id
                
            case .customGroup:
                sendMessageParam[SocketKeys.groupId.rawValue] = ^recieverData?.id
            }
            
            
            if chatType == .customGroup || chatType == .gameGroup {
                EventsManager.logEvent(withNameString: "SentGroupTextMessage", infoDictionary: nil)
                
            } else {
                EventsManager.logEvent(withNameString: "SentOneToOneTextMessage", infoDictionary: nil)
            }
            
            let valid = isValidString(^txt)
            if !valid{
                if let vc = ez.topMostVC{
                    Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message:
                                                "You can not include links in messages".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
                }
                return
            }
            self.addNewMessageToChat(msg: self.messageObjectForText(msg:^txt))
            SocketIOManager.sharedInstance.sendMessage(chatType: self.chatType, data: sendMessageParam ) {_ , _,_  in
            }
        }
    }
    
    func isValidString(_ input: String) -> Bool {
        let whitelist = whiteListedUrls//["grintafy.com", "grintafyapp.com", "cdn-assets.grintafy.com"]
        
        var normalized = input.lowercased()
        
        // Fix "h t t p s" or "h t t p"
        normalized = normalizePattern(input: normalized, pattern: #"\bh\s*t\s*t\s*p(?:s)?\b"#, replacement: { $0.replacingOccurrences(of: "\\s*", with: "", options: .regularExpression) })
        
        // Fix "w w w"
        normalized = normalizePattern(input: normalized, pattern: #"\bw\s*w\s*w\b"#, replacement: { $0.replacingOccurrences(of: "\\s*", with: "", options: .regularExpression) })
        
        // Replace " . " → ".", ": //" → "://", and remove all other spaces
        normalized = normalized.replacingOccurrences(of: #"\s*\.\s*"#, with: ".", options: .regularExpression)
        normalized = normalized.replacingOccurrences(of: #"\s*:\s*//\s*"#, with: "://", options: .regularExpression)
        normalized = normalized.replacingOccurrences(of: #"\s+"#, with: "", options: .regularExpression)
        
        // Extract and validate domain
        let pattern = #"(?:https?:\/\/)?(?:www\.)?([a-z0-9.-]+\.[a-z]{2,})(\/[^\s]*)?"#
        let regex = try! NSRegularExpression(pattern: pattern, options: .caseInsensitive)
        let matches = regex.matches(in: normalized, range: NSRange(normalized.startIndex..., in: normalized))
        
        for match in matches {
            if let domainRange = Range(match.range(at: 1), in: normalized) {
                let domain = String(normalized[domainRange])
                let isWhitelisted = whitelist.contains { allowed in
                    domain == allowed || domain.hasSuffix(".\(allowed)")
                }
                if !isWhitelisted {
                    return false
                }
            }
        }
        
        return true
    }

    /// Helper to allow regex match + dynamic replacement (closure-based)
    private func normalizePattern(input: String, pattern: String, replacement: (String) -> String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else {
            return input
        }
        let matches = regex.matches(in: input, range: NSRange(input.startIndex..., in: input))
        var newString = input
        for match in matches.reversed() {
            if let range = Range(match.range, in: newString) {
                let matched = String(newString[range])
                let replaced = replacement(matched)
                newString.replaceSubrange(range, with: replaced)
            }
        }
        return newString
    }
    
    func sendChatSupportFirstMessage(completion:@escaping ()->()){
        
        blockChatSupportMessageCompletion = completion
        
        sendMsgTime = String(format: "%.0f" ,(Date().millisecondsSince1970) )
        
        self.addNewMessageToChat(msg: self.messageObjectForText(msg:""),allowBlank: false)
        self.txtViewWriteText?.text = ""
        txtViewWriteText?.checkPlaceholder()
        
        var sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^userData?._id,
            SocketKeys.type.rawValue : MessageType.text.rawValue,
            SocketKeys.message.rawValue : "",
            SocketKeys.date.rawValue : ^self.sendMsgTime
        ]
        sendMessageParam[SocketKeys.receiverId.rawValue] = ^recieverData?.id
        sendMessageParam[SocketKeys.online.rawValue] = /self.model?.isOnline
        sendMessageParam[SocketKeys.gameId.rawValue] = gameId?._id
        SocketIOManager.sharedInstance.sendMessage(chatType: self.chatType, data: sendMessageParam ) {_ , _,_  in }
    }
    
    func sendLocationMessage(latitude: Double, longitude: Double) {
        
        if !askedSupport && isGrintaSupport && chatType == .individual && isFromDiscover == false{
            
            sendChatSupportFirstMessage { [weak self] in
                self?.isNeedReload = true
                self?.sendLocationMessage(latitude: latitude, longitude: longitude)
            }
            return
        }
        
        let staticMapUrl: String =  "https://maps.google.com/maps/api/staticmap?markers=icon:https://s3-us-west-2.amazonaws.com/grintafybucket/profilePic_1553753513888.png|\(latitude),\(longitude)&\("zoom=16&size=350x200")&sensor=true&maptype=satellite&zoom=16&key=AIzaSyAJOPZwX4i6qZLpX-Wod7xjlr0wtaIrdOI"
        
        sendMsgTime = String(format: "%.0f" ,(Date().millisecondsSince1970))
        
        self.addNewMessageToChat(msg: self.messageObjectForLocation(lattitude: latitude, longitude: longitude, staticUrl: staticMapUrl))
        
        var sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^userData?._id,
            SocketKeys.type.rawValue : MessageType.location.rawValue,
            SocketKeys.url.rawValue : staticMapUrl,
            SocketKeys.lat.rawValue : latitude,
            SocketKeys.long.rawValue : longitude,
            SocketKeys.date.rawValue : ^self.sendMsgTime
        ]
        
        switch chatType {
        case .individual:
            
            //            if !(/gameId?.askedSupport) && isGrintaSupport {
            //                sendMessageParam[SocketKeys.gameId.rawValue] = gameId?._id
            //            }
            //
            sendMessageParam[SocketKeys.receiverId.rawValue] = ^recieverData?.id
            sendMessageParam[SocketKeys.online.rawValue] = ^self.model?.isOnline
            
        case .gameGroup:
            sendMessageParam[SocketKeys.gameId.rawValue] = ^recieverData?.id
            
        case .customGroup:
            sendMessageParam[SocketKeys.groupId.rawValue] = ^recieverData?.id
        }
        
        if chatType == .customGroup || chatType == .gameGroup {
            EventsManager.logEvent(withNameString: "SentGroupLocationMessage", infoDictionary: nil)
            
        } else {
            EventsManager.logEvent(withNameString: "SentOneToOneLocationMessage", infoDictionary: nil)
        }
        
        SocketIOManager.sharedInstance.sendMessage(chatType: self.chatType, data: sendMessageParam ) {_ , _,_  in }
    }
    
    func sendMediaMessage(original: String?, thumbnail: String?, caption: String?, audioDuration: Int64?, localMediaUrl: URL?, msgType: MessageType) {
        
        if !askedSupport && isGrintaSupport && chatType == .individual && isFromDiscover == false{
            
            sendChatSupportFirstMessage { [weak self] in
                
                self?.isNeedReload = true
                self?.sendMediaMessage(original: original, thumbnail: thumbnail, caption: caption, audioDuration: audioDuration, localMediaUrl: localMediaUrl, msgType: msgType)
            }
            return
        }
        
        sendMsgTime = String(format: "%.0f" ,(Date().millisecondsSince1970) )
        
        self.addNewMessageToChat(msg: self.messageObjectForMedia(original: original, thumbnail: thumbnail, caption: caption, audioDuration: audioDuration, localMediaUrl: localMediaUrl, msgType: msgType))
        
        var sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : ^userData?._id,
            SocketKeys.type.rawValue : msgType.rawValue,
            SocketKeys.date.rawValue : ^self.sendMsgTime
        ]
        
        
        
        switch msgType {
        case .image:
            if let imageJson = ProfilePicURL(thumbnail: thumbnail, original: original)?.toJSON() {
                sendMessageParam[SocketKeys.image.rawValue] = imageJson
            }
            if(^caption != ""  && ^caption != "\u{ef}") {
                sendMessageParam[SocketKeys.message.rawValue] = ^caption
            }
            
        case .video:
            if let videoJson = ProfilePicURL(thumbnail: thumbnail, original: original)?.toJSON() {
                sendMessageParam[SocketKeys.video.rawValue] = videoJson
            }
            if(^caption != ""  && ^caption != "\u{ef}") {
                sendMessageParam[SocketKeys.message.rawValue] = ^caption
            }
            
        case .audio:
            sendMessageParam[SocketKeys.audio.rawValue] = original
            if let audioDuration = audioDuration {
                sendMessageParam[SocketKeys.audioDuration.rawValue] = String(audioDuration)
            }
            
        default:
            break
        }
        
        switch chatType {
        case .individual:
            
            //            if !(/gameId?.askedSupport) && isGrintaSupport {
            //                sendMessageParam[SocketKeys.gameId.rawValue] = gameId?._id
            //            }
            
            sendMessageParam[SocketKeys.receiverId.rawValue] = ^recieverData?.id
            sendMessageParam[SocketKeys.online.rawValue] = ^self.model?.isOnline
            
        case .gameGroup:
            sendMessageParam[SocketKeys.gameId.rawValue] = ^recieverData?.id
            
        case .customGroup:
            sendMessageParam[SocketKeys.groupId.rawValue] = ^recieverData?.id
        }
        
        if chatType == .customGroup || chatType == .gameGroup {
            EventsManager.logEvent(withNameString: "SentGroupMediaMessage", infoDictionary: nil)
            
        } else {
            EventsManager.logEvent(withNameString: "SentOneToOneMediaMessage", infoDictionary: nil)
        }
        
        SocketIOManager.sharedInstance.sendMessage(chatType: self.chatType, data: sendMessageParam ) {_ , _,_  in }
    }
    
    func sendStartTyping() {
        let typingInfo: TypingIndicatorData?
        switch chatType {
        case .individual:
            typingInfo = TypingIndicatorData(senderId: userData?._id, senderName: userData?.fullName, type: "Single", receiverId: recieverData?.id)
            
        case .gameGroup:
            typingInfo = TypingIndicatorData(senderId: userData?._id, senderName: userData?.fullName, type: "Game", gameId: recieverData?.id)
            
        case .customGroup:
            typingInfo = TypingIndicatorData(senderId: userData?._id, senderName: userData?.fullName, type: "Group", groupId: recieverData?.id)
        }
        
        SocketIOManager.sharedInstance.sendStartTyping(typingInfo?.toJSON() ?? [:])
    }
    
    func sendStopTyping() {
        isTyping = false
        let typingInfo: TypingIndicatorData?
        switch chatType {
        case .individual:
            typingInfo = TypingIndicatorData(senderId: userData?._id, senderName: userData?.fullName, type: "Single", receiverId: recieverData?.id)
            
        case .gameGroup:
            typingInfo = TypingIndicatorData(senderId: userData?._id, senderName: userData?.fullName, type: "Game", gameId: recieverData?.id)
            
        case .customGroup:
            typingInfo = TypingIndicatorData(senderId: userData?._id, senderName: userData?.fullName, type: "Group", groupId: recieverData?.id)
        }
        
        SocketIOManager.sharedInstance.sendStopTyping(typingInfo?.toJSON() ?? [:])
    }
    
    //MARK: - Api Upload Image & Video & Post
    func apiUploadMediaToServer(img: [UIImage]?, video: [Data]?, videoExtensions: [String]?, audio: [Data]?, audioDuration: Int64?, localMediaUrl: URL?, caption: String?, type: MessageType) {
        
        
        APIManager.shared.request(withImages: HomeEndPoint.uploadImageOrVideo, images: img , imageNames: ["imageToUpload"], videos: video, videosName: ["videoToUpload"], videoAssetName: "", videoExtentions: videoExtensions, audios: audio , audioNames : ["audioToUpload"], completion: { [weak self](response) in
            
            switch response {
            
            case .success(let responseValue):
                GIFLoader.shared.hideGIFLoaderXib()

                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                self?.sendMediaMessage(original: model.data?.original, thumbnail: model.data?.thumbnail, caption: caption, audioDuration: audioDuration, localMediaUrl: localMediaUrl, msgType: type)
                
            case.failure(let str, let msg):
                GIFLoader.shared.hideGIFLoaderXib()

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
    func addColorToMessages() {
        self.arrChatList.forEach({ (msg) in
            let senderId = msg.senderId?._id ?? msg.senderId2
            let results = (self.chatColors.filter() { senderId == $0.userId })
            if !results.isEmpty {
                msg.color = results.first?.color
                
            } else {
                let colorObj = ChatColor(userId: senderId)
                self.chatColors.append(colorObj)
                msg.color = colorObj.color
            }
        })
    }
}

//MARK: - Convert ChatData to ChatMessage Model to send chat
extension ChatViewController {
    
    func messageObjectForText(msg: String?) -> ChatMessage? {
        
        let chatModel = ChatMessage(map: Map(mappingType: .toJSON, JSON: [:]))
        chatModel?.text =  msg
        chatModel?.type = .text
        chatModel?.senderId = getSenderObject()
        chatModel?.messageStatus = .waiting
        
        switch chatType {
        case .individual:
            chatModel?.receiverId = ^recieverData?.id
            
        case .gameGroup:
            chatModel?.gropGameId = ^recieverData?.id
            
        case .customGroup:
            chatModel?.groupId = ^recieverData?.id
        }
        chatModel?.date =  Int64(^sendMsgTime)
        return chatModel
    }
    
    func messageObjectForLocation(lattitude: Double, longitude: Double, staticUrl: String) -> ChatMessage? {
        
        let chatModel = ChatMessage(map: Map(mappingType: .toJSON, JSON: [:]))
        chatModel?.lat =  lattitude
        chatModel?.lng = longitude
        chatModel?.locationUrl = staticUrl
        chatModel?.type = .location
        chatModel?.senderId = getSenderObject()
        chatModel?.messageStatus = .waiting
        
        switch chatType {
        case .individual:
            chatModel?.receiverId = ^recieverData?.id
            
        case .gameGroup:
            chatModel?.gropGameId = ^recieverData?.id
            
        case .customGroup:
            chatModel?.groupId = ^recieverData?.id
        }
        chatModel?.date =  Int64(^sendMsgTime)
        return chatModel
    }
    
    func messageObjectForMedia(original: String?, thumbnail: String?, caption: String?, audioDuration: Int64?, localMediaUrl: URL?, msgType: MessageType) -> ChatMessage? {
        
        let chatModel = ChatMessage(map: Map(mappingType: .toJSON, JSON: [:]))
        chatModel?.type = msgType
        chatModel?.senderId = getSenderObject()
        chatModel?.senderId?.shield = UserSingleton.shared.loggedInUser?.data?.shield
        chatModel?.senderId?.gender = UserSingleton.shared.loggedInUser?.data?.gender
        chatModel?.messageStatus = .waiting
        chatModel?.gender = UserSingleton.shared.loggedInUser?.data?.gender
        chatModel?.shield = UserSingleton.shared.loggedInUser?.data?.shield
        
        switch msgType {
        case .image:
            chatModel?.image = ProfilePicURL(thumbnail: thumbnail, original: original)
            if(^caption != ""  && ^caption != "\u{ef}") {
                chatModel?.text = caption
            }
            
        case .video:
            chatModel?.video = ProfilePicURL(thumbnail: thumbnail, original: original)
            chatModel?.localMediaUrl = localMediaUrl
            if(^caption != ""  && ^caption != "\u{ef}") {
                chatModel?.text = caption
            }
            
        case .audio:
            chatModel?.audioUrl = original
            chatModel?.localMediaUrl = localMediaUrl
            if let audioDuration = audioDuration {
                chatModel?.audioDuration = audioDuration
            }
            
        default:
            break
        }
        
        switch chatType {
        case .individual:
            chatModel?.receiverId = ^recieverData?.id
            
        case .gameGroup:
            chatModel?.gropGameId = ^recieverData?.id
            
        case .customGroup:
            chatModel?.groupId = ^recieverData?.id
        }
        chatModel?.date =  Int64(^sendMsgTime)
        return chatModel
    }
    
    ///GET Sender Object To appned in TAble
    func getSenderObject() -> PlayerLoginData? {
        
        let senderObj = PlayerLoginData(map: Map(mappingType: .toJSON, JSON: [:]))
        senderObj?._id = ^userData?._id
        senderObj?.fullName =  ^userData?.fullName
        senderObj?.profilePicURL = userData?.profilePicURL
        senderObj?.shield = userData?.shield
        senderObj?.gender = userData?.gender
        return senderObj
    }
    
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType, isCreator: String? ) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        let creatorValue = gameType == .Played ? nil : isCreator
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType.rawValue.toString(), isCreator: creatorValue, timeZone: String(format:"%i", dateOffset)) , completion: {[weak self] (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: {[weak self] (response) in
            switch response {
            
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                  //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                 //   vc.gameDetailModel = response
                //    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    self?.shouldJoinLeaveGroup = false
                    self?.pushVC(vc)
                    
                } else {
                  //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!

                   // let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                 //   vc.gameDetailModel = response
                //    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    self?.shouldJoinLeaveGroup = false
                    self?.pushVC(vc)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
}

//MARK:-  Notifications Selector Methods
extension ChatViewController {
    
    @objc func msgACKRecieved(_ notification: NSNotification) {
        
        if isGrintaSupport && !askedSupport && isFromDiscover == false{//gameId?.askedSupport == false {
            
            askedSupport = true
            
            if (isFromDiscover && isGrintaSupport){
                
            }else{
                apiGetIndividualChat(nil)
            }
            gameId?.askedSupport = true
            blockChatSupportMessageCompletion?()
            
        }
        
        if isNeedReload{
            
            isNeedReload = false
            isChatApiPending = false
            
            if (isFromDiscover && isGrintaSupport){
                
            }else{
                ez.runThisAfterDelay(seconds: 0.5) {
                    self.apiGetIndividualChat(nil)
                }
            }
            
        }
        
        guard let ackMessage = notification.object as? MessageAck else { return }
        guard let sentAt = ackMessage.date , let id = ackMessage.msgId else {return}
        
        for (val, _) in self.arrChatList.reversed().enumerated() {
            
            if ((sentAt == "\(Int64(^self.arrChatList[val].date))") && (self.arrChatList[val].senderId?._id == self.userData?._id)){
                
                self.arrChatList[val].msgId = id
                if self.arrChatList[val].messageStatus != .seen {
                    self.arrChatList[val].messageStatus = ackMessage.msgStatus
                }
                self.tableDatasource?.items = self.arrChatList
                self.tableView.reloadRows(at: [IndexPath.init(row: val, section: 0)], with: .fade)
                return
            }
        }
    }
}

//MARK: - Timer logic
extension ChatViewController {
    
    func runTimer() {
        
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(ChatViewController.updateTimer)), userInfo: nil, repeats: true)
        isTimerRunning = true
        lblTimeLeft?.isHidden = false
        
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer.invalidate()
            self.model?.isExpired = true
            self.model?.isTimer = false
            self.model?.timeLeft = 0
            lblTimeLeft?.isHidden = true
            setupGrpChatTxtField()
            
        } else {
            seconds -= 1
            self.model?.timeLeft = seconds
            self.setupGameProgress(Double(seconds))
            lblTimeLeft?.text = Utility.shared.timeString(time: TimeInterval(seconds)) + " " + "left".localized
        }
    }
}

//MARK: -  Configure Chat table View and Table View Handling
extension ChatViewController {
    
    func configureChatTableView() {
        
        tableDatasource = ChatTableViewDataSource(items: arrChatList, tableView: tableView, cellIdentifier: CellIdentifiers.textSenderTableViewCell.rawValue, configureCellBlock: {[weak self] (cell, item, indexPath) in
            
            if let cell =  cell as? BaseMessageCell {
                self?.configure(cell: cell, item: item as? ChatMessage, indexPath: indexPath)
                if !cell.hasAddedGesture {
                    cell.addLongPressGesture(action: { [weak self] (ges) in
                        UtilityFunctions.showActionSheetWithStringButtons(buttons: ["Copy".localized,"Delete".localized]) { [weak self] (str) in
                            
                            if str == (L102Language.isRTL ? "Copy".localized :"Copy".localized) {
                                
                                let type = cell.item?.type
                                switch type{
                                case .audio:
                                    let pasteboard = UIPasteboard.general
                                    let audio = cell.item?.localMediaUrl?.absoluteString == nil ? cell.item?.audioUrl : cell.item?.localMediaUrl?.absoluteString
                                    let duration = cell.item?.audioDuration
                                    let url = (audio ?? "") + "," + "\(^duration)"
                                    pasteboard.string = "aud:" + url
                                    
                                    print("selected audio")
                                    break
                                case .image:
                                    let pasteboard = UIPasteboard.general
                                    let imgData = cell.item?.image
                                    let thumb = cell.item?.image?.thumbnail ?? ""
                                    pasteboard.string = "img:" + (imgData?.original ?? "") + "," + thumb
                                    break
                                case .location:
                                    print("location")
                                    let pasteboard = UIPasteboard.general
                                    let lat = cell.item?.lat
                                    let long = cell.item?.lng
                                    let imgUrl = cell.item?.locationUrl
                                    let url0 = (imgUrl ?? "")
                                    let url1 = url0 + "," + "\((lat ?? 0.0))"
                                    let url2 = url1 + "," + "\((long ?? 0.0))"
                                    let finalUrl = "loc:" + url2
                                    
                                    pasteboard.string = finalUrl
                                    break
                                case .video:
                                    print("video")
                                    let pasteboard = UIPasteboard.general
                                    let video = cell.item?.video?.original
                                    let thumbnail = cell.item?.video?.thumbnail
                                    let url = (video ?? "") + "," + (thumbnail ?? "")
                                    pasteboard.string = "vid:" + url
                                    break
                                default:
                                    let pasteboard = UIPasteboard.general
                                    pasteboard.string = ^(cell.item)?.text
                                }
                                
                                Alerts.shared.show(alert: "Copied".localized, message: "Copied to clipboard".localized, type: .info)
                            }
                            else if str == (L102Language.isRTL ? "Delete".localized :"Delete".localized) {
                                self?.deleteMsg(msgId: ^(cell.item)?.msgId, cell.indexPath)
                            }
                        }
                    })
                }
            } else if let cell = cell as? InfoMessageCell {
                cell.setMessage(info: (item as? ChatMessage)?.info)
            }
        }, aRowSelectedListener: { (indexPath, cell) in
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        
        tableDatasource?.scrollViewDidScroll = { [weak self] (scrollView) in
            
            debugPrint(scrollView.contentOffset.y)
            
            let isReachingEnd = scrollView.contentOffset.y >= 0
                  && scrollView.contentOffset.y >= (scrollView.contentSize.height - scrollView.frame.size.height)
            
            debugPrint("is reached at end",isReachingEnd)
            if (isReachingEnd){
                self?.btnArrowShowNewMessage.superview?.superview?.isHidden = true
                self?.lblNewMessageCount.text = "0"
                self?.lastScrollOffsetOfNewMessage = Double(scrollView.contentOffset.y)
            }
        }
    }
    
    //Configure Cell
    func configure(cell: BaseMessageCell? , item : ChatMessage? , indexPath : IndexPath?) {
        
        guard let cell = cell , let item = item else {return}
        
        if item.color == nil {
            let senderId = item.senderId?._id ?? item.senderId2
            let filterResults = (self.chatColors.filter() { senderId == $0.userId })
            if !filterResults.isEmpty {
                item.color = filterResults.first?.color
                
            } else {
                let colorObj = ChatColor(userId: senderId)
                self.chatColors.append(colorObj)
                item.color = colorObj.color
            }
        }
        
        cell.lblChatDate?.isHidden = (^indexPath?.row) >= 1 ? !((^self.arrChatList[^indexPath?.row].date).toString.miliSecondToDateString(format: DateFormat.dd_MM_yyyy.get()) != (self.arrChatList[^indexPath?.row - 1].date?.toString.miliSecondToDateString(format: DateFormat.dd_MM_yyyy.get()))) : false
        cell.chatTimeViewHeightConstraint?.constant = ^cell.lblChatDate?.isHidden == true ? 0 : 26
        cell.senderNameHeight?.constant = self.chatType == .individual ? 0 : 26
        cell.lblSenderName?.isHidden = self.chatType == .individual
        cell.delegate = self
        cell.item = item
        cell.indexPath = indexPath
    }
    
    // func to Scroll Item to the Last Item
    func scrollChatTableToLast() {
        
        ez.runThisInMainThread { [weak self] in
            ^self?.arrChatList.count > 2 ? self?.tableView.scrollToRow(at: IndexPath.init(row: ^self?.arrChatList.count - 1, section: 0), at: UITableView.ScrollPosition.bottom , animated: false) : print("")
            
            ez.runThisAfterDelay(seconds: 0.1) {
                
                self?.lastScrollOffsetOfNewMessage = Double(^self?.tableView.contentOffset.y)

            }
            
        }
    }
}

//
//
//MARK:- API Functions For Delete Message
extension ChatViewController {
    
    func deleteMsg(msgId : String, _ indexPath : IndexPath?) {
        
        if  msgId != "" {
            let message =  "Are you sure you want to delete this message?".localized
            
            UtilityFunctions.show(alert: "Confirm".localized , message: message, buttonText: L102Language.isRTL ? "حذف" : "buttonTitle.delete".localized) { [weak self] in
                self?.apiDeleteMessage(^msgId, indexPath)
            }
        }
    }
    
    func apiDeleteMessage(_ id : String? , _ indexPath : IndexPath?) {
        callPostRequestAPI(HomeEndPoint.deleteAMessage(messageId: ^id), isLoader: true) { [weak self] (_) in
            guard let indexPath  = indexPath else {return}
            if indexPath.row == self?.currentAudioIndexPath?.row {
                self?.resetAudio(indexPath: indexPath)
                self?.currentAudioIndexPath = nil
            }
            self?.arrChatList.remove(at: indexPath.row)
            self?.tableDatasource?.items? = self?.arrChatList ?? []
            UIView.animate(withDuration: 0.6, animations: { [weak self] in
                self?.tableView.reloadData()
            })
            self?.refreshCurrentAudioIndex()
        }
    }
    
    func refreshCurrentAudioIndex() {
        if self.currentAudioMessageId != nil {
            let index = self.arrChatList.index(where: { (msg) -> Bool in
                msg.msgId == self.currentAudioMessageId
            })
            if let index = index, index != NSNotFound {
                self.currentAudioIndexPath = IndexPath(row: index, section: 0)
            }
        }
    }
}

//MARK:- KeyBoard Notifications
extension ChatViewController {
    
    //keyBoard Will Show
    @objc func keyboardWillShow(_ notification: NSNotification) {
        
        if let userInfo = notification.userInfo {
            if let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                UIView.animate(withDuration: 0.1, animations: { [weak self] in
                    self?.isKeyboardShow = true
                    self?.keyboardHeight = (keyboardSize.height)
                    self?.sendMsgViewBottomConstraint?.constant = keyboardSize.height
                    self?.scrollChatTableToLast()
                    self?.view.layoutIfNeeded()
                })
            }
        }
    }
    
    //hide Keyword
    @objc func dismissKeyBoard(_ notification: NSNotification) {
        
        UIView.animate(withDuration: 0.20) { [weak self] in
            self?.isKeyboardShow = false
            self?.sendMsgViewBottomConstraint?.constant = 0
            self?.view.layoutIfNeeded()
        }
    }
}

//MARK: - Audio Recording
extension ChatViewController: AVAudioRecorderDelegate, MessageCellDelegate {
    
    @IBAction func recordAudioBtnAction(_ sender: Any) {
        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Hold the button to record audio.".localized, type: .info)
    }
    
    @IBAction func longPressOnMic(_ sender: UILongPressGestureRecognizer) {
        
        debugPrint("Gesture state: \(sender.state.rawValue)")
        if sender.state == .began && !(audioRecorder?.isRecording ?? false) {
            
            if ((^UserSingleton.shared.isGrintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && ^model?.clubAccount && UserSingleton.shared.isGrintafyPlusAvail && ^model?.basicTryout == false){
                
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.chat_club
                ez.topMostVC?.present(vc, animated: false)
                return
            }
            
            checkRecordPermission()
            
        } else if sender.state == .ended {
            finishRecording()
            imgWave?.isHidden = true
        }
    }
    
    func checkRecordPermission() {
        
        self.view.endEditing(true)
        
        let permission = AVAudioSession.sharedInstance().recordPermission
        if permission == .granted {
            self.startRecording()
            return
        }
        
        AVAudioSession.sharedInstance().requestRecordPermission() { allowed in
            
           
        }
    }
    
    func startRecording() {
        if let indexPath = currentAudioIndexPath {
            resetAudio(indexPath: indexPath)
        }
        imgWave?.isHidden = false
        let timestamp = Date().timeIntervalSince1970
        let audioFilename = getDocumentsDirectory().appendingPathComponent("recording\(timestamp).m4a")
        
        let settings = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 12000,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]
        
        do {
            audioRecorder = try AVAudioRecorder(url: audioFilename, settings: settings)
            audioRecorder?.delegate = self
            try AVAudioSession.sharedInstance().setCategory(.record, mode: .default)
            try? AVAudioSession.sharedInstance().setActive(true)
            audioRecorder?.record()
            
        } catch {
            debugPrint("ERROR: starting recorder \(error.localizedDescription)")
            finishRecording()
        }
    }
    
    func getDocumentsDirectory() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0]
    }
    
    func finishRecording() {
        audioRecorder?.stop()
        audioRecorder = nil
    }
    
    //Delegate methods
    func audioRecorderDidFinishRecording(_ recorder: AVAudioRecorder, successfully flag: Bool) {
        if !flag {
            finishRecording()
        } else {
            debugPrint(recorder.url.absoluteString)
            let duration = self.getMediaDuration(mediaUrl: recorder.url)
            let audioDuration = (Int64(duration.rounded())*1000) //convert to milliseconds
            if duration < 1 {
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Hold the button to record audio.".localized, type: .info)
                return
            }
            
            let isGroup = (chatType == .gameGroup || chatType == .customGroup)
            if ^model?.heBlock && !(isGroup)  {
                self.view.endEditing(true)
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "BlockedByOtherMessage".localized, type: .info)
                
            } else if ^model?.iBlock  &&  !(isGroup)  {
                self.view.endEditing(true)
                Alerts.shared.show(alert: "alertTitle.alert".localized, message: "BlockMessage".localized, type: .info)
                
            } else  if let fileData = FileManager.default.contents(atPath: recorder.url.path) {
                
                let alert = UIAlertController(title: nil, message:"Send this audio?".localized, preferredStyle: UIAlertController.Style.alert)
                
                alert.addAction(UIAlertAction(title:"Yes".localized  , style: UIAlertAction.Style.default , handler: {[weak self] action in
                    
                    self?.apiUploadMediaToServer(img: nil, video: nil, videoExtensions: nil, audio: [fileData], audioDuration: audioDuration, localMediaUrl: recorder.url, caption: nil, type: .audio)
                }))
                
                alert.addAction(UIAlertAction(title: "No".localized  , style: UIAlertAction.Style.cancel , handler: nil))
                
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    func audioRecorderEncodeErrorDidOccur(_ recorder: AVAudioRecorder, error: Error?) {
        debugPrint("ERROR: in audio recording")
        finishRecording()
        imgWave?.isHidden = true
    }
    
    func getMediaDuration(mediaUrl: URL?) -> Float64 {
        if let url = mediaUrl {
            let asset : AVURLAsset = AVURLAsset.init(url: url)
            let duration : CMTime = asset.duration
            return CMTimeGetSeconds(duration)
        }
        return CMTimeGetSeconds(CMTime.init())
    }
    
    //MARK: - Play pause audio
    func playAudio(indexPath: IndexPath?, item: ChatMessage?, sender: UIButton) {
        if ^audioRecorder?.isRecording {
            item?.isAudioPlaying = false
            sender.isSelected = false
            return
        }
        DispatchQueue.main.async { [self] in
            guard let indexPath = indexPath else { return }
            guard let audioMessage = self.tableDatasource?.items?[indexPath.row] as? ChatMessage else { return }
            
            if indexPath.row != ^currentAudioIndexPath?.row && currentAudioIndexPath != nil {
                resetAudio(indexPath: currentAudioIndexPath)
            } else if let player = player {
                do {
                    try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
                } catch let error as NSError {
                    print("setCategory error: \(error.localizedDescription)")
                }
                player.play()
                return
            }
            currentAudioMessageId = audioMessage.msgId
            currentAudioIndexPath = indexPath
            let audioUrl = (audioMessage.localMediaUrl != nil) ? audioMessage.localMediaUrl : URL(string: ^audioMessage.audioUrl)
            guard let url = audioUrl else { return }
            let playerItem = AVPlayerItem.init(url: url)
            player = AVPlayer.init(playerItem: playerItem)
            do {
                try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            } catch let error as NSError {
                print("setCategory error: \(error.localizedDescription)")
            }
            do {
                try AVAudioSession.sharedInstance().overrideOutputAudioPort(.speaker)
            } catch {
                debugPrint("ERROR in changing speaker \(error.localizedDescription)")
            }
            
            // let interval = CMTime(seconds: 1, preferredTimescale: 1)
            let interval = CMTime(seconds: 0.05, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
            timeObserver = player?.addPeriodicTimeObserver(forInterval: interval, queue: DispatchQueue.main, using: {[weak self] elapsedTime in
                self?.updateSlider(elapsedTime: elapsedTime)
            })
            player?.play()
        }
    }
    
    func pauseAudio(indexPath: IndexPath?) {
        guard let indexPath = indexPath else { return }
        guard let cell = tableView.cellForRow(at: indexPath) as? BaseAudioCell  else { return }
        player?.pause()
        cell.btnPlay?.isSelected = false
        cell.resetAudioDurationString()
    }
    
    func resetAudio(indexPath: IndexPath?) {
        guard let indexPath = indexPath else { return }
        
        if (indexPath.row > self.arrChatList.count - 1){
            return
        }
        
        self.arrChatList[indexPath.row].isAudioPlaying = false
        (self.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.isAudioPlaying = false
        self.arrChatList[indexPath.row].currentAudioProgress = 0.0
        (self.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.currentAudioProgress = 0.0
        if let timeObserver =  timeObserver {
            player?.removeTimeObserver(timeObserver)
            player?.replaceCurrentItem(with: nil)
            player = nil
        }
        
        guard let cell = tableView.cellForRow(at: indexPath) as? BaseAudioCell  else { return }
        cell.resetAudioUI()
    }
    
    func updateSlider(elapsedTime: CMTime) {
        guard let indexPath = currentAudioIndexPath else { return }
        guard let cell = tableView.cellForRow(at: indexPath) as? BaseAudioCell  else { return }
        
        let playerDuration = playerItemDuration()
        if CMTIME_IS_INVALID(playerDuration) {
            cell.progressView?.progress = 0.0
            self.arrChatList[indexPath.row].currentAudioProgress = 0.0
            (self.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.currentAudioProgress = 0.0
            return
        }
        let duration = Float(CMTimeGetSeconds(playerDuration))
        if duration.isFinite && duration > 0 && ^player?.isPlaying {
            let secondsElapsed = CMTimeGetSeconds(elapsedTime)
            let progressValue = (Float(secondsElapsed)/duration)
            cell.progressView?.setProgress(progressValue, animated: true)
            cell.setElapsedTime(seconds: Int(secondsElapsed))
            
            self.arrChatList[indexPath.row].currentAudioProgress = progressValue
            (self.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.currentAudioProgress = progressValue
        }
    }
    
    private func playerItemDuration() -> CMTime {
        let thePlayerItem = player?.currentItem
        if thePlayerItem?.status == .readyToPlay {
            return thePlayerItem!.duration
        }
        return CMTime.invalid
    }
    
    @objc func playerDidFinishPlaying(note: NSNotification){
        let playAudio = UserDefaults.standard.value(forKey: "playAudio") as? Bool
        if playAudio == true{
            UserDefaults.standard.removeObject(forKey: "playAudio")
            UserDefaults.standard.synchronize()
            guard let indexPath = currentAudioIndexPath else { return }
            
            if (indexPath.row > self.arrChatList.count - 1){
                return
            }
            
            self.arrChatList[indexPath.row].isAudioPlaying = false
            (self.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.isAudioPlaying = false
            self.arrChatList[indexPath.row].currentAudioProgress = 0.0
            (self.tableDatasource?.items?[indexPath.row] as? ChatMessage)?.currentAudioProgress = 0.0
            player?.seek(to: CMTime(seconds: 0.0, preferredTimescale: 1))
            
            guard let cell = tableView.cellForRow(at: indexPath) as? BaseAudioCell  else { return }
            cell.resetAudioUI()
            cell.item?.isAudioPlaying = false
            player?.actionAtItemEnd = .pause
        }
     //   currentAudioIndexPath = nil
    //    player?.currentItem?.seek(to: .zero)
       // NotificationCenter.default.removeObserver(self, name: .AVPlayerItemDidPlayToEndTime, object: player?.currentItem)
    }
    
    //MARK: - Play video
    func playVideo(url: URL?) {
        guard let urlVideo = url  else { return}
        
        let player = AVPlayer(url: urlVideo)
        let playerViewController = AVPlayerViewController()
        
        try! AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        
        playerViewController.player = player
        player.play()
        shouldJoinLeaveGroup = false
        self.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
    }
    
    //MARK: Show imageViewer
    func showImageViewer(original: String?, thumbnail:String?, refernceView : UIView, thumbnailImg: UIImage?, caption: String?) {
        
        let imgUrl = URL(string : ^original)
        let thmbUrl = URL(string: ^thumbnail)
        
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
        let thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
        img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
        
        let style = NSMutableParagraphStyle()
        style.alignment = NSTextAlignment.center
        let attributes: [NSAttributedString.Key : Any] = [NSAttributedString.Key.font: UIFont(name: AppFontName.meduim.get(), size: 16)!, NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.paragraphStyle: style]
        img.attributedTitle = NSAttributedString.init(string: ^caption, attributes: attributes)
        let galleryPreview = INSPhotosViewController(photos: [img], initialPhoto: img, referenceView: refernceView)
        shouldJoinLeaveGroup = false
        self.present(galleryPreview, animated: true, completion: nil)
    }
}

extension ChatViewController:UITextPasteDelegate{
    
    func textPasteConfigurationSupporting(_ textPasteConfigurationSupporting: UITextPasteConfigurationSupporting, transform item: UITextPasteItem) {
        self.pastePerformed()
    }
    
    func pastePerformed(){
        let pasteboard = UIPasteboard.general
        if let string = pasteboard.string{
            let strArr = string.split(":")
            
            if strArr.count >= 2{
                var fullString = ""
                for i in 1..<strArr.count{
                    let str = strArr[i]
                    fullString = fullString + str
                    if strArr.count - i != 1{
                        fullString += ":"
                    }
                }
                switch strArr[0]{
                case "img":
                    print("Image Url: ",fullString)
                    let mArray = fullString.split(",")
                    print("Original Vid: ",mArray[0])
                    print("Thumbnail Url: ",mArray[1])
                    UtilityFunctions.showAlertWithYesNo(alert: "", message: "sendCopyImage".localized, buttonText: "alertTitle.ok".localized) {
                        self.sendMediaMessage(original: mArray[0], thumbnail: mArray[1], caption: "", audioDuration: nil, localMediaUrl: nil, msgType: .image)
                    }
                case "vid":
                    let mArray = fullString.split(",")
                    print("Original Vid: ",mArray[0])
                    print("Thumbnail Url: ",mArray[1])
                    UtilityFunctions.showAlertWithYesNo(alert: "", message: "sendCopyVideo".localized, buttonText: "alertTitle.ok".localized) {
                        self.sendMediaMessage(original: mArray[0], thumbnail: mArray[1], caption: "", audioDuration: nil, localMediaUrl: nil, msgType: .video)
                    }
                    break
                case "aud":
                    print("Audio Url: ",fullString)
                    let mArray = fullString.split(",")
                    print("Original Vid: ",mArray[0])
                    print("Thumbnail Url: ",mArray[1])
                    UtilityFunctions.showAlertWithYesNo(alert: "", message: "sendCopyAudio".localized, buttonText: "alertTitle.ok".localized) {
                        self.sendMediaMessage(original: mArray[0], thumbnail: nil, caption: nil, audioDuration: Int64(mArray[1]), localMediaUrl: nil, msgType: .audio)
                    }
                    
                    break
                case "loc":
                    let mArray = fullString.split(",")
                    print(mArray)
                    print("Location Url: ",mArray[0] + "," + mArray[1])
                    print("Lat: ",mArray[2])
                    print("Long: ",mArray[3])
                    UtilityFunctions.showAlertWithYesNo(alert: "", message: "sendCopyLocation".localized, buttonText: "alertTitle.ok".localized) {
                        self.sendLocationMessage(latitude: ^Double(mArray[2]), longitude: ^Double(mArray[3]))
                    }
                    
                    break
                default:
                    self.txtViewWriteText?.text = ^pasteboard.string
                }
            }else{
                self.txtViewWriteText?.text = "afdf"
                self.txtViewWriteText?.checkPlaceholder()
                //self.txtViewWriteText?.text = /pasteboard.string
            }
        }
        print("Paste is about to happend")
    }
}
