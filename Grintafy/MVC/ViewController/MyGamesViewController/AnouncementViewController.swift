//
//  AnouncementViewController.swift
//  Grintafy
//
//  Created by OSX on 02/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol  AnouncementViewControllerDelegate {
    
    func updateBroadCastCount(count : Int?)
}


class AnouncementViewController: BaseViewController , AnnouncementTableViewCellDelegate  {
    
    @IBOutlet weak var btnRadioPendingForPayments: UIButton!
    @IBOutlet weak var btnRadioAll: UIButton!
    @IBOutlet weak var textFieldTitle: UITextField!
    @IBOutlet weak var textViewAnounceMsg: GrowingTextView!
    @IBOutlet weak var lblAnnouncementLabel: UILabel!
    
    @IBOutlet weak var tableViewAnounceMsg: UITableView!
    
    @IBOutlet weak var viewAnouncementView: UIView!
    @IBOutlet weak var lcHeightConstraintsAnounce: NSLayoutConstraint!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnPost: UIButton!
    @IBOutlet weak var viewBtnHeightConstraint: NSLayoutConstraint!
    //MARK:-Properties
    
    var anouncementDataSource : TableViewDataSource?
    var arrDataSource = [AnouncementListData]()
    
    var gameId : String?
    var isOwner = false
    var isPlayed = false
    var gameData:GameDetailModel?
    let disposeBag = DisposeBag()
    
    var delegate : AnouncementViewControllerDelegate?
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//        btnPost.setBackgroundColor(AppMode.isDarkMode ?   #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
        //            .bind({ $0.editProfileButtonTitleColor }, to: (lblAnnouncementLabel.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (textFieldTitle.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (textViewAnounceMsg.rx.textColor))
            .disposed(by: self.disposeBag)
        
    }
    
    //MARK: - ViewController Lifecycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
