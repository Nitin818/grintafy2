//
//  ChallengeHeaderView.swift
//  Grintafy
//
//  Created by admin on 23/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import Foundation
import UIKit

class ChallengeHeaderView: UITableViewHeaderFooterView {
    @IBOutlet weak var lblCenterTitle: UILabel!
    @IBOutlet weak var lblNameSec: LabelTitleGreen!
    
    @IBOutlet weak var lblNameMin: LabelTitleGreen!
    @IBOutlet weak var lblNameHr: LabelTitleGreen!
    @IBOutlet weak var lblNameDay: LabelTitleGreen!
    @IBOutlet weak var viewTimer: UIView!
    @IBOutlet weak var lblMessage: UILabel!
    @IBOutlet weak var lblTitleSec: LabelRadioTitle!
    @IBOutlet weak var lblTitleMins: LabelRadioTitle!
    @IBOutlet weak var lblTitleHours: LabelRadioTitle!
    @IBOutlet weak var lblTitleDays: LabelRadioTitle!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblSubtitle: LabelTitleGreen!
    
    var timer:Timer?
    var isVoting:Bool = false
    var secondsLeft:Double = 0{
        didSet{
            
            lblMessage.text = isVoting ? "Left For Voting".localized : "Left for Submission".localized
            lblCenterTitle.text = lblMessage.text

            let (days,hours,minutes,seconds) = Utility.shared.timeStringfromDays2(time: TimeInterval(secondsLeft))
            
            lblTitleDays.text = String(format: "%02d",days)
            lblTitleHours.text = String(format: "%02d",hours)
            lblTitleMins.text = String(format: "%02d",minutes)
            lblTitleSec.text = String(format: "%02d",seconds)
            
            lblTitleDays.superview?.superview?.isHidden = days == 0
            
            lblNameDay.text = days > 1 ? "day(s)".localized : "day".localized
            lblNameHr.text = hours > 1 ? "hr(s)".localized : "hr".localized
            lblNameMin.text = "min(s)".localized
            lblNameSec.text = "sec(s)".localized
            
//            lblSubtitle.text = isVoting ? "%@ Left For Voting".localizeWithFormat(arguments: Utility.shared.timeStringfromDays(time: TimeInterval(secondsLeft)))  : "%@ Left".localizeWithFormat(arguments: Utility.shared.timeStringfromDays(time: TimeInterval(secondsLeft)))
        }
    }
    
    func configureChallengeHeaderForGrintafyTDC(data:Any?){
        if let data = data as? WeekChallengeData{
            lblTitle.text = data.week
            lblTitle.isHidden = false
            viewTimer.isHidden = true
        }
        
    }
    
    func configureHeaderData(data:Any?,isVoting:Bool = false){
        
        self.isVoting = isVoting
        
        if let data = data as? WeekChallengeData{
            
            if (isVoting){
                
                lblCenterTitle.isHidden = true
                lblTitle.isHidden = false
                lblMessage.isHidden = false
                
            }else{
                
                lblTitle.isHidden = ^data.section == false
                lblMessage.isHidden = ^data.section == false
                lblCenterTitle.isHidden = ^data.section
                
            }
            
            
            lblTitle.text = ^data.week
            lblCenterTitle.text = lblMessage.text
            
            let endDateSeconds = ^data.endDate?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
            let startDateSeconds = Date().millisecondsSince1970 / 1000
            
            debugPrint("start ", startDateSeconds)
            debugPrint("end ", endDateSeconds)
            
            secondsLeft = endDateSeconds - startDateSeconds
            
            if (secondsLeft > 1){
                
                lblSubtitle.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                startTimer()
                
            }else{
                
                self.challengeExpire()
                
            }
            
        }
        
    }
    
    private func startTimer(){
        
       timer?.invalidate()
        
       timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(self.updateTime), userInfo: nil, repeats: true)
        
    }
    
    @objc private func updateTime(){
        
        if (secondsLeft > 1){
            
            viewTimer.isHidden = false

            secondsLeft -= 1
            
        }else{
            
            challengeExpire()
            
        }
       
    }
    
    private func challengeExpire(){
        
        timer?.invalidate()
        
        viewTimer.isHidden = true
        lblMessage.text = isVoting ? "Voting is Ended".localized : "Challenge Time Out".localized
        lblSubtitle.text = isVoting ? "Voting is Ended".localized : "Challenge Time Out".localized
        lblSubtitle.textColor = UIColor.colorRed
        lblCenterTitle.text = lblMessage.text

    }
    

}



