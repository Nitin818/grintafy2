//
//  CommentDetailViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/20/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import ObjectMapper

protocol CommentDetailsDelegate: AnyObject {
    func reloadComment(indexPath: IndexPath?, reply: CommentReply)
    func removeCommentReply(indexPath: IndexPath?, replyId: String)
    func reloadLikeComment(indexPath: IndexPath?, comment: CommentList?)
}

class CommentDetailViewController: CommentsBaseViewController {
    
    //MARK: - Properties
    var commentObj: CommentList?
    var indexPath: IndexPath?
    var commentDataSource : TableViewDataSourceCommentReply?
    var followers: [FollowerFollowingData]?
    var shouldOpenKeyBoardOnLoad = true
    weak var delegate: CommentDetailsDelegate?
//    let disposeBag = DisposeBag()

    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblListTitle: UILabel!
    @IBOutlet weak var btnPost: UIButton!

    override func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        btnBack.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_back") : #imageLiteral(resourceName: "ic_back_black"), for: .normal)
//        imageViewUserPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnPost.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)

            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.otherHeaderViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblListTitle.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: ((textViewComments?.rx.textColor)!))
                .disposed(by: self.disposeBag)
        
//        textViewComments?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        setupSegments()
        configureCommentsTable()
        self.tableViewComments?.backgroundView = nil
        if !(followers?.isEmpty ?? true) {
            self.textViewComments?.hashtagsArray  = followers
            self.textViewComments?.usernamesArray = followers
            
        } else {
//            self.apiFollowingList()
        }
        
        if shouldOpenKeyBoardOnLoad {
            textViewComments?.becomeFirstResponder()
            tableViewScrollToBottom(animated: true)
        }
    }
    
    
    
    override func setupPlaceholder() {
      
       // self.textViewComments?.setPlaceholder(str : "Add a reply...".localized , fontSize : 16.0)
         self.textViewComments?.setPlaceholder(str : "comment.typecomment".localized , fontSize : 16.0)
        
    }
    
    func configureCommentsTable() {
        var items:[Any] = [Any]()
        if let comment = commentObj {
            items.append(comment)
        }
        if let replies = commentObj?.replies, !replies.isEmpty {
            items = items + replies
        }
        tableViewComments?.register(R.nib.commentsTableViewCell(), forCellReuseIdentifier: CellIdentifiers.CommentsTableViewCell
            .rawValue)
        commentDataSource = TableViewDataSourceCommentReply(items: items, tableView: tableViewComments, cellIdentifier: CellIdentifiers.commentReplyCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath)
            in
            if ^indexpath?.row == 0 {
                if let commentCell: CommentsTableViewCell = cell as? CommentsTableViewCell, let item: CommentList = item as? CommentList, let indexpath = indexpath  {
                    commentCell.delegate = self
                    commentCell.btnDelete?.isHidden = true
                    commentCell.btnDelete?.superview?.isHidden = true
                    commentCell.configureCommentCell(model : item , indexPath : indexpath)
                    commentCell.btnReply?.isHidden = true
                    
                    commentCell.likeDislikeCallBack = { [weak self] islike in
                        self?.likeDislikeComment(indexPath: indexpath, isComment: true, replyIndex: 0, commentLike: islike ? "0" : "1")
                    }
                    
                }
            } else if let replyCell: CommentReplyCell = cell as? CommentReplyCell, let reply: CommentReply = item as? CommentReply {
                replyCell.delegate = self
                replyCell.indexPath = indexpath
                replyCell.replyObj = reply
                replyCell.likeDislikeReplyCallBack = { [weak self] (islikeReply, replyIndex) in
                    self?.likeDislikeComment(indexPath: indexpath, isComment: false, replyIndex: replyIndex, commentLike: islikeReply ? "0" : "1")
                }
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewComments?.delegate   = commentDataSource
        tableViewComments?.dataSource = commentDataSource
        tableViewComments?.reloadData()
        self.view.layoutIfNeeded()
        tableViewComments?.reloadData()
    }
    
    @IBAction func postReplyAction(_ sender: Any) {
        textViewComments?.text = textViewComments?.text.trim()
        if (textViewComments?.text != "") {
            postReplyOnComment()
        }
    }
    
    @IBAction func actionAttachment(_ sender: UIButton) {
        viewMainGallery.isHidden = !viewMainGallery.isHidden
        if !viewMainGallery.isHidden {
            self.tableViewScrollToBottom(animated: true)
        }
    }
}

extension CommentDetailViewController: CommentsTableViewCellDelegate {

