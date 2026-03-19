//
//  RedeemProductDetailVC.swift
//  Grintafy
//
//  Created by admin on 28/11/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ObjectMapper
import SwiftyJSON
import Alamofire
import EZSwiftExtensions
import FirebaseAppCheck

class RedeemProductDetailVC: UIViewController {

    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var imgViewProduct: UIImageView!
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var lblProductTitle: UILabel!
    @IBOutlet weak var lblChooseCard: UILabel!
    @IBOutlet weak var tableViewProductPriceDetail: UITableView!
    @IBOutlet weak var btnConfirm: UIButton!
    @IBOutlet weak var btnCancel: UIButton!
    
    @IBOutlet weak var btnHowtouse: UIButton!
    @IBOutlet weak var btnTermsOfUse: UIButton!
    @IBOutlet weak var lblClickHereTxt: UILabel!
    @IBOutlet weak var lblCoinValue: UILabel!
    @IBOutlet weak var stackViewTerms: UIStackView!
    @IBOutlet weak var lblAndText: UILabel!
    @IBOutlet weak var viewBottomHeightConstraint: NSLayoutConstraint! //230
    
    var cellIdentifier = "ChooseRedeemCardTVCell"
    var selectedProductID = ""
    var arrResalProductData:ResalProductDataModel?
    var selectedIndex = 657423
    var amountWithCoin:Double=0.0
    var termsOfUsed = ""
    var howToUsed = ""
    var extractedHowToUsed = ""
    var extracteTermofUsed = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerXib()
        handleLocalization()
        getResalSingleProduct()
    }
    
    @IBAction func backClicked(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    
    @IBAction func confirmAndCancelClick(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            if selectedIndex != 657423{
             //   let data = arrResalProductData?.variants?[selectedIndex].price_with_vat?.getTwoDecimalValue()
                //amountWithCoin = Double(data ?? 0) * 1000
                
                let totalCoins = Double("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")") ?? 0.0
                if totalCoins > 0 {
                    if totalCoins < amountWithCoin{
                        Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Insufficient balance to pay with G-Coins".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: self)
                    }else{
                        createOrderResalProduct()
                        /*self.dismissVC {
                            let vc = StoryboardScene.Coins.redeemCodeVC.instantiate()
                            vc.modalPresentationStyle = .overFullScreen
                            ez.topMostVC?.present(vc, animated: true)
                        }*/
                    }
                } else {
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, type: .info)
                }
                
            }
            
            //Confirm Click
        case 1:
            self.dismiss(animated: true) //Cancel Click
        default:
            break
        }
    }
    
    @IBAction func coinsClick(_ sender: UIButton) {
        
    }
    
    @IBAction func clickTermsAndHowUse(_ sender: UIButton) {
        let vc = StoryboardScene.Coins.redeemTermsOfUseVC.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.termsOfUsed = termsOfUsed
        vc.howToUsed = howToUsed
        ez.topMostVC?.present(vc, animated: true)
    }
}

