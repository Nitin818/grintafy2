//
//  InvitePlayerByGroupsVC.swift
//  Grintafy
//
//  Created by Apple on 16/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class InvitePlayerByGroupsVC: BaseViewController {

    var gameId: String?
    var gameLink: String!
    var pageNo: Int = 1
    lazy var items = [ChatGroup]()
    var countInvite:Int = 0
    
    @IBOutlet weak var tblView: UITableView?
    @IBOutlet weak var lblHeaderTitle: UILabel?
    @IBOutlet weak var heightConstraintOfSendButton: NSLayoutConstraint?
    @IBOutlet weak var btnSave: UIButton?
    @IBOutlet weak var vwHeader: UIView!
    let disposeBag = DisposeBag()

    var numberOfGroupsSelected: Int = 0 {
        didSet {
            let title = numberOfGroupsSelected == 0 ? "sendToMyGroups".localized :
                ["sendToMyGroups".localized, "(\(numberOfGroupsSelected)", "\("selected".localized))".localized].joined(separator: " ")
            lblHeaderTitle?.text = title
        }
    }
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

            .disposed(by: self.disposeBag)
        }


    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        btnSave?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        apiGetListGroups()
        numberOfGroupsSelected = 0
        heightConstraintOfSendButton?.constant = 50 + UIScreen.main.safeAreaHeightBottom
        tblView?.tableFooterView = UIView()
        
        // Do any additional setup after loading the view.
    }
    
    //MARK: => API calls
    func apiGetListGroups() {
        let endPoint = GameEndPoint.myChatGroups(pageNo: pageNo)
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            switch response {
            case .success(let data):
                guard let objs = (data as? ChatGroupList)?.customGroups else { return }
                
                self?.countInvite = objs.count + (self?.countInvite ?? 0)
                
                if self?.pageNo == 1 {
                    self?.items = objs
                }
                else if objs.count > 0 {
                    objs.forEach({ (obj) in
                        self?.items.append(obj)
                    })
                }
                else {
                 //  self?.pageNo -= 1// Handle paging in case of no result
                }
                self?.tblView?.reloadData()
                
                if objs.isEmpty{
                    self?.tblView?.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.tblView?.switchRefreshFooter(to: .normal)
                }
                
                if !objs.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    guard let strongSelf = self else { return }
                    self?.tblView?.configRefreshFooter(with: footerRefreshView, container: strongSelf) { [weak self] in
                        if self?.countInvite == self?.items.count{
                            self?.tblView?.es.stopPullToRefresh()
                            self?.tblView?.switchRefreshFooter(to: .noMoreData)
                            return
                        }
                        self?.pageNo += 1
                        self?.apiGetListGroups()
                    }
                }
                
            case .failure(let msg, _):
                if ^self?.pageNo > 1 {// Handle paging in case of failure
                    self?.pageNo -= 1
                }
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
        }, loader: (pageNo == 1))
    }
    
    func apiSendInvite() {
        var ids = [String]()
        _ = items.reduce([String]()) { (value, obj) -> [String] in
            if obj.isSelected {
                ids.append(^obj._id)
            }
            return ids
        }
        let jsonArray = convertArrayIntoJson(array: ids)
        let endPoint = GameEndPoint.sendInviteToGroups(gameLink: gameLink, groupIds: jsonArray,gameId: gameId)
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            switch response {
            case .success(_):
                Alerts.shared.show(alert: Alert.success.getLocalised(), message: "gameInviteSent".localized, type: .info)
                self?.popVC()
                
            case .failure(let msg, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
            }, loader: (pageNo == 1))
    }
    
    //MARK: => Action Methods
    @IBAction func btnSendInvite() {
        if numberOfGroupsSelected != 0 {
            apiSendInvite()
        }
        else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "selectGroup".localized, type: .info)
        }
    }
}

extension InvitePlayerByGroupsVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "InviteViaGroupCell") as? InviteViaGroupCell else {fatalError()}
        cell.groupDetail = items[indexPath.row]
        cell.selectionStyle = .none
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let item = items[indexPath.row]
        if item.disableChat == true{
            return
        }
        item.isSelected = !item.isSelected
        numberOfGroupsSelected = items.filter({$0.isSelected == true}).count
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.row == (items.count - 1) {
//            pageNo += 1
//            apiGetListGroups()
        }
    }
}
