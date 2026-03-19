//
//  PredictionNotificationTVCell.swift
//  Grintafy
//
//  Created by admin on 26/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PredictionNotificationTVCell: UITableViewCell {
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblNotiMessage: UILabel!
    @IBOutlet weak var imgViewSenderImage: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblTeamAScore: UILabel!
    @IBOutlet weak var lblTeamBScore: UILabel!
    
    @IBOutlet weak var imgTeamA: UIImageView!
    @IBOutlet weak var lblTeamA: UILabel!
    
    @IBOutlet weak var lblDate: UILabel!
    
    @IBOutlet weak var imgTeamB: UIImageView!
    @IBOutlet weak var lblTeamB: UILabel!
    
    @IBOutlet weak var viewMatch: UIView!
    @IBOutlet weak var lblMatchTxt: UILabel!
    @IBOutlet weak var imgViewRedDotBlink: UIImageView!
    @IBOutlet weak var lblMatchEndTxt: UILabel!
    @IBOutlet weak var viewMatchEnd: UIView!
    
    @IBOutlet weak var imgViewSubmit: UIImageView!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var viewNotYet: UIView!
    @IBOutlet weak var viewSubmit: UIView!
    
    @IBOutlet weak var viewGetCoin: UIView!
    @IBOutlet weak var lblScore: UILabel!
    @IBOutlet weak var lblYouGet: UILabel!
    @IBOutlet weak var imgViewCoinGet: UIImageView!
    @IBOutlet weak var lblGetCoins: UILabel!
    @IBOutlet weak var viewMatchHeightConstraint: NSLayoutConstraint!//134
    @IBOutlet weak var viewMatchTopConstraint: NSLayoutConstraint! //20
    @IBOutlet weak var viewMatchMain: UIView!
    @IBOutlet weak var lblDateTime: UILabel!
    
    var matches: MatchInfo?{
        didSet{
            imgTeamA?.loadImageWithUrl(with: URL(string: matches?.teamOne?.image ?? ""))
            imgTeamB?.loadImageWithUrl(with: URL(string: matches?.teamTwo?.image ?? ""))
            
            if L102Language.isRTL{
                lblScore?.text = "\(matches?.teamTwo?.score ?? 0)" + " - " + "\(matches?.teamOne?.score ?? 0)"
            }else{
                lblScore?.text = "\(matches?.teamOne?.score ?? 0)" + " - " + "\(matches?.teamTwo?.score ?? 0)"
            }
            
            if L102Language.isRTL{
                lblTeamBScore.text = matches?.teamOne?.prediction != nil ? "\(matches?.teamOne?.prediction ?? 0)" : "-"
                lblTeamAScore.text = matches?.teamTwo?.prediction != nil ? "\(matches?.teamTwo?.prediction ?? 0)" : "-"
            }else{
                lblTeamAScore.text = matches?.teamOne?.prediction != nil ? "\(matches?.teamOne?.prediction ?? 0)" : "-"
                lblTeamBScore.text = matches?.teamTwo?.prediction != nil ? "\(matches?.teamTwo?.prediction ?? 0)" : "-"
            }
            if L102Language.isRTL {
                lblNotiMessage?.textAlignment = .right
            }
            if matches?.coins == nil{
                lblYouGet?.text = "did’t enter prediction".localized
                imgViewCoinGet?.isHidden = true
                lblGetCoins?.isHidden = true
            }else{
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
            
            if matches?.isPaused == true{
                lblDate?.text = matches?.reason
                lblDate?.textColor = UIColor(hexString: "FF0013")
                lblDate.isHidden = false
                viewMatchEnd.isHidden = true
                viewMatch.isHidden = true
                //stopDotAnimation()
                viewSubmit.isHidden = false
                btnSubmit.isHidden = true
                viewNotYet.isHidden = false
                viewGetCoin.isHidden = true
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
                
                if let fullDate = isoFormatter.date(from: raw) {
                    if fullDate < Date() {
                        viewSubmit.isHidden = true
                        btnSubmit.isHidden = true
                        viewNotYet.isHidden = true
                        if matches?.played == false{
                            viewMatch?.isHidden = false
                            //startAnimatingDot()
                            viewMatchEnd.isHidden = true
                            viewGetCoin.isHidden = true
                            lblDate.isHidden = false
                        }else{
                            viewMatch?.isHidden = true
                            //stopDotAnimation()
                            viewMatchEnd.isHidden = false
                            lblDate.isHidden = true
                            viewGetCoin.isHidden = false
                        }
                    } else {
                        lblDate.isHidden = false
                        viewMatchEnd.isHidden = true
                        viewMatch.isHidden = true
                        //stopDotAnimation()
                        viewSubmit.isHidden = false
                        btnSubmit.isHidden = true
                        viewNotYet.isHidden = false
                        viewGetCoin.isHidden = true
                    }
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
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
    
    // MARK: - getTimeDifference
    func getTimeDifference(timeStamp : String?) {
        
        let date = timeStamp?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000.0
            offsetTimeCalculation (offset : offSet.toInt, type : .second)
        }
    }
    
    // func get Time Difference
    
    func offsetTimeCalculation (offset : Int , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: offset.toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
            //        case .month:
            //            self.timeSet(time: offset.toString + " " + "LabelTitle.Month".localized)
            //        }
            
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
    }
    
    func timeSet(time : String?) {
        lblDateTime?.text = time
    }
    
}
