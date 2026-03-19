//
//  IAPManager.swift
//  http://apphud.com
//
//  Created by Apphud on 04/01/2019.
//  Copyright © 2019 Apphud. All rights reserved.
//

import UIKit
import StoreKit

public typealias SuccessBlock = () -> Void
public typealias FailureBlock = (Error?) -> Void

let IAP_PRODUCTS_DID_LOAD_NOTIFICATION = Notification.Name("IAP_PRODUCTS_DID_LOAD_NOTIFICATION")

class IAPManager : NSObject{
    
    private var sharedSecret = ""
    @objc static let shared = IAPManager()
    @objc private(set) var products : Array<SKProduct>?
    
    private override init(){}
    private var productIds : Set<String> = []
    
    private var successBlock : SuccessBlock?
    private var failureBlock : FailureBlock?
    
    private var refreshSubscriptionSuccessBlock : SuccessBlock?
    private var refreshSubscriptionFailureBlock : FailureBlock?
    
    public var isAlreadySubscriptionPurchased = false
    var isCalledFromRestorePurchases = false

    public var currentTransaction:SKPaymentTransaction? = nil
    private var subscriptionStatusCompletion: ((Bool?, Error?) -> Void)?
    private var subscirptionStatusProductIdentifier:String?
    
    // MARK:- Main methods
    @objc func startWith(arrayOfIds : Set<String>!, sharedSecret : String){
        
        SKPaymentQueue.default().add(self)
        self.sharedSecret = sharedSecret
        self.productIds = arrayOfIds
        loadProducts()
        refreshReceipt()
        
    }
    
   
    func purchaseProduct(product : SKProduct,discountOffer:SKPaymentDiscount?, success: @escaping SuccessBlock, failure: @escaping FailureBlock){
        
        guard SKPaymentQueue.canMakePayments() else {
            
            UtilityFunctions.showWithOk(alert: "In-App Purchases Disabled".localized, message: "Please enable in-app purchases in your device settings to proceed. Instructions: Go to Settings > Screen Time > Content & Privacy Restrictions > iTunes & App Store Purchases > In-App Purchases > Allow".localized, buttonTitle: "buttonTitle.ok".localized) {
            }
            
            GIFLoader.shared.hideGIFLoaderXib()
            
            return
        }
        guard SKPaymentQueue.default().transactions.last?.transactionState != .purchasing else {
            return
        }        
        self.successBlock = success
        self.failureBlock = failure
        let uniqueDeviceId = UIDevice.current.getUUID()?.lowercased()
 
        let paymentSk = SKMutablePayment(product: product)
        paymentSk.applicationUsername = uniqueDeviceId
        paymentSk.paymentDiscount = discountOffer
        SKPaymentQueue.default().add(paymentSk)
    }

    //Restore your all purchases
    func restorePurchases() {
        isCalledFromRestorePurchases = true
        GIFLoader.shared.showGIFLoaderXib()
        SKPaymentQueue.default().add(self)
        SKPaymentQueue.default().restoreCompletedTransactions()
    }
    
    //Restore your all purchases with success and failure block
    func restorePurchases(success: @escaping SuccessBlock, failure: @escaping FailureBlock){
        self.successBlock = success
        self.failureBlock = failure
        SKPaymentQueue.default().restoreCompletedTransactions()
    }
    
    
    func fetchReceiptData() -> Data? {
        if let receiptURL = Bundle.main.appStoreReceiptURL,
            FileManager.default.fileExists(atPath: receiptURL.path) {
            do {
                let receiptData = try Data(contentsOf: receiptURL)
                return receiptData
            } catch {
                print("Failed to load receipt data: \(error.localizedDescription)")
                return nil
            }
        }
        return nil
    }

