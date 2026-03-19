//
//  TopListViewController.swift
//  Grintafy
//
//  Created by Apple on 07/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift
import EZSwiftExtensions
import IBAnimatable

enum EliteType : String{
    case Motm = "motm"
    case Totw = "totw"
    case Totm = "totm"
    case Rate = "rate"
    case OrgRate = "orgRate"
    case GamePlayed = "gamePlayed"
}

struct selectedEliteType{
    static var type:EliteType = .Motm
    static var cityId:String?
    static var year:Int? = Date().year
    static var pageNo = 1
    
    static var allCityList = [LanguageHandlerString]()
    static var citySelected :LanguageHandlerString?
    static var indx = 0
}



class TopListViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, PlayerListTableViewCellDelegate {
    
    
    //MARK: - Outlets
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tfCityInputView: UITextField!
    @IBOutlet weak var lblCurrentCity: UILabel!
    
    
    @IBOutlet weak var emptyBottomView: UIStackView!
    @IBOutlet weak var emptyTopView: UIImageView!
    
    @IBOutlet weak var trailingCityPicker: NSLayoutConstraint!
    
    
    //MARK: - Properties
    var data :TopElite?
    var type :EliteType?
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    
    @IBOutlet weak var shadowView: AnimatableView!
    var playerDataList = [PlayerData]()
    var isFromDiscover:Bool = false
    
