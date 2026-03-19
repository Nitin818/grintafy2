//
//  AttendenceNoShowVC.swift
//  Grintafy
//
//  Created by admin on 18/08/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

var changeNoShowLocal = false

class AttendenceNoShowVC: UIViewController {

    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var lblTotalPaymentTxt: UILabel!
    @IBOutlet weak var lblTotalAmount: UILabel!
    @IBOutlet weak var lblOnlineAmount: UILabel!
    @IBOutlet weak var lblPaidOnlineTxt: UILabel!
    @IBOutlet weak var lblCashAmount: UILabel!
    @IBOutlet weak var lblPashCashText: UILabel!
    @IBOutlet weak var lblRemainingAmount: UILabel!
    @IBOutlet weak var lblRemainingTxt: UILabel!
    @IBOutlet weak var lblJoinedCount: UILabel!
    
    @IBOutlet weak var btnBack: UIButton!
    
    @IBOutlet weak var redProgressView: UIView!
    @IBOutlet weak var greenProgressViewWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var greyViewWidthConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewNoShow: UIView!
    @IBOutlet weak var viewPaidCash: UIView!
    
    @IBOutlet weak var lblSelectNoShow: UILabel!
    @IBOutlet weak var lblSelectPaidCash: UILabel!
    
    @IBOutlet weak var btnPaidCash: UIButton!
    @IBOutlet weak var btnNoShow: UIButton!
    
    @IBOutlet weak var attendencePlayerTV: UITableView!
    @IBOutlet weak var btnMark: UIButton!
    @IBOutlet weak var viewBtnMarkHeightConstraint:NSLayoutConstraint! //88
    @IBOutlet weak var lblAttendTxt: UILabel!
    
    @IBOutlet weak var stackViewNoSHowPaidHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var playerTVTopConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var viewEmpty: UIView!
    
