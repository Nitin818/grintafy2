

//  SocketIOManager.swift
//  Yalghalli
//
//  Created by Sierra 4 on 25/07/17.
//  Copyright © 2017 CB Neophyte. All rights reserved.
//

import UIKit
import SocketIO
import SwiftyJSON
import Alamofire
import ObjectMapper
import NotificationCenter
import EZSwiftExtensions

internal struct ChatConstants {
    
    static let UserAuth = "UserAuth"
    static let socketConnected = "connect"
    static let socketDisConnected = "disconnect"
    static let sendMessage = "sendMessage"
    static let messageFromServer = "sendMessage"
    static let blocked = "blocked"
    static let joinGroupChat = "joinRoom"
    static let leaveGroupChat = "leaveRoom"
    static let listenGroupMsg = "sendGroupMessage"
    static let sendGroupMsg = "sendGroupMessage"
    static let seenMsgAck = "reamsgStatusdChat"
    static let dotStatus = "dot"
    static let socketErr = "socketErr"
    static let joinCustomGroup = "joinGroup"
    static let leaveCustomGroup = "leaveGroup"
    static let sendToCustomGroup = "sendToGroup"
    static let startTyping = "isTypingForAll"
    static let stopTyping = "isStopForAll"
    static let isOnline = "isOnline"
    static let sendGameMessage = "sendGameMessage"
    
    static let joinGlive = "joinGlive"
    static let gliveCommentSend = "gliveCommentSend"
    static let gliveCommentReceive = "gliveCommentReceive"
    static let leaveGlive = "leaveGlive"
    static let gliveMembers = "gliveMembers"
    
    static let disableChat = "disableChat"
    
}

typealias MessageConfirmation = (_ delivered: Bool , _ sentTime : String? , _ id : String?) -> ()


class SocketIOManager: NSObject {
    
    static let sharedInstance = SocketIOManager()
    var socket: SocketIOClient?
    var oneToOneMsgHandler: ((_ messageInfo: ChatMessage?) -> Void)?
    var groupMsgHandler: ((_ messageInfo: ChatMessage?) -> Void)?
    var customGroupMsgHandler: ((_ messageInfo: ChatMessage?) -> Void)?
    var dotStatusHandler: ((_ shouldShowDot: Bool) -> Void)?
    var blockActionHandler: ((_ hasBlocked: Bool, _ blockedById: String) -> Void)?
    var stopTypingSocketHandler: ((_ typingInfo: TypingIndicatorData?) -> Void)?
    var startTypingSocketHandler: ((_ typingInfo: TypingIndicatorData?) -> Void)?
    var messageSeenSocketHandler: ((_ typingInfo: MessageSeenAck?) -> Void)?
    var lastSeenHandler: ((_ typingInfo: LastSeenStatus?) -> Void)?
    var liveCommentsHandler: ((_ liveComment: LiveComment?) -> Void)?
    var liveMembersHandler:((_ membersCount: Int) -> Void)?
    var disableChat: ((_ disableChat: Bool) -> Void)?

    
    lazy var isNetworkAvailable : Bool = {
        return NetworkReachabilityManager()?.isReachable ?? false
    }()
    var isAuthenticated = false
    
    var confirmation: MessageConfirmation?
    
    override init() {
        super.init()
        initializeSocket()
    }
    
    func initializeSocket() {
        guard let token = UserSingleton.shared.loggedInUser?.data?.accessToken  else  {return}
        print("Token at socket init  " ,  ^token)
        guard let basePath = URL(string: APIConstants.basePath.path(isForSocket: true, endPoint: .player)) else  {return}
        socket = SocketIOClient.init(socketURL: basePath, config: [.connectParams(["accessToken" : "\(^token)"]), .forceNew(true)])
        
        setupListeners()
    }
    
    func createIfNotCreatedAndConnectSocket() {
        
        if socket == nil {
            initializeSocket()
        }
        
        if let socket = socket, socket.status != .connected, socket.status != .connecting {
            establishConnection()
        }
    }
    
    func internetResumed() {
        createIfNotCreatedAndConnectSocket()
    }
    
