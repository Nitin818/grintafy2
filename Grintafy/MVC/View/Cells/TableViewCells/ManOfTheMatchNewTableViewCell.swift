//
//  ManOfTheMatchNewTableViewCell.swift
//  Grintafy
//
//  Created by admin on 01/06/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import MBCircularProgressBar
import EZSwiftExtensions

class ManOfTheMatchNewTableViewCell: UITableViewCell {
    
    @IBOutlet weak var viewTopRound: UIView!
    @IBOutlet weak var bubbleCollectionView: UICollectionView!
    @IBOutlet weak var viewVotesProgress: MKMagneticProgress!
    @IBOutlet weak var lblVotes: LabelTitle!
    @IBOutlet weak var imageViewPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var imageViewStar: UIImageView!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblname: LabelTitle!
    @IBOutlet weak var lblNo: LabelTitle!
    
    //While doing the rating
    var isResultDeclared:Bool = false
    var isFromVoteManOfTheMatch:Bool = false
    var selectedIndexPath : IndexPath?
    var selectedModel : Any? {
        didSet {
            collectionViewConfiguration()
        }
    }
//    var playerData: ManOfMatchListingData? {
//        didSet {
//            updateCardData()
//        }
//    }
    var isGameCompleted:Bool = false
    var collectionDataSource: CollectionViewDataSource?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        viewVotesProgress?.font = R.font.circularStdBold(size: 10.0)!
        viewVotesProgress?.titleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        viewVotesProgress?.percentColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        viewVotesProgress.orientation = .top
        viewVotesProgress.setProgress(progress:0,animated: false)

        imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
            if let model = self?.selectedModel as? ManOfMatchListingData{
                model.openOtherUserProfile()
            }else if let model = self?.selectedModel as? VoteFeed{
                model.openProfile()
            }
        })
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewPlayer.image = #imageLiteral(resourceName: "ic_place_holder")
        lblname.text = nil
        lblRating.text = nil
        lblPosition.text = nil
        self.imageViewPlayer.imageData = nil
        viewVotesProgress.setProgress(progress:0,animated: false)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnViewAllAction() {
        guard let vc = R.storyboard.myGames.votingListViewController(),
        let voters = (selectedModel as? ManOfMatchListingData)?.votedBy else { fatalError()}
        vc.isNavViewHides = false
        vc.voters = voters
        ez.topMostVC?.pushVC(vc)
    }
    
