//
//  CommentsViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 12/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import ObjectMapper

protocol CommentViewControllerDelegate {
    
    func postComment(commentArray : [CommentList] , indexPath : IndexPath , commentCount : Int)
    //func openOtherUserProfile(userId: String?)
}

class CommentsViewController : CommentsBaseViewController {
    
    //MARK: - Outles
    @IBOutlet weak var btnPost: UIButton!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblListTitle: UILabel!
    @IBOutlet weak var buttonAttachment: UIButton!
    @IBOutlet weak var viewHeaderTopConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewBg1: UIView!
    @IBOutlet weak var viewBG2: UIView!
    
    //MARK: - Properties
    var arrCommentsDataSource = [CommentList]()
    var arrShowHideReply = [String]()
    var commentDataSource : TableViewDataSourceComment?
    var selectedImageObject: [String : Any]?
    var pageNumber : Int?
    var delegate : CommentViewControllerDelegate?
    var indexPath : IndexPath?
    var dictAttachment :  [String : Any]?
  
//    let disposeBag = DisposeBag()

    override func setUpTheme() {

       /* AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
        btnPost.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)


            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.otherHeaderViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblListTitle.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: ((textViewComments?.rx.textColor)!))
                .disposed(by: self.disposeBag)

        textViewComments?.tableView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white*/
        }
    
    func newSetupTheme(){
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
         btnPost.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)


             themeService.rx
                 .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                 .bind({ $0.otherHeaderViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                 .bind({ $0.editProfileButtonTitleColor }, to: (lblListTitle.rx.textColor))
                 .bind({ $0.editProfileButtonTitleColor }, to: ((textViewComments?.rx.textColor)!))
                 .disposed(by: self.disposeBag)

         textViewComments?.tableView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.white
        
    }

    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        if openFeedBattleScreennn == true{
            viewHeaderTopConstraint?.constant = 250
            viewBg1?.isHidden = false
            viewBG2?.isHidden = false
            
            viewBg1?.addTapGesture(action: { [weak self] (gesture) in
                self?.dismiss(animated: true)
            })

            textViewComments?.tableView.backgroundColor = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
            btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
            btnPost.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
            self.intialSetUp()
            setupSegments()
            
        }else{
            viewHeaderTopConstraint?.constant = 0
            viewBg1?.isHidden = true
            viewBG2?.isHidden = true
            newSetupTheme()
            self.intialSetUp()
             setupSegments()
        }
    }
    
    deinit {
        print("CommentViewController Bie biee")
    }
    
    //MARK : - Method's
    
    func intialSetUp() {

        configureCommentsTable()
        pageNumber = 1
        self.apiCommentListing()
        self.tableViewScrollToBottom(animated: true)
        self.textViewComments?.delegate = self
    }
    
    override func setupPlaceholder() {
        self.textViewComments?.setPlaceholder(str : "comment.typecomment".localized , fontSize : 16.0)
    }
    
    // TableView Empty Condition Handling
    func setTableViewBgView () {
        
        if (commentDataSource?.items?.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.text = "NoCommentFound".localized
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            emptyLabel.textAlignment = .center
            self.tableViewComments?.backgroundView = emptyLabel
            
            self.commentDataSource?.items = []
            self.tableViewComments?.reloadData()
            
        } else {

            self.tableViewComments?.backgroundView = nil
        }
    }
    
 
    