    //MARK: - View Life Cycle
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        if !isFromDiscover{
        selectedEliteType.citySelected = nil
        }
        
        
        self.intialSetUp()
    }
    
    deinit {
        print("Deinit ",self.className)
    }
    
    override  func viewWillAppear(_ animated: Bool) {
        //        self.tableView.isHidden = true
    }
    
    //MARK: - Header Refresh for Table View for footer
    func tableViewFooterRefresh() {
        
        let footer = tableView?.setUpFooterRefresh { [weak self] in
            
            if ^self?.playerDataList.count < ^self?.data?.count{
                selectedEliteType.pageNo += 1
                self?.getTopData(loader: true)
            }
            
            ez.dispatchDelay(0.8, closure: {
                self?.tableView?.endFooterRefreshing()})
            
            }.SetUp { (footer) in
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
                footer.setText("".localized, mode: .noMoreData)
                footer.tintColor = .white
        }
        footer?.refreshMode = .scroll
        footer?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //MARK: - View Setup
    func intialSetUp () {
        
        tableView.register(UINib.init(nibName: "EliteTopPlayerCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.EliteTopPlayerCell.rawValue)
        
        tableView.register(UINib.init(nibName: "TopListEliteTableViewCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.topListEliteTableViewCell.rawValue)
        
        NotificationCenter.default.addObserver(self, selector: #selector(updateResult), name: NSNotification.Name(rawValue:"updateEliteResults"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(updateResult), name: NSNotification.Name(rawValue:"citySelected"), object: nil)
        
        //                let gesture = UITapGestureRecognizer(target: self, action:  #selector(self.checkAction))
        //                self.view.addGestureRecognizer(gesture)
        
        IQKeyboardManager.shared.enableAutoToolbar = true
        IQKeyboardManager.shared.enable = true
        self.tableViewFooterRefresh()
        
        if L102Language.isRTL{
            trailingCityPicker.constant = ez.screenWidth - 80.0
        }
        else{
            trailingCityPicker.constant = 20.0
        }
        
        
    }
    
    @objc func updateResult(){
        
        self.getCities()
        
        //        if !selectedEliteType.allCityList.isEmpty{
        //            self.getTopData(loader: true)
        //        }
        //        else{
        //            self.getCities()
        //        }
    }
    
    
    @objc func checkAction(sender : UITapGestureRecognizer) {
        // Do what you want
        
        NotificationCenter.default.post(name: Notification.Name(rawValue: "hideCityPicker") , object: nil , userInfo: nil)
    }
    
    //MARK:- TableView Delegate And DataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.playerDataList.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let identifier = (indexPath.row == 0) ? CellIdentifiers.EliteTopPlayerCell.rawValue : CellIdentifiers.topListEliteTableViewCell.rawValue
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier, for: indexPath)
        
        if indexPath.row == 0{
            if let cell = cell as? EliteTopPlayerCell{
                cell.topPlayers = data?.topPlayers
                cell.delegate = self
            }
        }
        
        if indexPath.row == 1{
            
            if let cellFirst = cell as? TopListEliteTableViewCell{
                cellFirst.backgroundColor = .clear
                cellFirst.topItem = playerDataList[indexPath.row - 1]
                if L102Language.isRTL{
                    cellFirst.lblRankNo.text = ".\(indexPath.row + 3)"
                }
                else{
                    cellFirst.lblRankNo.text = "\(indexPath.row + 3)."
                }
            }
        }
        else{
            if let cellFirst = cell as? TopListEliteTableViewCell{
                cellFirst.backgroundColor = #colorLiteral(red: 0.1674376428, green: 0.1674425602, blue: 0.167439878, alpha: 1)
                cellFirst.topItem = playerDataList[indexPath.row - 1]
                if L102Language.isRTL{
                    cellFirst.lblRankNo.text = ".\(indexPath.row + 3)"
                }
                else{
                    cellFirst.lblRankNo.text = "\(indexPath.row + 3)."
                }
            }
        }
        cell.selectionStyle = .none
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        NotificationCenter.default.post(name: Notification.Name(rawValue: "hideCityPicker") , object: nil , userInfo: nil)
        tableView.deselectRow(at: indexPath, animated: true)
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        
        if indexPath.row == 0{
           vc.otherUserId = data?.topPlayers?[indexPath.row]._id
        } else {
           vc.otherUserId = playerDataList[indexPath.row - 1]._id
        }
        
        self.pushVC(vc)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if indexPath.row == 0{
            
            return UITableView.automaticDimension
        }
        else if indexPath.row == 1{
            return 90.0
        }
        else{
            return 80.0
        }
    }
    
    //MARK: - IBActions
    
    @IBAction func actionChooseCIty(_ sender: Any) {
        if selectedEliteType.allCityList.count > 0  || selectedEliteType.cityId != nil {
            NotificationCenter.default.post(name: Notification.Name(rawValue: "showCityPicker") , object: nil , userInfo: nil)
        }
    }
    
    //MARK: - Navigation
    
    func openOtherUserProfile(model: PlayerData?, indexPath: IndexPath?) {
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = model?._id
        self.pushVC(vc)
    }
    
    
    //MARK: - Network Manager Calls
    
    func getTopData(loader: Bool){
        debugPrint("apihits")
        
        var arrYearsPast = Array(2017...Date().year)
        let year:Double?
        
        if selectedEliteType.indx < arrYearsPast.count{
            
            //            if L102Language.isRTL{
            //                if selectedEliteType.indx == 0{
            //                    selectedEliteType.year = nil
            //                    year = nil
            //                }
            //                else{
            //                    var arrYearsPast = Array(Array(2017...Date().year).reversed())
            //                    selectedEliteType.year = arrYearsPast[selectedEliteType.indx - 1]
            //                    year = selectedEliteType.year?.toDouble
            //                }
            //            }
            //            else{
            //                selectedEliteType.year = arrYearsPast[selectedEliteType.indx]
            //                year = selectedEliteType.year?.toDouble
            //            }
            
            
            selectedEliteType.year = arrYearsPast[selectedEliteType.indx]
            year = selectedEliteType.year?.toDouble
            
        }
        else{
            
            selectedEliteType.year = nil
            year = nil
            
            //            if L102Language.isRTL{
            //                var arrYearsPast = Array(Array(2017...Date().year).reversed())
            //                selectedEliteType.year = arrYearsPast[selectedEliteType.indx - 1]
            //                year = selectedEliteType.year?.toDouble
            //
            //            }else{
            //                selectedEliteType.year = nil
            //                year = nil
            //            }
        }
        if selectedEliteType.citySelected != nil{
            
            selectedEliteType.cityId = selectedEliteType.citySelected?._id
            lblCurrentCity.text = L102Language.isRTL ? (selectedEliteType.citySelected?.ar) : (selectedEliteType.citySelected?.en)
        }
        else{
            
            selectedEliteType.cityId = nil
            lblCurrentCity.text = "All".localized
            
        }
        
        
        var ifConatains = false
        for i in 0..<selectedEliteType.allCityList.count {
            let id = selectedEliteType.allCityList[i]._id
            
            if id == selectedEliteType.citySelected?._id {
                selectedEliteType.cityId = selectedEliteType.citySelected?._id
                lblCurrentCity.text = L102Language.isRTL ? (selectedEliteType.citySelected?.ar) : (selectedEliteType.citySelected?.en)
                
                ifConatains = true
                break
            }
        }
        
        if ifConatains == false {
            selectedEliteType.cityId = nil
            lblCurrentCity.text = "All".localized
        }
        
        APIManager.shared.request(with: GameEndPoint.getTopRanking(cityId: selectedEliteType.cityId, year: year , pageNo: selectedEliteType.pageNo.toDouble, type: selectedEliteType.type.rawValue), completion: {[weak self] (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                guard let self = self else{return}
                guard let object = responseValue as? TopElite else{return}
                
                if selectedEliteType.pageNo != 1{
                    if let arr = object.playerData{
                        self.playerDataList.append(contentsOf: arr)
                    }
                }
                else{
                    self.playerDataList = object.playerData ?? []
                    self.data = object
                }
                
                if  ^self.data?.topPlayers?.isEmpty && ^self.data?.playerData?.isEmpty{
                    self.emptyTopView.isHidden = false
                    self.emptyBottomView.isHidden = false
                    self.shadowView.isHidden = true
                    self.tableView.isHidden = true
                }
                    
                else if ^self.data?.playerData?.isEmpty{
                    self.emptyTopView.isHidden = true
                    self.emptyBottomView.isHidden = false
                    self.shadowView.isHidden = true
                    self.tableView.isHidden  = false
                }
                else{
                    self.emptyTopView.isHidden = true
                    self.emptyBottomView.isHidden = true
                    self.shadowView.isHidden = false
                    self.tableView.isHidden  = false
                }
                
                self.tableView.reloadData()
                
            case .failure(let str, _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: false)
    }
    
    func getCities(){
        
        var arrYearsPast = Array(2017...Date().year)
        let year:Double?
        
        if selectedEliteType.indx < arrYearsPast.count{
            
            selectedEliteType.year = arrYearsPast[selectedEliteType.indx]
            year = selectedEliteType.year?.toDouble
            
        }
        else{
            
            selectedEliteType.year = nil
            year = nil
        }
        
        APIManager.shared.request(with: LoginEndpoint.getCitiesList(year: year, type: selectedEliteType.type.rawValue), completion: { [weak self](response) in
            switch response{
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                if let list = responses.data{
                    selectedEliteType.allCityList = list
                    if selectedEliteType.allCityList.count == 0 {
                        selectedEliteType.citySelected = nil
                    }
                    self?.getTopData(loader: true)
                }
                
                //                guard let responses = responseValue  as? LocationModal else {return}
                //                if let list = responses.data{
                //                    selectedEliteType.allCityList = list
                //                }
            //
            case .failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
            }, loader: false)
        
    }
    
    
    
    
    //        feewwtewt ewertkerkyelktyelkytlkylrtkyrtyrtyekylktylrtkykty
    //        APIManager.shared.request(with: LoginEndpoint.citiesList(stateId: nil), completion: { [weak self](response) in
    //            switch response{
    //
    //            case .success(let responseValue):
    //
    //                guard let responses = responseValue  as? LocationModal else {return}
    //                if let list = responses.data{
    //                    selectedEliteType.allCityList = list
    //                }
    //
    //
    //            case .failure(let str, _):
    //                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
    //
    //            }
    //            }, loader: false)
    
    // }
    
}