    //Server Methods
    func establishConnection() {
        
        let token = UserSingleton.shared.loggedInUser?.data?.accessToken
        
        print("Token at socket  " , ^token)
        debugPrint("=======  Socket connect =======")
        
        if self.socket?.status != .connected, self.socket?.status != .connecting {
            debugPrint("======= socket was in disconnected state or not connected =======)")
            
            if (token != nil || token != "") {
                debugPrint("======= socket.connect() with access token =======")
                socket?.connect()
                
            } else {
                print("Token is nill")
            }
        } else {
            debugPrint("======= Socket already connected =======")
        }
    }
    
    func disconnectSocketOnLogout() {
        self.updateIsOnlineLastSeenStatus(LastSeenStatus(isOnline: false).toJSON())
        socket?.removeAllHandlers()
         socket?.disconnect()
        socket = nil
    }
    
    func setupListeners() {
        
        socket?.on(SocketClientEvent.disconnect.rawValue) { [weak self] (array, emitter) in
            
            debugPrint("======= SocketClientEvent.disconnect listener=======")
            self?.isAuthenticated = false
            self?.establishConnection()
        }
        
        socket?.on(SocketClientEvent.error.rawValue) { [weak self] (array, emitter) in
            
            debugPrint("======= SocketClientEvent.error =======")
            self?.isAuthenticated = false
            self?.establishConnection()
        }
        
        socket?.on(SocketClientEvent.connect.rawValue) { [weak self] (array, emitter) in
            
            debugPrint("======= SocketClientEvent.connect listener =======")
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.socketDidConnect.get()), object: nil)
            
            if self?.socket?.status == .connected && !(self?.isAuthenticated ?? false) {
                debugPrint("======= userauth after connected =======")
                self?.isAuthenticated = true
            }
            