// MARK: - Custom Methods
extension RedeemProductDetailVC {
    func registerXib() {
        
        tableViewProductPriceDetail?.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.viewBottom.roundCorners([.topLeft,.topRight], radius: 17)
        }
    }
    
    func handleLocalization() {
        lblTitle.text = "Redeem".localized
        lblChooseCard.text = "Choose Card value".localized
        btnConfirm.setTitle("Confirm".localized, for: .normal)
        btnCancel.setTitle("buttonTitle.cancel".localized, for: .normal)
        lblClickHereTxt.text = "Click here to view".localized
        lblAndText.text = "&And".localized
        btnTermsOfUse.setTitle("Terms of use".localized, for: .normal)
        btnHowtouse.setTitle("How to use".localized, for: .normal)
        if L102Language.isRTL{
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblDescription.textAlignment = .right
            lblProductTitle.textAlignment = .right
            lblChooseCard.textAlignment = .right
            lblClickHereTxt.textAlignment = .right
            btnTermsOfUse.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.right
            btnHowtouse.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.right
        }
        
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let numberValue = formatPoints(num: coinsValue ?? 0)
        
        let sepearteValue = coinsValue?.delimiter
        lblCoinValue.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")" //"\(sepearteValue ?? "0")"
    }
    
    func updateUI(model:ResalProductDataModel){
        lblProductTitle.text = model.title
        lblDescription.text = model.description
        imgViewProduct.loadImageWithUrl(with: URL(string: model.photo ?? ""))
        arrResalProductData = model
        
        
        if let currencyMapping = UserSingleton.shared.menuModal?.currencyToCoin {
            for i in 0..<(arrResalProductData?.variants?.count ?? 0) {
            
                if let countryCode = arrResalProductData?.variants?[i].country?.code{
                    if (currencyMapping[countryCode] != nil){
                        if let coins = currencyMapping[arrResalProductData?.variants?[i].country?.code ?? "SA"] {
                            arrResalProductData?.variants?[i].country?.coins = coins
                            arrResalProductData?.variants?[i].country?.currencyNotFound = false
                        }
                    }else{
                        arrResalProductData?.variants?[i].country?.coins = 1000
                        arrResalProductData?.variants?[i].country?.currencyNotFound = true
                    }
                }
            }
        }
        
        let sections = extractSections(from: arrResalProductData?.description ?? "")
        
        // Output results

        if let termsOfUse = sections.termsOfUse {
            print("Terms of Use:\n\(termsOfUse)")
            termsOfUsed = "\(termsOfUse)"
            btnTermsOfUse.isHidden = false
        } else {
            print("Terms of Use section is missing.")
            btnTermsOfUse.isHidden = true
            lblAndText.isHidden = true
            stackViewTerms.spacing = 0
        }
        
        if let howToUse = sections.howToUse {
            print("How to use:\n\(howToUse)\n")
            howToUsed = "\(howToUse)"
            btnHowtouse.isHidden = false
        } else {
            print("How to use section is missing.\n")
            btnHowtouse.isHidden = true
            lblAndText.isHidden = true
            stackViewTerms.spacing = 0
        }
        
        if termsOfUsed == "" && howToUsed == ""{
            lblClickHereTxt.isHidden = true
            stackViewTerms.isHidden = true
            viewBottomHeightConstraint.constant = 190
        }else{
            lblClickHereTxt.isHidden = false
            stackViewTerms.isHidden = false
        }
        
        
        
        tableViewProductPriceDetail.reloadData()
    }
    
    func extractSections(from string: String) -> (howToUse: String?, termsOfUse: String?) {
        // Check if "How to use" exists in the string
        
        if L102Language.isRTL {
            extractedHowToUsed = "طريقة الاستخدام:"
            extracteTermofUsed = "شروط الاستخدام:"
        }else{
            extractedHowToUsed = "How to use:"
            extracteTermofUsed = "Terms of Use:"
        }
        
        let howToUseSection = string.range(of: extractedHowToUsed, options: .caseInsensitive)
        
        var howToUseText: String? = nil
        if let range = howToUseSection {
            let howToUseSubstring = string[range.upperBound...]
            if let termsRange = howToUseSubstring.range(of: extracteTermofUsed, options: .caseInsensitive) {
                howToUseText = String(howToUseSubstring[..<termsRange.lowerBound]).trimmingCharacters(in: .whitespacesAndNewlines)
            } else {
                howToUseText = String(howToUseSubstring).trimmingCharacters(in: .whitespacesAndNewlines)
            }
        }
        
        // Check if "Terms of Use" exists in the string
        let termsOfUseSection = string.range(of: extracteTermofUsed, options: .caseInsensitive)
        
        var termsOfUseText: String? = nil
        if let range = termsOfUseSection {
            let termsSubstring = string[range.upperBound...]
            termsOfUseText = String(termsSubstring).trimmingCharacters(in: .whitespacesAndNewlines)
        }
        
        return (howToUse: howToUseText, termsOfUse: termsOfUseText)
    }
    
   

}

