//
//  ClubChallengesCVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 19/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ClubChallengesCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewChallengeBg: UIImageView!
    @IBOutlet weak var labelChallengeName: UILabel!
    @IBOutlet weak var labelChallengeTitle: UILabel!
    @IBOutlet weak var labelVideoCount: UILabel!
    @IBOutlet weak var viewFriends: UIStackView!
    @IBOutlet weak var collectionViewJoinee: UICollectionView!
    @IBOutlet weak var collectionJoineeWidthConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var imgViewGredientBG: UIImageView!
    @IBOutlet weak var viewSubmissionVoting: UIView!
    @IBOutlet weak var labelSubVoteStage: UILabel!
    @IBOutlet weak var labelHours: UILabel!
    @IBOutlet weak var labelHourValue: UILabel!
    
    @IBOutlet weak var labelMinutes: UILabel!
    @IBOutlet weak var labelMinValue: UILabel!
    
    @IBOutlet weak var labelSeconds: UILabel!
    @IBOutlet weak var labelSecValues: UILabel!
  
    @IBOutlet weak var imgClubJoinPlayerBg: UIImageView!
    @IBOutlet weak var stackViewJoinPlayerBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var imgPremiumBadge: UIImageView!
    
    // MARK: - Properties
    var collectionDataSource : CollectionViewDataSource?
    var arrProfileBubble : [JoinedPeopleProfilePicURL]?
    var arr = [String]()
    var seconds = 0
    var timer : Timer?
    var updateTimerCallBack: ((Int)->Void)?
    var comeFrom = ""
    var object: ChallengeModel? {
        didSet {
            if object?.premium == true{
                mainView?.borderColor = UIColor(hexString: "E0BC55")
                imgPremiumBadge?.isHidden = false
            }else{
                mainView?.borderColor = UIColor(hexString: "0D3B16")
                imgPremiumBadge?.isHidden = true
            }
            imageViewChallengeBg.loadImageWithUrl(with: URL(string: object?.image ?? ""))
            labelChallengeName.text = object?.title ?? ""
            if comeFrom == "LiveChallenge"{
                labelVideoCount.text = "\(object?.subChallenges ?? 0) \("club.challenges".localized)"
            }else{
                labelVideoCount.text = "\(object?.videos as? CVarArg ?? "0") \("club.videos".localized)"
            }
            
            if !viewSubmissionVoting.isHidden {
              //  seconds = object?.seconds ?? 0
                seconds = CLong((object?.timer ?? 0)) / 1000 //- NSTimeZone.local.secondsFromGMT()
                runTimer()
            }
            viewFriends.isHidden = false
           // collectionViewJoinee.isHidden = true
         //   labelChallengeTitle.isHidden = true
           // imgClubJoinPlayerBg.isHidden = true
          //  stackViewJoinPlayerBottomConstraint?.constant = 15
            if object?.winner?.userName ?? "" == "" {
                arrProfileBubble = object?.friends
             //   viewFriends.isHidden = object?.friends?.count ?? 0 == 0
                collectionViewJoinee.isHidden = object?.friends?.count ?? 0 == 0
                labelChallengeTitle.isHidden = object?.friends?.count ?? 0 == 0
                if viewFriends.isHidden == true{
                   // stackViewJoinPlayerBottomConstraint?.constant = 15
                }else{
                    //stackViewJoinPlayerBottomConstraint?.constant = 10
                }
               // imgClubJoinPlayerBg.isHidden = object?.friends?.count ?? 0 == 0
                let textChallenge = arrProfileBubble?.count ?? 0 == 1 ? "club.challengeOneFriendJoined".localized : "club.challengeMultipleFriendJoined".localized
                labelChallengeTitle.text =   "\(arrProfileBubble?.count ?? 0) \(textChallenge)"
            } else {
                arrProfileBubble = [JoinedPeopleProfilePicURL]()
                if let winner = object?.winner {
                    arrProfileBubble?.append(winner)
                    viewFriends.isHidden = false
                    labelChallengeTitle.isHidden = false
                    collectionViewJoinee.isHidden = false
                  //  stackViewJoinPlayerBottomConstraint?.constant = 10
                  //  imgClubJoinPlayerBg.isHidden = false
                    labelChallengeTitle.text =   "\(object?.winner?.userName ?? "") \("club.challengeWonChallenge".localized)"
                }
            }
            
            if arrProfileBubble?.count ?? 0 > 0 {
                
             if arrProfileBubble?.count == 1 {
                 if arr.count == 0{
                     arr.append("1")
                 }
                collectionJoineeWidthConstraint.constant = 20
             }else if arrProfileBubble?.count == 2 {
                 if arr.count == 0{
                     arr.append("1")
                     arr.append("2")
                 }
                 collectionJoineeWidthConstraint.constant = 33
             }
                collectionDataSource?.items = arr
                collectionViewJoinee.reloadData()
            }
            handleLocalization()
            
        }
    }
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        configureCollectionView()
    }
    
    override func prepareForReuse() {
//        collectionViewJoinee = nil
//        labelChallengeTitle = nil
       // stopTimer()
    }
    
    func stopTimer() {
          timer?.invalidate()
          timer = nil
      }
    
  

}