            if UIApplication.shared.applicationState == UIApplication.State.active {
                self?.updateIsOnlineLastSeenStatus(LastSeenStatus(isOnline: true).toJSON())
            }
        }
        
        socket?.on(ChatConstants.dotStatus) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            let dotStatus = message["dot"] as? Bool
            
            if let handlerBlock = self?.dotStatusHandler {
                handlerBlock(^dotStatus)
            }
        }
        
        socket?.on(ChatConstants.messageFromServer) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            
            print("+++++++++++One to one Message From dataArray+++++++++++++++++++ : - " , dataArray)
            //Alerts.shared.show(alert: "", message: "\(dataArray)", type: .info)
            let msgReceived = Mapper<ChatMessage>().map(JSON: message)
            
            if let handlerBlock = self?.oneToOneMsgHandler {
                handlerBlock(msgReceived)
            }
            
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.individual])
        }
        
        self.socket?.on(ChatConstants.listenGroupMsg) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            
            print("+++++++++++Game Group Message From dataArray+++++++++++++++++++ : - " , dataArray)
            //Alerts.shared.show(alert: "", message: "\(dataArray)", type: .info)
            let msgReceived = Mapper<ChatMessage>().map(JSON: message)
            
            if let handlerBlock = self?.groupMsgHandler {
                handlerBlock(msgReceived)
            }
            
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.gameGroup])
        }
        
        //listner for messages in custom group
        self.socket?.on(ChatConstants.sendToCustomGroup) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            
            print("+++++++++++Custom Group Message From dataArray+++++++++++++++++++ : - " , dataArray)
            //Alerts.shared.show(alert: "", message: "\(dataArray)", type: .info)
            let msgReceived = Mapper<ChatMessage>().map(JSON: message)
            
            if let handlerBlock = self?.customGroupMsgHandler {
                handlerBlock(msgReceived)
            }
            NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.messageRecieved.get()), object: ["chatType" : ChatType.customGroup])
        }
        
        socket?.on(ChatConstants.blocked) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            
            if let handlerBlock = self?.blockActionHandler, let blockedById = message["blockedBy"] as? String, let hasBlocked = message["hasBlocked"] as? Bool {
                handlerBlock(hasBlocked, blockedById)
            }
        }
        
        socket?.on(ChatConstants.disableChat) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            
            if let handlerBlock = self?.disableChat,let hasBlocked = message["disableChat"] as? Bool {
                handlerBlock(hasBlocked)
            }
        }
        
        self.socket?.on(ChatConstants.startTyping) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            let msgReceived = Mapper<TypingIndicatorData>().map(JSON: message)
            
            if let handlerBlock = self?.startTypingSocketHandler {
                handlerBlock(msgReceived)
            }
        }
        
        self.socket?.on(ChatConstants.stopTyping) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            let msgReceived = Mapper<TypingIndicatorData>().map(JSON: message)
            
            if let handlerBlock = self?.stopTypingSocketHandler {
                handlerBlock(msgReceived)
            }
        }
        
        self.socket?.on(ChatConstants.seenMsgAck) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            let msgReceived = Mapper<MessageSeenAck>().map(JSON: message)
            
            if let handlerBlock = self?.messageSeenSocketHandler {
                handlerBlock(msgReceived)
            }
        }
        
        self.socket?.on(ChatConstants.isOnline) { [weak self] (dataArray, socketAck) in
            
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            let msgReceived = Mapper<LastSeenStatus>().map(JSON: message)
            
            if (^msgReceived?.senderId == UserSingleton.shared.loggedInUser?.data?._id){
                
                debugPrint("--- Is online ---")
                
            }
            
            if let handlerBlock = self?.lastSeenHandler {
                handlerBlock(msgReceived)
            }
        }
        
        self.socket?.on(ChatConstants.gliveCommentReceive) { [weak self] (dataArray, socketAck) in
            
            guard let message = dataArray[0] as? [String : Any] else {return}
            let msgReceived = LiveComment(data: message)
            
            if let handlerBlock = self?.liveCommentsHandler {
                handlerBlock(msgReceived)
            }
        }
        
        socket?.on(ChatConstants.gliveMembers, callback: { [weak self] (dataArray, socketAck) in
            guard let data = dataArray[0] as? [String: Any] else { return }
            if let block = self?.liveMembersHandler {
                block((data["members"] as? Int) ?? 0)
            }
        })
    }
    
    func sendReadMessageACK(data: [String : Any], confirmation: @escaping MessageConfirmation) {
        
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck(ChatConstants.seenMsgAck, data ).timingOut(after: 5) { responseData in
                debugPrint("======= Read acknowledgement send =======")
                confirmation(true, nil, nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    func sendMessage(chatType: ChatType, data: [String : Any], confirmation: @escaping MessageConfirmation){
        
        //Change
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            var socketName = ChatConstants.sendMessage
            if chatType == .customGroup {
                socketName = ChatConstants.sendToCustomGroup
                
            } else if chatType == .gameGroup {
                socketName = ChatConstants.sendGameMessage
            }
            socket?.emitWithAck(socketName, data ).timingOut(after: 3) { [weak self] (responseData) in
                
                debugPrint("======= Callback called with data: =======\(responseData)")
                if let responseArr = responseData as? [[String : Any]], let ackObj = responseArr.first {
                    
                    if let code = ackObj["statusCode"] as? Int{
                        if code != 200 {
                            if let message = ackObj["message"] as? String{
                                if let vc = ez.topMostVC{
                                    Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message:
                                                                message, buttonTitles: ["buttonTitle.ok".localized], viewController: vc)
                                }
                                //  Alerts.shared.show(alert: Alert.oops.getLocalised(), message: message, type: .info)
                                return
                            }
                        }
                    }
                    
                    let msgReceived = Mapper<MessageAck>().map(JSON: ackObj)
        
                    NotificationCenter.default.post(name:  NSNotification.Name(rawValue: NotificationNames.msgACKRecieved.get()), object: msgReceived, userInfo: nil)
                    debugPrint(" ======= MSG delivered to Server =======")
                // confirmation(true, sendingTime , msgID)
                    confirmation(true, nil , nil )
                } else {
                    
                    debugPrint("======= No acknowledgement received =======")
                    self?.establishConnection()
                    confirmation(false, nil , nil )
                }
            }
            
        }
        else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    ///For One To One Message
    func messageFromServer(_ completionHandler: @escaping (_ messageInfo: ChatMessage?) -> Void) {
        self.oneToOneMsgHandler = completionHandler
    }
    
    ///For game Group Msg
    func groupMessageFromServer(_ completionHandler: @escaping (_ messageInfo: ChatMessage?) -> Void) {
        self.groupMsgHandler = completionHandler
    }
    
    func customGroupMessageFromServer(_ completionHandler: @escaping (_ messageInfo: ChatMessage?) -> Void) {
        self.customGroupMsgHandler = completionHandler
    }
    
    func joinGroupChat(chatType: ChatType, data: [String : Any], completionHandler: @escaping (_ messageInfo: String?) -> Void) {
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck((chatType == .gameGroup ? ChatConstants.joinGroupChat : ChatConstants.joinCustomGroup), data).timingOut(after: 3, callback: { (arr) in
                debugPrint("+++++++++++ Join ACK : +++++++++++++++++++ : - " , arr)
            })
        }
        else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    func disableChat(data: [String : Any], completionHandler: @escaping (_ messageInfo: String?) -> Void) {
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck(ChatConstants.disableChat, data).timingOut(after: 3, callback: { (arr) in
                debugPrint("+++++++++++ Disable ACK : +++++++++++++++++++ : - " , arr)
            })
        }
        else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    func leaveGroupChat(chatType: ChatType, data: [String : Any], completionHandler: @escaping (_ messageInfo: String?) -> Void) {
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck((chatType == .gameGroup ? ChatConstants.leaveGroupChat : ChatConstants.leaveCustomGroup), data).timingOut(after: 3, callback: { (arr) in
                debugPrint("+++++++++++ Leave ACK : +++++++++++++++++++ : - " , arr)
            })
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    func dotStatusListener(_ completionHandler: @escaping (_ shouldShowDot: Bool) -> Void) {
        self.dotStatusHandler = completionHandler
    }
    
    func sendStartTyping(_ data: [String : Any]) {
        debugPrint(data)
        socket?.emit(ChatConstants.startTyping, with: [data])
    }
    
    func sendStopTyping(_ data: [String : Any]) {
        debugPrint(data)
        socket?.emit(ChatConstants.stopTyping, with: [data])
    }
    
    func updateIsOnlineLastSeenStatus(_ data: [String : Any]) {
        debugPrint(data)
        socket?.emit(ChatConstants.isOnline, with: [data])
    }
    
    func startTypingListen(_ completionHandler: @escaping (_ typingInfo: TypingIndicatorData?) -> Void) {
        self.startTypingSocketHandler = completionHandler
    }
    
    func stopTypingListen(_ completionHandler: @escaping (_ typingInfo: TypingIndicatorData?) -> Void) {
        self.stopTypingSocketHandler = completionHandler
    }
    
    func messageSeenListner(_ completionHandler: @escaping (_ ackObj: MessageSeenAck?) -> Void) {
        self.messageSeenSocketHandler = completionHandler
    }
    
    func lastSeenListner(_ completionHandler: @escaping (_ statusObj: LastSeenStatus?) -> Void) {
        self.lastSeenHandler = completionHandler
    }
    
    func joinLiveStreaming(data: [String : Any]) {
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck(ChatConstants.joinGlive, data).timingOut(after: 3, callback: { (arr) in
                debugPrint("+++++++++++ Join Streaming ACK : +++++++++++++++++++ : - " , arr)
            })
        }
        else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    func leaveLiveStreaming(data: [String : Any]) {
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck(ChatConstants.leaveGlive, data).timingOut(after: 3, callback: { (arr) in
                debugPrint("+++++++++++ Join Streaming ACK : +++++++++++++++++++ : - " , arr)
            })
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
    
    func liveCommentsListner(_ completionHandler: @escaping (_ comment: LiveComment?) -> Void) {
        self.liveCommentsHandler = completionHandler
    }
    
    func sendLiveComment(_ data: [String : Any], confirmation: @escaping MessageConfirmation) {
        debugPrint(data)
        if (NetworkReachabilityManager()?.isReachable ?? false) {
            socket?.emitWithAck(ChatConstants.gliveCommentSend, data).timingOut(after: 5) { responseData in
                debugPrint("======= live comment acknowledgement =======")
                confirmation(true, nil, nil)
            }
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "NoInternetConnection".localized, type: .info)
        }
    }
}
