//
//  CommentsBaseViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/21/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import IQKeyboardManagerSwift
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import Photos

class CommentsBaseViewController: BaseViewController, GrowingTextViewDelegate , UITextViewDelegate,ABCAutoCompleteTextViewDelegate {

    func didChangeMentionText(_ mention: String!) {
        
        apiFollowingListSearch(search: mention)
        
    }
    
    //MARK: - Outles
    @IBOutlet weak var tableViewComments : UITableView?
    @IBOutlet weak var lcBottomConstraintsView: NSLayoutConstraint?
    @IBOutlet weak var textViewComments: ABCAutoCompleteTextView?
    @IBOutlet weak var viewSuggestionsList: UIView?
    @IBOutlet weak var viewGallery: UIView!
//    @IBOutlet weak var imageViewUserPic : GrintafyPlayerCardImageView!
    
    @IBOutlet weak var viewMainGallery: UIView!
    @IBOutlet weak var buttonContinue: UIButton!
    
    //MARK: - Properties
    var feedStatus = true
    var postId: String?=nil
    let disposeBag = DisposeBag()
    var openFeedBattleScreennn = false
    let segmentControllerHome = SJSegmentedViewController()
    let photosVC = StoryboardScene.Feed.photosVC.instantiate()
    var segmentViewDataSource:SegmentViewDataSource? {
        didSet {
            segmentControllerHome.delegate = segmentViewDataSource
        }
    }
    var selectedAttachmentImage = UIImage()
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
                 
        
//        themeService.rx
//            .bind({ $0.editProfileButtonTitleColor }, to: ((textViewComments?.rx.textColor)!))
//            .disposed(by: self.disposeBag)
        
//        textViewComments?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        textViewComments?.tableView?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        
        textViewComments?.textColor = AppMode.isDarkMode ? .white : .black
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        buttonContinue.setTitle("gallery.continue".localized, for: .normal)
        textViewComments?.delegatenew = self
        
//        if let model = UserSingleton.shared.loggedInUser?.data {
//            
//            imageViewUserPic.data = model
//            imageViewUserPic?.updateProfileImage(model.profilePicURL?.thumbnail)
//            imageViewUserPic?.updateProfileImage(model.profilePicURL?.original)
//            imageViewUserPic?.shield = ^model.shield
//            imageViewUserPic?.isFemale = ^model.isFemale
//
//        }
        textViewComments?.textAlignment = L102Language.isRTL ? .right : .left
        setupPlaceholder()
        
        NotificationCenter.default.addObserver(forName: NSNotification.Name("TEXT_VIEW_UPDATE"), object: nil, queue: nil) { [weak self] (_) in
            
            self?.textViewComments?.resolveHashTags2()
            
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.enableAutoToolbar = true
        
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
        self.setViewWillProperty()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        textViewComments?.tableView.frame = viewSuggestionsList?.frame ?? .zero
        textViewComments?.updatePlaceholderFrameForFont16()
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
        //override
    }
    
    //MARK: - KeyBoard Handling
    // keyBoard Will Show
    @objc func keyboardWillHide(_ notification: NSNotification) {
        
        if let userInfo = notification.userInfo {
            
            if let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                
                UIView.animate(withDuration: 0.1, animations: {  [unowned self] in
                    
                    self.lcBottomConstraintsView?.constant = (viewMainGallery?.isHidden ?? false) ? keyboardSize.height : 0
                    self.tableViewScrollToBottom(animated: true)
                    self.view.layoutIfNeeded()
                })
            }
        }
    }
    
    // hide Keyword
    @objc func dismissKeyBoard(_ notification: NSNotification) {
        
        UIView.animate(withDuration: 0.20) {  [unowned self] in
            self.lcBottomConstraintsView?.constant = 20
            self.view.layoutIfNeeded()
        }
    }
    
    //MARK: - Growing Text View Delegate
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        
        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.view.layoutIfNeeded()
        }
    }
    
    //MARK: -  Scroll
    func tableViewScrollToBottom(animated: Bool) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(300)) { [weak self] in
            
            let numberOfSections = self?.tableViewComments?.numberOfSections
            
            if let sectionCount = numberOfSections {
                
                let numberOfRows = self?.tableViewComments?.numberOfRows(inSection: sectionCount - 1)
                
                if let rowCount = numberOfRows {
                    
                    if rowCount > 0 {
                        
                        let indexPath = IndexPath(row: rowCount - 1, section: (sectionCount - 1))
                        self?.tableViewComments?.scrollToRow(at: indexPath, at: .none , animated: animated)
                    }
                }
            }
        }
    }
    
    
    //MARK: - TextView Deleagte
    func textViewDidChange(_ textView: UITextView) {
        textView.checkPlaceholder()
        textView.resolveHashTags2()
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
    
    
    //MARK: - API Followers Following
    func apiFollowingList () {
        
        APIManager.shared.request(with: HomeEndPoint.followerFollowingList(playerId: nil, isFollowing: "0", pageNo: nil), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    
                    self?.textViewComments?.hashtagsArray  = playerList
                    self?.textViewComments?.usernamesArray = playerList
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: true)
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
                
            case.failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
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
    
    
    func setupSegments() {
        photosVC.comeFrom = .commentGallery
        setupSegmentView(segments: [photosVC])
        
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.01) {
//
//            if ^self.photosVC.arrayGallery.isEmpty {
//                self.segmentControllerHome.segmentedScrollView.contentOffset = CGPoint(x: 0.0,y: UIScreen.main.bounds.height/2)
//            }
//
//            self.segmentControllerHome.segmentedScrollView.isScrollEnabled = false
//
//        }
        
        photosVC.blockToggleHeaderView = { [weak self] (isOpen) in
            
            if (isOpen && self?.photosVC.photosCollectionView.contentOffset.y == 0.0) || !isOpen {
                
//                self?.toggleHeaderView(isOpen: isOpen)
            }
            
            self?.segmentControllerHome.segmentedScrollView.observing = isOpen
            
//            self?.enableNextButton(isEnable: isOpen)
            
        }
        
        photosVC.blockPermission = { [weak self] galleryermission in
//            self?.viewGalleryPermission.isHidden = galleryermission
        }
        
        photosVC.blockOpenCamera = { [weak self] (mediaType) in
            
//            self?.openCamera(currentSelectedMediaType: mediaType)
            
        }
        
//        btnNext.setTitle("gallery.continue".localized, for: .normal)
//        labelHeaderTitle.text = isFromPostChallenge ? "gallery.newchallenge".localized : "gallery.newpost".localized
    }
    
    func setupSegmentView(segments: Array<UIViewController>?) {
        
        segmentViewDataSource = SegmentViewDataSource(segmentController: segmentControllerHome, containerView: viewGallery, segments: segments, segmentViewHeight: 0, segmentTitleFont: UIFont.boldSystemFont(ofSize: 16), segmentTitleColor:#colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.4760541524), selectedSegmentTitleFont: UIFont.boldSystemFont(ofSize: 16), selectedSegmentTitleColor: #colorLiteral(red: 0.3149277866, green: 0.4704856277, blue: 0.6754546762, alpha: 1), selectedSegmentBarHeight: 0, segmentShadow: SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear , radius: 0, opacity: 0) , selectedIndex: { (index) in
            
        }, movedToSegment: { [weak self] (viewController, sjSegmentTab, index) in
            
            
        })
    }
    
   
}
