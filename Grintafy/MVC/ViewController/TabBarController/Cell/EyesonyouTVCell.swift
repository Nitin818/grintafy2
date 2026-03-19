//
//  EyesonyouTVCell.swift
//  Grintafy
//
//  Created by admin on 10/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class EyesonyouTVCell: UITableViewCell {
    
    @IBOutlet weak var tryoutView: UIView!
    @IBOutlet weak var battleView: UIView!
    @IBOutlet weak var tryoutImgView: UIImageView!
    @IBOutlet weak var lblDate: UILabel!
    
    @IBOutlet weak var labelSubVoteStage: UILabel!
    @IBOutlet weak var labelHours: UILabel!
    @IBOutlet weak var labelHourValue: UILabel!
    
    @IBOutlet weak var labelMinutes: UILabel!
    @IBOutlet weak var labelMinValue: UILabel!
    
    @IBOutlet weak var labelSeconds: UILabel!
    @IBOutlet weak var labelSecValues: UILabel!
    
    @IBOutlet weak var challengeImgView: UIImageView!
    @IBOutlet weak var lblTotalVideos: UILabel!
    
    @IBOutlet weak var adsImgView: UIImageView!
    @IBOutlet weak var adView: UIView!
    
    @IBOutlet weak var challengeView: UIView!
    @IBOutlet weak var uploadVideoView: UIView!
    @IBOutlet weak var gameView: UIView!
    
    @IBOutlet weak var lblJoinGameSkill: UILabel!
    @IBOutlet weak var lblShowUsSkill: UILabel!
    
    @IBOutlet weak var battleImgView: UIImageView!
    @IBOutlet weak var lblAcceptChallenge: UILabel!
    @IBOutlet weak var lblGcoins: UILabel!
    
    @IBOutlet weak var battleImg1: GrintafyPlayerCardImageView!
    @IBOutlet weak var battleImg2: GrintafyPlayerCardImageView!
    
    @IBOutlet weak var viewBattleStatus: UIView!
    @IBOutlet weak var lblBattleStatus: UILabel!
    @IBOutlet weak var imgViewVS: UIImageView!
    
    var seconds = 0
    var timer : Timer?
    var updateTimerCallBack: ((Int)->Void)?
    var clouserTryout :(()->())?
    var clouserChallenge :(()->())?
    var clouserAds :((Advertisement)->())?
    var clouserGame :(()->())?
    var clouserUpload :(()->())?
    var clouserBattle :((Feeds)->())?
    
    var data:DiscoverTabData?{
        didSet{
            let type = data?.left?.subtype
            let typeData = DiscoverEyesOnYouType(rawValue: type ?? "")
            switch typeData {
            case .tryout:
                tryoutView?.isHidden = false
                battleView?.isHidden = true
            case .battle:
                tryoutView?.isHidden = true
                battleView?.isHidden = false
            default:
                tryoutView?.isHidden = false
                battleView?.isHidden = true
            }
            
            let righttype = data?.rightTop?.subtype
            let righttypeData = DiscoverEyesOnYouType(rawValue: righttype ?? "")
            switch righttypeData {
            case .challenge:
                challengeView?.isHidden = false
                gameView?.isHidden = true
                uploadVideoView?.isHidden = true
            case .gamesForYou:
                challengeView?.isHidden = true
                gameView?.isHidden = false
                uploadVideoView?.isHidden = true
            case .uploadYourVideo:
                challengeView?.isHidden = true
                gameView?.isHidden = true
                uploadVideoView?.isHidden = false
            default:
                challengeView?.isHidden = false
                gameView?.isHidden = true
                uploadVideoView?.isHidden = true
            }
            
            
            if let item = data?.left?.tryout{
                if let img = item.coverPic?.original {
                    let imgUrl = URL(string : img)
                    tryoutImgView.sd_setImage(with: imgUrl)
                }
                
                let weekday = item.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd MMMM"
                                                                                  , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
                if L102Language.isRTL {
                    lblDate?.text =  ^weekday
                }
                else {
                    lblDate?.text =  ^weekday
                    
                    
                    /*    let textFont = UIFont(name: "CircularStd-Book", size: 9) ?? UIFont.systemFont(ofSize: 9)
                     
                     lblDate?.attributedText = NSAttributedString.withTextAndIcon(
                     text: "100",
                     icon: "\u{e900}",
                     textFont: textFont,
                     iconSize: 9,
                     textColor: .white
                     )*/
                    
                    
                    /* var attributedText = NSMutableAttributedString()
                     let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Book", size: 9),NSAttributedString.Key.foregroundColor: UIColor.white]
                     let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "saudi_riyal", size: 9),NSAttributedString.Key.foregroundColor: UIColor.white]
                     attributedText.append(NSAttributedString(string: "100", attributes: attr1 as [NSAttributedString.Key : Any]))
                     attributedText.append(NSAttributedString(string: "\u{e900}", attributes: attr2 as [NSAttributedString.Key : Any]))
                     lblDate?.attributedText = attributedText*/
                    
                    
                    
                }
            }
            
            if let item = data?.left?.battle{
                
                guard let model = item.activityImage?.first else {return}
                if let originalImageOrVideoLink = model.original , let thumb = model.thumbnail {
                    battleImgView?.loadImageWithUrl(with: URL(string: model.isVideo ? thumb : thumb))
                }
                
                
                var original = ""
                if let mOriginal = item.createdByimage?.original{
                    original = mOriginal
                }
                
                var acceptOriginal = ""
                if let mOriginal = item.acceptedByImage?.original {
                    acceptOriginal = mOriginal
                }
                
                battleImg1?.data = item
                battleImg2?.isChallengeAccept = true
                battleImg2?.data = item
                
                if !(original.contains(".mp4")) {
                    if let ownerImage = item.createdByimage?.thumbnail {
                        battleImg1?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg1?.image = item.isFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg1?.shield = ^item.shield
                    battleImg1?.isFemale = ^item.isFemale
                    
                }else {
                    
                    if let ownerImage = item.createdByimage?.original {
                        battleImg1?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg1?.image = item.isFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg1?.shield = ^item.shield
                    battleImg1?.isFemale = ^item.isFemale
                    
                }
                
                
                if !(acceptOriginal.contains(".mp4")) {
                    if let ownerImage = item.acceptedByImage?.thumbnail {
                        battleImg2?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg2?.image = item.isChallengerFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg2?.shield = ^item.shield
                    battleImg2?.isFemale = ^item.isChallengerFemale
                    
                }else {
                    
                    if let ownerImage = item.acceptedByImage?.original {
                        battleImg2?.loadImageWithUrl(with: URL(string: ownerImage))
                        
                    } else {
                        battleImg2?.image = item.isChallengerFemale ? UIImage(named: "QuestionMark_placeholder_red") : UIImage(named: "QuestionMark_placeholder")
                    }
                    battleImg2?.shield = ^item.shield
                    battleImg2?.isFemale = ^item.isChallengerFemale
                    
                }
                
                
                if (item.feedType == "Challenge" ||  item.feedType == "challenge") {
                    viewBattleStatus?.backgroundColor = UIColor.white.withAlphaComponent(0.2)
                    imgViewVS?.isHidden = false
                    lblBattleStatus?.textColor = UIColor(hexString: "42C55A")
                    if item.challengeType == "allPlayer"{
                        lblBattleStatus?.text = "Join Challenge".localized
                    }else{
                        lblBattleStatus?.text = "Accept Challenge".localized
                    }
                    lblAcceptChallenge?.text = "Join the battle and earn 500 Gcoins".localized
                }else if (item.feedType == "AcceptChallenge" ||  item.feedType == "acceptChallenge") {
                    viewBattleStatus?.backgroundColor = UIColor(hexString: "42C55A")
                    lblBattleStatus?.text = "Vote Now".localized
                    lblAcceptChallenge?.text = "Vote now for the best video".localized
                    lblAcceptChallenge?.text = "".localized
                    lblBattleStatus?.textColor = .white
                    imgViewVS?.isHidden = true
                }else if item.feedType == "Result"{
                    viewBattleStatus?.backgroundColor = UIColor(hexString: "42C55A")
                    lblBattleStatus?.textColor = .white
                    lblAcceptChallenge?.text = "Check the results".localized
                    lblBattleStatus?.text = "Check Results".localized
                    imgViewVS?.isHidden = true
                }
            }
            
            
            if let item = data?.rightBottom?.ad{
                if let img = item.media?.first?.thumbnail {
                    let imgUrl = URL(string : img)
                    adsImgView.sd_setImage(with: imgUrl)
                }
            }
            
            if let item = data?.rightTop?.challenge{
                challengeImgView.loadImageWithUrl(with: URL(string: item.image ?? ""))
                lblTotalVideos.text = "\(item.videos as? CVarArg ?? "0") \("club.videos".localized)"
                
                   // seconds = item.seconds ?? 0
                 //   runTimer()
              
            }
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        if L102Language.isRTL {
            
            var attributedText = NSMutableAttributedString()
            let str1 = "انضم للتمرين "
            let str2 = "واظهر لنا مهارتك"
        
            let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Bold", size: 11),NSAttributedString.Key.foregroundColor: UIColor.white]
            let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Bold", size: 11),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            attributedText.append(NSAttributedString(string: str1, attributes: attr1 as [NSAttributedString.Key : Any]))
            attributedText.append(NSAttributedString(string: str2, attributes: attr2 as [NSAttributedString.Key : Any]))
            
            lblJoinGameSkill.attributedText = attributedText
            lblJoinGameSkill.textAlignment = .right
            
        }else{
            
            var attributedText = NSMutableAttributedString()
            let str1 = "Join a" + " "
            let str2 = "Game\n"
            let str3 = "and "
            let str4 = "Show Your\nSkill"
        
            let attr1 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Bold", size: 11),NSAttributedString.Key.foregroundColor: UIColor.white]
            let attr2 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Bold", size: 11),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            let attr3 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Bold", size: 11),NSAttributedString.Key.foregroundColor: UIColor.white]
            let attr4 = [NSAttributedString.Key(rawValue: NSAttributedString.Key.font.rawValue) : UIFont(name: "CircularStd-Bold", size: 11),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
            attributedText.append(NSAttributedString(string: str1, attributes: attr1 as [NSAttributedString.Key : Any]))
            attributedText.append(NSAttributedString(string: str2, attributes: attr2 as [NSAttributedString.Key : Any]))
            attributedText.append(NSAttributedString(string: str3, attributes: attr3 as [NSAttributedString.Key : Any]))
            attributedText.append(NSAttributedString(string: str4, attributes: attr4 as [NSAttributedString.Key : Any]))
            
            lblJoinGameSkill.attributedText = attributedText
        }
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func stopTimer() {
          timer?.invalidate()
          timer = nil
      }
    
    
    @IBAction func adsClicked(_ sender: UIButton) {
        if let item = data?.rightBottom?.ad{
            clouserAds?(item)
        }
        
    }
    
    
    @IBAction func tryoutClicked(_ sender: UIButton) {
        clouserTryout?()
    }
    
    @IBAction func challengeClicked(_ sender: UIButton) {
        clouserChallenge?()
    }
    
    @IBAction func uploadBattleClicked(_ sender: UIButton) {
        clouserUpload?()
    }
    
    @IBAction func gameClicked(_ sender: UIButton) {
        clouserGame?()
    }
    
    @IBAction func battleClicked(_ sender: UIButton) {
        if let item = data?.left?.battle{
            clouserBattle?(item)
        }
    }
    
    
}

extension EyesonyouTVCell {
    
    func runTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(updateTimer)), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer?.invalidate()
        } else {
            seconds -= 1
          //  labelHourValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).0
         //   labelMinValue?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).1
          //  labelSecValues?.text = Utility.shared.timeHoursMinutesSecondsString(time: TimeInterval(seconds)).2
        }
      //  updateTimerCallBack?(seconds)
    }
}