    //Handle Comment Delegate
    func handleCommentDelegate() {
        
        let commentArr = self.arrCommentsDataSource
        guard let indexPath = self.indexPath else {return}
        
        
        if commentArr.count == 1 {
            
            guard let comment = commentArr.first else {return}
            let profilePic = Profilepicurl.init(thumbnail: ^comment.userImage, original: ^comment.userImage)
            let userIDObj = SenderData.init(userName: ^comment.userName , profilePicURL:  profilePic, fullName: ^comment.userName, _id: ^comment._id)
            userIDObj.shield = comment.shield
            userIDObj.gender = comment.gender
            comment.userIdObject = userIDObj
          
            
            if comment.commentedOn == nil{
            
            comment.commentedOn = Date().string("yyyy-MM-dd'T'HH:mm:ss.000XXXXX")
            }
            let arrComments = [comment]
            let totalCount = 1 + ^comment.replies?.count
            self.delegate?.postComment(commentArray: arrComments, indexPath: indexPath , commentCount : totalCount)
            
        } else {
            
            let count = commentArr.count
            
            if count == 0 {
                self.delegate?.postComment(commentArray: [CommentList](), indexPath: indexPath, commentCount : commentArr.count)

            } else {
                
                let arr : ArraySlice<CommentList> = commentArr[count - 2 ... count - 1]
                var arrComment = [CommentList]()
                arr.forEach({ (comment) in
                    let profilePic = Profilepicurl.init(thumbnail: ^comment.userImage, original: ^comment.userImage)
                    let userIDObj = SenderData.init(userName: ^comment.userName , profilePicURL:  profilePic, fullName: ^comment.userName, _id: ^comment._id)
                    if (comment.commentedOn == nil){
                        comment.commentedOn = Date().string("yyyy-MM-dd'T'HH:mm:ss.000XXXXX")
                    }
                    userIDObj.shield = comment.shield
                    userIDObj.gender = comment.gender
                    comment.userIdObject = userIDObj
                   
                    arrComment.append(comment)
                })
                
                var totalCount = 0
                
                commentArr.forEach { (comment) in
                    totalCount = totalCount + ^comment.replies?.count + 1
                }
                self.delegate?.postComment(commentArray: arrComment, indexPath: indexPath, commentCount : totalCount)
            }
        }
    }
    
    //MARK: - ADD Comment
    func addComment (text : String? , commentObject : CommentList) {
        
        textViewComments?.text = ""
        textViewComments?.checkPlaceholder()
        
        let userModel = UserSingleton.shared.loggedInUser?.data
        let model = CommentList.init()
        
        model.comment = text
        model.userName = userModel?.userName
        model.userId = userModel?._id
        model.userImage = userModel?.profilePicURL?.thumbnail
        model._id = commentObject._id
        model.shield = userModel?.shield
        model.gender = userModel?.gender        
        model.commentedOn = Date().string("yyyy-MM-dd'T'HH:mm:ss.000XXXXX")
        model.frame = userModel?.frame
        model.commentMedia = commentObject.commentMedia
        
        if let arrTagUser = self.textViewComments?.usernamesRemoved as? [FollowerFollowingData] {
            
            var temp = [TagedUsers]()
            
            for model in arrTagUser {
            
                let modelTag = TagedUsers.init()
                
                modelTag.tagedUserName = model.userName
                modelTag.tagedId = model._id
                modelTag._id = ""
                
                temp.append(modelTag)
            }
            
            model.tagedUsers = temp
        }
        
        if arrCommentsDataSource.count == 0 {
            self.tableViewComments?.backgroundView = nil
        }
        
        arrCommentsDataSource.append(model)
        self.arrShowHideReply.append("0")
        commentDataSource?.items = arrCommentsDataSource
//        tableViewComments?.reloadSections(IndexSet(integer: 0) , with: .automatic)
        tableViewScrollToBottom(animated: false)
        self.view.layoutIfNeeded()
        tableViewComments?.reloadData()
//        tableViewComments?.reloadSections(IndexSet(integer: 0) , with: .automatic)
        
    }
    
