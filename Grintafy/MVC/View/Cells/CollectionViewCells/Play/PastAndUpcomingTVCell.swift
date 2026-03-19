//
//  PastAndUpcomingTVCell.swift
//  Grintafy
//
//  Created by admin on 29/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class PastAndUpcomingTVCell: UITableViewCell {
    
    @IBOutlet weak var backgroundBottom: UIView!
    @IBOutlet weak var imageDateBar: UIImageView!
    @IBOutlet weak var stackViewPaymentStatus: UIStackView!
    @IBOutlet weak var lblUnderProcessing: UILabel!
    @IBOutlet weak var btnRate: UIButton!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblPaymentSuccess: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var stackViewRating: UIStackView!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblJoinedCount: UILabel!
    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var imageBackground: UIImageView!
    @IBOutlet weak var lblDateFixture: UILabel!
    @IBOutlet weak var lblFixtureFieldTxt: UILabel!
    
    var delegate : myBookingTableViewCellDelegate?

    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        if (AppMode.isDarkMode == false){
//            backgroundBottom.backgroundColor = UIColor.white
            lblPrice.textColor = UIColor.black
            lblFieldName.textColor = UIColor.black
            lblUnderProcessing.textColor = UIColor.black
            lblPaymentSuccess.textColor = UIColor.black
            lblRating.textColor = UIColor.black
        }
        
        backgroundBottom.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        // Initialization code
    }
    
    var item:MyBookingsList?
    
    func configureCell(isPastBooking:Bool,item:MyBookingsList?){
     
        self.item = item
        
        if let img = item?.fieldImage?.original {
            
            let imgUrl = URL(string : img)
            imageBackground?.loadImageWithUrl(with: imgUrl)
        }
        
        
        lblUnderProcessing.isHidden = ^item?.isApproved
        lblFieldName?.text = item?.fieldName
        btnRate.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnRate.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
        
        if let dateString = item?.date?.miliSecondToDateStringWithLocale(format:L102Language.isRTL ? "dd MMM yyyy" : "dd MMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue) {
            lblDate?.text = "\(^dateString)"
        }
        
        let day = item?.date?.miliSecondToDateStringWithLocale(format:L102Language.isRTL ? "EEEE" : "EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
        let ishrsNeeded = item?.duration?.contains("hrs") == true ? "" : " " + "string.hrs".localized
        lblTime.text = ^day + " · " + "\(String(describing: ^item?.time))" + " · " + "\(String(describing: ^item?.duration))" + ishrsNeeded
        
        if (item?.amountLeft == 0 && ^item?.isApproved) {
            
            stackViewPaymentStatus.isHidden = false
            lblPaymentSuccess.text = "LabelTitle.paymentSuccessful".localized
            
            if let amountPaid = item?.amountPaid {
                
                lblPrice.text = "string.SAR".localized + " " + String(format:"%.1f" , amountPaid)
                
            }
        }
        else {
            
            stackViewPaymentStatus.isHidden = true
         
        }
        
        lblJoinedCount.text =  "\(^item?.joined)" + " " + "string.joined".localized
        
        lblJoinedCount.isHidden = ^item?.isGame == false
        lblGameTitle.text = item?.gameTitle
        lblFixtureFieldTxt?.text = "Field".localized
        
        if isPastBooking {
        
            if let item = item {
            
                if let rating = item.rating {
                
                    btnRate.isHidden = true
                    stackViewRating.isHidden = false
                    lblRating.text = String(format : "%.1f" , ^rating.rating)
//                    lblReview.text = rating.review
                    
                }else {
                    
                    btnRate.isHidden = false
                    stackViewRating.isHidden = true
                }
            }
            
//            subViewUnderProcess.isHidden = true
            imageDateBar.image = UIImage(named:"ic_bar_white_new")
            lblDate.textColor = UIColor.black
            lblTime.textColor = UIColor.black
            
        }else{
            
            btnRate.isHidden = true
            stackViewRating.isHidden = true
            imageDateBar.image = UIImage(named:"ic_bar_green")
            lblDate.textColor = UIColor.white
            lblTime.textColor = UIColor.white
        }

    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageBackground.image = nil
    }
    
    
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func actionRateYourExperience(_ sender: Any) {
        self.delegate?.openRatingFieldVc(model : item)
    }

}
