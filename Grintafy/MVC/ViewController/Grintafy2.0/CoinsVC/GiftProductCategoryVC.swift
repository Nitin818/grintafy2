//
//  GiftProductCategoryVC.swift
//  Grintafy
//
//  Created by admin on 19/12/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GiftProductCategoryVC: UIViewController {

    @IBOutlet weak var btnBg: UIButton!
    @IBOutlet weak var lblCoins: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var productTV: UITableView!
    @IBOutlet weak var viewBottom: UIView!
    
    var cellIdentifier = "ChooseRedeemCardTVCell"
    var parentId = ""
    var pageNo = 1
    var arrGiftProductCategoryData = [GiftProductCategory]()
    var selectedIndex = -1
    var amountWithCoin:Double=0.0
    var termsOfUsed = ""
    var howToUsed = ""
    var extractedHowToUsed = ""
    var extracteTermofUsed = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {[self] in
            btnBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        }
        registerXib()
        getProductCategory()
    }
    
    func registerXib() {
        productTV?.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        productTV?.dataSource = self
        productTV?.delegate = self
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.viewBottom.roundCorners([.topLeft,.topRight], radius: 17)
        }
    }
    
    //MARK: SetupUI
    func setUpUi(model:GiftParentCategory?){
        lblCoins.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")" //"\(sepearteValue ?? "0")"
        lblTitle.text = model?.name
        
        
        termsOfUsed =  formatNumberedText(model?.terms ?? "")//model?.terms ?? ""
        howToUsed = formatNumberedText1(model?.howToRedeem ?? "")
    }
    
    func formatNumberedText(_ text: String) -> String {

        var result = text

        // 1️⃣ Normalize escaped newlines
        result = result.replacingOccurrences(of: "\\n", with: "\n")

        // 2️⃣ Add newline BEFORE numbered points (1- OR 1.)
        let insertPattern = #"(?<!^)(\s*)(\d+)[.-]\s*"#
        result = result.replacingOccurrences(
            of: insertPattern,
            with: "\n$2.  ",
            options: .regularExpression
        )

        // 3️⃣ Ensure correct numbering format everywhere
        result = result.replacingOccurrences(
            of: #"(\d+)[.-]\s*"#,
            with: "$1.  ",
            options: .regularExpression
        )

        // 4️⃣ Add ONE empty line between numbered items
        result = result.replacingOccurrences(
            of: #"(\d+\.\s{2}.*?)(\n)(?=\d+\.\s{2})"#,
            with: "$1\n\n",
            options: .regularExpression
        )

        // 5️⃣ Clean excessive newlines
        result = result.replacingOccurrences(
            of: #"\n{3,}"#,
            with: "\n\n",
            options: .regularExpression
        )

        return result.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    func formatNumberedText1(_ text: String) -> String {
        // Convert escaped newlines
        let normalized = text.replacingOccurrences(of: "\\n", with: "\n")

        // Replace "1-" → "1.  " (double space after dot)
        let pattern = #"(?m)^(\d+)-\s*"#
        let regex = try? NSRegularExpression(pattern: pattern)
        let range = NSRange(normalized.startIndex..., in: normalized)

        let formatted = regex?.stringByReplacingMatches(
            in: normalized,
            range: range,
            withTemplate: "$1.  "
        ) ?? normalized

        // Add empty line between steps
        return formatted.replacingOccurrences(of: "\n", with: "\n\n")
    }
    
   /* func formatNumberedTermsOfUseText(_ text: String) -> String {

        // Step 1: Normalize escaped newlines (if any)
        var result = text.replacingOccurrences(of: "\\n", with: "\n")

        // Step 2: Insert newline before every "number-"
        let pattern = #"(?<!^)(\d+)-"#
        let regex = try? NSRegularExpression(pattern: pattern)

        let range = NSRange(result.startIndex..., in: result)
        result = regex?.stringByReplacingMatches(
            in: result,
            range: range,
            withTemplate: "\n$1-"
        ) ?? result

        // Step 3: Convert "1-" → "1.  "
        result = result.replacingOccurrences(
            of: #"(\d+)-\s*"#,
            with: "$1.  ",
            options: .regularExpression
        )

        // Step 4: Add empty line between points
        result = result.replacingOccurrences(of: "\n", with: "\n\n")

        return result.trimmingCharacters(in: .whitespacesAndNewlines)
    }*/
    
    @IBAction func closeClicked(_ sender: UIButton) {
        btnBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.dismiss(animated: true)
    }
    
    @IBAction func coinClicked(_ sender: UIButton) {
        
    }
    
    @IBAction func howtouseClick(_ sender: UIButton) {
        let vc = StoryboardScene.Coins.redeemTermsOfUseVC.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.termsOfUsed = ""
        vc.howToUsed = howToUsed
        ez.topMostVC?.present(vc, animated: true)
    }
    
    @IBAction func termsOfUseClick(_ sender: UIButton) {
        let vc = StoryboardScene.Coins.redeemTermsOfUseVC.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        vc.termsOfUsed = termsOfUsed
        vc.howToUsed = ""
        ez.topMostVC?.present(vc, animated: true)
    }
    
    @IBAction func confirmAndCancelClick(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            //Confirm Click
            if selectedIndex != -1{
                let totalCoins = Double("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")") ?? 0.0
                if totalCoins > 0 {
                    if totalCoins < amountWithCoin{
                        Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "Insufficient balance to pay with G-Coins".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: self)
                    }else{
                        createOrderProduct()
                    }
                } else {
                    Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, type: .info)
                }
            }
            break
        case 1:
            self.dismiss(animated: true) //Cancel Click
        default:
            break
        }
    }
    
}

