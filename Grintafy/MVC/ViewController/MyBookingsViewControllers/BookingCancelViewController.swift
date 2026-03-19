//
//  BookingCancelViewController.swift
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

protocol bookingCancelViewControllerDelegate {
    
    func bookingCanceled()
    func bookingCanceled(model:MyBookingsList?)
}
extension bookingCancelViewControllerDelegate{
    func bookingCanceled(model:MyBookingsList?){}
}

class BookingCancelViewController: BaseViewController {
    
    //MARK: - OUtlets'
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnCancelBooking: UIButton!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet var lblTitles: [UILabel]!
    
    @IBOutlet weak var lblAmountPaid : UILabel!
    @IBOutlet weak var lblTotalAmount: UILabel!
    
    @IBOutlet weak var lblPayOnSite: UILabel!
    @IBOutlet weak var btnTermsRefund: UIButton!
    @IBOutlet weak var lblRefund: UILabel!
    
    @IBOutlet weak var lblRefundedAmountDescr: UILabel!
    //MARK: - Property
    var bookingData     : MyBookingsList?
    var isTermsChecked  = false
    var cancelBookingData:CancelBookingData?
    
    var delegate : bookingCancelViewControllerDelegate?
    
    let disposeBag = DisposeBag()

     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

            .bind({ $0.editProfileButtonTitleColor }, to: (lblHeaderTitle.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblTotalAmount.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAmountPaid.rx.textColor))

            .disposed(by: self.disposeBag)


        lblTitles.forEach { (txt) in
            txt.textColor = AppMode.isDarkMode ? UIColor.darkGray : UIColor.black
        }
        
        lblRefundedAmountDescr.textColor = AppMode.isDarkMode ? UIColor.darkGray : UIColor.black
        
        lblRefund.textColor = AppMode.isDarkMode ? UIColor.darkGray : UIColor.black
               
        btnCancelBooking.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }

    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.addBottomView()
        
        setUpTheme()
        // Do any additional setup after loading the view.
        if let amountPaid = bookingData?.amountPaid , let amountLeft = bookingData?.amountLeft {
            
            lblAmountPaid.text  = "string.SAR".localized + " " + String(format:"%.1f",amountPaid )
            lblTotalAmount.text = "string.SAR".localized + " " + String(format:"%.1f",(amountPaid + amountLeft))
            
            if amountPaid == 0 {
                btnTermsRefund.isHidden = true
                lblRefund.isHidden = true
            }
        }
        
        if L102Language.isRTL {
        }
        
        self.apiRefundAmountData()
    }
    
    //MARK: - Api's apiRefundAmountData
    func apiRefundAmountData () {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: MyBookingsEndPoint.refundAmountData(bookingId: bookingData?._id, date: bookingData?.date, offset: String(format:"%i", dateOffset)), completion: { (response) in
            
            switch response {
                
            case .success(let responses):
                guard let response = responses as? CancelBookingModel else { return }
                guard let cancelBookingData = response.data  else { return }
                
                if let refundAmount = cancelBookingData.refundAmount  {
                    self.lblTotalAmount.text = "string.SAR".localized + " " + String(format: "%.1f" , refundAmount)
                }
                
                if let paidAmount = cancelBookingData.paidAmount  {
                    self.lblAmountPaid.text = "string.SAR".localized + " " + String(format: "%.1f" , paidAmount)
                }
                self.cancelBookingData = cancelBookingData
                self.lblRefundedAmountDescr.text = ^response.data?.msg
                self.lblPayOnSite.isHidden = cancelBookingData.payonsite != true
               
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: - Api's Cancel Booking
    
    func apiCancelBooking () {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: MyBookingsEndPoint.cancelBooking(bookingId: bookingData?._id, isRefund: ^cancelBookingData?.refundAmount == 0 ?  "false" : "true", date: bookingData?.date, offset: String(format:"%i", dateOffset) ), completion: { (response) in
            
            switch response {
                
            case .success(_):
                
                self.delegate?.bookingCanceled(model: self.bookingData)
                self.delegate?.bookingCanceled()
                
                let viewControllers: [UIViewController] = (self.navigationController!.viewControllers) as [UIViewController];
                _ = self.navigationController!.popToViewController(viewControllers[viewControllers.count - 3], animated: true);
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    @IBAction func actionCheckTerms(_ sender: Any) {
        
        if let btn = sender as? CheckBox {
            isTermsChecked = !btn.isChecked ? true : false
        }
    }
    
    func getPaymentType(key:String)->ENUM_ONLINE_PAYMENT_TYPE?{
        
        switch key {
        case "visa_master":
            return .credit
        case "mada":
            return .mada
        case "stc_pay":
            return .stcpay
        case "apple_pay":
            return .applePay
            
        default:
            return nil
        }
    }
    
    //MARK: - action Cancel Booking
    @IBAction func actionCancelBooking(_ sender: Any) {
      
    
        if ^cancelBookingData?.refundAmount == 0 || bookingData?.paymentMethod == nil{
            
            if isTermsChecked || btnTermsRefund.isHidden{
                
                Alerts.shared.showAlertWithActionBlock(title: Alert.alert.getLocalised(), message: "alertCancelBooking".localized, actionTitle: "Yes".localized, viewController:  self , action1: {
                    self.apiCancelBooking()
                })
                
            }else{
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.agreeTermsConditions".localized , type: .info)
                
            }
            
        } else {
            
            isTermsChecked == true ? Alerts.shared.showAlertWithActionBlock(title: Alert.alert.getLocalised(), message: "alertCancelBooking".localized, actionTitle: "Yes".localized, viewController:  self , action1: {
                
                let type = self.getPaymentType(key: ^self.bookingData?.paymentMethod)
                
                if type == nil{
                    return
                }
                
                GIFLoader.shared.showGIFLoaderXib()
                
                RefundRequest.requestForRefund(transactionId: ^self.bookingData?.transactionId, type: type ?? .credit, amount: Double(self.cancelBookingData?.refundAmount ?? 0.0), currency: "SAR") { [weak self] (result) in
                    
                    
                    guard let transaction = result else {return}
                    
                    let (valid,msg) = Validation.sharedInstance.validateSTCPayment(isRefund: true, resultCode: ^transaction.resultCode)
                    
                    switch valid{
                        
                    case .success:
                        
                        self?.apiCancelBooking()

                        break
                        
                    case .failure(_):
                        
                        
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            
                            GIFLoader.shared.hideGIFLoaderXib()

                            Utils.showResult(presenter: self!, success: false, message: msg)
                            
                        }
                        
                    }
                    
                }
                
            }) : Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.agreeTermsConditions".localized , type: .info)
            
        }
    }
    
}