    func verifyReceipt() {
        guard let receiptData = fetchReceiptData() else {
            print("No receipt data found.")
            return
        }

        let receiptString = receiptData.base64EncodedString(options: [])
        let requestDictionary = ["receipt-data": receiptString, "password": self.sharedSecret]

        guard JSONSerialization.isValidJSONObject(requestDictionary) else {
            print("Invalid receipt data.")
            return
        }

        do {
            let requestData = try JSONSerialization.data(withJSONObject: requestDictionary, options: [])
            let storeURL = URL(string: "https://sandbox.itunes.apple.com/verifyReceipt")! // Change to production URL for live app
            var request = URLRequest(url: storeURL)
            request.httpMethod = "POST"
            request.httpBody = requestData

            let session = URLSession(configuration: URLSessionConfiguration.default)
            let task = session.dataTask(with: request) { (data, response, error) in
                if let data = data, let jsonResponse = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any], let purchases = jsonResponse["latest_receipt_info"] as? [[String: Any]] {
                    for purchase in purchases {
                        let productId = purchase["product_id"] as? String ?? ""
                        let purchaseDate = purchase["purchase_date"] as? String ?? ""
                        let formatter = DateFormatter()
                        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss VV"
                        let date = formatter.date(from: purchaseDate) ?? Date()
                        print("Purchased product: \(productId), purchased date: \(date)")
                    }
                    self.isAlreadySubscriptionPurchased = true
                } else {
                    print("No purchases found.")
                    self.isAlreadySubscriptionPurchased = false
                }
            }
            task.resume()
        } catch {
            print("Failed to serialize request data: \(error.localizedDescription)")
        }
    }
    
    func checkSubscriberStatus(for productIdentifier: String, completion: @escaping (Bool?, Error?) -> Void) {
        let request = SKReceiptRefreshRequest()
        request.delegate = self
        request.start()
        
        // Store the completion closure to be called later
        self.subscirptionStatusProductIdentifier = productIdentifier
        self.subscriptionStatusCompletion = completion
    }

    private func parseReceipt(_ json : Dictionary<String, Any>) {
        guard let receipts_array = json["latest_receipt_info"] as? [Dictionary<String, Any>] else {
            self.refreshSubscriptionFailureBlock?(nil)
            self.cleanUpRefeshReceiptBlocks()
            return
        }
        for receipt in receipts_array {
            let productID = receipt["product_id"] as! String 
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss VV"
            if let date = formatter.date(from: receipt["expires_date"] as! String) {
                if date > Date() {
                    // do not save expired date to user defaults to avoid overwriting with expired date
                    UserDefaults.standard.set(date, forKey: productID)
                }
            }
        }
        self.refreshSubscriptionSuccessBlock?()
        self.cleanUpRefeshReceiptBlocks()
    }
    
    /*
     Private method. Should not be called directly. Call refreshSubscriptionsStatus instead. 
     */
    private func refreshReceipt(){
        let request = SKReceiptRefreshRequest(receiptProperties: nil)
        request.delegate = self
        request.start()
    }
    
    private func loadProducts(){
        let request = SKProductsRequest.init(productIdentifiers: productIds)
        request.delegate = self
        request.start()
    }
    
    private func cleanUpRefeshReceiptBlocks(){
        self.refreshSubscriptionSuccessBlock = nil
        self.refreshSubscriptionFailureBlock = nil
    }
}

// MARK:- SKReceipt Refresh Request Delegate

extension IAPManager : SKRequestDelegate {
    
    func requestDidFinish(_ request: SKRequest) {
        
        if (self.successBlock != nil){ //so that it will not call multiple because delagate methods run in background on renew then function will call again renew is handled at backend side
            
            self.apiBuySubscription()
        }
       
        
    }

    func request(_ request: SKRequest, didFailWithError error: Error){
        if request is SKReceiptRefreshRequest {
            self.refreshSubscriptionFailureBlock?(error)
            self.cleanUpRefeshReceiptBlocks()            
        }
        print("error: \(error.localizedDescription)")

    }
}

// MARK:- SKProducts Request Delegate

extension IAPManager: SKProductsRequestDelegate {
    
    public func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        products = response.products

        if let product = response.products.first {
            let paymentQueue = SKPaymentQueue.default()
            for transaction in paymentQueue.transactions {
                if transaction.payment.productIdentifier == product.productIdentifier {
                    // The user has already purchased the subscription
                    print("The user has already purchased the subscription")
                    isAlreadySubscriptionPurchased = true
                    return
                }
            }
            // The user has not yet purchased the subscription
            print("The user has not yet purchased the subscription")
        }
        
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: IAP_PRODUCTS_DID_LOAD_NOTIFICATION, object: nil)
        }
    }
}

// MARK:- SKPayment Transaction Observer

extension IAPManager: SKPaymentTransactionObserver {
    
    func paymentQueue(_ queue: SKPaymentQueue, removedTransactions transactions: [SKPaymentTransaction]) {
        
        // After processing all transactions, check if the queue is empty and hide the loader.
        if SKPaymentQueue.default().transactions.isEmpty && isCalledFromRestorePurchases{
            
            isCalledFromRestorePurchases = false
            GIFLoader.shared.hideGIFLoaderXib()
            
            UtilityFunctions.showWithOk(alert: L102Language.isRTL ? " بنجاح" : Alert.success.getLocalised(), message: "Restore purchases completed successfully".localized, buttonTitle: L102Language.isRTL ? "حسنا" : "buttonTitle.ok".localized) {
                
            }
        }
        debugPrint("removedTransactions")
    }
    
    func paymentQueue(_ queue: SKPaymentQueue, shouldAddStorePayment payment: SKPayment, for product: SKProduct) -> Bool {
        debugPrint("shouldAddStorePayment")

        return true
    }
    
