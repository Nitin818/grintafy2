//
//  NotiUpcomingBookingTableCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions


class NotiUpcomingBookingTableCell: UITableViewCell {
    
    //MARK:- Outlets
    
    @IBOutlet weak var lblNoti: UILabel!
    
    @IBOutlet weak var imgNoti: UIImageView!
    
    @IBOutlet weak var lblDateTime: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblFieldName: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    //MARK: - Functions
    func configureColl(model : NotificationListModel ,indexpath : IndexPath) {
        
        lblNoti.text = L102Language.isRTL ? model.message?.ar : model.message?.en
        
        self.getTimeDifference(model: model)
        
        lblFieldName.text = model.groundId?.name
        imgNoti.image = UIImage(named: "gameBg")
        if let fieldImageUrl = model.groundId?.mainImage?.thumbnail, !fieldImageUrl.isEmpty {
            imgNoti.loadImageWithUrl(with: URL(string: fieldImageUrl), placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: nil)
        }
        
        if let date = model.bookingId?.date?[0] {
            
            let dateString = date.miliSecondToDateString(format: "MMM dd , EEE")
            lblDateTime.text = dateString + " · " + ^model.bookingId?.time?.lowercased()
        }
    }
    
    // MARK: - getTimeDifference
    
    func getTimeDifference(model : NotificationListModel) {
        
        let date = model.timeStamp?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Int(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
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
        
        lblTime?.text = time
    }

}
