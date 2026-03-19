//
//  WhoIPlayedForCell.swift
//  Grintafy
//
//  Created by Apple on 29/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import DropDown
class WhoIPlayedForCell: UITableViewCell {

    @IBOutlet weak var btnDownloadReport: UIbuttonImageView!
    @IBOutlet weak var btnSwitch: UISwitch!
    @IBOutlet weak var lblName: UILabel?
    @IBOutlet weak var imgView: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblDetailData: UILabel?
    @IBOutlet weak var btnMore: UIButton?
    @IBOutlet weak var stackViewOther: UIStackView!
    
    @IBOutlet weak var btnEye: UIButton!
    @IBOutlet weak var btnDownload: UIButton!
    
    var moreOptionClicked:((_ obj: Team?,_ isEdit:Bool) -> ())?
    let dropDown = DropDown()
    var isCampInEditable = false
    var isMe = false
    var clouserDownload :((Int)->())?
    var clouserEye :((Int)->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Initialization code
        
    }

    var team: Team? {
        didSet {
            configureCell()
        }
    }
    
    var campData: CampData? {
        didSet {
            configureForSummerCamp()
        }
    }
    
    
    private func configureForSummerCamp(){
        
       // imgView?.setImage(^campData?.clubId?.profilePicURL?.original)
        
        imgView?.data = campData
         let img = ^campData?.clubId?.profilePicURL?.original
         imgView?.updateProfileImage(img)
       
        self.imgView?.shield = ^self.campData?.clubId?.shield
        self.imgView?.isFemale = ^self.campData?.clubId?.isFemale
        
        
        lblName?.text = ^campData?.title
        
        var experience = ""
        
        let startDate = campData?.date?.start?.stringToFullDateFormatForChat().toString(format: "dd MMM yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        let endDate = campData?.date?.end?.stringToFullDateFormatForChat().toString(format: "dd MMM yyyy",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        experience = [^startDate,^endDate].joined(separator: " - ")
        lblDetailData?.text = experience
        btnSwitch?.isHidden = isCampInEditable == false || /campData?.report == ""
        btnSwitch?.isOn = ^campData?.showReport
        
        if (/campData?.report == ""){
            
            btnDownloadReport?.isHidden = true
            
        }else{
            
            if (^isMe){
                
               btnDownloadReport?.isHidden = isCampInEditable || false
                
            }else{
                
                btnDownloadReport?.isHidden = ((^campData?.showReport) == false)
                
            }
        }
      
    }
    
    private func configureCell() {
        imgView?.data = team
        imgView?.updateProfileImage(team?.image)
       
        self.imgView?.shield = ^self.team?.shield
        self.imgView?.isFemale = ^self.team?.isFemale
       // imgView?.setImage(team?.image)
        lblName?.text = team?.name
        var experience = ""
        let duration = durationCalculations(^team?.isPresent)
        if (^team?.isPresent) { // calculate past exp
            experience = [^team?.fromDate?.string("MMM yyyy"), "Present".localized].joined(separator: " - ")
        }
        else {
            experience = [^team?.fromDate?.string("MMM yyyy"), ^team?.toDate?.string("MMM yyyy")].joined(separator: " - ")
        }
//        let expData = duration != "" ? [experience, duration].joined(separator: " • ") : experience

        lblDetailData?.text = experience
    }
    
    private func durationCalculations(_ isPresent: Bool) -> String {
        var duration = ""
        let endDate = isPresent ? Date() : team?.toDate
        if let daysExp = endDate?.daysInBetweenDate(^team?.fromDate) {
            if daysExp >= 365 {
                let yrs = Int(daysExp) / 365
                let months = Int(daysExp) % 365
                if months / 30 > 0 {
                    let months = months / 30
                    duration = ["\(Int(yrs)) \(yrs > 1 ? "years".localized : "year".localized)", "\(Int(months)) \(months > 1 ? "months".localized : "month".localized)"].joined(separator: ",")
                }
                else {
                    duration = "\(yrs) \(Int(yrs) > 1 ? "years".localized : "year".localized)"
                }
            }
            else if daysExp >= 30 {
                let months = Int(daysExp) / 30
                let days = Int(daysExp) % 30
                if days > 0 {
                    duration = ["\(Int(months)) \(months > 1 ? "months".localized : "month".localized)", "\(Int(days)) \(days > 1 ? "days".localized : "day".localized)"].joined(separator: ",")
                }
                else {
                    duration = "\(months) \(months > 1 ? "months".localized : "month".localized)"
                }
            }
            else {
                let days = Int(daysExp)
                duration = "\(days) \(days > 1 ? "days".localized : "day".localized)"
            }
            return duration
        }
        return ""
    }
    
    @IBAction func actionBtnMore(_ sender: UIButton) {
        dropDown.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        dropDown.textColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        dropDown.bottomOffset = CGPoint(x: -10.0, y: 30.0)
        dropDown.cellHeight = 30.0
        dropDown.textFont = R.font.circularStdMedium(size: 12.0)!
        
          dropDown.anchorView =  L102Language.isRTL ? self.imgView : sender.plainView
//        dropDown.anchorView = sender.plainView
        dropDown.dataSource = ["Edit".localized,"Remove".localized]
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            
            if index == 0{
                self.moreOptionClicked!(self.team,true)
            }
            else{
                self.moreOptionClicked!(self.team,false)
            }
            self.dropDown.hide()
        }
        dropDown.show()
    }
    
    @IBAction func btnEyeClick(_ sender: UIButton) {
        clouserEye?(sender.tag)
    }
    
    @IBAction func btnDownloadClick(_ sender: UIButton) {
        clouserDownload?(sender.tag)
    }
}
