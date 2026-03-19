import UIKit

class Utils: NSObject {

    static func SDKVersion() -> String? {
        if let path = Bundle.main.path(forResource: "OPPWAMobile-Resources.bundle/version", ofType: "plist") {
            if let versionDict = NSDictionary(contentsOfFile: path) as? [String: String] {
                return versionDict["OPPVersion"]
            }
        }
        return ""
    }
    
    static func amountAsString() -> String {
        return String(format: "%.2f", 0.0) + " " + Config.currency
    }
    
    static func showResult(presenter: UIViewController, success: Bool, message: String?) {
        
        let title = success ? "Payment successful".localized : "Payment failed".localized
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "Ok".localized, style: UIAlertAction.Style.default, handler: nil))
        presenter.present(alert, animated: true, completion: nil)
        
    }
    
    static func configureCheckoutSettings(type:ENUM_ONLINE_PAYMENT_TYPE) -> OPPCheckoutSettings {
        
        let isDarkMode = AppMode.isDarkMode
        
        let mainColor = isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        
        let checkoutSettings = OPPCheckoutSettings.init()
        checkoutSettings.theme.style = isDarkMode ? .dark : .light
        checkoutSettings.paymentBrands = type.getBrandType()
        checkoutSettings.shopperResultURL = Config.urlScheme + "://payment"
        checkoutSettings.theme.primaryBackgroundColor = isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : UIColor.white
        checkoutSettings.theme.separatorColor = isDarkMode ? UIColor.clear : checkoutSettings.theme.separatorColor
        checkoutSettings.theme.navigationBarBackgroundColor = #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
        checkoutSettings.theme.confirmationButtonColor = isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        checkoutSettings.theme.accentColor = isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        checkoutSettings.theme.cellHighlightedBackgroundColor = mainColor
        checkoutSettings.theme.sectionBackgroundColor = (isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1))
        checkoutSettings.displayTotalAmount = true
        checkoutSettings.theme.cancelBarButtonImage = #imageLiteral(resourceName: "ic_cross")
        checkoutSettings.language = L102Language.isRTL ? "ar" : L102Language.currentAppleLanguage().lowercased().contains("es") ? "es" : "en"
        
        return checkoutSettings
    }
}