//        setUpTheme()
        
        // Do any additional setup after loading the view.
        initialSetUp()
    }
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    //MARK: - Method's
    func initialSetUp() {
        
        btnRadioPendingForPayments.superview?.isHidden = ^gameData?.data?.isStcPay == false
        
        if ^gameData?.data?.isStcPay && ^gameData?.data?.elite == true || ^gameData?.data?.tryOut == false{
            btnRadioPendingForPayments.superview?.isHidden = true
        }
        
        if ^gameData?.data?.isStcPay == false{
            viewBtnHeightConstraint.constant = 32
        }else{
            if ^gameData?.data?.isStcPay && ^gameData?.data?.elite == true || ^gameData?.data?.tryOut == false{
                viewBtnHeightConstraint.constant = 32
            }else{
                viewBtnHeightConstraint.constant = 64
            }
        }
        
        lblAnnouncementLabel.isHidden = true
        btnRadioAll.addTarget(self, action: #selector(self.didTapClickAll(sender:)), for: .touchUpInside)
        btnRadioPendingForPayments.addTarget(self, action: #selector(self.didTapClickPendingForPayments(sender:)), for: .touchUpInside)
        lcHeightConstraintsAnounce?.constant = isOwner ? 225 : 0
        viewAnouncementView.isHidden = (!isOwner || isPlayed)
        
        if isOwner {
//            viewAnouncementView.removeConstraint(lcHeightConstraintsAnounce)
        }
        
        self.apiAnouncementList()
        configureTableView ()
        
        textFieldTitle.placeholder = "Announcement title".localized
        textFieldTitle.placeHolderColor2 = AppMode.isDarkMode ? UIColor.lightGray : UIColor.lightGray
        textViewAnounceMsg.placeholderColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.lightGray
        textViewAnounceMsg.font = UIFont(name: "CircularStd-Book", size: 14)
        textFieldTitle.delegate = self
        
        textFieldTitle.addTarget(self, action:#selector(AnouncementViewController.textValueDidChange(_:)) , for: UIControl.Event.editingChanged)
        
        if L102Language.isRTL {
            self.textViewAnounceMsg.placeholder = "اكتب رسالتك هنا"
            self.textViewAnounceMsg.textAlignment = .right
            self.textFieldTitle.textAlignment = .right
        } else {
            
            self.textViewAnounceMsg.textAlignment = .left
            self.textFieldTitle.textAlignment = .left
            
        }
    }
    
    @objc func didTapClickAll(sender:UIButton){
        
        sender.isSelected = true
        btnRadioPendingForPayments.isSelected = false
        
    }
    
    @objc func didTapClickPendingForPayments(sender:UIButton){
        
        sender.isSelected = true
        btnRadioAll.isSelected = false
        
    }
    
    @objc func textValueDidChange(_ textField : UITextField) {
//        self.lblAnnouncementLabel.isHidden = self.textFieldTitle.text?.isEmpty == false
    }
    
    
    //MARK: - Configure TableView Cell
    func configureTableView () {
        
        tableViewAnounceMsg.tableFooterView = UIView.init()
        
        anouncementDataSource = TableViewDataSource.init(items: arrDataSource  , tableView: tableViewAnounceMsg, cellIdentifier: CellIdentifiers.AnnouncementTableViewCell.rawValue, configureCellBlock: { [weak self]
            
            (cell, item, indexpath) in
            
            let cell = cell as? AnnouncementTableViewCell
            cell?.delegate = self
            guard let indexPath = indexpath else {return}
            
            if let model = item as? AnouncementListData {
                cell?.configureCell(model : model , indexPath : indexPath , isOwner : self?.isOwner)
            }
            
        }, aRowSelectedListener: {(indexPath, cell) in
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableViewAnounceMsg.delegate   = anouncementDataSource
        tableViewAnounceMsg.dataSource = anouncementDataSource
    }
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (arrDataSource.count == 0) {
            
            let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
            emptyLabel.font = UIFont(name: HelperNames.fontName.get(), size: 14.0)
            emptyLabel.textColor = .darkGray
            
            emptyLabel.text = L102Language.isRTL ? "لا يوجد بيانات" : "No data Available".localized //"LabelTitle.noGames".localized
            
            emptyLabel.textAlignment = .center
            self.tableViewAnounceMsg.backgroundView = emptyLabel
            
            self.anouncementDataSource?.items = []
            self.tableViewAnounceMsg.reloadData()
            
        } else {
            self.tableViewAnounceMsg.backgroundView = nil
        }
    }
    
    //MARK: - Api's
    func apiAnouncementList() {
        
        APIManager.shared.request(with: GameEndPoint.getBroadcastList(gameId: gameId  , pageNo : nil)  , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let responses =  responseValue as? AnouncementListModel else {return}
                
                if let arr = responses.data {
                    
                    if arr.count == 0 {
                        self?.setTableViewBgView()
                    }
                    self?.arrDataSource = arr
                    self?.anouncementDataSource?.items = arr
                    self?.tableViewAnounceMsg.reloadData()
                    self?.delegate?.updateBroadCastCount(count: arr.count)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    func apiPostAnnouncement() {
        
        APIManager.shared.request(with: GameEndPoint.broadcastGame(gameId: gameId , title: textFieldTitle.text?.trim(), desc: textViewAnounceMsg.text.trim(), paymentPending: btnRadioPendingForPayments.isSelected)  , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let responses =  responseValue as? AnouncementListModel else {return}
                
                self?.textFieldTitle.text = ""
                self?.textViewAnounceMsg.text = ""
                
                self?.arrDataSource.insert(responses.dataWithoutArr!, at: 0)
                self?.anouncementDataSource?.items = self?.arrDataSource
                self?.setTableViewBgView()
                
                self?.tableViewAnounceMsg.reloadData()
                
                
                self?.delegate?.updateBroadCastCount(count: self?.arrDataSource.count)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    
    func apiDeleteBroadCast(indexPath : IndexPath? , model : AnouncementListData?) {
        
        APIManager.shared.request(with: GameEndPoint.deleteBroadcast(gameId: self.gameId , broadCastId : model?._id ), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_) :
                guard let indexPath = indexPath else {return}
                
                self?.arrDataSource.remove(at:indexPath.row)
                self?.anouncementDataSource?.items?.remove(at: indexPath.row)
                self?.setTableViewBgView()
                self?.tableViewAnounceMsg.reloadData()
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK: - Btn's Action Post
    @IBAction func actionPostAnnouncement(_ sender: Any) {
        
        if textFieldTitle.text?.trim() == "" || textViewAnounceMsg.text.trim() == "" {
            
            let  str = textFieldTitle.text?.trim() == "" ? L102Language.isRTL ?  "لابد من ادخال عنوان الرسالة" : "Announcement title can't be empty.".localized : L102Language.isRTL ? "لابد من ادخال نص الرسالة" : "Announcement can't be empty.".localized
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            
        } else {
            self.apiPostAnnouncement()
        }
    }
    
    //MARK: - AnnouncementTableview Delegate
    func deleteBroadCasts(indexPath : IndexPath? , model : AnouncementListData?) {
        
        UtilityFunctions.showActionSheetWithStringButtons(buttons: L102Language.isRTL ? ["حذف"] : ["Delete"]) {[weak self] (str) in
            
            self?.showDeleteBoradCastPopUp(indexPath : indexPath, model: model)
        }
    }
    
    func showDeleteBoradCastPopUp(indexPath : IndexPath? , model : AnouncementListData?) {
        
        UtilityFunctions.show(alert: Alert.alert.getLocalised() , message:L102Language.isRTL ? "متاكد من حذف الرسالة؟" : "Are you sure you want to delete this broadcast message?" , buttonText: "alertTitle.ok".localized) { [weak self] in
            
            self?.apiDeleteBroadCast(indexPath : indexPath, model : model)
        }
    }
    
}
