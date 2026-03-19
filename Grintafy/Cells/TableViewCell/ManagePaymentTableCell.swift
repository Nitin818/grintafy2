//
//  ManagePaymentTableCell.swift
//  Grintafy
//
//  Created by OSX on 09/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class ManagePaymentTableCell: UITableViewCell {

    @IBOutlet weak var lblBookingType: UILabel!
    @IBOutlet weak var lblPaymentMode: UILabel!
    @IBOutlet weak var lblAmount: UILabel!
    
    @IBOutlet weak var lblDateTime: UILabel!
    @IBOutlet weak var lblFieldName: UILabel!
    @IBOutlet weak var lblBookingStatus: UILabel!
    
    @IBOutlet weak var lblBookingTypeTitle: UILabel!
    @IBOutlet weak var lblPaymentModeTitle: UILabel!

    var model : ManagePaymentData? {
        
        didSet {
            
            let isRTL = L102Language.isRTL
            
            lblBookingType.text = ^model?.bookingType?.uppercased() == "ONE" ? "Arrays.bookingType.oneTime".localized : "RECURRENT".localized
            
            lblPaymentMode.text = ^model?.paymentMode?.uppercased() == "ONLINE" ? "paymentMode.online".localized : "paymentMode.cash".localized
            
            lblAmount.text = ^model?.amountPaid?.toString + " " + "string.SAR".localized
            lblFieldName.text = ^model?.fieldId?.name
            lblBookingStatus.text = model?.isApproved == true ? (isRTL ?  "أوافق" : "Approved".localized) :(isRTL ? "قيد الانتظار" : "Pending".localized)
          
            if !isRTL {
                
                if let date = model?.bookingOn?.stringToFullDateFormat().toString(format: "dd MMMM yyyy") {
                    lblDateTime.text = date + " " + ^model?.time?.lowercased()
                }
                
            } else {
                
                if let date =  model?.bookingOn?.stringToFullDateFormat().dateToStringArabic(format: "dd MMMM yyyy") {
                    lblDateTime.text = date + " " + "\u{200E}" + ^model?.time?.lowercased()
                }
            }
    }

}
}