    func paymentQueueDidChangeStorefront(_ queue: SKPaymentQueue) {
        
        debugPrint("paymentQueueDidChangeStorefront")

    }
    
    func paymentQueue(_ queue: SKPaymentQueue, restoreCompletedTransactionsFailedWithError error: Error) {
        
        debugPrint("restoreCompletedTransactionsFailedWithError")

    }
    
//    func paymentQueueRestoreCompletedTransactionsFinished(_ queue: SKPaymentQueue) {
//        
//        debugPrint("paymentQueueRestoreCompletedTransactionsFinished")
//    }
    
    func paymentQueueRestoreCompletedTransactionsFinished(_ queue: SKPaymentQueue) {
        if isCalledFromRestorePurchases {
            isCalledFromRestorePurchases = false
            GIFLoader.shared.hideGIFLoaderXib()
            
            UtilityFunctions.showWithOk(
                alert: L102Language.isRTL ? " بنجاح" : Alert.success.getLocalised(),
                message: "Restore purchases completed successfully".localized,
                buttonTitle: L102Language.isRTL ? "حسنا" : "buttonTitle.ok".localized
            ) {
                // Completion
            }
        }
    }
    
    public func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        
        debugPrint("updatedTransactions")

        for transaction in transactions {
            switch (transaction.transactionState) {
                
            case .purchasing:
                
                currentTransaction = transaction
                debugPrint("purchasing")

                break
            case .purchased:
                debugPrint("purchased")

                SKPaymentQueue.default().finishTransaction(transaction)
                
                if currentTransaction == transaction {
                    // This is the current transaction, hit the API
                    currentTransaction = nil
                    notifyIsPurchased(transaction: transaction)
                }
                
                break
            case .failed:
                SKPaymentQueue.default().finishTransaction(transaction)
                print("purchase error : \(transaction.error?.localizedDescription ?? "")")
                self.failureBlock?(transaction.error)
                
                cleanUp()
                break
            case .restored:
                debugPrint("restored")

                SKPaymentQueue.default().finishTransaction(transaction)
                break
            case .deferred:
                break
            default:
                break
            }
        }
        
        
    }
    
    private func notifyIsPurchased(transaction: SKPaymentTransaction) {
        
        if (self.successBlock != nil){ //so that it will not call multiple because delagate methods run in background on renew then function will call again renew is handled at backend side
            
            let coin_Price = UserDefaults.standard.value(forKey: "Coin_Price") as? Int
            if coin_Price != nil{
                apiBuyCoinSubscription()
            }else{
                apiBuySubscription()
            }
        }
    }
    

    
    //MARK: - API
    
    func apiBuySubscription() {
        
        guard let receiptUrl = Bundle.main.appStoreReceiptURL else {
            refreshReceipt()
            // do not call block in this case. It will be called inside after receipt refreshing finishes.
            return
        }
        
        let receiptData = try? Data(contentsOf: receiptUrl).base64EncodedString()
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.buyPackage(signedPayload: receiptData) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                guard let self = self else { return }
                
                self.isAlreadySubscriptionPurchased = true
                self.successBlock?()
                self.cleanUp()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
    }
    
    func apiBuyCoinSubscription() {
        
        guard let receiptUrl = Bundle.main.appStoreReceiptURL else {
            refreshReceipt()
            // do not call block in this case. It will be called inside after receipt refreshing finishes.
            return
        }
        
        let receiptData = try? Data(contentsOf: receiptUrl).base64EncodedString()
        let coin_Price = UserDefaults.standard.value(forKey: "Coin_Price") as? Int
        APIManager.shared.request(with: DiscoverPlayerEndPoint.buyCoinPackage(signedPayload: receiptData,coins: coin_Price) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                guard let self = self else { return }
                
                self.isAlreadySubscriptionPurchased = true
                self.successBlock?()
                self.cleanUp()
                UserDefaults.standard.removeObject(forKey: "Coin_Price")
                UserDefaults.standard.synchronize()
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            
        }, loader: false)
    }
    
}

//MARK:- Helper Functions
extension IAPManager{
    
    func isPromotionalOfferValid(_ discountOffer: SKPaymentDiscount?) -> Bool {
        // Perform checks to determine if the promotional offer is valid
        // You can compare the current date with the offer's expiration date or any other validation logic
        
        // Example: Check if the offer's timestamp is greater than the current timestamp
        let currentTimestamp = Date().timeIntervalSince1970 * 1000
        return ^discountOffer?.timestamp.doubleValue > currentTimestamp
    }
    
    func cleanUp(){
        self.successBlock = nil
        self.failureBlock = nil
    }
    
    func expirationDateFor(_ identifier : String) -> Date? {
        return UserDefaults.standard.object(forKey: identifier) as? Date
    }
}
