//
//  RedeemTermsOfUseVC.swift
//  Grintafy
//
//  Created by admin on 03/12/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class RedeemTermsOfUseVC: UIViewController {

    @IBOutlet weak var termsTV: UITableView!
    @IBOutlet weak var viewInnerTerms: UIView!
    @IBOutlet weak var viewMain: UIView!
    
    var cellIdentifier = "RedeemTermsTVCell"
    var termsOfUsed = ""
    var howToUsed = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerXib()
        viewMain.addTapGesture { [weak self]  _ in
            self?.dismiss(animated: true)
        }
    }
    
    @IBAction func crossClicked(_ sender: UIButton) {
        self.dismiss(animated: true)
    }

}

// MARK: - Custom Methods
extension RedeemTermsOfUseVC {
    func registerXib() {
        termsTV?.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.viewInnerTerms.roundCorners([.topLeft,.topRight], radius: 17)
        }
    }
    
}

// MARK: - Tableview Delegates and Datasource
extension RedeemTermsOfUseVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if termsOfUsed != ""  && howToUsed != ""{
            return 2
        }else{
            return 1
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? RedeemTermsTVCell else {return UITableViewCell()}
            
            if termsOfUsed != ""  && howToUsed != ""{
                cell.viewSeprrater.isHidden = false
            }else{
                cell.viewSeprrater.isHidden = true
            }
            
            if howToUsed == ""{
                cell.lblTerms.text = termsOfUsed
                cell.lblHeader.text = "Terms of use".localized + ":"
            }else{
                cell.lblTerms.text = howToUsed
                cell.lblHeader.text = "How to use".localized + ":"
            }
            cell.selectionStyle = .none
            return cell
        }else{
            guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? RedeemTermsTVCell else {return UITableViewCell()}
            cell.viewSeprrater.isHidden = true
            cell.lblTerms.text = termsOfUsed
            cell.lblHeader.text = "Terms of use".localized + ":"
            cell.selectionStyle = .none
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
}
