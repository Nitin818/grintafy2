//
//  AddCardViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

struct AddingCardData{
    var cardNo:String?
    var expMonth:String?
    var expYear:String?
    var cvv:String?
    var holderName:String?
    var isSavedCard:Bool?
}

protocol AddCardViewControllerDelegate:AnyObject{
    func didProceedToPayment(cardData:AddingCardData?,savedPaymentCardData:PaymentCardData?)
}

class AddCardViewController: BaseViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var btnPay: UIButton!
    @IBOutlet weak var textFieldCardNumber: ACFloatingTextfield!
    @IBOutlet weak var textFieldExpDate: ACFloatingTextfield!
    @IBOutlet weak var textFieldCVV: ACFloatingTextfield!
    @IBOutlet weak var textFieldCardHolderName: ACFloatingTextfield!
    @IBOutlet weak var btnCheckBoxSaveCard: UIButton!
    
    //MARK: - Properties
    var checkoutProvider: OPPCheckoutProvider?
    var transaction: OPPTransaction?
    var amountToPay:Double = 0.0
    var popupData:Any?
    var receiptId:String?
    var selectedOnlinePaymentType = 0
    var savedPaymentCardData:PaymentCardData?
    
    var delegate:AddCardViewControllerDelegate?
    
    
    //MARK: - View Controller Lifecycle Functions
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
        textFieldCardNumber.textAlignment = L102Language.isRTL ? .right : .left
        textFieldCVV.textAlignment = L102Language.isRTL ? .right : .left
        textFieldExpDate.textAlignment = L102Language.isRTL ? .right : .left
        textFieldCardHolderName.textAlignment = L102Language.isRTL ? .right : .left
        
        textFieldExpDate.delegate = self
        textFieldCardNumber.delegate = self
        textFieldCVV.delegate = self
        
        if savedPaymentCardData != nil{
            
            SetData()
            
        }
        
        btnPay.setTitle("string.SAR".localized + " " + String(format: "%.2f", amountToPay), for: .normal)
        
        self.presentingViewController?.view.viewWithTag(111)?.layer.zPosition = 1
        self.presentingViewController?.view.viewWithTag(111)?.isHidden = false
        
        // Do any additional setup after loading the view.
    }
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        let touch: UITouch? = touches.first
        
        if touch?.view == self.view {
           
            dismiss(animated: true, completion: nil)
            
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.presentingViewController?.view.viewWithTag(111)?.layer.zPosition = 0
        self.presentingViewController?.view.viewWithTag(111)?.isHidden = true
    }
    
    
    func SetData(){
        
        textFieldCardNumber.text = "XXXX XXXX XXXX " + ^savedPaymentCardData?.last4Digits
        textFieldExpDate.text = ^savedPaymentCardData?.expiryMonth + "/" + ^savedPaymentCardData?.expiryYear
        textFieldCardHolderName.isUserInteractionEnabled = false
        textFieldCardNumber.isUserInteractionEnabled = false
        textFieldExpDate.isUserInteractionEnabled = false
        
        textFieldCardHolderName.superview?.isHidden = true
        btnCheckBoxSaveCard.superview?.superview?.isHidden = true
        
    }
    
    //MARK: - Button Actions
    
    @IBAction func didTapSaveCardCheckBox(_ sender: UIButton) {
        
        btnCheckBoxSaveCard.isSelected = !btnCheckBoxSaveCard.isSelected
        
    }
    
    @IBAction func didTapPay(_ sender: Any) {
        
        if (savedPaymentCardData != nil){
            
            if !OPPCardPaymentParams.isCvvValid(^textFieldCVV.text){
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Enter valid CVV".localized, type: .info)

                return
            }
            
            savedPaymentCardData?.cvv = ^textFieldCVV.text
            
            delegate?.didProceedToPayment(cardData: nil, savedPaymentCardData: savedPaymentCardData)
            
            self.dismiss(animated: true, completion: nil)
            
            return
        }
        
        let expiryDate = textFieldExpDate.text
        let separator = expiryDate?.components(separatedBy: "/")
        let month = ^separator?.first
        let year = "20" + ^separator?.last

        
        if !OPPCardPaymentParams.isNumberValid(^textFieldCardNumber.text, luhnCheck: true){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Enter valid card number".localized, type: .info)

            return
        }
        
        if !OPPCardPaymentParams.isExpiryMonthValid(month){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Enter valid date".localized, type: .info)

            return
        }
        
        
        if !OPPCardPaymentParams.isExpiryYearValid(year){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Enter valid date".localized, type: .info)

            return
        }
        
        if OPPCardPaymentParams.isExpired(withExpiryMonth: month, andYear: year){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Card Expired".localized, type: .info)

            return
        }
        
        if !OPPCardPaymentParams.isCvvValid(^textFieldCVV.text){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Enter valid CVV".localized, type: .info)

            return
        }
        
        if !OPPCardPaymentParams.isHolderValid(^textFieldCardHolderName.text){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Enter valid name".localized, type: .info)

            return
        }
        
        
        let addingCardData = AddingCardData(cardNo: ^textFieldCardNumber.text, expMonth: month, expYear: year, cvv: textFieldCVV.text, holderName: ^textFieldCardHolderName.text, isSavedCard: btnCheckBoxSaveCard.isSelected)
        
        
        delegate?.didProceedToPayment(cardData: addingCardData, savedPaymentCardData: savedPaymentCardData)
        
        self.dismiss(animated: true, completion: nil)
        
    }
    
    @IBAction func didTapCancel(_ sender: Any) {
        
        self.dismiss(animated: true, completion: nil)
    }
}

//MARK: - Text Field Delegate Functions

extension AddCardViewController{
    
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        
        if textField == textFieldCardNumber || textField == textFieldCVV{
            
            let ACCEPTABLE_CHARACTERS = "0123456789"
            let cs = NSCharacterSet(charactersIn: ACCEPTABLE_CHARACTERS).inverted
            let filtered = string.components(separatedBy: cs).joined(separator: "")
            
            let maxLength = textField == textFieldCardNumber ? 18 : 4
            let currentString: NSString = textField.text! as NSString
            let newString: NSString =
            currentString.replacingCharacters(in: range, with: string) as NSString
            
            return newString.length <= maxLength && (string == filtered)
            
        }else if textField == textFieldExpDate{
            
            
            if string == "" {
                return true
            }
            
            let currentText = textField.text! as NSString
            let updatedText = currentText.replacingCharacters(in: range, with: string)
            
            
            let numberOfCharacters = updatedText.count
            
            if numberOfCharacters == 2 {
                
                textField.text = updatedText
                textField.text?.append("/")
                return false
                
            }else{
                
                let maxLength = 5
                let currentString: NSString = textField.text! as NSString
                let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
                
                return newString.length <= maxLength
            }
            
        }
        
        return true
        
    }
    
}
