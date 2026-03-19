//
//  BookAFieldForthisGameTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 28/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class BookAFieldForthisGameTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imgField: UIImageView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblJoiningsForMatch: UILabel!
    
    @IBOutlet weak var viewFieldPayementDone: UIView!
    
    @IBOutlet weak var lblPayementSuccesss: UILabel!
    @IBOutlet weak var lblMatchType: UILabel!
    
    @IBOutlet weak var viewFieldPayementStatus: UIView!
    
    @IBOutlet weak var lblTimeSlot: UILabel!
    @IBOutlet weak var lblLeftAmount: UILabel!
    @IBOutlet weak var lblPaidAmount: UILabel!
    
    @IBOutlet weak var lblBookingStatus: UILabel!
    @IBOutlet weak var viewIsCurrentlySelected: UIView!
    
    var item : GetMyBookingsData? {
        didSet {
            
            if let img = item?.fieldImage?.thumbnail {
                
                let imgUrl = URL(string : img)
                imgField.loadImageWithUrl(with: imgUrl)
                
            }
            
            lblTimeSlot.text = item?.time
            
//            lblDate.text = item?.date?.miliSecondToDateString(format: "dd MMM yyyy")
            lblDate.text = item?.date?.miliSecondToDateStringWithLocale(format: "dd MMM yyyy", locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            lblFieldName.text = item?.fieldName
            
            if(^item?.amountLeft == 0) {
                
                configurePayementViews(hideView : viewFieldPayementStatus , showView: viewFieldPayementDone)
                lblPayementSuccesss.text = "LabelTitle.paymentSuccessful".localized
                lblMatchType.text = item?.fieldDescription
            }
            else {
                
                configurePayementViews(hideView : viewFieldPayementDone , showView: viewFieldPayementStatus)
                lblLeftAmount.text = "string.SAR".localized + " " +  "\(String(describing: ^item?.amountLeft))"
                lblPaidAmount.text = "string.SAR".localized + " " + "\(String(describing: ^item?.amountPaid))"
                lblBookingStatus.text = item?.fieldDescription
            }
        }
    }
    
    //MARK :- configure View According To PayementStatus
    func configurePayementViews(hideView : UIView , showView: UIView ) {
        
        hideView.isHidden = true
        showView.isHidden = false
    }
}
