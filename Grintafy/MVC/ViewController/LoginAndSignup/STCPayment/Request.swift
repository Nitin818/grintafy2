import UIKit
import SwiftyJSON
import FirebaseAppCheck
//TODO: This class uses our test integration server; please adapt it to use your own backend API.
enum ENUM_CHECKOUT{
    case field
    case game
    case academy
    case academyRenew
    case autoJoin
    case camp
    case coinBuy
    case blank
}

class Request: NSObject {
    
    
    
    // Test merchant server domain
    //https://oppwa.com/
    //OGFjZGE0Yzc3NTZlODAyYTAxNzU4OTlkZTc2ODU0MDF8emRqMzkyM1I2Zg==
    //8acda4c7756e802a0175899e345e5406
    
    static let serverDomain =  Config.domain//"https://test.oppwa.com"//"http://52.59.56.185:80" //"https://test.oppwa.com/v1/checkouts"
    
    static func requestCheckoutID(promoData:PromoData2? = nil,madaToken:String? = nil,visaToken:String? = nil,checkoutType:ENUM_CHECKOUT,autoJoinEndPoint:GameEndPoint? = nil ,academyEndPoint:BookAFieldEndPoint? = nil,bookAField:BookAFieldEndPoint? = nil,gameId:String?,fieldId:String?,type:ENUM_ONLINE_PAYMENT_TYPE = .stcpay, amount: Double, currency: String,campId:String? = nil,coins:String?=nil, completion: @escaping (String?,String?) -> Void) {
        
        AppCheck.appCheck().token(forcingRefresh: false) { token, error in
            
            guard error == nil else {
                // Handle any errors if the token was not retrieved.
                print("Unable to retrieve App Check token: \(error!)")
                
                completion(nil,nil)
                return
            }
            guard let token = token else {
                print("Unable to retrieve App Check token.")
                completion(nil,nil)
                return
            }
            
            // Get the raw App Check token string.
            let tokenString = token.token
            
            let merchantTransactionId = UUID()
            
            var parameters: [String:Any?] = [:]
            
            switch checkoutType {
            case .camp:
                
                parameters = [
                    "campId":campId,
                    "amount": String(format: "%.2f", amount),
                    "method": type.paymentKey
                ]
                
            case .game:
                
                parameters = [
                    "gameId":gameId,
                    "amount": String(format: "%.2f", amount),
                    "method": type.paymentKey
                ]
                
                if (promoData?._id != nil){
                    
                    parameters["promoId"] = ^promoData?._id
                    parameters["discount"] = ^promoData?.discount
                    
                }
                
            case .autoJoin:
                
                parameters = [
                    "gameId":gameId,
                    "amount": String(format: "%.2f", amount),
                    "method": type.paymentKey
                ]
                
                if (promoData?._id != nil){
                    
                    parameters["promoId"] = ^promoData?._id
                    parameters["discount"] = ^promoData?.discount?.toString
                    
                }
                
                switch autoJoinEndPoint {
                    
                case .autoJoin(let gameId, let amountPaid, let totalAmountPaid, let transactionId, let paymentMethod,let promoId,let discount,let receiptId):
                    
                    var autoJoinData:[String:String] = [:]
                    autoJoinData["gameId"] = gameId
                    autoJoinData["amountPaid"] = ^amountPaid?.toString
                    autoJoinData["totalAmountPaid"] = ^totalAmountPaid?.toString
                    parameters["autoJoinData"] = autoJoinData
                    break
                    
                default:
                    break
                    
                    
                }
                
            case .field:
                
                parameters = [
                    
                    "amount": String(format: "%.2f", amount),
                    "fieldId": fieldId,
                    "method": type.paymentKey,
                    
                ]
                
                switch bookAField {
                    
                case .makeBooking(let fieldId , let date ,let time , let duartion , let bookingType , let frequency , let period, let paymentType, let paymentMode, let downpaymentAmount, let amountPaid, let promoCode, let OriginalAmount ,let transactionId , let bookingId , let offset, let enableGlive,let onlineFee,let paymentMethod,let onlineFeeVat,let priceVat,let downpaymentVat) :
                    
                    var bookingData:[String:String] = [:]
                    
                    bookingData["fieldId"] = fieldId
                    bookingData["date"] = date as? String
                    bookingData["time"] = time
                    bookingData["duration"] = duartion
                    bookingData["bookingType"] = bookingType
                    bookingData["frequency"] = frequency
                    bookingData["period"] = period
                    bookingData["paymentType"] = paymentType
                    bookingData["paymentMode"] = paymentMode
                    bookingData["downpaymentAmount"] = downpaymentAmount?.toString
                    bookingData["amountPaid"] = amountPaid?.toString
                    bookingData["promoCode"] = promoCode
                    bookingData["originalAmount"] = OriginalAmount?.toString
                    bookingData["bookingId"] = bookingId
                    bookingData["offset"] = offset
                    bookingData["enableGlive"] = enableGlive
                    bookingData["onlineFee"] = onlineFee?.toString
                    bookingData["paymentMethod"] = paymentMethod
                    bookingData["onlineFeeVat"] = onlineFeeVat?.toString
                    bookingData["priceVat"] = priceVat?.toString
                    bookingData["downpaymentVat"] = downpaymentVat?.toString
                    
                    parameters["bookingData"] = bookingData
                    
                    break
                default:
                    break
                }
                
            case .academy:
                
                
                
                switch academyEndPoint {
                    
                case .academyRegister(let academyId,let  joinDate,let  subscriptionPeriod,let  name,let  dob,let  yob,let  nationalNo,let  address,let  schoolName,let  educationLevel,let  countryCode,let  mobileNo,let  parentCountryCode,let  parentMobileNo,let  relativeRelation,let  chronicDisease,let  chronicDiseaseDesc,let  transactionId,let  price,let  duration,let  paymentType,let  paymentMethod) :
                    
                    parameters = [
                        
                        "amount": String(format: "%.2f", ^amount),
                        "method": paymentMethod,
                        
                    ]
                    
                    var academyData:[String:String] = [:]
                    
                    academyData["academyId"] = academyId
                    academyData["name"] = name
                    academyData["dob"] = dob
                    academyData["yob"] = yob?.toString
                    academyData["nationalNo"] = nationalNo
                    academyData["address"] = address
                    academyData["schoolName"] = schoolName
                    academyData["educationLevel"] = educationLevel
                    academyData["countryCode"] = countryCode
                    academyData["mobileNo"] = mobileNo
                    academyData["parentCountryCode"] = parentCountryCode
                    academyData["parentMobileNo"] = parentMobileNo
                    academyData["relativeRelation"] = relativeRelation
                    academyData["chronicDisease"] = chronicDisease
                    academyData["chronicDiseaseDesc"] = chronicDiseaseDesc
                    academyData["duration"] = duration
                    academyData["paymentType"] = paymentType
                    academyData["paymentMethod"] = paymentMethod
                    
                    parameters["academyData"] = academyData
                    
                    break
                    
                    
                default:
                    break
                }
                
            case .academyRenew:
                
                switch academyEndPoint {
                    
                case .academyManage(let registrationId,let _,let price,let duration,let paymentMethod) :
                    
                    parameters = [
                        
                        "amount": String(format: "%.2f", ^amount),
                        "method": paymentMethod,
                        
                    ]
                    
                    var academyData:[String:String] = [:]
                    
                    academyData["registrationId"] = registrationId
                    academyData["price"] = ^price?.toString
                    academyData["duration"] = ^duration?.toString
                    academyData["paymentMethod"] = paymentMethod
                    
                    parameters["renewData"] = academyData
                    
                    break
                    
                    
                default:
                    break
                }
            case .coinBuy:
                parameters = [
                    "amount": String(format: "%.2f", amount),
                    "coins": coins,
                    "method": type.paymentKey,
                ]
                
            case .blank:
                break
                
            default:
                break
            }
            
            if madaToken != nil{
                parameters["madaToken"] = madaToken
            }
            if visaToken != nil{
                parameters["visaToken"] = visaToken
            }
            
            let jsonData = try? JSONSerialization.data(withJSONObject: parameters)
            
            //        _ = serverDomain //+ "/" + parametersString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
            var request = URLRequest(url: URL(string: APIConstants.basePath.path(isForSocket: false, endPoint: .player) + "\(APIConstants.generateCheckout)")!)
            request.httpMethod = "POST"
            request.httpBody = jsonData//parameters.percentEncoded()
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            
            let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
            request.setValue("bearer \(accessToken)", forHTTPHeaderField: "Authorization")
            request.setValue(tokenString, forHTTPHeaderField: "x-firebase-appcheck")

            URLSession.shared.dataTask(with: request as URLRequest) { (data, response, error) in
                if let data = data, let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    
                    debugPrint(JSON(json))
                    
//                    
//                    let checkoutID = json["error"] as? String
//                    
//                    if error != nil{
//                        let message = json["receiptId"] as? String
//                        completion(nil,error?.localizedDescription)
//                      return
//                    }
                    let checkoutID = json["id"] as? String
                    let receiptId = json["receiptId"] as? String
                    completion(checkoutID,receiptId)
                    
                } else {
                    
                    completion(nil,error?.localizedDescription)
                    
                }
            }.resume()
            
        }
    }
    
    static func requestPaymentStatus(checkoutType:ENUM_CHECKOUT,academyId:String? = nil,gameId:String?,fieldId:String?,type:ENUM_ONLINE_PAYMENT_TYPE = .stcpay,checkoutId: String,campId:String? = nil, completion: @escaping (TransactionData?) -> Void) {
        
        
        AppCheck.appCheck().token(forcingRefresh: false) { token, error in
            
            guard error == nil else {
                // Handle any errors if the token was not retrieved.
                print("Unable to retrieve App Check token: \(error!)")
                
                completion(nil)
                return
            }
            guard let token = token else {
                print("Unable to retrieve App Check token.")
                completion(nil)
                return
            }
            
            // Get the raw App Check token string.
            let tokenString = token.token
            
            var parameters: [String:String?] = [:]
            
            switch checkoutType {
                
            case .camp:
                
                parameters = [
                    
                    "id": checkoutId,
                    "method": type.paymentKey
                ]
                
            case .game:
                
                parameters = [
                    
                    "id": checkoutId,
                    "gameId": gameId,
                    "method": type.paymentKey
                ]
                
                
            case .field:
                
                parameters = [
                    
                    "id": checkoutId,
                    "fieldId": fieldId,
                    "method": type.paymentKey
                ]
                
            case .academy,.academyRenew:
                
                parameters = [
                    
                    "id": checkoutId,
                    "method": type.paymentKey
                ]
            case .coinBuy:
                
                parameters = [
                    
                    "id": checkoutId,
                    "method": type.paymentKey
                ]
                
            case .blank:
                break
                
            default:
                break
            }
            
            if gameId == nil{
                
                
                
            }else{
                
                
            }
            
            var queryItems:[URLQueryItem] = []
            for (key, value) in parameters {
                //            parametersString += key + "=" + /value + "&"
                queryItems.append(URLQueryItem.init(name: key, value: value))
            }
            
            var url = URLComponents(string: APIConstants.basePath.path(isForSocket: false, endPoint: .player) + "\(APIConstants.paymentSummary)")!
            url.queryItems = queryItems
            url.percentEncodedQuery = url.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%2B")
            var request = URLRequest(url: URL.init(string: ^url.string)!)
            request.httpMethod = "GET"
            
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            
            let accessToken = ^UserSingleton.shared.loggedInUser?.data?.accessToken
            
            
            request.setValue("bearer \(accessToken)", forHTTPHeaderField: "Authorization")
            request.setValue(tokenString, forHTTPHeaderField: "x-firebase-appcheck")

            
            URLSession.shared.dataTask(with: request as URLRequest) { (data, response, error) in
                if let data = data, let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    
                    debugPrint(JSON(json))
                    
                    var jsonString:String?
                    if let theJSONData = try? JSONSerialization.data(
                        withJSONObject: json,
                        options: []) {
                        jsonString = String(data: theJSONData,
                                            encoding: .ascii)
                    }
                    
                    let transactionStatus = (json["result"] as? [String:Any])?["code"] as? String
                    
                    var mobileNo = (json["customer"] as? [String:Any])?["mobile"] as? String
                    let transactionID = (json["id"] as? String)
                    
                    mobileNo = "+966" + ^mobileNo
                    
                    //TO DO Change here status code
                    completion(TransactionData(stcPayNo: ^mobileNo, transactionId: ^transactionID, resultCode: ^transactionStatus,paymentMethod:^type.paymentKey,response:jsonString))
                    
                } else {
                    completion(nil)
                }
            }.resume()
        }
        
    }
    
    
    
}

