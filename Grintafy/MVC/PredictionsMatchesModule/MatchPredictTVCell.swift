//
//  MatchPredictTVCell.swift
//  Grintafy
//
//  Created by admin on 23/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class MatchPredictTVCell: UITableViewCell {
    
    @IBOutlet weak var btnScoreSelectTeamA: UIButton!
    @IBOutlet weak var btnScoreSelectTeamB: UIButton!
    
    @IBOutlet weak var lblTeamAScore: UILabel!
    @IBOutlet weak var lblTeamBScore: UILabel!
    
    @IBOutlet weak var btnArrowTeamAUp: UIButton!
    @IBOutlet weak var btnArrowTeamADown: UIButton!
    
    @IBOutlet weak var btnArrowTeamBUp: UIButton!
    @IBOutlet weak var btnArrowTeamBDown: UIButton!
    
    @IBOutlet weak var imgTeamA: UIImageView!
    @IBOutlet weak var lblTeamA: UILabel!
    
    @IBOutlet weak var lblDate: UILabel!
    
    @IBOutlet weak var imgTeamB: UIImageView!
    @IBOutlet weak var lblTeamB: UILabel!
    
    @IBOutlet weak var imgViewSubmit: UIImageView!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var viewNotYet: UIView!
    @IBOutlet weak var viewSubmit: UIView!
    @IBOutlet weak var viewMatch: UIView!
    @IBOutlet weak var lblMatchTxt: UILabel!
    @IBOutlet weak var lblMatchEndTxt: UILabel!
    @IBOutlet weak var viewMatchEnd: UIView!
    @IBOutlet weak var viewGetCoin: UIView!
    @IBOutlet weak var lblScore: UILabel!
    @IBOutlet weak var lblYouGet: UILabel!
    @IBOutlet weak var imgViewCoinGet: UIImageView!
    @IBOutlet weak var lblGetCoins: UILabel!
    @IBOutlet weak var imgViewTeamAPredictBG: UIImageView!
    @IBOutlet weak var imgViewTeamBPredictBG: UIImageView!
    @IBOutlet weak var imgViewRedDotBlink: UIImageView!
    @IBOutlet weak var btnSubmitWidthConstraint: NSLayoutConstraint! //112
    @IBOutlet weak var viewGetCoinWidthConstraint: NSLayoutConstraint!//124
    
    // Keep current scores
     private var teamAScore: Int = 0
     private var teamBScore: Int = 0
    var onScoreTap: ((_ cell: MatchPredictTVCell, _ side: String) -> Void)?
    var onArrowTap: ((_ side: String, _ delta: Int) -> Void)?
    var clouserBtnSubmit:((Int)->())?

    var matches: Match?{
        didSet{
            imgTeamA?.loadImageWithUrl(with: URL(string: matches?.teamOne?.image ?? ""))
            imgTeamB?.loadImageWithUrl(with: URL(string: matches?.teamTwo?.image ?? ""))
            
            if L102Language.isRTL{
                lblScore?.text = "\(matches?.teamTwo?.score ?? 0)" + " - " + "\(matches?.teamOne?.score ?? 0)"
            }else{
                lblScore?.text = "\(matches?.teamOne?.score ?? 0)" + " - " + "\(matches?.teamTwo?.score ?? 0)"
            }
            
            if matches?.coins == nil{
                lblYouGet?.text = "did’t enter prediction".localized
                imgViewCoinGet?.isHidden = true
                lblGetCoins?.isHidden = true
                viewGetCoinWidthConstraint?.constant = 140//165
            }else{
                viewGetCoinWidthConstraint?.constant = 124
                lblYouGet?.text = "You Get".localized
                imgViewCoinGet?.isHidden = false
                lblGetCoins?.isHidden = false
                lblGetCoins?.text = "\(matches?.coins ?? 0)"
            }
            
//            let date = matches?.date?.stringToDateWithFormatWithLocaleAndTimeZone(format: "dd MMM" , locale: Keys.localeEN.rawValue)
            
//            let isToday =  ^matches?.date?.stringToDateWithFormat(format: DateFormat.yyyy_MM_dd3.get()).isToday
            
//            let date = ^isToday ? "Today".localized : matches?.date?.stringToDateWithFormatWithLocaleAndTimeZone(format: "dd MMM" , locale: Keys.localeEN.rawValue)
            
            lblMatchTxt?.font = UIFont(name: "CircularStd-BookItalic", size: 12)
            lblMatchEndTxt?.font = UIFont(name: "CircularStd-BookItalic", size: 12)
            
            
            
            if matches?.isPaused == true {
                lblDate?.text = matches?.reason
                lblDate?.textColor = UIColor(hexString: "FF0013")
            }else if let raw = matches?.date {
                // 1️⃣ Parse the ISO string (UTC/Z)
                lblDate?.textColor = .white
                let isoFormatter = DateFormatter()
                isoFormatter.locale = Locale(identifier: "en_US_POSIX")
                isoFormatter.timeZone = TimeZone(secondsFromGMT: 0)
                isoFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

                guard let fullDate = isoFormatter.date(from: raw) else {
                    lblDate?.text = ""
                    return
                }
                
//                if fullDate < Date() {
//                    viewSubmit.isHidden = true
//                    btnSubmit.isHidden = true
//                    viewNotYet.isHidden = true
//                    if matches?.played == false{
//                        viewMatch?.isHidden = false
//                    }else{
//                        viewMatch?.isHidden = true
//                    }
//                } else {
//                    viewMatch.isHidden = true
//                    viewSubmit.isHidden = false
////                    btnSubmit.isHidden = false
////                    viewNotYet.isHidden = true
//                    btnSubmit.isHidden = true
//                    viewNotYet.isHidden = false
//                }

                // 2️⃣ Local display formatters
                let dayFormatter = DateFormatter()
                dayFormatter.locale = Locale(identifier: Keys.localeEN.rawValue)
                dayFormatter.timeZone = .current
                dayFormatter.dateFormat = "dd MMM"       // e.g. "26 Sep"

                let timeFormatter = DateFormatter()
                timeFormatter.locale = Locale(identifier: Keys.localeEN.rawValue)
                timeFormatter.timeZone = .current
                timeFormatter.dateFormat = "h:mm a"       // 24-hour clock → e.g. "13:35"

                // 3️⃣ Build final string
                let prefix = Calendar.current.isDateInToday(fullDate) ? "Today".localized
                                                                      : dayFormatter.string(from: fullDate)
                let displayText = "\(prefix) · \(timeFormatter.string(from: fullDate))"

                lblDate?.text = displayText
                print(displayText)
            }
            
            
            lblTeamA?.text = matches?.teamOne?.name
            lblTeamB?.text = matches?.teamTwo?.name
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
     //   updateScoreLabels()
    }
    
//    func configure(match: Match, visibleTeam: String?) {
//        lblTeamAScore.text =
//            match.teamOne?.prediction != nil ? "\(match.teamOne!.prediction!)" : "-"
//        lblTeamBScore.text =
//            match.teamTwo?.prediction != nil ? "\(match.teamTwo!.prediction!)" : "-"
//
//        btnArrowTeamAUp.isHidden   = !(visibleTeam == "A")
//        btnArrowTeamADown.isHidden = !(visibleTeam == "A")
//        btnArrowTeamBUp.isHidden   = !(visibleTeam == "B")
//        btnArrowTeamBDown.isHidden = !(visibleTeam == "B")
//    }
    
     func startAnimatingDot() {
        imgViewRedDotBlink.alpha = 0.0
           UIView.animate(withDuration: 0.8, // 800 ms
                          delay: 0.0,
                          options: [.repeat, .autoreverse, .allowUserInteraction],
                          animations: {
               self.imgViewRedDotBlink.alpha = 1.0
           }, completion: nil)
       }
    
    func stopDotAnimation() {
           // Removes all animations from the layer
        imgViewRedDotBlink.layer.removeAllAnimations()
           // Optional: decide what final alpha you want
        imgViewRedDotBlink.alpha = 0.0
       }
    
    func configure(match: Match, visibleTeam: String?) {
//        if let pred = match.teamOne?.prediction {
//            lblTeamAScore.text = "\(pred)"
//        } else {
//            lblTeamAScore.text = "-"          // shows nil as dash
//        }
//        
//        if let pred = match.teamTwo?.prediction {
//            lblTeamBScore.text = "\(pred)"
//        } else {
//            lblTeamBScore.text = "-"
//        }
        if L102Language.isRTL{
            lblTeamBScore.text = match.teamOne?.prediction != nil ? "\(match.teamOne!.prediction!)" : "-"
            lblTeamAScore.text = match.teamTwo?.prediction != nil ? "\(match.teamTwo!.prediction!)" : "-"
        }else{
            lblTeamAScore.text = match.teamOne?.prediction != nil ? "\(match.teamOne!.prediction!)" : "-"
            lblTeamBScore.text = match.teamTwo?.prediction != nil ? "\(match.teamTwo!.prediction!)" : "-"
        }
        
        btnArrowTeamAUp.isHidden   = !(visibleTeam == "A")
        btnArrowTeamADown.isHidden = !(visibleTeam == "A")
        btnArrowTeamBUp.isHidden   = !(visibleTeam == "B")
        btnArrowTeamBDown.isHidden = !(visibleTeam == "B")
        
        
        // Disable Submit by default
        btnSubmit.isEnabled = false
        btnSubmit.alpha = 0.5
        imgViewSubmit.image = UIImage(named: "matchSubmitBG")
        imgViewTeamAPredictBG.image = UIImage(named: "MatchValueBG")
        imgViewTeamBPredictBG.image = UIImage(named: "MatchValueBG")
       
        
        if match.teamOne?.prediction != nil{
           btnSubmit.setTitle("Submitted".localized, for: .normal)
        }else{
           btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
        }
        
        // arrow-visibility logic as before
    }

    private func updateScoreTeamALabels() {
        if L102Language.isRTL{
            lblTeamAScore.text = "\(teamBScore)"
        }else{
            lblTeamAScore.text = "\(teamAScore)"
        }
    }
    private func updateScoreTeamBLabels() {
        if L102Language.isRTL{
            lblTeamBScore.text = "\(teamAScore)"
        }else{
            lblTeamBScore.text = "\(teamBScore)"
        }
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
//    func configure(showArrows: Bool) {
//          btnArrowTeamAUp.isHidden   = !showArrows
//          btnArrowTeamADown.isHidden = !showArrows
//          btnArrowTeamBUp.isHidden   = !showArrows
//          btnArrowTeamBDown.isHidden = !showArrows
//      }
    
    func resetScores() {
          teamAScore = 0
          teamBScore = 0
          updateScoreTeamALabels()
          updateScoreTeamBLabels()
          //configure(showArrows: true) // show arrows when reset
      }
    
    @IBAction func btnScoreSelectTeamAClicked(_ sender: UIButton) {
          onScoreTap?(self, "A")
      }
      
      @IBAction func btnScoreSelectTeamBClicked(_ sender: UIButton) {
          onScoreTap?(self, "B")
      }
    

    
    @IBAction func btnScoreSelectTeamAArrowUpClicked(_ sender: UIButton) { onArrowTap?("A", +1) }
      @IBAction func btnScoreSelectTeamAArrowDownClicked(_ sender: UIButton) { onArrowTap?("A", -1) }
      @IBAction func btnScoreSelectTeamBArrowUpClicked(_ sender: UIButton) { onArrowTap?("B", +1) }
      @IBAction func btnScoreSelectTeamBArrowDownClicked(_ sender: UIButton) { onArrowTap?("B", -1) }
    
    @IBAction func actionSubmit(_ sender: UIButton) {
        clouserBtnSubmit?(sender.tag)
    }
}

struct MatchScore {
    var teamAScore: Int?   // nil means "-"
    var teamBScore: Int?
    var showArrows: Bool
}