// MARK: - Tableview Delegates and Datasource
extension RedeemProductDetailVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrResalProductData?.variants?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? ChooseRedeemCardTVCell else {return UITableViewCell()}
        //cell.objectEarnCoin = arrayDescription?[indexPath.row]
        cell.model = arrResalProductData
        cell.variantModel = arrResalProductData?.variants?[indexPath.item]
        if arrResalProductData?.variants?[indexPath.item].stock?.quantity ?? 0 > 0 &&  arrResalProductData?.variants?[indexPath.item].country?.currencyNotFound == false{
            cell.viewAlpha.isHidden = true
        }else{
            cell.viewAlpha.isHidden = false
        }
        if selectedIndex == indexPath.item{
            cell.imgViewCard.image = UIImage(named: "card_selected_bg")
            cell.imgViewRadio.image = UIImage(named: "RedeemRadioSelected")
        }else{
            cell.imgViewCard.image = UIImage(named: "card_not_selected_bg")
            cell.imgViewRadio.image = UIImage(named: "RedeemRadioUnselected")
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if arrResalProductData?.variants?[indexPath.item].stock?.quantity ?? 0 > 0 &&  arrResalProductData?.variants?[indexPath.item].country?.currencyNotFound == false{
            selectedIndex = indexPath.item
            let coinPrcee = (arrResalProductData?.variants?[indexPath.item].price_with_vat ?? 0.0).getTwoDecimalValue() * Double(arrResalProductData?.variants?[indexPath.item].country?.coins ?? 1000)
            
            amountWithCoin = coinPrcee
            tableViewProductPriceDetail.reloadData()
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        74
    }
    
}

//MARK: Api Method
extension RedeemProductDetailVC{
    func getResalSingleProduct(){
        DispatchQueue.main.async {
            GIFLoader.shared.showGIFLoaderXib()
        }
        let headers: HTTPHeaders = [
            "Authorization": HelperNames.resalDevelopmentKey.get(),
            "Accept": "application/json"
        ]
        let language = L102Language.isRTL ? "ar" : "en"
        let param = ["locale":language]
        let url = APIConstants.basePath.resalPath() + APIConstants.eGiftproducts + selectedProductID
       
        AF.request(url, method: .get, parameters: param, encoding: URLEncoding.default, headers: headers).responseJSON { [self] (response) in
            GIFLoader.shared.hideGIFLoaderXib()
            if let url = response.request?.url {
                  print("Request URL: \(url)")
              }

            
            if response.response?.statusCode == 502 {
              //  failure("jsonFormatFailure".localized)
                return // Handle Json
            }
            
            switch response.result {
            case .success(let data):
                
              //  let data1 = data as? AnyObject
             let data1 = Mapper<ResalProductDataModel>().map(JSONObject: data)
                
                let json = JSON(data)
                
                print("Json response : \(response.request?.url ?? URL(fileURLWithPath: ""))" , json)
                
                guard let resalProductData = data1 else {
                    return
                    
                }
                updateUI(model: resalProductData)
             //   print(resalProductData.photo)

                break
            case .failure(let error):
                print(error.localizedDescription)
                var str = error.localizedDescription
                if error._code == -999 {//cancelled
                    str = "cancelled"
                } else if error._code == -1004 || error._code == -1005 || error._code == -1001 || error._code == 53 {//tcp connection failed
                    str = "connectionFailed"
                }
                
               // failure(str)
            }
        }
    }
    