// MARK: - Tableview Delegates and Datasource
extension GiftProductCategoryVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrGiftProductCategoryData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? ChooseRedeemCardTVCell else {return UITableViewCell()}
        
        
        cell.productModel = arrGiftProductCategoryData[indexPath.row]
        
        if arrGiftProductCategoryData[indexPath.item].available == true{
            cell.viewAlpha.isHidden = true
        }else{
            cell.viewAlpha.isHidden = false
        }
        
        if UserSingleton.shared.isGrintafyPlus == false && arrGiftProductCategoryData[indexPath.row].premium == true{
            cell.imgViewCard.image = UIImage(named: "ic_bg_payment_methods_premiumProduct")
            cell.imgViewRadio.image = UIImage(named: "lockLikePremiumIcon")
            cell.stackViewGplus.isHidden = false
            if L102Language.isRTL{
                cell.stackViewWidthConstraint.constant = 110
            }else{
                cell.stackViewWidthConstraint.constant = 126
            }
        }else if selectedIndex == indexPath.item{
            cell.imgViewCard.image = UIImage(named: "card_selected_bg")
            cell.imgViewRadio.image = UIImage(named: "RedeemRadioSelected")
            cell.stackViewGplus.isHidden = true
            cell.stackViewWidthConstraint.constant = 0
        }else{
            cell.imgViewCard.image = UIImage(named: "card_not_selected_bg")
            cell.imgViewRadio.image = UIImage(named: "RedeemRadioUnselected")
            cell.stackViewGplus.isHidden = true
            cell.stackViewWidthConstraint.constant = 0
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if arrGiftProductCategoryData[indexPath.item].available == true{
//            let coinPrcee = (arrGiftProductCategoryData[indexPath.item].price?.vat ?? 0.0).getTwoDecimalValue() * Double(arrGiftProductCategoryData[indexPath.item].coins ?? 1000)
            
            if UserSingleton.shared.isGrintafyPlus == false && arrGiftProductCategoryData[indexPath.row].premium == true{
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.cashSubscribe
                ez.topMostVC?.present(vc, animated: false)
                return
            }
            
            amountWithCoin = Double(arrGiftProductCategoryData[indexPath.item].coins ?? 1000)
            
            let previousIndex = selectedIndex
               selectedIndex = indexPath.row

               var indexPathsToReload: [IndexPath] = []

               // reload previous selected row
               if previousIndex != -1 {
                   indexPathsToReload.append(IndexPath(row: previousIndex, section: indexPath.section))
               }

               // reload current selected row
               indexPathsToReload.append(indexPath)

               tableView.reloadRows(at: indexPathsToReload, with: .none)
            
           // productTV.reloadData()
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        74
    }
}

//MARK: Api Method
extension GiftProductCategoryVC{
    func getProductCategory(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getGiftProduct(pageNo: pageNo, parentId: parentId), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                guard let data = responseValue as? GiftCategoryModel, let list = data.data?.products else {
                    return
                }
                print(list.count)
                if self?.pageNo == 1{
                    self?.arrGiftProductCategoryData.removeAll()
                    self?.arrGiftProductCategoryData = list
                    self?.setUpUi(model: data.data?.parentCategory)
                }else{
                    self?.arrGiftProductCategoryData = (self?.arrGiftProductCategoryData ?? [GiftProductCategory]()) + list
                }
                self?.productTV.reloadData()
                
                if list.isEmpty{
                    self?.productTV.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.productTV.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    self?.productTV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                        self?.pageNo += 1
                        self?.getProductCategory(isLoader: false)
                    }
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
    
    func createOrderProduct(isLoader:Bool=true) {
        
        let productId = arrGiftProductCategoryData[selectedIndex].id
        APIManager.shared.request(with: ClubEndPoint.giftsOrderProduct(productId: productId), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                guard let data = responseValue as? GiftCategoryModel, let code = data.data?.code else {
                    return
                }
                
                guard
                    let nav = self?.presentingViewController as? UINavigationController,
                    let startVC = nav.viewControllers.first(where: { $0 is CoinDetailVc })
                else { return }

                self?.dismiss(animated: true) {

                    // 1️⃣ Pop to start controller
                    nav.popToViewController(startVC, animated: false)

                    // 2️⃣ Present RedeemCodeVC again
                    let vc = StoryboardScene.Coins.redeemCodeVC.instantiate()
                    vc.modalPresentationStyle = .overFullScreen
                    vc.code = code
                    vc.pinCode = data.data?.pin
                    DispatchQueue.main.async {
                        startVC.present(vc, animated: true)
                    }
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
}