    var gameData : GameDetailData?
    var joinList = [PlayerIdData]()
    var selectionNoshowOrPaidCash = false
    var type = "NoShow"
    var timerSeconds = 352353
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
        attendenceApi()
    }

    func registerCell(){
        attendencePlayerTV.register(UINib(nibName: "AttendencePlayerTVCell", bundle: nil), forCellReuseIdentifier: "AttendencePlayerTVCell")
        lblHeader?.text = "Attendance".localized
        lblAttendTxt?.text = "Attend".localized
        lblSelectNoShow?.text = "Select No Show".localized
        lblSelectPaidCash?.text = "Select Paid Cash".localized
        btnMark?.setTitle("Mark As NoShow".localized, for: .normal)
        lblPaidOnlineTxt?.text = "Paid Online".localized
        lblPashCashText?.text = "Paid Cash".localized
        lblRemainingTxt?.text = "Remaining".localized
        lblTotalPaymentTxt?.text = "Total PaymentAttendence".localized
        if L102Language.isRTL{
            btnBack?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
    }
    
    //MARK: Update UI Method
    
    func updateUI(model:GameAttendencePriceData?){
        /*lblTotalAmount.text = "\(model?.totalAmount ?? 0) " + "SAR"
        lblOnlineAmount.text = "\(model?.onlineAmount ?? 0) " + "SAR"
        lblCashAmount.text = "\(model?.cashAmount ?? 0) " + "SAR"
        lblRemainingAmount.text = "\(model?.remainingAmount ?? 0) " + "SAR"*/
       // "CircularStd-Bold"
        let textFont = UIFont(name: "CircularStd-Book", size: 12) ?? UIFont.systemFont(ofSize: 12)
        
        let totalAmount = formatNumber(model?.totalAmount ?? 0)
        lblTotalAmount?.attributedText = NSAttributedString.withTextAndIcon(
          text: "\(totalAmount)",
          icon: "\u{e900}",
          textFont: textFont,
          iconSize: 12,
          textColor: .white,
          textLast: ""
        )
        
        let textFont1 = UIFont(name: "CircularStd-Book", size: 16) ?? UIFont.systemFont(ofSize: 12)
        
        let onlineAmount = formatNumber(model?.onlineAmount ?? 0)
        lblOnlineAmount?.attributedText = NSAttributedString.withTextAndIcon(
          text: "\(onlineAmount)",
          icon: "\u{e900}",
          textFont: textFont1,
          iconSize: 16,
          textColor: UIColor(hexString: "42C55A"),
          textLast: ""
        )
        
        let cashAmount = formatNumber(model?.cashAmount ?? 0)
        lblCashAmount?.attributedText = NSAttributedString.withTextAndIcon(
          text: "\(cashAmount)",
          icon: "\u{e900}",
          textFont: textFont1,
          iconSize: 16,
          textColor: UIColor(hexString: "BBBBBB"),
          textLast: ""
        )
        
        
        let remainingAmount = formatNumber(model?.remainingAmount ?? 0)
        lblRemainingAmount?.attributedText = NSAttributedString.withTextAndIcon(
          text: "\(remainingAmount)",
          icon: "\u{e900}",
          textFont: textFont1,
          iconSize: 16,
          textColor: UIColor(hexString: "E93434"),
          textLast: ""
        )
        
        
        lblJoinedCount.text = "\(model?.playerJoined ?? 0)/" + "\(model?.playersNeeded ?? 0)"
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
            updateProgress(greenValue: CGFloat(model?.onlineAmount ?? 0), greyValue: CGFloat(model?.cashAmount ?? 0), maxValue: CGFloat(model?.totalAmount ?? 0))
        }
    }
    
    //MARK: Update Progress Method
   /* func updateProgress(greenValue: CGFloat, greyValue: CGFloat, maxValue: CGFloat) {
        let totalWidth = redProgressView.bounds.width
        let scale = totalWidth / maxValue
        
        let greenWidth = greenValue * scale
        let greyWidth = greyValue * scale
        
        greenProgressViewWidthConstraint?.constant = greenWidth
        greyViewWidthConstraint?.constant = greyWidth
        
        // animate change if you want
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }*/
    
    func updateProgress(greenValue: CGFloat, greyValue: CGFloat, maxValue: CGFloat) {
        guard maxValue > 0 else {
            // Reset widths if maxValue is 0
            greenProgressViewWidthConstraint?.constant = 0
            greyViewWidthConstraint?.constant = 0
            return
        }
        
        let totalWidth = redProgressView.bounds.width
        let scale = totalWidth / maxValue
        
        let greenWidth = greenValue * scale
        let greyWidth = greyValue * scale
        
        // Ensure no NaN/negative values
        greenProgressViewWidthConstraint?.constant = max(0, greenWidth.isNaN ? 0 : greenWidth)
        greyViewWidthConstraint?.constant = max(0, greyWidth.isNaN ? 0 : greyWidth)
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    func formatNumber(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            // Whole number (like 2.0, 3.0)
            return String(format: "%.0f", value)
        } else {
            // Has decimal (like 0.1, 0.11)
            return String(value)
        }
    }
    
    //MARK: IBActions
    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    
    
    @IBAction func selectNoShowClick(_ sender: UIButton) {
       // btnNoShow.isSelected = !btnNoShow.isSelected
        
        sender.isSelected = !sender.isSelected
        print("click no show")
        btnMark?.backgroundColor = UIColor(hexString: "42C55A")
        btnMark?.isUserInteractionEnabled = true
        if sender.isSelected == true{
            viewPaidCash?.isHidden = true
            viewBtnMarkHeightConstraint.constant = 88
            btnMark.isHidden = false
            btnMark.setTitle("Mark As NoShow".localized, for: .normal)
            selectionNoshowOrPaidCash = true
            type = "NoShow"
        }else{
            viewPaidCash?.isHidden = false
            viewBtnMarkHeightConstraint.constant = 0
            btnMark.isHidden = true
            selectionNoshowOrPaidCash = false
            changeNoShowLocal = false
            for i in 0..<joinList.count {
                joinList[i].isSelectedNoShow = false
            }
            
            joinList = joinList.map { item in
                var newItem = item
                newItem.isSelectedNoShow = item.noShow ?? false
                return newItem
            }
        }
        UIView.performWithoutAnimation {
            self.attendencePlayerTV.reloadData()
        }
    }
    
    @IBAction func selectPaidCashClick(_ sender: UIButton) {
//        btnPaidCash.isSelected = !btnPaidCash.isSelected
        sender.isSelected = !sender.isSelected
        print("click paid cash")
        btnMark?.backgroundColor = UIColor(hexString: "B3B3B3")
        btnMark?.isUserInteractionEnabled = false
        if sender.isSelected == true{
            viewNoShow?.isHidden = true
            viewBtnMarkHeightConstraint.constant = 88
            btnMark.isHidden = false
            btnMark.setTitle("Mark As Pay Cash".localized, for: .normal)
            selectionNoshowOrPaidCash = true
            type = "PayCash"
        }else{
            if timerSeconds <= 0{
                viewNoShow?.isHidden = true
            }else{
                viewNoShow?.isHidden = false
            }
            viewBtnMarkHeightConstraint.constant = 0
            btnMark.isHidden = true
            selectionNoshowOrPaidCash = false
            for i in 0..<joinList.count {
                joinList[i].isSelected = false
            }
        }
        UIView.performWithoutAnimation {
            self.attendencePlayerTV.reloadData()
        }
    }
    
    @IBAction func markNoShowClicked(_ sender: UIButton) {
        
        if type == "NoShow"{
            
            let selectedIDs = joinList.filter { $0.isSelectedNoShow}.map { $0._id }
            print("Selected IDs: \(selectedIDs)")
            
            //  if !selectedIDs.isEmpty {
            // convert to JSON only if not empty
            if let jsonOfIds = convertArrayIntoJson(array: selectedIDs) as? String {
                print("JSON of IDs: \(jsonOfIds)")
                // ✅ go ahead with API call or next step
                    attendencePlayers(playerId: jsonOfIds, status: "noShow")
               
            }
            // }
        }else{
            let selectedIDs = joinList.filter { $0.isSelected ?? false }.map { $0._id }
            print("Selected IDs: \(selectedIDs)")
            if !selectedIDs.isEmpty {
                // convert to JSON only if not empty
                if let jsonOfIds = convertArrayIntoJson(array: selectedIDs) as? String {
                    print("JSON of IDs: \(jsonOfIds)")
                    // ✅ go ahead with API call or next step
                    attendencePlayers(playerId: jsonOfIds , status: "cashPaid")
                }
            }
        }
    }
    
    @IBAction func infoClicked(_ sender: UIButton) {
       // print("click info")
    }
    