    //MARK: - Configure Table View
    func configureCommentsTable() {
        tableViewComments?.register(R.nib.commentsTableViewCell(), forCellReuseIdentifier: CellIdentifiers.CommentsTableViewCell
        .rawValue)
        commentDataSource = TableViewDataSourceComment(items: arrCommentsDataSource , tableView: tableViewComments, cellIdentifier: CellIdentifiers.commentWithReplyCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath)
            in
            
            guard let item1 =  item as? CommentList , let indexPath = indexpath else {return}
            if let cell = cell as? CommentsTableViewCell {
                cell.delegate = self
                cell.indexPath = indexPath
                cell.selectedHideShowReply = self?.arrShowHideReply[indexPath.row] ?? ""
                cell.btnDelete.isHidden = UserSingleton.shared.loggedInUser?.data?._id != item1.userId
                cell.configureCommentCell(model : item1 , indexPath : indexPath)
                cell.reloadCell = { [weak self]  in
                    if  self?.arrShowHideReply[indexPath.row] == "1" {
                        self?.arrShowHideReply[indexPath.row] = "0"
                    } else {
                        self?.arrShowHideReply[indexPath.row] = "1"
                    }
                    self?.tableViewComments?.reloadRows(at: [indexPath], with: .automatic)
                }
                cell.likeDislikeCallBack = { [weak self] islike in
                    self?.likeDislikeComment(indexPath: indexPath, isComment: true, replyIndex: 0, commentLike: islike ? "0" : "1")
                }
                
                cell.likeDislikeReplyCallBack = { [weak self] (islikeReply, replyIndex) in
                    self?.likeDislikeComment(indexPath: indexPath, isComment: false, replyIndex: replyIndex, commentLike: islikeReply ? "0" : "1")
                }
                
                cell.btnDelete.addTapGesture(action: {[weak self] (gesture) in
                    self?.deleteCommentCell(indexPath : indexPath)
                })
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewComments?.delegate   = commentDataSource
        tableViewComments?.dataSource = commentDataSource
        tableViewComments?.reloadData()
    }
 
}

// MARK: - Custom Methods
extension CommentsViewController {
    
    //MARK: - Delete Comment Cell
    func deleteCommentCell (indexPath : IndexPath?) {
        
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "متاكد من حذف الرد؟" : "Are you sure you want to delete this comment?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            
            self?.apiDeleteComment(indexPath: indexPath)
        }
    }
    
    func deleteCommentReply (indexPath : IndexPath?, replyId: String?) {
        
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل أنت متأكد من حذف التعليق ؟" : "Are you sure you want to delete this reply?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            
            self?.apiDeleteCommentReply(indexPath: indexPath, replyId: replyId)
        }
    }
 
    func openOtherUserProfile(userId: String?) {
        guard let userId = userId else {return}
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = userId
        self.pushVC(vc)
    }
    
}

// MARK: - Action
extension CommentsViewController {
    
    @IBAction func actionAttachment(_ sender: UIButton) {
      
        viewMainGallery.isHidden = !viewMainGallery.isHidden
        
        if openFeedBattleScreennn == true{
            if viewMainGallery.isHidden == false{
                viewHeaderTopConstraint?.constant = 200
            }else{
                viewHeaderTopConstraint?.constant = 250
            }
        }
        
        view?.endEditing(true)
        if !viewMainGallery.isHidden {
           // viewHeaderTopConstraint?.constant = 250
        self.tableViewScrollToBottom(animated: true)
        }
    }
    
    
    @IBAction func actionPostComment(_ sender: Any) {
        
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        textViewComments?.text = textViewComments?.text.trim()
        
        if (textViewComments?.text != "") {
            selectedImageObject = nil
            apiPostComment()
            
        }else {
//            sender.isUserInteractionEnabled = false
        }
//        sender.isUserInteractionEnabled = true
    }
    
    @IBAction func actionContinue(_ sender: UIButton) {
        var assets = photosVC.arraySelectedAsset.map({$0.asset!})
        if (assets.count > 0) {
            let asset = assets[0]
            asset.getOrginalImage { image in
                self.selectedAttachmentImage = image
                self.apiUploadImageOrVideo(img: image)
            }
        }
        
    }
}

