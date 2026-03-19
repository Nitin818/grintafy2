//
//  NotificationChallengeTVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 28/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class NotificationChallengeTVC: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var buttonDecline: UIButton!
    @IBOutlet weak var buttonAccept: UIButton!
    @IBOutlet weak var labelTime: UILabel!
    @IBOutlet weak var labelTitle: UILabel!
    @IBOutlet weak var imageViewUser: GrintafyPlayerCardImageView!
    
    // MARK: - Properties
    var acceptChallengeCallback: (()->Void)?
    var declineChallengeCallback: (()->Void)?
    var object: NotificationListModel? {
        didSet {
            
            imageViewUser.data = object?.postId
            labelTitle.text = L102Language.isRTL ? object?.message?.ar : object?.message?.en
            labelTitle.textAlignment = L102Language.isRTL ? .right : .left
         
            if let obj = object {
                getTimeDifference(model: obj)
            }
        }
    }

    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        handleLocalization()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }


}

// MARK: - Custom Methods
extension NotificationChallengeTVC {
    
    func handleLocalization() {
        buttonAccept?.setTitle("Accept".localized, for: .normal)
        buttonDecline?.setTitle("decline".localized, for: .normal)
    }
    
    // MARK: - getTimeDifference
    func getTimeDifference(model : NotificationListModel) {
        
        let date = model.timeStamp?.stringToFullDateFormat()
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
        labelTime?.text = time
    }
}

// MARK: - Action
extension NotificationChallengeTVC {
    @IBAction func actionAccept(_ sender: UIButton) {
        acceptChallengeCallback?()
    }
    
    @IBAction func actionDecline(_ sender: UIButton) {
        declineChallengeCallback?()
    }
    
}