//MARK: Attendence Api Method
    func attendenceApi(){
        APIManager.shared.request(with: GameEndPoint.attendance(gameId: gameData?._id) , completion: { [self] (response) in
            viewEmpty.isHidden = true
            switch response {
            case .success(let responseValue):
//                self.view.alpha = 1
                guard let response = responseValue  as? GameJoinedlistDetailModel else {return}
                
                let count = response.data?.joinees?.count
                print(count)
                print(response.data?.values?.totalAmount)
                
                timerSeconds = response.data?.timer ?? 0
                
                if response.data?.timer ?? 0 <= 0{
                    viewNoShow?.isHidden = true
                    viewPaidCash?.isHidden = true
                    stackViewNoSHowPaidHeightConstraint?.constant = 0
                    playerTVTopConstraint?.constant = 0
                }
                if let data = response.data?.joinees{
                    joinList = data
                    joinList = joinList.map { item in
                        var newItem = item
                        newItem.isSelectedNoShow = item.noShow ?? false
                        return newItem
                    }
                    UIView.performWithoutAnimation {
                        self.attendencePlayerTV.reloadData()
                    }
                }
                if let value = response.data?.values{
                    updateUI(model: value)
                }
              
            case.failure(let str, let msg):
                break
            }
        }, loader: true)
    }
    
    func attendencePlayers(playerId: String,status : String) {
        APIManager.shared.request(with: GameEndPoint.markPlayers(gameId: gameData?._id ?? "", playerIds: playerId, status: status), completion: { [weak self] (response) in
            
            self?.handleAttendencePlayersResponse(response: response)
            
        }, loader: true)
        
    }
    
    func handleAttendencePlayersResponse(response: Response) {
        
        switch response {
        case .success(_):
            
            self.popVC()

            break
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    
}

// MARK: - Table View Methods
extension AttendenceNoShowVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return joinList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if let cell = tableView.dequeueReusableCell(withIdentifier: "AttendencePlayerTVCell", for: indexPath) as? AttendencePlayerTVCell{
            cell.selectionStyle = .none
            cell.btnChat.tag = indexPath.row
            cell.btnCheckBox.tag = indexPath.row
            cell.btnNoShow.tag = indexPath.row
            cell.type = type
            if joinList.count > 0 {
                cell.joinData = joinList[indexPath.row]
                cell.onSelectTapped = { [weak self] in
                    guard let self = self else { return }
                    if type == "NoShow"{
                        self.joinList[indexPath.row].isSelectedNoShow =  !self.joinList[indexPath.row].isSelectedNoShow
                        changeNoShowLocal = true
                    }else{
                        changeNoShowLocal = false
                        self.joinList[indexPath.row].isSelected =  !self.joinList[indexPath.row].isSelected
                        
                        let selectedIDs = joinList.filter { $0.isSelected }.map { $0._id }
                        print("Selected IDs: \(selectedIDs)")
                        if !selectedIDs.isEmpty {
                            btnMark?.backgroundColor = UIColor(hexString: "42C55A")
                            btnMark?.isUserInteractionEnabled = true
                        }else{
                            btnMark?.backgroundColor = UIColor(hexString: "B3B3B3")
                            btnMark?.isUserInteractionEnabled = false
                        }
                    }
                    UIView.performWithoutAnimation {
                        self.attendencePlayerTV.reloadRows(at: [indexPath], with: .none)
                    }
                }
            }
            
            if selectionNoshowOrPaidCash == true{
                let paidStatus = joinList[indexPath.row].paymentStatus
                if paidStatus == PaymentStatus.notPaid{
                    if type == "NoShow"{
                        cell.btnCheckBox.isHidden = false
                        cell.btnChat.isHidden = true
                    }else{
                        if joinList[indexPath.row].noShow ?? false{
                            cell.btnCheckBox.isHidden = true
                            cell.btnChat.isHidden = false
                        }else{
                            cell.btnCheckBox.isHidden = false
                            cell.btnChat.isHidden = true
                        }
                    }
                }else if paidStatus == PaymentStatus.paid{
                    if type == "NoShow"{
                        cell.btnCheckBox.isHidden = false
                        cell.btnChat.isHidden = true
                    }else{
                        cell.btnCheckBox.isHidden = true
                        cell.btnChat.isHidden = false
                    }
                }else{
                    cell.btnCheckBox.isHidden = true
                    cell.btnChat.isHidden = false
                }
            }else{
                cell.btnCheckBox.isHidden = true
                cell.btnChat.isHidden = false
            }
            
            return cell
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
 
}
