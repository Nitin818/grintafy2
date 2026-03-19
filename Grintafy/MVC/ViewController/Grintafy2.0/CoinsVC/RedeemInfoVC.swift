//
//  RedeemInfoVC.swift
//  Grintafy
//
//  Created by admin on 25/11/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class RedeemInfoVC: UIViewController {
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var tblViewRedeemInfo: UITableView!
    
    var cellIdentifier = "RedeemInfoTVCell"
    var pageNo:Int = 1
    var redeemInfoArr = [CodeListDataModel]()
    var pagination = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerXib()
        handleLocalization()
        apiCodeHistory()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.popVC()
    }
    
}

// MARK: - Custom Methods
extension RedeemInfoVC {
    func registerXib() {
        tblViewRedeemInfo?.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tblViewRedeemInfo?.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.redeemInfoArr.removeAll()
            self?.apiCodeHistory(isLoader: false)
        }
    }
    
    func handleLocalization() {
        lblTitle.text = "Code".localized
        if L102Language.isRTL{
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func reloadData() {
        tblViewRedeemInfo?.reloadData()
    }
}

// MARK: - Tableview Delegates and Datasource
extension RedeemInfoVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return redeemInfoArr.count 
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? RedeemInfoTVCell else {return UITableViewCell()}
        if redeemInfoArr.count > 0{
            cell.codeListData = redeemInfoArr[indexPath.row]
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       // 152
        if redeemInfoArr[indexPath.row].pin == nil || redeemInfoArr[indexPath.row].pin == ""{
            return 152
        }else{
            return 214
        }
    }
    
}

extension RedeemInfoVC{
    func apiCodeHistory(isLoader:Bool=true) {
        APIManager.shared.request(with: HomeEndPoint.getCodes(pageNo: pageNo), completion: {[weak self] (response) in
            self?.handleCodeHistory(response: response)
            
        }, loader: isLoader)
    }
    
    func handleCodeHistory(response: Response) {
        switch response {
        case .success(let responseValue):
            tblViewRedeemInfo.es.stopPullToRefresh()
            guard let responseObj = responseValue as? CodeDataModel else {
                return
            }
            print(responseObj)
            if responseObj.data?.list?.count ?? 0 > 0 {
                if let list = responseObj.data?.list{
                    if pageNo == 1{
                        redeemInfoArr = list
                    }else{
                        redeemInfoArr = redeemInfoArr + list
                    }
                    
                    tblViewRedeemInfo.reloadData()
                    
                    if responseObj.data?.list?.isEmpty == true{
                        tblViewRedeemInfo.switchRefreshFooter(to: .noMoreData)
                    }else{
                        tblViewRedeemInfo.switchRefreshFooter(to: .normal)
                    }
                    
                    if responseObj.data?.list?.isEmpty == false{
                        let footerRefreshView = Utility.GetRefreshFooterView()
                        tblViewRedeemInfo.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                            self?.pageNo += 1
                            self?.pagination = true
                         
                                self?.apiCodeHistory(isLoader: false)
                           
                        }
                    }
                    
                    
                }
            }else{
                if responseObj.data?.list?.isEmpty == true{
                    tblViewRedeemInfo.switchRefreshFooter(to: .noMoreData)
                }else{
                    tblViewRedeemInfo.switchRefreshFooter(to: .normal)
                }
            }

            
            
        case.failure(let str, let msg):
            tblViewRedeemInfo.es.stopPullToRefresh()
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}