extension Dictionary {
    func percentEncoded() -> Data? {
        return map { key, value in
            let escapedKey = "\(key)".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            let escapedValue = "\(value)".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            return escapedKey + "=" + escapedValue
        }
        .joined(separator: "&")
        .data(using: .utf8)
    }
}


class RefundRequest:NSObject{
    
    static let serverDomain =  Config.domainRefund//"https://test.oppwa.com"//"http://52.59.56.185:80" //"https://test.oppwa.com/v1/checkouts"
    
    static func requestForRefund(transactionId:String,type:ENUM_ONLINE_PAYMENT_TYPE = .stcpay, amount: Double, currency: String, completion: @escaping (TransactionData?) -> Void) {
        
        let merchantTransactionId = UUID()
        
        var parameters: [String:String] = [:]
        
        switch type {
        
        case .credit:
            
            parameters = !Config.isLiveServer ?
                [
                    "entityId":Config.entityId,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF",
                    "testMode": "EXTERNAL"
                ] :
                [
                    "entityId":Config.entityId,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF"]
            
        case .mada:
            
            parameters = !Config.isLiveServer ?
                [
                    "entityId":Config.entityIDMADA,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF",
                    "testMode": "EXTERNAL"
                    
                ] : [
                    "entityId":Config.entityIDMADA,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF"]
            
        case .stcpay:
            
            parameters = !Config.isLiveServer ?
                [
                    "entityId":Config.entityId,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF",
                    "testMode": "EXTERNAL"
                ] : [
                    "entityId":Config.entityId,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    "paymentType": "RF"
                ]
            
        case .applePay:
            
            parameters = !Config.isLiveServer ?
                [
                    "entityId":Config.entityIdApplePay,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF",
                    "testMode": "INTERNAL"
                ] : [
                    "entityId":Config.entityIdApplePay,
                    "amount": String(format: "%.2f", amount),
                    "currency": "SAR",
                    // Store notificationUrl on your server to change it any time without updating the app.
                    "paymentType": "RF",
                    "merchantTransactionId":merchantTransactionId.uuidString
                ]
            
        default:
            break
        }
        
        var parametersString = ""
        for (key, value) in parameters {
            parametersString += key + "=" + value + "&"
        }
        
        
        parametersString.remove(at: parametersString.index(before: parametersString.endIndex))
        
        let url = serverDomain  + "/" + transactionId //+ "/" + parametersString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        var request = URLRequest(url: URL(string: url)!)
        request.httpMethod = "POST"
        request.httpBody = parameters.percentEncoded()
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.setValue(Config.auth, forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request as URLRequest) { (data, response, error) in
            if let data = data, let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                
                debugPrint(JSON(json))

                let transactionStatus = (json["result"] as? [String:Any])?["code"] as? String
                
                var mobileNo = (json["customer"] as? [String:Any])?["mobile"] as? String
                let transactionID = (json["id"] as? String)

                completion(TransactionData(stcPayNo: "", transactionId: ^transactionID, resultCode: ^transactionStatus,paymentMethod:nil,response: nil))
                
            } else {
                completion(nil)
            }
        }.resume()
    }
    
}