    func createOrderResalProduct(){
        DispatchQueue.main.async {
            GIFLoader.shared.showGIFLoaderXib()
        }
        let headers: HTTPHeaders = [
            "Authorization": HelperNames.resalDevelopmentKey.get(),
            "Accept": "application/json"
        ]
        
        let giftId = arrResalProductData?.variants?[selectedIndex].id
        
        var giftProductArr = [Any]()
        
        var dict = [String : Any]()
        dict["id"]  = giftId
        dict["quantity"] = 1
        giftProductArr.append(dict)
        
        
        let name = UserSingleton.shared.loggedInUser?.data?.userName
        
       // let uniqueRandomNumber = Int.random(in: 100000..<999999)
        
        let uniqueRandomNumber  = Date().millisecondsSince1970
        
        let uniqueID = (UserSingleton.shared.loggedInUser?.data?._id ?? "") + "_\(uniqueRandomNumber)"
        
        let language = L102Language.isRTL ? "ar" : "en"
        
        
      //  let jsonData = self.convertArrayOfImageIntoJson(array: giftProductArr)
        
        
//        let param = ["locale":language,
//                     "receiver_name":name as Any,
//                     "sender_name":"Grintafy",
//                     "gift_product_variants":jsonData,
//                     "reference_id":uniqueID] as [String : Any]
        
        
        
            /*let parameters: [String: Any] = [
            "locale" : language,
            "receiver_name" : name ?? "",
            "sender_name" : "Grintafy",
            "reference_id" : uniqueID,
            "gift_product_variants": [
                [
                    "id" : giftId,
                    "quantity": 1,
                ]
            ]
        ]*/
        
        let parameters: [String: Any] = [
            "receiver_name" : name ?? "",
            "sender_name" : "Grintafy",
            "reference_id" : uniqueID,
            "gift_product_variants": [
                [
                    "id" : giftId,
                    "quantity": 1,
                ]
            ]
        ]
        
        
//        let jsonString = """
//        {
//            "name": "John Doe",
//            "email": "john.doe@example.com"
//        }
//        """
        
        let bodyString = encodeParametersForBody(parameters)
        
        var queryItems:[URLQueryItem] = []
        queryItems.append(URLQueryItem.init(name: "locale", value: language))
        //let url = APIConstants.basePath.resalPath() + APIConstants.createResalOrder
        var url = URLComponents(string:APIConstants.basePath.resalPath() + APIConstants.createResalOrder)
        url?.queryItems = queryItems
        let jsonData = try? JSONSerialization.data(withJSONObject: parameters)
        
        //        _ = serverDomain //+ "/" + parametersString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
       // var request = URLRequest(url: URL(string: url)!)
        var request = URLRequest(url: URL.init(string: ^url?.string)!)
        request.httpMethod = "POST"
        request.httpBody = jsonData//parameters.percentEncoded()
       // request.httpBody = bodyString.data(using: .utf8)  // Set the body as URL-encoded string
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        request.setValue(HelperNames.resalDevelopmentKey.get(), forHTTPHeaderField: "Authorization")
     //   request.setValue(tokenString, forHTTPHeaderField: "x-firebase-appcheck")

        URLSession.shared.dataTask(with: request as URLRequest) { [self] (data, response, error) in
            
            if error != nil {
                DispatchQueue.main.async {
                    GIFLoader.shared.hideGIFLoaderXib()
                    return
                }
            }
            
            if let data = data, let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                
                debugPrint(JSON(json))
                let message = json["message"] as? String
                if message == "Order created successfully."{
                    let order = json["order"] as? [String:Any]
                    let egiftLineItems = order?["egift_line_items"] as? NSArray
                    let reference_id = order?["reference_id"] as? String
                    let dataEgift = egiftLineItems?[0] as? [String:Any]
                    let redemption_id = dataEgift?["redemption_id"] as? String
                    let code = dataEgift?["code"] as? String
                    let pin = dataEgift?["pin"] as? String
                    let barcode = dataEgift?["barcode"] as? Bool
                    let expire_on = dataEgift?["expire_on"] as? String
                    
                    //                    print(redemption_id)
//                    print(code)
                    
                 //   let coinPrcee = (arrResalProductData?.variants?[selectedIndex].price_with_vat ?? 0.0) * 1000
                    let coinPricee = amountWithCoin.toInt
                    getCreateOrderApi(name: code ?? nil, pin: pin ?? nil, barcode: barcode ?? nil, type: arrResalProductData?.title ?? nil, value: arrResalProductData?.variants?[selectedIndex].value ?? nil, expire: expire_on ?? nil, referenceId: reference_id ?? nil, coins: coinPricee)
                    
                   // apiResalLogs(parameters: parameters, response: json)
                    
                    
                    apiResalLogs(
                        parameters: parameters,
                        response: json,
                        urlPath: APIConstants.basePath.resalPath() + APIConstants.createResalOrder
                    )
                    
                /*    DispatchQueue.main.async {
                        self.dismissVC {
                            let vc = StoryboardScene.Coins.redeemCodeVC.instantiate()
                            vc.modalPresentationStyle = .overFullScreen
                            vc.code = code
                            ez.topMostVC?.present(vc, animated: true)
                        }
                    }*/
                  
                }else{
                    DispatchQueue.main.async {
                        GIFLoader.shared.hideGIFLoaderXib()
                    }
                    
                    let error = json["error"] as? [String:Any]
                    let message = error?["message"] as? String
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^message, type: .info)
                }
            } else {
                //   completion(nil,nil)
            }
        }.resume()

     /*   Alamofire.request(url, method: .post, parameters: parameters, encoding: URLEncoding.default, headers: headers).responseJSON { [self] (response) in
            GIFLoader.shared.hideGIFLoaderXib()
            if let url = response.request?.url {
                  print("Request URL: \(url)")
              }

            
            if response.response?.statusCode == 502 {
              //  failure("jsonFormatFailure".localized)
                return // Handle Json
            }
            
            switch response.result {
            case .success(let data):
                
              //  let data1 = data as? AnyObject
             let data1 = Mapper<ResalProductDataModel>().map(JSONObject: data)
                
                let json = JSON(data)
                
                print("Json response : \(response.request?.url ?? URL(fileURLWithPath: ""))" , json)
                
                guard let resalProductData = data1 else {
                    return
                    
                }
            //    updateUI(model: resalProductData)
             //   print(resalProductData.photo)

                break
            case .failure(let error):
                print(error.localizedDescription)
                var str = error.localizedDescription
                if error._code == -999 {//cancelled
                    str = "cancelled"
                } else if error._code == -1004 || error._code == -1005 || error._code == -1001 || error._code == 53 {//tcp connection failed
                    str = "connectionFailed"
                }
                
               // failure(str)
            }
        }*/
    }
    
    func getCreateOrderApi(name:String?,pin:String?,barcode:Bool?,type:String?,value:String?,expire:String?,referenceId:String?,coins:Int?) {
        APIManager.shared.request(with: HomeEndPoint.redeemCode(name: name, pin: pin, barcode: barcode, type: type, value: value, expire: expire, referenceId: referenceId, coins: coins), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
            case .success(let responseValue):
                GIFLoader.shared.hideGIFLoaderXib()
//                if let data =  responseValue as? FeedMainRoot {
//                    
//                }
                    DispatchQueue.main.async {
                        self?.dismissVC {
                            let vc = StoryboardScene.Coins.redeemCodeVC.instantiate()
                            vc.modalPresentationStyle = .overFullScreen
                            vc.code = name
                            ez.topMostVC?.present(vc, animated: true)
                        }
                    }
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
        
    }
    
    func apiResalLogs(parameters: [String: Any], response: [String: Any], urlPath: String) {
        
        AppCheck.appCheck().token(forcingRefresh: false) { token, error in
            // 1. Get Firebase App Check token
            let tokenString = token?.token
            
            // 2. Prepare the payload
            var parametersNew: [String: Any?] = [:]
            parametersNew["url"] = urlPath  // ✅ Backend expects this field
            parametersNew["body"] = parameters
            parametersNew["method"] = "POST"
            parametersNew["response"] = response
            
            // 3. Convert to JSON
            guard let jsonData = try? JSONSerialization.data(withJSONObject: parametersNew, options: .prettyPrinted) else {
                print("❌ Failed to serialize JSON payload")
                return
            }
            
            // Optional: Print request payload for debugging
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print("📦 Request Payload:\n\(jsonString)")
            }

            // 4. Prepare the request
            guard let url = URL(string: APIConstants.basePath.resalLog() + APIConstants.resalApiLogs) else {
                print("❌ Invalid URL")
                return
            }
            
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.httpBody = jsonData
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            
            let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
            request.setValue("bearer \(accessToken)", forHTTPHeaderField: "Authorization")
            request.setValue(tokenString, forHTTPHeaderField: "x-firebase-appcheck")
            
            // 5. Send the request
            URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    print("❌ Request failed: \(error.localizedDescription)")
                    return
                }
                
                guard let data = data else {
                    print("❌ No data received")
                    return
                }
                
                // 6. Parse JSON response
                do {
                    if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                        print("✅ Server Response:\n\(json)")
                    } else {
                        print("⚠️ Response is not a valid JSON object")
                    }
                } catch {
                    print("❌ Failed to parse response: \(error.localizedDescription)")
                }
            }.resume()
        }
    }

    
    func encodeParametersForBody(_ parameters: [String: Any]) -> String {
        var bodyString = ""
        
        for (key, value) in parameters {
            if let valueString = value as? String {
                let encodedKey = key.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? key
                let encodedValue = valueString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? valueString
                bodyString += "\(encodedKey)=\(encodedValue)&"
            }
        }
        
        return String(bodyString.dropLast())  // Remove the trailing '&'
    }
    
    func convertArrayOfImageIntoJson(array: [Any]?) -> Any? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            //            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
}
