//
//  PaymentDetailsViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 14/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class PaymentDetailsViewController: BaseViewController {
    
    
    //MARK: - IBOutlets
    
    @IBOutlet weak var dottedLine: DashedLineView!
    @IBOutlet weak var lblStadiumName: UILabel!
    @IBOutlet weak var lblBookingDate: UILabel!
    @IBOutlet weak var lblBookingTime: UILabel!
    @IBOutlet weak var lblBookingDuration: UILabel!
    @IBOutlet weak var lblAmountPaid: UILabel!
    @IBOutlet weak var lblTotalPayment: UILabel!
    @IBOutlet weak var vwHeader: UIView!

    
    //MARK: - Property
    var bookingData     : MyBookingsList?
    let disposeBag = DisposeBag()

     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

            .bind({ $0.editProfileButtonTitleColor }, to: (lblStadiumName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBookingDate.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBookingTime.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblBookingDuration.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAmountPaid.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblTotalPayment.rx.textColor))

            .disposed(by: self.disposeBag)


    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        // Do any additional setup after loading the view.
        setUpPaymentDetailViewController()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    //MARK: -  setUpPaymentDetailViewController

    func setUpPaymentDetailViewController () {
    
        dottedLine.backgroundColor = UIColor.clear
        dottedLine.dashColor = AppMode.isDarkMode ? UIColor(hexString: "#FFFFFF").withAlphaComponent(0.3) : UIColor.discoverTitleGrayColor

        
        lblStadiumName.text = bookingData?.fieldName
//        lblBookingDate.text = bookingData?.date?.miliSecondToDateStringWithLocale(format:"dd MMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
//        lblBookingTime.text = bookingData?.time
//
//        lblBookingDuration.text = bookingData?.duration
        
        let durationTxt = " " + ^bookingData?.duration + " " + "string.hrs".localized
        
        let date = bookingData?.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = bookingData?.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
                        
            let textAr = ^dayName + ", " + ^date  +  " · "   + "\u{200E}" + ^bookingData?.time
            
            lblBookingDate.text = textAr + " · " + ^durationTxt
            
        } else {
            
            let textEn = ^dayName + ", " + ^date  +  " · "   + ^bookingData?.time
            
            lblBookingDate.text = textEn + " · " + ^durationTxt
        }
        
        if let amountPaid = bookingData?.amountPaid {
            lblAmountPaid.text  = "string.SAR".localized + " " + String(format: "%.1f" ,amountPaid)
        }
        
        if let amountPaid =  bookingData?.amountPaid  , let amountLeft = bookingData?.amountLeft {
            lblTotalPayment.text = "string.SAR".localized + " " + String(format:"%.1f",(amountPaid + amountLeft))
        }

    }

}
