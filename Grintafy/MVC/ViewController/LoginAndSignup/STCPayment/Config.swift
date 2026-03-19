import UIKit

class Config: NSObject {
    
//    static let isLiveServer = false//true//APIConstants.basePath == .dev //? false : true
    static let isLiveServer = APIConstants.basePath == .dev ? false : true
    
    // MARK: - The default amount and currency that are used for all payments
    static let currency: String = "SAR"
    
    // MARK: - The payment brands for Ready-to-use UI
    static let checkoutPaymentBrands = ["VISA", "MASTER", "PAYPAL"]
     
    // MARK: - The default payment brand for Payment Button
    static let paymentButtonBrand = "STC_PAY"
    
    // MARK: - Other constants
    static let asyncPaymentCompletedNotificationKey = "AsyncPaymentCompletedNotificationKey1"
    static let urlScheme = "Grintafy"
    static let entityId = isLiveServer ? "8acda4c7756e802a0175899e345e5406" : "8ac7a4c874d4c2430174fd4de26167fb"
    static let entityIDMADA = isLiveServer ? "8acda4ce75da9d1301762877d99004cf" : "8ac7a4c874d4c2430174fd50d801680a"
    static let entityIdApplePay = isLiveServer ? "8acda4c8768f17740176d1d7f68d7c1e" : "8ac7a4c9761cdc4a01761d72f4e200d2"
    static let auth =  isLiveServer ? "Bearer OGFjZGE0Yzc3NTZlODAyYTAxNzU4OTlkZTc2ODU0MDF8emRqMzkyM1I2Zg==" : "Bearer OGFjN2E0Yzg3NGQ0YzI0MzAxNzRmZDRkOTA2ODY3ZjZ8dDlKa3FIRFlTag=="
    static let domain = isLiveServer ? "https://oppwa.com/v1/checkouts" : "https://test.oppwa.com/v1/checkouts"
    static let domainRefund = isLiveServer ? "https://oppwa.com/v1/payments" : "https://test.oppwa.com/v1/payments"
    static let mainColor: UIColor = UIColor.init(red: 10.0/255.0, green: 134.0/255.0, blue: 201.0/255.0, alpha: 1.0)
    
}
