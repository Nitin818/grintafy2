//
//  MyBookingTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 05/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import IBAnimatable
import RxSwift
import RxCocoa
import RxTheme

protocol myBookingTableViewCellDelegate {
    
    func openRatingFieldVc (model : MyBookingsList?)
}


class MyBookingTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblUnderProcess: UILabel!
    
    @IBOutlet weak var imgMyBooking: AnimatableImageView!
    
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblPayementSuccess: UILabel!
    @IBOutlet weak var lblMatchType: UILabel!
    @IBOutlet weak var lblJoinings: UILabel!
    @IBOutlet weak var lblTime: UILabel!
    
    @IBOutlet weak var viewReview: UIView!
    @IBOutlet weak var lblReview: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    
    @IBOutlet weak var lblAmountLeft: UILabel!
    @IBOutlet weak var lblAmountPaid: UILabel!
    @IBOutlet weak var viewPayementStatus: UIView!
    
    @IBOutlet weak var btnRatingButton: UIButton!
    
    @IBOutlet weak var ratingViewField: HCSStarRatingView!
    
    @IBOutlet weak var contentstackView: UIStackView!
    @IBOutlet weak var subViewUnderProcess: UIView!
    
    var delegate : myBookingTableViewCellDelegate?
    
    var indexPath : IndexPath?
    
    let disposeBag = DisposeBag()
    var item : MyBookingsList? {
        
        didSet {
            
            lblUnderProcess?.textColor = AppMode.isDarkMode ? UIColor.white : #colorLiteral(red: 0.6797759533, green: 0.6091520786, blue: 0.5098599792, alpha: 1)
            
            if let subviewVoted = subViewUnderProcess{
                themeService.rx
                    .bind({ $0.yellowColor }, to: (subviewVoted.rx.backgroundColor))
                    
                    .disposed(by: self.disposeBag)
            }
            
            if let img = item?.fieldImage?.original {
                
                let imgUrl = URL(string : img)
                imgMyBooking?.loadImageWithUrl(with: imgUrl)
            }
            
            subViewUnderProcess.isHidden = ^item?.isApproved
            subViewUnderProcess.shadowColor = ^item?.isApproved ? .clear : UIColor(red: 0, green: 0, blue: 0, alpha: 0.11)
            lblName?.text = item?.fieldName
            btnRatingButton.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            
            if let dateString = item?.date?.miliSecondToDateStringWithLocale(format:L102Language.isRTL ? "dd MMM yyyy · EEEE" : "dd MMM yyyy · EEEE" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue) {
                lblDate?.text = "\(^dateString)"
            }
            
            
            let ishrsNeeded = item?.duration?.contains("hrs") == true ? "" : " " + "string.hrs".localized
            lblTime.text = "\(String(describing: ^item?.time))" + " · " + "\(String(describing: ^item?.duration))" + ishrsNeeded
            
            if (item?.amountLeft == 0 && ^item?.isApproved) {
                
                setupCell(true , false)
                lblPayementSuccess.text = "LabelTitle.paymentSuccessful".localized
            }
            else {
                
                setupCell(false , true)
                
                if let amountLeft = item?.amountLeft, let amountPaid = item?.amountPaid {
                    
                    if ^item?.isApproved {
                        lblAmountLeft.text = "string.SAR".localized + " " + String(format:"%.1f" , amountLeft)
                        lblAmountPaid.text = "string.SAR".localized + " " + String(format:"%.1f" , amountPaid)
                        
                    } else {
                        lblAmountLeft.text = "string.SAR".localized + " " + String(format:"%.1f" , ^item?.originalAmount)
                        lblAmountPaid.text = "string.SAR".localized + " " + String(format:"%.1f" , 0.0)
                    }
                }
            }
            
            lblJoinings.text =  "\(^item?.joined)" + " " + "string.joined".localized
            lblMatchType.text = item?.gameTitle
            
        }
    }
    
    func setupCell(_ viewPayementIsHidden: Bool  , _ lblSuccessIsHidden: Bool) {
        viewPayementStatus.isHidden = viewPayementIsHidden
        lblPayementSuccess.isHidden = lblSuccessIsHidden
    }
    
    @IBAction func actionRateYourExperience(_ sender: Any) {
        self.delegate?.openRatingFieldVc(model : item)
    }
    
    
    
}
