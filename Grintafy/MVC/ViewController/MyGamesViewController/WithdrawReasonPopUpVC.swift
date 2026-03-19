//
//  WithdrawReasonPopUpVC.swift
//  Grintafy
//
//  Created by admin on 20/08/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class WithdrawReasonPopUpVC: UIViewController, UITextViewDelegate  {
    
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var stackViewMain: UIStackView!
    @IBOutlet weak var selectReasonTV: UITableView!
    @IBOutlet weak var viewTopBar: UIView!
    @IBOutlet weak var reasonTextView: UITextView!
    @IBOutlet weak var reasonTextViewHeightConstraint: NSLayoutConstraint! //48
    
    @IBOutlet weak var viewReason: UIView!
    @IBOutlet weak var viewReasonText: UIView!
    
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var btnCancel: UIButton!
    
    @IBOutlet weak var lblWithdrawalReasonTxt: UILabel!
    
    let maxTextViewHeight: CGFloat = 250  // max allowed height
    let minTextViewHeight: CGFloat = 48
    var selectedIndexPath: IndexPath?
    var selectIndex = 75878
    let reasonListArr = ["Game fee is expensive".localized,"Field is too far away".localized,"Game time doesn’t suit me".localized,"I changed my mind".localized,"Other".localized]
    var clouserWithdraw :((String)->())?
    var isForWithdraw = false
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        stackViewMain?.addTapGesture { [weak self] (gesture) in
//            self?.dismiss(animated: true)
//        }
        registerCell()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {[self] in
            viewTopBar.roundCorners([.topLeft,.topRight], radius: 16)
            
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {[self] in
            viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        }
        
        reasonTextView.delegate = self
        reasonTextView.isScrollEnabled = false   // important for auto grow
        btnSubmit.backgroundColor = UIColor(hexString: "42C55A")
      
        btnSubmit?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 18)
        btnCancel?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 18)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if self.view.frame.origin.y == 0 {
            if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                self.view.frame.origin.y -= keyboardSize.height / 2 // Or fixed value
            }
        }
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }
    
    func registerCell(){
        selectReasonTV.register(UINib(nibName: "SelectReasonTVCell", bundle: nil), forCellReuseIdentifier: "SelectReasonTVCell")
        selectReasonTV.dataSource = self
        selectReasonTV.delegate = self
        lblWithdrawalReasonTxt?.text = "Withdrawal Reasons:".localized
    }
    
    func textViewDidChange(_ textView: UITextView) {
        let size = CGSize(width: textView.frame.width, height: .infinity)
        let estimatedSize = textView.sizeThatFits(size)
        
        // Clamp height between min & max
        let newHeight = min(max(estimatedSize.height, minTextViewHeight), maxTextViewHeight)
        reasonTextViewHeightConstraint.constant = newHeight
        
        // Enable scroll only if hitting max
        reasonTextView.isScrollEnabled = estimatedSize.height > maxTextViewHeight
        
        UIView.animate(withDuration: 0.2) {
            self.view.layoutIfNeeded()
        }
    }
    
    @IBAction func saveClicked(_ sender: UIButton) {
//        if isForWithdraw == false{
//            clouserWithdraw?("")
//            self.presentingViewController?.presentingViewController?.dismiss(animated: true, completion: nil)
//            return
//        }
        
        if selectIndex == 4{
            let remark = reasonTextView.text.trimmed()
            guard !remark.isEmpty  else {
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please enter remark.".localized, type: .info)
                return
            }
            clouserWithdraw?(remark)
        }else{
            if selectIndex != 75878{
                let remark1 = reasonListArr[selectIndex]
                clouserWithdraw?(remark1)
            }else{
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select any remark".localized, type: .info)
                return
            }
        }
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.presentingViewController?.presentingViewController?.dismiss(animated: true, completion: nil)

//        self.dismiss(animated: true)
//        self.dismiss(animated: true)
        //delegate?.rejectInvitation(gameId: gameId, indexPath: indexPath, type: type, remark: remark, senderId: senderId)
    }
    
    @IBAction func cancelClicked(_ sender: UIButton) {
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.presentingViewController?.presentingViewController?.dismiss(animated: true, completion: nil)

     //   self.dismiss(animated: true)
    }
    
    @IBAction func closeClicked(_ sender: UIButton) {
        viewBg?.backgroundColor = UIColor.black.withAlphaComponent(0)
        self.presentingViewController?.presentingViewController?.dismiss(animated: true, completion: nil)

       // self.dismiss(animated: true)
    }
}

// MARK: - Table View Methods
extension WithdrawReasonPopUpVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return reasonListArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if let cell = tableView.dequeueReusableCell(withIdentifier: "SelectReasonTVCell", for: indexPath) as? SelectReasonTVCell{
            cell.selectionStyle = .none
            cell.lblReason.text = reasonListArr[indexPath.row]
            if indexPath == selectedIndexPath {
                cell.checkBoxImg.image = UIImage(named: "checkbox_selected")
            } else {
                cell.checkBoxImg.image = UIImage(named: "CheckboxAttendence")
            }
            return cell
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectIndex = indexPath.row
        
        if selectIndex == 4 {
            viewReason.isHidden = false
            viewReasonText.isHidden = false
        }else{
            viewReason.isHidden = true
            viewReasonText.isHidden = true
        }
        
        let previousIndexPath = selectedIndexPath
        selectedIndexPath = indexPath
        
        var indexPathsToReload = [indexPath]
        if let previous = previousIndexPath {
            indexPathsToReload.append(previous)
        }
//        btnSubmit.backgroundColor = UIColor(hexString: "42C55A")
        tableView.reloadRows(at: indexPathsToReload, with: .none)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
 
}