//    private func updateCardData() {
//        let shouldGliveStartVisible = (/playerData?.liveAvgRating?.toDouble() != 0) && GLiveConstants.isGliveEnabled
//        imageViewStar.image = shouldGliveStartVisible ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small_12px")
//        imageViewPlayer.updateProfileImage(playerData?.profilePic?.thumbnail)
//        imageViewPlayer.shield = /playerData?.shield
//        imageViewPlayer.isFemale = /playerData?.isFemale
//        if let voteCount = playerData?.totalVotesReceived , let totalUserVoted = playerData?.totalVotesReceived {
//
//            var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)
//            if totalUserVoted == 0 {
//                percentage = "0"
//            }
//
//            viewVotesProgress.value = percentage.toDouble()?.toCGFloat ?? 0.0
//            viewVotesProgress.progressColor = playerData?.voteStatus == true ? #colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1) : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.2980392157, green: 0.4078431373, blue: 0.2078431373, alpha: 1)
//            viewVotesProgress.fontColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//            viewVotesProgress.emptyLineColor = (playerData?.voteStatus == true ? #colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1) : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.2980392157, green: 0.4078431373, blue: 0.2078431373, alpha: 1)).withAlphaComponent(0.3)
//        }
//
////        viewSelectionIndicator?.isHidden = playerData?.isSelect != true
////        imageViewToggle?.image = /playerData?.isSelect ? #imageLiteral(resourceName: "ic_radio_on") : #imageLiteral(resourceName: "ic_radio_off")
//        lblname.text = playerData?.fullName
//
//        let avgRating = playerData?.avgRating?.toFloat()
//        lblRating.text = "\(String(format: "%.0f", (/(avgRating) * 20)))"
//
//
//        if playerData?.position?._id != nil{
//            lblPosition.text = L102Language.isRTL ? playerData?.position?.codeAr : playerData?.position?.codeEn
//        }
//        else{
//            lblPosition.text = L102Language.isRTL ? playerData?.positionType?.primary?.codeAr : playerData?.positionType?.primary?.codeEn
//        }
//
//
//    }
    
    private func collectionViewConfiguration() {
        
        bubbleCollectionView.registerNibCollectionCell(nibName: CellIdentifiers.profileBubbleCollectionCell.rawValue)

        let users = (selectedModel as? ManOfMatchListingData)?.votedBy ?? []
        
        var items = users
        if users.count > 3 {
            items = Array(users.prefix(3))
        }
        collectionDataSource = CollectionViewDataSource.init(items: items ,
                                                             collectionView: bubbleCollectionView,
                                                             cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue,
                                                             headerIdentifier: nil,
                                                             cellHeight: 28, cellWidth: 16,
                                                             configureCellBlock: { [weak self] (cell, item, indexPath) in
                                                                
                                                                guard let cell = cell as? profileBubbleCollectionCell else { return }
                                                                
                                                                if let modal = item as? Voter {
                                                                    
                                                                    cell.imageViewPlayerPic.data = modal

                                                                    cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                                                                    cell.imageViewPlayerPic?.shield = ^modal.shield
                                                                    cell.imageViewPlayerPic?.isFemale = ^modal.isFemale

                                                                    cell.lblCount.text = users.count > 3 ? "+\((users.count - 3))" : nil
                                                                    let isNeedToHide = ((indexPath?.row != 2) || (users.count < 4))
                                                                    cell.lblCount.isHidden = isNeedToHide
                                                                    if !isNeedToHide {
                                                                        ez.runThisAfterDelay(seconds: 0.2, after: {
                                                                            cell.addOpaqueLayer()
                                                                        })
                                                                    }
                                                                }
                                                                self?.bubbleCollectionView?.bringSubviewToFront(cell)
                                                                
            }, aRowSelectedListener: { (indexPath, item) in
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            
            if let cell1 = self?.bubbleCollectionView?.cellForItem(at: indexPath) {
                self?.bubbleCollectionView?.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        bubbleCollectionView?.dataSource = collectionDataSource
        bubbleCollectionView?.delegate   = collectionDataSource
    }
    
    //MARK: - Configure Cell
    func configureOrganizerMatchCell (model : ManOfMatchListingData? , indexPath : IndexPath? , totalCount : Int? , status : Bool?, isOwner: Bool,isMakeGreen:Bool = false) {

        lblNo.text = (^indexPath?.row + (isFromVoteManOfTheMatch ? 1 : 2)).toString + "."
        selectedModel = model
        let shouldGliveStartVisible = (^model?.liveAvgRating?.toDouble() != 0) && GLiveConstants.isGliveEnabled
        imageViewStar.image = shouldGliveStartVisible ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small_12px")
        
        imageViewPlayer.data = model
        imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        if let thumbnailURl = model?.profilePic?.thumbnail {
            imageViewPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewPlayer.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewPlayer?.shield = ^model?.shield
        self.imageViewPlayer?.isFemale = ^model?.isFemale

        if let voteCount = model?.totalVotesReceived , let totalUserVoted = totalCount {
            
            var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)
            
            //            var percentage =  String(format:"%.1f", (Float(2)/Float(2)) * 100)
            
            if totalUserVoted == 0 {
                percentage = "0"
            }
            
            let isGreen = (indexPath?.row == 0 && isFromVoteManOfTheMatch && voteCount != 0) || (isFromVoteManOfTheMatch && voteCount != 0 && isMakeGreen)

            
            viewVotesProgress?.progressShapeColor = isGreen ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.colorRed
            viewVotesProgress.backgroundShapeColor = (isGreen ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.colorRed).withAlphaComponent(0.3)
            viewVotesProgress.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat,animated: false)
       
        }
        
        lblname.text = model?.fullName
        let avgRating = model?.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        if model?.position?._id != nil{
            lblPosition.text = L102Language.isRTL ? model?.position?.codeAr : model?.position?.codeEn
        }
        else{
            lblPosition.text = L102Language.isRTL ? model?.positionType?.primary?.codeAr : model?.positionType?.primary?.codeEn
        }

        let users = (selectedModel as? ManOfMatchListingData)?.votedBy ?? []

        if users.count == 0 { // No collection view will appear for no voters case.
            bubbleCollectionView?.isHidden = true
            lblVotes.text = ^users.count.toString + " " +   "Vote".localized
            
            //let totalVote = totalCount
            let userVote = CGFloat(^users.count)
            let userVote1 = ^users.count
            var votePer = 0
            if userVote > 0 {
                //votePer = (userVote/(totalVote ?? 0)) * 100
                
                if let countt = totalCount{
                    votePer = Int((userVote/CGFloat(countt)) * 100)
                }
                
            }
            lblVotes.text = "\(userVote1) \("Vote".localized) \(votePer)%"
            
            
            
            
            
//            lblVotes.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            lblVotes.isHidden = false
            return
        }
        else {
            bubbleCollectionView?.isHidden = false
            let voteText = users.count == 1 ? "Vote".localized : (L102Language.isRTL ? "صوت" : "Votes".localized)
            lblVotes.text = ^users.count.toString + " " + voteText
            lblVotes.isHidden = true
        }
        
        self.collectionViewConfiguration()
    }
    
    //MARK: - Configure Cell
    func configureNormalManOfCell (model : ManOfMatchListingData2? , indexPath : IndexPath? , totalCount : Int?) {
        
        selectedModel = model
        
        imageViewPlayer.data = model?.playerId
        imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        if let thumbnailURl = model?.playerId?.profilePicURL?.thumbnail {
            imageViewPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewPlayer.image = ^model?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewPlayer?.shield = ^model?.playerId?.shield
        self.imageViewPlayer?.isFemale = ^model?.playerId?.isFemale
        
      //  lblVotes.text = "\(^model?.votes) " + (L102Language.isRTL ? "صوت" : "Votes".localized)
        
        
        
      //  let totalVote = totalCount //Int("\(totalCount ?? 0)") ?? 0
        let userVote = CGFloat(model?.votes ?? 0)
        let userVote1 = model?.votes ?? 0
        var votePer = 0
        if userVote > 0 {
            if let countt = totalCount{
                votePer = Int((userVote/CGFloat(countt)) * 100)
            }
        }
        lblVotes.text = "\(userVote1) \(L102Language.isRTL ? "صوت" : "Votes".localized) \(votePer)%"
        
        
        lblname.text = model?.playerId?.fullName
        let avgRating = model?.playerId?.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPosition.text = L102Language.isRTL ? model?.playerId?.position?.primary?.codeAr : model?.playerId?.position?.primary?.codeEn
        
    }
    
    //MARK: - Configure Cell
    func configureChallengePlayerCell(model : Feeds? , indexPath : IndexPath? , challengeObject:ChallengeModel?) {
        
        selectedModel = model
        
        imageViewPlayer?.data = model
        imageViewPlayer?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        if model?.activityImage?.count ?? 0 > 0,let thumbnailURl =  model?.activityImage?[0].thumbnail {
            imageViewPlayer?.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewPlayer?.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewPlayer?.shield = ^model?.shield
        self.imageViewPlayer?.isFemale = ^model?.isFemale
        let totalVote = Int("\(challengeObject?.votes as? CVarArg ?? "0")") ?? 0
        let userVote = CGFloat(model?.challenge?.votes ?? 0)
        var votePer = 0
        if userVote > 0 {
          //  votePer = (userVote/totalVote) * 100
            
            
           // if let countt = challengeObject?.votes{
                votePer = Int((userVote/CGFloat(totalVote)) * 100)
          //  }
            
            
        }
        lblVotes?.text = "\(userVote) \(L102Language.isRTL ? "صوت" : "Votes".localized) \(votePer)%"
        
        
        lblname?.text = model?.createdByUserName ?? ""
        
        let avgRating = model?.avgRating?.toFloat()
        lblRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPosition?.text = L102Language.isRTL ? model?.position?.primary?.codeAr : model?.position?.primary?.codeEn
        
    }
    
    
    /*
    //MARK: - Configure Cell
     func configureNormalManOfCell (model : ManOfMatchListingData? , indexPath : IndexPath? , totalCount : Int? , status : Bool?, isOwner: Bool,isMakeGreen:Bool = false) {
        
        bubbleCollectionView?.isHidden = true
        lblNo.text = (^indexPath?.row + (isFromVoteManOfTheMatch ? 1 : 2)).toString + "."
        selectedModel = model
        let shouldGliveStartVisible = (^model?.liveAvgRating?.toDouble() != 0) && GLiveConstants.isGliveEnabled
        imageViewStar.image = shouldGliveStartVisible ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small_12px")
        
        imageViewPlayer.data = model
        imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        if let thumbnailURl = model?.profilePic?.thumbnail {
            imageViewPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewPlayer.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewPlayer?.shield = ^model?.shield
        self.imageViewPlayer?.isFemale = ^model?.isFemale

        if let voteCount = model?.totalVotesReceived , let totalUserVoted = totalCount {
            
            var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)
            
            //            var percentage =  String(format:"%.1f", (Float(2)/Float(2)) * 100)
            
            if totalUserVoted == 0 {
                percentage = "0"
            }
            
            let isGreen = (indexPath?.row == 0 && isFromVoteManOfTheMatch && voteCount != 0) || (isFromVoteManOfTheMatch && voteCount != 0 && isMakeGreen)
            
            viewVotesProgress?.progressShapeColor = isGreen ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.colorRed
            viewVotesProgress.backgroundShapeColor = (isGreen ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.colorRed).withAlphaComponent(0.3)
            viewVotesProgress.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat,animated: false)
            
//            viewVotesProgress?.value = percentage.toDouble()?.toCGFloat ?? 0.0
//            viewVotesProgress?.progressColor =  #colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1)
//            viewVotesProgress?.fontColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
//            viewVotesProgress?.emptyLineColor = (#colorLiteral(red: 1, green: 0.1491314173, blue: 0, alpha: 1)).withAlphaComponent(0.3)
        }
        
        lblname.text = model?.fullName
        let avgRating = model?.avgRating?.toFloat()
        lblRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        if model?.position?._id != nil{
            lblPosition.text = L102Language.isRTL ? model?.position?.codeAr : model?.position?.codeEn
        }
        else{
            lblPosition.text = L102Language.isRTL ? model?.positionType?.primary?.codeAr : model?.positionType?.primary?.codeEn
        }

        let users = (selectedModel as? ManOfMatchListingData)?.votedBy ?? []

        if users.count == 0 { // No collection view will appear for no voters case.
//            bubbleCollectionView?.isHidden = true
            let voteText = users.count == 1 ? "Vote".localized : "Votes".localized
            lblVotes.text = ^users.count.toString + " " + voteText
            return
        }
        else {
//            bubbleCollectionView?.isHidden = false
            let voteText = users.count == 1 ? "Vote".localized : "Votes".localized
            lblVotes.text = ^users.count.toString + " " + voteText
        }
    }
    */
    
    func configureNormalManOfCell(model : VoteFeed? , indexPath : IndexPath? , totalCount : Int? , status : Bool?, isOwner: Bool,isMakeGreen:Bool = false) {
       
       bubbleCollectionView?.isHidden = true
       lblNo.text = (^indexPath?.row + (!isResultDeclared ? 1 : 2)).toString + "."
       selectedModel = model
       let shouldGliveStartVisible = (^model?.liveRating?.toDouble() != 0) && GLiveConstants.isGliveEnabled
       imageViewStar.image = shouldGliveStartVisible ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")) : #imageLiteral(resourceName: "ic_star_small_12px")
       
        imageViewPlayer.data = model
       imageViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
       if let thumbnailURl = model?.createdByimage?.thumbnail {
           imageViewPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
       } else {
           imageViewPlayer.image = ^model?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
       }
       
       self.imageViewPlayer?.shield = ^model?.shield
       self.imageViewPlayer?.isFemale = ^model?.isFemale

       if let voteCount = model?.votes , let totalUserVoted = totalCount {
           
           var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)
           
           //            var percentage =  String(format:"%.1f", (Float(2)/Float(2)) * 100)
           
           if totalUserVoted == 0 {
               percentage = "0"
           }
           
           let isGreen = (indexPath?.row == 0 && !isResultDeclared && voteCount != 0) || (!isResultDeclared && voteCount != 0 && isMakeGreen)
           
           viewVotesProgress?.progressShapeColor = isGreen ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.colorRed
           viewVotesProgress.backgroundShapeColor = (isGreen ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.colorRed).withAlphaComponent(0.3)
           viewVotesProgress.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat,animated: false)

       }
       
       lblname.text = model?.createdByUserName
       let avgRating = model?.avgRating?.toFloat()
       lblRating.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
       
//       if model?.position?._id != nil{
//           lblPosition.text = L102Language.isRTL ? model?.position?.codeAr : model?.position?.codeEn
//       }
//       else{
           lblPosition.text = L102Language.isRTL ? model?.position?.primary?.codeAr : model?.position?.primary?.codeEn
//       }

        if ^model?.votes == 0 { // No collection view will appear for no voters case.
           let voteText = ^model?.votes == 1 ? "Vote".localized : (L102Language.isRTL ? "صوت" : "Votes".localized)
            
            
            //let totalVote = Int("\(totalCount ?? 0)") ?? 0
            let userVote = CGFloat( model?.votes ?? 0)
            let userVote1 =  model?.votes ?? 0
            var votePer = 0
            if userVote > 0 {
                //votePer = (userVote/(totalCount ?? 0)) * 100
                if let countt = totalCount{
                    votePer = Int((userVote/CGFloat(countt)) * 100)
                }
            
            }
            lblVotes.text = "\(userVote1) \(voteText) \(votePer)%"
            
            
            
        // lblVotes.text = ^model?.votes?.toString + " " + voteText
           return
       }
       else {
           let voteText = ^model?.votes == 1 ? "Vote".localized : (L102Language.isRTL ? "صوت" : "Votes".localized)
           
           
          // let totalVote = totalCount
           let userVote = CGFloat(model?.votes ?? 0)
           let userVote1 = model?.votes ?? 0
           var votePer = 0
           if userVote > 0 {
              // votePer = (userVote/(totalVote ?? 0)) * 100
               
               if let countt = totalCount{
                   votePer = Int((userVote/CGFloat(countt)) * 100)
               }
               
               
           }
           lblVotes.text = "\(userVote1) \(voteText) \(votePer)%"
           
           
           
          // lblVotes.text = ^model?.votes?.toString + " " + voteText
       }
   }
}