//MARK: - Timer logic
extension ClubChallengesCVC {
    
    func runTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer?.invalidate()
        } else {
            seconds -= 1
            
            let (days,hours,minute,second) = Utility.shared.timeStringfromDays2(time: TimeInterval(seconds))
            
         /*   if days > 0 {
                labelHours.text = "days".localized.capitalized
                labelMinutes.text =  "hours".localized.capitalized
                labelSeconds.text =  ""//"minutes".localized.capitalized
                labelHourValue?.text = String(format: "%02d",days)
                labelMinValue?.text = String(format: "%02d",hours)
                labelSecValues?.text = ""//String(format: "%02d",minutes)
            }else{
                labelHours.text = "hours".localized.capitalized
                labelMinutes.text =  "minutes".localized.capitalized
                labelSeconds.text =  ""//"seconds".localized.capitalized
                labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0
                labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
                labelSecValues?.text = ""//Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2
            }*/
            
            if days > 0 {
                labelHours.text = "days".localized.capitalized
                labelMinutes.text =  "hours".localized.capitalized
                labelHourValue?.text = String(format: "%02d",days)
                labelMinValue?.text = String(format: "%02d",hours)
            }else{
                if Int(Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0) ?? 0 > 0{
                    labelHours.text = "hours".localized.capitalized
                    labelMinutes.text = "minutes".localized.capitalized
                    labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0
                    labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
                }else{
                    labelHours.text = "minutes".localized.capitalized
                    labelMinutes.text = "seconds".localized.capitalized
                    labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
                    labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2
                }
            }
        }
        updateTimerCallBack?(seconds)
    }
}

// MARK: - Custom Methods
extension ClubChallengesCVC {
    
    func startLeftTimer() {
        self.seconds = CLong((object?.timer ?? 0)) / 1000 //- NSTimeZone.local.secondsFromGMT()
        self.runTimer()
    }
    
    func handleLocalization() {
        let text = object?.screen == "upcoming" ? "clubChallenge_submissionStage".localized : "clubChallenge_votingStage".localized
        labelSubVoteStage.text = text
        
        let (days,hours,minutes,second) = Utility.shared.timeStringfromDays2(time: TimeInterval(seconds))

        if days > 0 {
            labelHours.text = "days".localized.capitalized
            labelMinutes.text =  "hours".localized.capitalized
        }else{
            if Int(Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0) ?? 0 > 0{
                labelHours.text = "hours".localized.capitalized
                labelMinutes.text = "minutes".localized.capitalized
            }else{
                labelHours.text = "minutes".localized.capitalized
                labelMinutes.text = "seconds".localized.capitalized
            }
         
        }
        labelSeconds.text =  ""//"seconds".localized.capitalized
    }
    
    func configureCollectionView () {
        
        if L102Language.isRTL{
            imgViewGredientBG.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        
        collectionViewJoinee.registerNibCollectionCell(nibName: CellIdentifiers.profileBubbleCollectionCell.rawValue)
        collectionDataSource = CollectionViewDataSourceDiscover(items: arr, collectionView: collectionViewJoinee, cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue, headerIdentifier: "", cellHeight: 10, cellWidth: 13, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
                if indexPath?.row == 0{
                    cell.imageViewPlayerPic.data = self?.arrProfileBubble?[0]
                    cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[0].profilePicURL?.thumbnail ?? "")
                    cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[0].shield
                    cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[0].isFemale
                    //                        cell.imageViewPlayerPic?.frame = "join_player"
                }else if indexPath?.row == 1 {
                    if self?.arrProfileBubble?.count == 2{
                        cell.imageViewPlayerPic.data = self?.arrProfileBubble?[1]
                        cell.configureBubbleCell(imageUrl: self?.arrProfileBubble?[1].profilePicURL?.thumbnail ?? "")
                        cell.imageViewPlayerPic?.shield = ^self?.arrProfileBubble?[1].shield
                        cell.imageViewPlayerPic?.isFemale = ^self?.arrProfileBubble?[1].isFemale
                    }
                }
                if indexPath?.row == 2 {
                    cell.imageViewPlayerPic.data = ManualImageData(image: UIImage.image(with: UIColor(hexString: "42C55A")), isFemale: false, frame: "join_player")
                    cell.imageViewPlayerPic.image =  UIImage.image(with: UIColor(hexString: "42C55A"))
                    cell.lblCount.text = "+" + (((self?.arrProfileBubble?.count ?? 0) - 2).toString)
                }
                cell.imageViewPlayerPic.borderLayerColor = .white
            
          //  self?.collectionViewJoinee.bringSubviewToFront(cell)
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { [weak self] (indexPath) in
            
//            if let cell1 = self?.collectionViewJoinee.cellForItem(at: indexPath) {
//                self?.collectionViewJoinee.bringSubviewToFront(cell1)
//            }
        }, scrollViewDelegate: {  (scrollView) in
        })
        
        
        self.collectionViewJoinee.dataSource = collectionDataSource
        self.collectionViewJoinee.delegate   = collectionDataSource
    }
}