// MARK: - Comments Delegate
extension CommentsViewController: CommentsTableViewCellDelegate, CommentDetailsDelegate {
    func openCommentDetails(comment: CommentList?, indexPath: IndexPath?, shouldOpenKeyboard: Bool) {
        if Utility.shared.guestLogin()  {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let detailsVC = StoryboardScene.Home2.commentDetailViewController.instantiate()
        detailsVC.commentObj = comment
        detailsVC.postId = self.postId
        detailsVC.followers = self.textViewComments?.hashtagsArray as? [FollowerFollowingData]
        detailsVC.delegate = self
        detailsVC.indexPath = indexPath
        detailsVC.shouldOpenKeyBoardOnLoad = shouldOpenKeyboard
        self.pushVC(detailsVC)
    }
    
    func reloadComment(indexPath: IndexPath?, reply: CommentReply) {
        if let indexPath = indexPath {
            var replies: [CommentReply] = (commentDataSource?.items as? [CommentList])?[indexPath.row].replies ?? [CommentReply]()
            replies.append(reply)
            (commentDataSource?.items as? [CommentList])?[indexPath.row].replies = replies
            self.arrCommentsDataSource[indexPath.row].replies = replies
            self.handleCommentDelegate()
            tableViewComments?.reloadRows(at: [indexPath], with: .none)
            tableViewComments?.scrollToRow(at: indexPath, at: .middle, animated: false)
            self.view.layoutIfNeeded()
            tableViewComments?.reloadRows(at: [indexPath], with: .none)
        }
    }
    
    func removeCommentReply(indexPath: IndexPath?, replyId: String) {
        if let indexPath = indexPath {
            let index = indexPath.row
            
            if let replies: [CommentReply] = (self.commentDataSource?.items as? [CommentList])?[index].replies {
                let filteredArray = replies.filter() { $0._id != replyId }
                self.arrCommentsDataSource[index].replies = filteredArray
                (self.commentDataSource?.items as? [CommentList])?[index].replies = filteredArray
            }
            
            self.handleCommentDelegate()
            self.tableViewComments?.reloadData()
            self.view.layoutIfNeeded()
            self.tableViewComments?.reloadData()
        }
    }
    
    func reloadLikeComment(indexPath: IndexPath?, comment: CommentList?) {
        if let indexPath = indexPath {
            if let cmt = comment {
                self.arrCommentsDataSource[indexPath.row] = cmt
                self.commentDataSource?.items = arrCommentsDataSource
                self.handleCommentDelegate()
                self.tableViewComments?.reloadData()
                self.view.layoutIfNeeded()
            }
            
        }
    }
}

// MARK: - Service Implementation
extension CommentsViewController {
    
    
    func apiCommentListing () {
        
        APIManager.shared.request(with: HomeEndPoint.getPostComments(feedId: feedStatus ? postId : nil, pageNo: pageNumber,feed: feedStatus,clubNewsId: !feedStatus ? postId : nil) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? Commentmodel else {return}
                
                guard let arr = responses.data else { return }
                
                if arr.count > 0 {
                    
                    for item in arr {
                        self?.arrCommentsDataSource.append(item)
                        self?.arrShowHideReply.append("0")
                    }
                }
                
                
                
                self?.commentDataSource?.items = self?.arrCommentsDataSource
                self?.tableViewComments?.reloadData()
                self?.tableViewScrollToBottom(animated: true)
                self?.setTableViewBgView()
                self?.view.layoutIfNeeded()
                self?.tableViewComments?.reloadData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    func apiPostComment () {
        
        let jsonTagUser = getTaggedUsers()
        var imageJson : String?
        
        if selectedImageObject != nil, let object = selectedImageObject {
            imageJson = toJSON(dict: object)
        }

        APIManager.shared.request(with:HomeEndPoint.postComments(feedId : feedStatus ? postId : nil, comment : textViewComments?.text ,tagedUsers : jsonTagUser,commentMedia: imageJson,feed: feedStatus,clubNewsId: !feedStatus ? postId : nil) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responses):
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    guard let objectComment = Mapper<CommentList>().map(JSONObject: dict["data"])  else {return}
                    self?.addComment(text : self?.textViewComments?.text , commentObject : objectComment)
                    
                }
                
                self?.handleCommentDelegate()
                self?.textViewComments?.usernamesRemoved.removeAllObjects()
                self?.textViewComments?.usernamesArrayMutable.removeAllObjects()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiDeleteComment(indexPath: IndexPath?) {
        
        guard let indexPath1 = indexPath else {return}
        
        let model =  self.arrCommentsDataSource[indexPath1.row]
        
        APIManager.shared.request(with:HomeEndPoint.deleteComment(feedId: postId, commentId: model._id), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                guard let index = indexPath?.row else {return }
                
                self?.commentDataSource?.items?.remove(at: index)
                self?.arrCommentsDataSource.remove(at: index)
                self?.arrShowHideReply.remove(at: index)
                self?.handleCommentDelegate()
                self?.tableViewComments?.reloadData()
                self?.view.layoutIfNeeded()
                self?.tableViewComments?.reloadData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiDeleteCommentReply(indexPath: IndexPath?, replyId: String?) {
        
        guard let indexPath1 = indexPath else {return}
        let model =  self.arrCommentsDataSource[indexPath1.row]
        
        guard let feedId = postId, let commentId = model._id, let replyId = replyId else { return }
        
        APIManager.shared.request(with:HomeEndPoint.deleteCommentReply(feedId: feedId, commentId: commentId, replyId: replyId), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                guard let index = indexPath?.row else {return }
                
                if let replies: [CommentReply] = self?.arrCommentsDataSource[index].replies {
                    let filteredArray = replies.filter() { $0._id != replyId }
                    self?.arrCommentsDataSource[index].replies = filteredArray
                    (self?.commentDataSource?.items as? [CommentList])?[index].replies = filteredArray
                }
                
                self?.handleCommentDelegate()
                self?.tableViewComments?.reloadData()
                self?.view.layoutIfNeeded()
                self?.tableViewComments?.reloadData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func likeDislikeComment(indexPath: IndexPath?, isComment:Bool, replyIndex:Int,commentLike:String?) {
        
        guard let indexPath1 = indexPath else {return}
        
        let model =  self.arrCommentsDataSource[indexPath1.row]
        var replyId : String? = nil
        
        if !isComment {
            replyId = model.replies?[replyIndex]._id
        }
        
        APIManager.shared.request(with:DiscoverPlayerEndPoint.likeComments(feedId: postId, commentId: model._id, isComment: isComment, replyId: replyId, commenLike: commentLike), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(let responseSuccess):
                guard let responses = responseSuccess  as? [String:AnyObject] else {return}
                guard let objectComment = Mapper<CommentList>().map(JSONObject: responses["data"])  else {return}
                guard let index = indexPath?.row else {return }
                
                if let comment = self?.arrCommentsDataSource[index] {
                    let updatedComment = comment
                    var replies = comment.replies
                    if isComment {
                        updatedComment.commentLike = objectComment.commentLike
                        updatedComment.likedCommentUsers = objectComment.likedCommentUsers
                    } else {
                        let singleReply = replies?[replyIndex]
                        
                        for rep in objectComment.replies ?? [] {
                            if rep._id ?? "" == singleReply?._id ?? "" {
                                singleReply?.replyLike = rep.replyLike
                                singleReply?.likedReplyUser = rep.likedReplyUser
                                break
                            }
                        }

                        if let single = singleReply {
                            replies?[replyIndex] = single
                            updatedComment.replies = replies
                        }
                    }
                    self?.arrCommentsDataSource[index] = updatedComment
                    self?.handleCommentDelegate()
                    self?.commentDataSource?.items = self?.arrCommentsDataSource
                    self?.tableViewComments?.reloadData()
                    self?.view.layoutIfNeeded()
                }
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func apiUploadImageOrVideo(img  : UIImage?) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo, image: img , imageName: "imageToUpload", completion: {(response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
            
                var dict = [String : Any]()
                dict["original"]  = model.data?.original
                dict["thumbnail"] = model.data?.thumbnail
                dict["mediaType"] = "Image"
                self.viewMainGallery.isHidden = true
                self.selectedImageObject = dict
                self.apiPostComment()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }
    
}
