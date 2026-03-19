//
//  ChallengeVoteCollectionReusableView.swift
//  Grintafy
//
//  Created by admin on 10/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengeVoteCollectionReusableView: UICollectionReusableView {

    @IBOutlet weak var imageViewBackground: UIImageView!
    @IBOutlet weak var lblTimer: UILabel!
    @IBOutlet weak var lblChallenge: UILabel!
    @IBOutlet weak var lblTiming: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblWeek: UILabel!
    
    var timer:Timer?
    var secondsLeft:Double = 0{
        didSet{
            lblTimer.text = Utility.shared.timeStringfromDays(time: TimeInterval(secondsLeft))// + " " + "string.hrs".localized
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    func configure(model:Challenge){
        
        lblChallenge.text = "Left For Voting".localized
        lblTitle.text = "Best %@".localizeWithFormat(arguments: L102Language.isRTL ? ^model.category?.categoryId?.ar : ^model.category?.categoryId?.en)
        lblWeek.text = ^model.category?.week // "%@ Challenge".localizeWithFormat(arguments: /model.category?.week)
        imageViewBackground.setImage(^model.category?.image, placeHolderImage: nil)
        lblTiming.text = ^model.category?.startDate?.stringToFullDateFormatForChat().toString(format: "d MMM",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue) + " \("to".localized) " + ^model.category?.endDate?.stringToFullDateFormatForChat().toString(format: "d MMM",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        let endDateSeconds = ^model.category?.endDate?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let startDateSeconds = Date().millisecondsSince1970 / 1000

        secondsLeft = endDateSeconds - startDateSeconds
        
        if (secondsLeft > 1){
            
            startTimer()
            
        }else{
            
            self.challengeExpire()
            
        }
    }
    
    private func startTimer(){
        
       timer?.invalidate()
        
       timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(self.updateTime), userInfo: nil, repeats: true)
        
    }
    
    @objc private func updateTime(){
        
        if (secondsLeft > 1){
            
            secondsLeft -= 1
            
        }else{
            
            challengeExpire()
            
        }
       
    }
    
    private func challengeExpire(){
        
        timer?.invalidate()
        lblTimer.text = "Voting is Ended".localized
    }
}
