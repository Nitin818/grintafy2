//
//  CoinsExpiryDetailVC.swift
//  Grintafy
//
//  Created by admin on 24/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class CoinsExpiryDetailVC: UIViewController {

    @IBOutlet weak var expiryTV: UITableView!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var lblExpireCoins: UILabel!
    @IBOutlet weak var lblExpirationDate: UILabel!
    @IBOutlet weak var lblCoinsTxt: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var viewExpireDate: UIView!
    @IBOutlet weak var lblNoResult: UILabel!
    
    var selectedIndex = 675778
    var previousIndex = 757657
    var pageNo = 1
    var arrayCoinsExpiry: [CoinsModel]?
    var responseCount = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
        setUpUI()
    }
    
    func registerCell(){
        expiryTV.register(UINib(nibName: "ExpiryCoinsDetailsssTVCell", bundle: nil), forCellReuseIdentifier: "ExpiryCoinsDetailsssTVCell")

        expiryTV.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getExpiryCoinsApi(isLoader: false)
        }
        
        expiryTV.es.addInfiniteScrolling { [weak self] in
            if self?.arrayCoinsExpiry?.count == self?.responseCount{
                self?.expiryTV.es.stopLoadingMore()
                self?.expiryTV.es.base.footer?.noMoreData = true
                self?.expiryTV.es.base.footer?.isHidden = true
                return
            }
            self?.pageNo += 1
            self?.getExpiryCoinsApi(isLoader: false)
        }
        getExpiryCoinsApi()
    }
    
    func setUpUI(){
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL{
            btnBack?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        lblCoinsTxt?.text = "Coins".localized
        lblExpireCoins?.text = "Expire Coins".localized
        lblExpirationDate?.text = "Expiration Date".localized
        lblNoResult?.text = "No Results Found".localized
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if #available(iOS 13.0, *) {
            let tag = 3848245
            
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = .clear
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = .clear
                keyWindow?.addSubview(statusBarView)
                
            }
            
        }else{
            UIApplication.shared.statusBarStyle = .lightContent
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            statusBar.backgroundColor = .clear
        }
    }
 
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if #available(iOS 13.0, *) {
            
            let tag = 3848245
            let keyWindow = UIApplication.shared.connectedScenes
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows.first
            
            if let statusBar = keyWindow?.viewWithTag(tag) {
                statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
            } else {
                let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                let statusBarView = UIView(frame: height)
                statusBarView.tag = tag
                statusBarView.layer.zPosition = 999999
                statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                keyWindow?.addSubview(statusBarView)
            }

        }else{
            
            UIApplication.shared.statusBarStyle = .lightContent
                   let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
                   statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)  //UIColor.black
        }

    }

    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
    

}

// MARK: - Table View Methods
extension CoinsExpiryDetailVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayCoinsExpiry?.count ?? 0
       
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "ExpiryCoinsDetailsssTVCell", for: indexPath) as? ExpiryCoinsDetailsssTVCell{
            cell.selectionStyle = .none
          /*  if previousIndex == indexPath.row{
                cell.imgViewSelected.isHidden = true
            }else if selectedIndex == indexPath.row{
                cell.imgViewSelected.isHidden = false
            }else{
                cell.imgViewSelected.isHidden = true
            }*/
          
            if arrayCoinsExpiry?.count ?? 0 > 0{
                if indexPath.row == 0 {
                    cell.imgViewSelected.isHidden = false
                }else{
                    cell.imgViewSelected.isHidden = true
                }
                cell.coinsExpiryData = arrayCoinsExpiry?[indexPath.row]
            }
            return cell
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

       /* if indexPath.row != selectedIndex{
            if previousIndex != 757657{
                let indexpatha = IndexPath(row: previousIndex, section: 0)
                expiryTV.reloadRows(at: [indexpatha], with: .automatic)
            }
            selectedIndex = indexPath.row
            let indexpatha1 = IndexPath(row: selectedIndex, section: 0)
            expiryTV.reloadRows(at: [indexpatha1], with: .automatic)
            previousIndex = selectedIndex
        }*/
        

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
 
}


extension CoinsExpiryDetailVC{
        func getExpiryCoinsApi(isLoader:Bool=true) {
            APIManager.shared.request(with: ClubEndPoint.getCoinsExpiry(pageNo: pageNo), completion: { [weak self] (response) in
                guard let weakSelf = self else {return}
                switch response {
                case .success(let responseValue):
                    if let data =  responseValue as? CoinsHistoryDataModel {
                        if data.data?.coins?.count == 0 {
                            weakSelf.expiryTV.es.stopLoadingMore()
                            self?.expiryTV.isHidden = true
                            self?.viewNoData.isHidden = false
                            self?.viewExpireDate.isHidden = true
                            return
                        }
                        if weakSelf.pageNo == 1 {
                            self?.responseCount = data.data?.count ?? 0
                            weakSelf.arrayCoinsExpiry = data.data?.coins
                            weakSelf.expiryTV.reloadData()
                        } else {
                            data.data?.coins?.forEach({ detail in
                                weakSelf.arrayCoinsExpiry?.append(detail)
                            })
                            weakSelf.expiryTV.reloadData()
                        }
                       
                       // weakSelf.tableDataSource?.items = weakSelf.arrayCoinsExpiry
                    }
                    
                    
                    break
                case.failure(let str, _):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
                weakSelf.expiryTV.es.stopPullToRefresh()
                weakSelf.expiryTV.es.stopLoadingMore()
                
            }, loader: isLoader)
        }
}
