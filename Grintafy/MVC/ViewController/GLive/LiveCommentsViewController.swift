//
//  LiveCommentsViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 2/27/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import IQKeyboardManagerSwift
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class LiveCommentsViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource, GrowingTextViewDelegate , UITextViewDelegate,ABCAutoCompleteTextViewDelegate {

    func didChangeMentionText(_ mention: String!) {
        
        apiFollowingListSearch(search: mention)
        
    }
    
    @IBOutlet weak var textViewComments: ABCAutoCompleteTextView?
    @IBOutlet weak var viewSuggestionsList: UIView?
    @IBOutlet weak var lcBottomConstraintsView: NSLayoutConstraint?
    @IBOutlet weak var tableViewComments : UITableView?
    @IBOutlet weak var btnSend: UIButton!
    @IBOutlet weak var txtViewBg: UIView!

    var commentList: [LiveComment] = []
    var gameId: String?
    var fieldId: String?
    let disposeBag = DisposeBag()
    var gameLiked:Bool = false
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.discoverCreateGameBackgoundColor }, to: (txtViewBg.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: ((textViewComments?.rx.textColor)!))
            .disposed(by: self.disposeBag)
        
        textViewComments?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        textViewComments?.tableView?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        txtViewBg.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        viewSuggestionsList?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        textViewComments?.delegatenew = self
        
        if L102Language.isRTL {
            btnSend.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        textViewComments?.textAlignment = L102Language.isRTL ? .right : .left
        headerRefresh()
        setupPlaceholder()
        setupLiveCommentsListners()
        getPreviousComments(commentId: nil)
//        apiFollowingList()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        self.setViewWillProperty()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        textViewComments?.tableView.frame = viewSuggestionsList?.frame ?? .zero
        textViewComments?.updatePlaceholderFrame()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.view.endEditing(true)
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.enableAutoToolbar = true
        
        NotificationCenter.default.removeObserver(self)
    }

    func setViewWillProperty() {
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(dismissKeyBoard(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
        
        
        self.textViewComments?.delegate = self
        if let tableViewTags = textViewComments?.tableView {
            self.view.addSubview(tableViewTags)
        }
        
        IQKeyboardManager.shared.enable = false
        IQKeyboardManager.shared.enableAutoToolbar = false
    }
    
    func setupPlaceholder() {
        self.textViewComments?.setPlaceholder(str : "Write a comment..".localized , fontSize : 14.0)
    }
    
    //Header Refresh
    func headerRefresh() {
        
        let header = tableViewComments?.setUpHeaderRefresh { [weak self] in
            
            if(^self?.commentList.count != 0) {
                let commentId = ^self?.commentList.first?.commentId
                commentId == "" ? print("") : self?.getPreviousComments(commentId: commentId)
            }
            
            ez.dispatchDelay(0.8, closure: {
                self?.tableViewComments?.endHeaderRefreshing()})
        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //MARK: - KeyBoard Handling
    // keyBoard Will Show
    @objc func keyboardWillHide(_ notification: NSNotification) {
        
        if let userInfo = notification.userInfo {
            
            if let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                
                UIView.animate(withDuration: 0.1, animations: {  [unowned self] in
                    
                    self.lcBottomConstraintsView?.constant = keyboardSize.height
                    self.tableViewScrollToBottom(animated: true)
                    self.view.layoutIfNeeded()
                })
            }
        }
    }
    
    // hide Keyword
    @objc func dismissKeyBoard(_ notification: NSNotification) {
        UIView.animate(withDuration: 0.20) {  [unowned self] in
            self.lcBottomConstraintsView?.constant = 0
            self.view.layoutIfNeeded()
        }
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (commentList.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "NoCommentFound".localized
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            emptyLabel.textAlignment = .center
            self.tableViewComments?.backgroundView = emptyLabel
            
            commentList = []
            self.tableViewComments?.reloadData()
            
        } else {
            
            self.tableViewComments?.backgroundView = nil
        }
    }
    
    //MARK: - Growing Text View Delegate
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        
        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.view.layoutIfNeeded()
        }
    }
    
    //MARK: - TextView Deleagte
    func textViewDidChange(_ textView: UITextView) {
        textView.checkPlaceholder()
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        
        if text == "" && range.length > 0 { //Backspace
        }else if text == "" {
            let results = textView.text.components(separatedBy: .whitespacesAndNewlines)
            textView.selectedRange = range
            let str = textView.text(in: textView.selectedTextRange!)
            
            for (index, obj) in results.enumerated() {
                let secondLastIndex = index - 1
                if results.count > secondLastIndex  && secondLastIndex >= 0{
                    let objStr = results[secondLastIndex]
                    if (obj == str || (obj == "" && str == " ")) && objStr.contains("@") {
                        self.textViewComments?.shouldHide = false
                    }
                }
            }
            
            self.textViewComments?.check(forRemovedUser: self.textViewComments?.text.components(separatedBy: CharacterSet.whitespacesAndNewlines))
            
        } else if text == " " {
            self.textViewComments?.shouldHide = true
            self.textViewComments?.hideTableView()
        } else if text == "@" {
            self.textViewComments?.shouldHide = false
        }
        return true
    }
    
    //MARK: -  Scroll
    func tableViewScrollToBottom(animated: Bool) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(300)) { [unowned self] in
            
            let numberOfSections = self.tableViewComments?.numberOfSections
            
            if let sectionCount = numberOfSections {
                
                let numberOfRows = self.tableViewComments?.numberOfRows(inSection: sectionCount - 1)
                
                if let rowCount = numberOfRows {
                    
                    if rowCount > 0 {
                        
                        let indexPath = IndexPath(row: rowCount - 1, section: (sectionCount - 1))
                        self.tableViewComments?.scrollToRow(at: indexPath, at: .none , animated: animated)
                    }
                }
            }
        }
    }
    
    //MARK: - APIs
    func apiFollowingList () {
        
        APIManager.shared.request(with: HomeEndPoint.followerFollowingList(playerId: nil, isFollowing: "0", pageNo: nil), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    
                    self?.textViewComments?.hashtagsArray  = playerList
                    self?.textViewComments?.usernamesArray = playerList
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: false)
    }
    
    func apiFollowingListSearch(search:String?) {
        
        if (search == "@" || search?.trimmed() == ""){
            return
        }
        
        let search2 = search?.replacingOccurrences(of: "@", with: "")

        APIManager.shared.request(with: HomeEndPoint.searchForTagging(search: search2), completion:  {[weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    
                    self?.textViewComments?.hashtagsArray  = playerList
                    self?.textViewComments?.usernamesArray = playerList
                    self?.textViewComments?.refreshSearchResults(withUsername: search)
                    
                }
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
    func getPreviousComments(commentId: String?) {
        guard let gameId = gameId else { return }
        APIManager.shared.request(with: GLiveEndPoint.fetchGliveComments(gameId: gameId, commentId: commentId), completion: {[weak self] (response) in
            self?.handlePreviousComments(response: response, commentId: commentId)
        }, loader: (commentId == nil))
    }
    
    func handlePreviousComments(response: Response, commentId: String?) {
        switch response {
            
        case .success(let responseValue):
            guard let commentsData = responseValue  as? LiveCommentsData else {return}
            let list = commentsData.comments ?? []
            commentList = list + commentList
            tableViewComments?.reloadData()
            //setTableViewBgView()
            if commentId == nil {
                scrollTableToBottom()
            }
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK: -Tagged users
    func getTaggedUsers() -> Any? {
        var taggedUser = [Any]()
        
        if  let tagUser = self.textViewComments?.usernamesRemoved as? [FollowerFollowingData] {
            
            for model in tagUser {
                
                var dict = [String : Any]()
                dict["tagedId"]  = model._id
                dict["tagedUserName"] = model.userName
                
                taggedUser.append(dict)
            }
        }
        return (taggedUser.count == 0) ?  nil : self.convertArrayOfImageIntoJson(array: taggedUser)
    }
    
    //MARK: - Tableview datasource and delegate
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return commentList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.liveCommentCell.rawValue, for: indexPath) as! LiveCommentCell
        cell.comment = commentList[indexPath.row]
        cell.lblUsername.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell.lblTime.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell.lblComment.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell.imgProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    //MARK: - Socket listeners
    func setupLiveCommentsListners() {
        SocketIOManager.sharedInstance.liveCommentsListner {[weak self] (comment) in
            if let comment = comment, comment.gameId == self?.gameId {
                self?.commentList.append(comment)
                self?.tableViewComments?.insertRows(at: [IndexPath(row: ^self?.commentList.count - 1, section: 0)], with: .automatic)
                self?.scrollTableToBottom()
            }
        }
    }
    
    //MARK: - Actions
    @IBAction func sendBtnAction(_ sender: Any) {
        
        if Utility.shared.guestLogin() { // Don't allow to like or comment for Guest User
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let commentText = ^textViewComments?.text.trimmed()
        guard !(commentText.isEmpty), let gameId = gameId, let fieldId = fieldId, let senderId = UserSingleton.shared.loggedInUser?.data?._id else {
            self.view.endEditing(true)
            return
        }
        
        let sendMsgTime = String(format: "%.0f" ,(Date().millisecondsSince1970))
        
        let sendMessageParam : [String : Any] = [
            SocketKeys.senderId.rawValue : senderId,
            SocketKeys.gameId.rawValue : gameId,
            SocketKeys.fieldId.rawValue : fieldId,
            SocketKeys.message.rawValue : commentText,
            SocketKeys.date.rawValue : sendMsgTime
        ]
        
        SocketIOManager.sharedInstance.sendLiveComment(sendMessageParam) { (isSent, sentTime, _id) in }
        
        textViewComments?.text = ""
        let commentObj = LiveComment(senderId: senderId, gameId: gameId, fieldId: fieldId, commentText: commentText, sendMsgTime: sendMsgTime, profilePicURL: UserSingleton.shared.loggedInUser?.data?.profilePicURL, fullName: UserSingleton.shared.loggedInUser?.data?.fullName)
        commentList.append(commentObj)
        tableViewComments?.insertRows(at: [IndexPath(row: commentList.count - 1, section: 0)], with: .automatic)
        self.scrollTableToBottom()
        self.view.endEditing(true)
    }
    
    //MARK: - Like Action
    @IBAction func likeBtnAction(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() { // Don't allow to like or comment for Guest User
            Utility.shared.showGuestLoginPopUp()
            return
        }
        //Run animation here
        sender.loadFbLikeAnimation()
        
        if !gameLiked && gameId != nil {
            self.gameLiked = true
            
            APIManager.shared.request(with: GLiveEndPoint.likeLiveBroadcastingGLiveGame(gameId: ^gameId), completion: { [weak self] (response) in
                guard let self = self else { return }
                switch response {
                case .success(_):
                    break
                case .failure(_):
                    self.gameLiked = false
                }
            }, loader: false)
        }
    }
    
    func scrollTableToBottom() {
        if commentList.count == 0 { return }
        tableViewComments?.scrollToRow(at: IndexPath(row: commentList.count - 1 , section: 0), at: .bottom, animated: true)
    }
}