    func deleteCommentReply (indexPath : IndexPath?, replyId: String?) {
        
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "هل أنت متأكد من حذف التعليق ؟" : "Are you sure you want to delete this reply?".localized , buttonText: "alertTitle.ok".localized) { [weak self] in
            
            self?.apiDeleteCommentReply(indexPath: indexPath, replyId: replyId)
        }
    }
    
    func openCommentDetails(comment: CommentList?, indexPath: IndexPath?, shouldOpenKeyboard: Bool) {
        textViewComments?.becomeFirstResponder()
        self.tableViewScrollToBottom(animated: true)
    }
}

extension CommentDetailViewController {
    
    func apiDeleteCommentReply(indexPath: IndexPath?, replyId: String?) {
        
        guard let feedId = postId, let commentId = commentObj?._id, let replyId = replyId else { return }
        
        APIManager.shared.request(with:HomeEndPoint.deleteCommentReply(feedId: feedId, commentId: commentId, replyId: replyId), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                guard let index = indexPath?.row else {return }
                
                self?.commentDataSource?.items?.remove(at: index)
                self?.tableViewComments?.reloadData()
                //self.tableViewScrollToBottom(animated: true)
                self?.delegate?.removeCommentReply(indexPath: self?.indexPath, replyId: replyId)
//                self.textViewComments?.usernamesRemoved.removeAllObjects()
//                self.textViewComments?.usernamesArrayMutable.removeAllObjects()
//                self.textViewComments?.text = ""
//                self.textViewComments?.checkPlaceholder()
                self?.view.layoutIfNeeded()
                self?.tableViewComments?.reloadData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: true)
    }
    
    func postReplyOnComment() {
        guard let reply: String = textViewComments?.text.trim(), !reply.isBlank, let feedId = postId, let commentId = commentObj?._id else { return }
        let jsonTagUsers = getTaggedUsers()
        APIManager.shared.request(with: HomeEndPoint.postCommentReply(feedId: feedId, commentId: commentId, reply: reply, tagedUsers: jsonTagUsers), completion: { [weak self] (response) in
            self?.handleCommentReplyResponse(response: response)
        }, loader: true)
    }
    
    func handleCommentReplyResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let reply = data as? CommentReply else {
                return
            }
            commentDataSource?.items?.append(reply)
            tableViewComments?.reloadData()
            self.tableViewScrollToBottom(animated: true)
            delegate?.reloadComment(indexPath: indexPath, reply: reply)
            self.textViewComments?.usernamesRemoved.removeAllObjects()
            self.textViewComments?.usernamesArrayMutable.removeAllObjects()
            self.textViewComments?.text = ""
            self.textViewComments?.checkPlaceholder()
            self.view.layoutIfNeeded()
            tableViewComments?.reloadData()
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    func likeDislikeComment(indexPath: IndexPath?, isComment:Bool, replyIndex:Int,commentLike:String?) {
        
        
        var replyId : String? = nil
        
        if let replies = commentObj?.replies, !replies.isEmpty {
            if !isComment {
                replyId = replies[safe: replyIndex]?._id
            }
        }
  
        APIManager.shared.request(with:DiscoverPlayerEndPoint.likeComments(feedId: postId, commentId: commentObj?._id ?? "", isComment: isComment, replyId: replyId, commenLike: commentLike), completion:  {[weak self] (response) in
            
            switch response {
                
            case .success(let responseSuccess):
                guard let responses = responseSuccess  as? [String:AnyObject] else {return}
                guard let objectComment = Mapper<CommentList>().map(JSONObject: responses["data"])  else {return}
                guard let weakSelf = self else {return }
                    var items:[Any] = [Any]()
                if isComment {
                    
                    if let comment = weakSelf.commentObj {
                        let updatedComment = comment
                        updatedComment.commentLike = objectComment.commentLike
                        updatedComment.likedCommentUsers = objectComment.likedCommentUsers
                        weakSelf.commentObj = updatedComment
                        items.append(comment)
                    }
                    if let replies = weakSelf.commentObj?.replies, !replies.isEmpty {
                        items = items + replies
                    }
                    
                } else {
                        
                        if let comment = weakSelf.commentObj {
                            items.append(comment)
                        }
                        if let replies = weakSelf.commentObj?.replies, !replies.isEmpty {
                            var updatedReplies = replies
                            let singleReply = updatedReplies[replyIndex]
                            
                            for rep in objectComment.replies ?? [] {
                                if rep._id ?? "" == singleReply._id ?? "" {
                                    singleReply.replyLike = rep.replyLike
                                    singleReply.likedReplyUser = rep.likedReplyUser
                                    break
                                }
                            }
                            
                            updatedReplies[replyIndex] = singleReply
                            weakSelf.commentObj?.replies = updatedReplies
                            
                            
                            items = items + updatedReplies
                        }
                        
                    }
                    self?.delegate?.reloadLikeComment(indexPath: indexPath, comment:  weakSelf.commentObj)
                    self?.commentDataSource?.items = items
                    self?.tableViewComments?.reloadData()
                    self?.view.layoutIfNeeded()
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
}
