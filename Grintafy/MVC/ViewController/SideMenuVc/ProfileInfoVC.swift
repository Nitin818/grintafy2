
//
//  ProfileInfoVC.swift
//  Grintafy
//
//  Created by Apple on 23/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ObjectMapper
import IQKeyboardManagerSwift

struct updateInfoKnowMe{
    static var updateKnowMe = true
}

protocol ProfileInfoVCDelegate:AnyObject{
    func didClickOnEditBio()
}


class ProfileInfoVC: UIViewController, ClubAndBrandViewControllerDelegate , UITextFieldDelegate, UITextViewDelegate{
    
    @IBOutlet weak var lblCampTitle: UILabel!
    @IBOutlet weak var heightConstraintTableViewSummerCamp: NSLayoutConstraint!
    @IBOutlet weak var tableViewSummerCamp: UITableView!
    @IBOutlet weak var btnEditSummerCamp: UIButton!
    @IBOutlet weak var btnCrossSummerCamp: UIButton!
    @IBOutlet var lblTitles: [UILabel]!
    
    @IBOutlet weak var lblChampionTitle: UILabel!
    @IBOutlet weak var lblYearOfTitle: UILabel!
    @IBOutlet weak var stackViewCity: UIStackView!
    @IBOutlet weak var textFieldCity: UITextField!
    @IBOutlet weak var stackViewGetToKnowMe: UIStackView!
    @IBOutlet weak var textFieldChampion: UITextField!
    @IBOutlet weak var textFieldYearOfEstb: UITextField!
    @IBOutlet weak var viewNoOfChampion: UIStackView!
    @IBOutlet weak var viewYearOfEstb: UIStackView!
    @IBOutlet weak var lblHowIDescribe: UILabel!
    @IBOutlet weak var txfAge: UITextField?
    @IBOutlet weak var txfWeight: EnglishOnlyTextField!
    @IBOutlet weak var txfHeight: EnglishOnlyTextField?
    @IBOutlet weak var txfJerseyNumber: EnglishOnlyTextField?
    @IBOutlet weak var lblJerseyNumber: UILabel?
    @IBOutlet weak var txfBio: UITextView!
    @IBOutlet weak var btnFavClub: UIImageView?
    @IBOutlet weak var jerseyNumberView: UIView?
    @IBOutlet weak var btnLeftShoe: UIButton?
    @IBOutlet weak var btnRightShoe: UIButton?
    @IBOutlet weak var tableView: UITableView?
    @IBOutlet weak var btnFavBrand: UIImageView!
    
    @IBOutlet weak var bioView: UIView?
    @IBOutlet weak var getToKnowMeView: UIView?
    @IBOutlet weak var monitorView: UIView?
    @IBOutlet weak var whoIPlayedFor: UIView?
    @IBOutlet weak var editBioIconsView: UIView?
    @IBOutlet weak var editGetToKnowMeIconsView: UIView?
    @IBOutlet weak var widthFoot: NSLayoutConstraint!
    
    //Edit Buttons
    @IBOutlet weak var btnEditGoKnowOption: UIButton?
    @IBOutlet weak var btnEditBio: UIButton?
    @IBOutlet weak var btnCrossGoKnowOption: UIButton?
    @IBOutlet weak var btnCrossBio: UIButton?
    @IBOutlet weak var btnEditWhoIPlayedFor: UIButton?
    @IBOutlet weak var heightConstraintTableView: NSLayoutConstraint?
    @IBOutlet weak var heightTextViewBio: NSLayoutConstraint!
    
    var delegate:ProfileInfoVCDelegate?
    var blockReloadData2:((PlayerLoginModal)->())? = nil
    var blockReloadData:(()->())? = nil
    var footSelected: FootUsed?
    var dobChosen: Date?
    var profileModel : Profilemodel?
    let kExpectedCellHeight: CGFloat = 60
    var selectedClub:Clubs?
    var selectedBrand:Brands?
    
    var arrBrands:[Brands]?
    var arrClubs:[Clubs]?
    var isFromTryout:Bool = false
    var isLoaderNeeded:Bool = true
    
    var expectedTableHeight: CGFloat = 0 {
        didSet {
            heightConstraintTableView?.constant = expectedTableHeight
        }
    }
    
    var expectedSummerCampTableHeight: CGFloat = 0 {
        didSet {
            heightConstraintTableViewSummerCamp?.constant = expectedSummerCampTableHeight
        }
    }
    
    var tableViewDataSource: TableViewDataSource? {
        didSet {
            tableView?.delegate = tableViewDataSource
            tableView?.dataSource = tableViewDataSource
        }
    }
    
    var summerCampTableViewDataSource: TableViewDataSource? {
        didSet {
            tableViewSummerCamp?.delegate = summerCampTableViewDataSource
            tableViewSummerCamp?.dataSource = summerCampTableViewDataSource
        }
    }
    
    var isEditInfoEnabled: Bool = false {
        didSet {
            for obj in [txfAge, txfWeight, txfHeight, txfJerseyNumber, btnLeftShoe, btnRightShoe,textFieldChampion,textFieldYearOfEstb] {
                obj?.isUserInteractionEnabled = isEditInfoEnabled
            }
        }
    }
    
    deinit {
        debugPrint("Deinit ", self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        
        //        //=> These will only visible for user is self
        //        let editButtonShouldVisible = /profileModel?.data?._id?.isMe
        //        for editOptions in [editGetToKnowMeIconsView, editBioIconsView, btnEditWhoIPlayedFor] {
        //            editOptions?.isHidden = !editButtonShouldVisible
        //        }
        
        
        tableDataSourceConfiguration()
        summerCampTableDataSourceConfiguration()
        updateEditInfo()
        txfBio?.textAlignment = L102Language.isRTL ? .right : .left
        
        
        txfAge?.inputView = datePicker
        self.setupAlignmentLanguageChange()
        //=> Hide the monitor info as this is part of R&D
        monitorView?.isHidden = true
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(pushWithClub))
        tap.numberOfTapsRequired = 1
        self.btnFavClub?.addGestureRecognizer(tap)
        
        let tapBrand = UITapGestureRecognizer(target: self, action: #selector(pushWithBrand))
        tap.numberOfTapsRequired = 1
        self.btnFavBrand?.addGestureRecognizer(tapBrand)
        
        lblTitles.forEach { (lbl) in
            lbl.textAlignment = L102Language.isRTL ? .right : .left
        }
        
        //if L102Language.isRTL{
        //widthFoot.constant = 80
       // }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        IQKeyboardManager.shared.enable = true

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        IQKeyboardManager.shared.enable = false
    }
    
    func addBio(){
        
        if !(^btnEditBio?.isSelected){
            btnEditBioAction(btnEditBio!)
        }
        txfBio.becomeFirstResponder()
        
    }
    
    func addHeight(){
        
        if !(^btnEditGoKnowOption?.isSelected){
        btnEditGoToKnowMeAction(btnEditGoKnowOption!)
        }
        txfHeight?.becomeFirstResponder()
        
        
    }
    
    func addWeight(){
        
        if !(^btnEditGoKnowOption?.isSelected){
        btnEditGoToKnowMeAction(btnEditGoKnowOption!)
        }
        txfWeight?.becomeFirstResponder()
        
    }
    
    func addClub(){
        
        if !(^btnEditGoKnowOption?.isSelected){
        btnEditGoToKnowMeAction(btnEditGoKnowOption!)
        }
        self.pushWithClub()
        
    }
    
    func addBrand(){
        
        if !(^btnEditGoKnowOption?.isSelected){
        btnEditGoToKnowMeAction(btnEditGoKnowOption!)
        }
        self.pushWithBrand()
        
    }
    
    func addJersey(){
        
        if !(^btnEditGoKnowOption?.isSelected){
        btnEditGoToKnowMeAction(btnEditGoKnowOption!)
        }
        txfJerseyNumber?.becomeFirstResponder()
        
    }

    //MARK: => Custom Methods
    func updateEditInfo() {
        
        isEditInfoEnabled = false
        btnCrossBio?.isHidden = true
        btnCrossGoKnowOption?.isHidden = true
        setUserInfo(isEditInfoEnabled)
        
        
        let isMe = ^profileModel?.data?._id?.isMe
        if isMe{
//            self.getBrands()
//            self.getClubs()
            self.isLoaderNeeded = false
        }
        else{
            btnEditBio?.isHidden = true
            btnEditWhoIPlayedFor?.isHidden = true
            btnEditGoKnowOption?.isHidden = true
        }
        
        if ^profileModel?.data?.clubAccount{
            
            lblHowIDescribe.text = "About the Club".localized
            whoIPlayedFor?.isHidden = true
            viewYearOfEstb.isHidden = false
            viewNoOfChampion.isHidden = false
            stackViewGetToKnowMe.isHidden = true
            let yearOf = ^profileModel?.data?.clubEstablishYear?.toString
            let clubChampion = ^profileModel?.data?.clubChampions?.toString
            textFieldYearOfEstb.text = yearOf == "" ? "-" : yearOf
            textFieldChampion.text = clubChampion == "" ? "-" : clubChampion
            let city = (L102Language.isRTL ? ^profileModel?.data?.city?.ar : ^profileModel?.data?.city?.en)
            
            textFieldCity.text = city
            
            stackViewCity.isHidden = city.isBlank
        }
        
    }
    
    func getBrands(completion: (()->())? = nil){
        
        APIManager.shared.request(with: LoginEndpoint.getInfoBrands, completion: { (response) in
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? InfoBrandModel else {return}
                self.arrBrands = responses.data?.brands
                completion?()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiUpdateCmpReport(){
        
        class CampReport:Mappable{
          
            var campId:String?
            var status:Bool?
            
            required init?(map: Map){
            }
            
            init(campId:String,status:Bool) {
                self.campId = campId
                self.status = status
            }
            
            func mapping(map: Map){
                
                campId <- map["campId"]
                status <- map["status"]

            }
        }
        
        var reportList:[CampReport] = []
        let list = self.summerCampTableViewDataSource?.items as? [CampData]
        
        list?.forEach({ camp in
            reportList.append(CampReport(campId: ^camp._id, status: ^camp.showReport))
        })
        
        let json = reportList.toJSONString()
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.campReport(reports: json), completion: { (response) in
            
            switch response {
            case .success(let responseValue):
                
                self.didTapCrossSummerCamp(self.btnCrossSummerCamp)
                
              break
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func getClubs(completion: (()->())? = nil){
        
        APIManager.shared.request(with: LoginEndpoint.getInfoClubs, completion: { (response) in
            switch response {
            case .success(let responseValue):
                
                guard let responses = responseValue  as? InfoClubModel else {return}
                self.arrClubs = responses.data?.clubs
                completion?()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    private var datePicker: UIDatePicker {
        let datePicker = UIDatePicker()
        let maxDate = Date().dateOfYearsGap(years: -8)
        let minDate = Date().dateOfYearsGap(years: -60)
        datePicker.date = ^maxDate
        datePicker.maximumDate = maxDate
        datePicker.minimumDate = minDate
        datePicker.locale = Locale(identifier: "en_US_POSIX")
        datePicker.datePickerMode = .date
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        } else {
            // Fallback on earlier versions
        }
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        return datePicker
    }
    
    @objc func dateChanged(_ datePicker: UIDatePicker) {
        
        let years = datePicker.date.yearDifference
        txfAge?.text = "\(years)" + "profileYears".localized
        
        dobChosen = datePicker.date
    }
    
    private func setUserInfo(_ isMe: Bool) {

        let userInfo = profileModel?.data
    
        var info = userInfo?.info
      
        btnEditSummerCamp.isHidden = ^userInfo?._id?.isMe == false
        tableViewDataSource?.items = info?.teams?.reversed()
        summerCampTableViewDataSource?.items = info?.camps ?? []
        summerCampTableViewDataSource?.tableView?.reloadData()
        
        btnCrossSummerCamp.isHidden = true
        let editButtonShouldVisible = ^profileModel?.data?._id?.isMe
        btnEditGoKnowOption?.isHidden = !editButtonShouldVisible
        btnEditBio?.isHidden = !editButtonShouldVisible
        btnEditWhoIPlayedFor?.isHidden = !editButtonShouldVisible
        tableViewDataSource?.tableView?.reloadData()
        if !isMe {//=> Info will not visible of others if its empty
            bioView?.isHidden = (^userInfo?.bio == "")
        }
        expectedTableHeight = ^info?.teams?.count.toCGFloat * kExpectedCellHeight
        expectedSummerCampTableHeight = ^info?.camps?.count.toCGFloat * kExpectedCellHeight
        tableViewSummerCamp.superview?.isHidden = (info?.camps ?? []).count == 0
        
        if !updateInfoKnowMe.updateKnowMe{
            btnCrossGoKnowOption?.isHidden = false
            isEditInfoEnabled = true
            return
        }
        
        txfBio?.text = userInfo?.bio
        txfBio?.delegate = self
        
        IQKeyboardManager.shared.enable = false
        
        let dob = userInfo?.dob?.stringToFullDateFormat()
        
        txfAge?.text = [^dob?.yearDifference.toString, "profileYears".localized].joined()
        txfWeight?.text = [^info?.weight?.toString, "KG".localized].joined()
        txfHeight?.text = [^info?.height?.toString, "cm".localized].joined()
        footSelected = info?.footUsed
        btnLeftShoe?.isSelected = info?.footUsed == .left
        btnRightShoe?.isSelected = info?.footUsed == .right
        txfJerseyNumber?.text = info?.jersey?.toString == "" ? "0" : info?.jersey?.toString
        lblJerseyNumber?.text = info?.jersey?.toString
        
        let imgUrlClub = URL(string : ^info?.favClub?.image)
        btnFavClub?.loadImageWithUrl(with: imgUrlClub, placeholderImage: #imageLiteral(resourceName: "ic_place_holder-1"), options: .highPriority, completed: nil)
        selectedClub = info?.favClub
        
        let imgUrlBrand = URL(string : ^info?.favBrand?.image)
        btnFavBrand?.loadImageWithUrl(with: imgUrlBrand, placeholderImage: #imageLiteral(resourceName: "ic_place_holder-1"), options: .highPriority, completed: nil)
        selectedBrand = info?.favBrand
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            if let val =  self.txfBio?.contentSize.height{
                self.heightTextViewBio.constant = val + 20.0
            }
        }
        
    }
    
    private func tableDataSourceConfiguration() {
        tableViewDataSource = TableViewDataSource(items: [],
                                                  tableView: tableView,
                                                  cellIdentifier: CellIdentifiers.WhoIPlayedForCell.rawValue,
                                                  configureCellBlock: { (cell, item, indexPath) in
                                                    
                                                    (cell as? WhoIPlayedForCell)?.team = (item as? Team)
                                                    //                                                    (cell as? WhoIPlayedForCell)?.isMoreVisible = false
                                                    
        }, aRowSelectedListener: nil, willDisplayCell: nil, viewforHeaderInSection: nil)
        tableViewDataSource?.cellHeight = kExpectedCellHeight
    }
    
    private func summerCampTableDataSourceConfiguration() {
        summerCampTableViewDataSource = TableViewDataSource(items: [],
                                                  tableView: tableViewSummerCamp,
                                                  cellIdentifier: CellIdentifiers.WhoIPlayedForCell.rawValue,
                                                  configureCellBlock: { (cell, item, indexPath) in
                       
            guard let cell = cell as? WhoIPlayedForCell else { return }
            
            (cell).isMe = ^self.profileModel?.data?._id?.isMe
            (cell).isCampInEditable = (self.btnCrossSummerCamp.isHidden == false)
            (cell).campData = (item as? CampData)
            cell.btnSwitch.tag = ^indexPath?.row
            cell.btnDownloadReport.tag = ^indexPath?.row
            (cell).btnSwitch.addTarget(self, action: #selector(self.didTapToggleCampReport(sender:)), for: .touchUpInside)
            (cell).btnDownloadReport.addTarget(self, action: #selector(self.didTapDownloadReport(sender:)), for: .touchUpInside)
            
            //                                                                                                        (cell as? WhoIPlayedForCell)?.isMoreVisible = false
                                                    
        }, aRowSelectedListener: nil, willDisplayCell: nil, viewforHeaderInSection: nil)
        summerCampTableViewDataSource?.cellHeight = kExpectedCellHeight
    }
    
    @objc func didTapToggleCampReport(sender:UISwitch){
        
        (self.summerCampTableViewDataSource?.items?[sender.tag] as? CampData)?.showReport = sender.isOn
        
    }
    
    @objc func didTapDownloadReport(sender:UIButton){
        
        guard let url = (self.summerCampTableViewDataSource?.items?[sender.tag] as? CampData)?.report else { return }
        
        guard let url = URL(string: url) else {
            return //be safe
        }
        
        Utility.shared.openLinkInBrowser(url: url)
        
    }
    
    private func routerObj(_ forBio: Bool) -> LoginEndpoint {
        
        let strTrimmed =  ^txfBio?.text
        
        print(strTrimmed.trimmingCharacters(in: .newlines))
    
        var myStringafd  = String()
       
        if dobChosen == nil {
            dobChosen = UserSingleton.shared.loggedInUser?.data?.dob?.stringToDate(format: "yyyy-MM-dd'T'HH:mm:ss.000Z")
            let formatter = DateFormatter()
            formatter.locale =  Locale(identifier: "en_US_POSIX")
            // initially set the format based on your datepicker date / server String
            formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.000Z"
            
            let myString = formatter.string(from: /dobChosen) // string purpose I add here
            // convert your string to date
            let yourDate = formatter.date(from: myString)
            //then again set the date format whhich type of output you need
            formatter.dateFormat = "dd-MMM-yyyy"
            // again convert your date to string
            myStringafd = formatter.string(from: yourDate!)
        } else {
            let formatter = DateFormatter()
            formatter.locale =  Locale(identifier: "en_US_POSIX")
            // initially set the format based on your datepicker date / server String
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            
            let myString = formatter.string(from: /dobChosen) // string purpose I add here
            // convert your string to date
            let yourDate = formatter.date(from: myString)
            //then again set the date format whhich type of output you need
            formatter.dateFormat = "dd-MMM-yyyy"
            // again convert your date to string
            myStringafd = formatter.string(from: yourDate!)
        }
        

       // myStringafd
        
        
       // (dobChosen != nil) ? /dobChosen?.string("dd MMMM, yyyy") : nil
        
        return LoginEndpoint.updateProfile(email: nil, fullname: nil, city: nil, state: nil,
                                           nationality: nil, profilePicURL: nil, coverPic: nil,
                                           description: (forBio ? ^txfBio?.text.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines) : nil), language: nil, primary: nil, secondary: nil,
                                           dob: myStringafd,
                                           nationalityName: nil, nationalityCode: nil, nationalityCountryCode: nil,
                                           foot: ((footSelected == nil) ? nil : ^footSelected?.rawValue.uppercased()),
                                           height: (forBio ? nil : ^txfHeight?.text),
                                           weight: (forBio ? nil : ^txfWeight?.text),
                                           jersey: (forBio ? nil : ^txfJerseyNumber?.text == "" ? nil : ^txfJerseyNumber?.text),
                                           favClub:(forBio ? nil : selectedClub?._id),
                                           favBrand: (forBio ? nil : selectedBrand?._id), userName: nil, tryOut: nil, clubChampions: textFieldChampion.text == "" ? nil : textFieldChampion.text?.toInt(), clubEstablishYear: textFieldYearOfEstb.text == "" ? nil : textFieldYearOfEstb.text?.toInt(), stcPayNo: nil, gender: nil, skip: false, verifyProfilePopup: nil)
    }
    
    private func resetTheEditableData(_ loginModel: PlayerLoginModal) {
        let info = profileModel?.data?.info
        info?.jersey = loginModel.data?.jersey
        info?.weight = loginModel.data?.weight
        info?.height = loginModel.data?.height
        info?.foot = loginModel.data?.foot
        info?.footUsed = loginModel.data?.footUsed ?? .other
        info?.teams = loginModel.data?.teams
        
        info?.favBrand  = loginModel.data?.favBrand
        info?.favClub = loginModel.data?.favClub
        profileModel?.data?.bio = loginModel.data?.description
        profileModel?.data?.info = info
        profileModel?.data?.dob = loginModel.data?.dob
        isEditInfoEnabled = false
        updateEditInfo()
    }
    
    //MARK: => API Call
    private func apiSaveProfile(_ router: Router) {
        APIManager.shared.request(with: router, completion: { [weak self] (response) in
            switch response {
            case .success(let data):
                self?.btnCrossGoKnowOption?.isHidden = true
                updateInfoKnowMe.updateKnowMe = true
                
                let nc = NotificationCenter.default
                nc.post(name: Notification.Name("updateHeader"), object: nil)
                nc.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)

                if let profileModel = data as? PlayerLoginModal {
                    self?.resetTheEditableData(profileModel)
                    self?.blockReloadData2?(profileModel)
                }
                
                
                if ^self?.isFromTryout{
                    self?.blockReloadData?()
                    ez.topMostVC?.navigationController?.popViewController(animated: true)
                    
                }
                
            case .failure(let msg, _):
                self?.btnEditGoKnowOption?.isSelected = !(^(self?.btnEditGoKnowOption!.isSelected))
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^msg, type: .info)
            }
            }, loader: true)
    }
    
    
    @IBAction func didTapEditSummerCamp(_ sender: UIButton) {
        
        sender.isSelected = !sender.isSelected
        
        if sender.isSelected { //Make content editable
            
            lblCampTitle.text = "Hide my Reports".localized
            btnCrossSummerCamp?.isHidden = false
            self.tableViewSummerCamp.reloadData()
        }
        else {
            
            self.apiUpdateCmpReport()
        }
    }
    
    @IBAction func didTapCrossSummerCamp(_ sender: UIButton) {
        
        lblCampTitle.text = "Other Activities".localized
        btnCrossSummerCamp?.isHidden = true
        btnEditSummerCamp?.isSelected = false
        self.tableViewSummerCamp.reloadData()
    }
    
    //MARK: => Action Methods
    @IBAction func btnEditBioAction(_ sender: UIButton) {
        
        sender.isSelected = !sender.isSelected
        
        if sender.isSelected { //Make content editable
            btnCrossBio?.isHidden = false
            txfBio?.isEditable = true
            delegate?.didClickOnEditBio()
            ez.runThisAfterDelay(seconds: 0.2) { [weak self] in
                self?.txfBio?.becomeFirstResponder()
            }
        }
        else {
            
            view.endEditing(true)
            apiSaveProfile(routerObj(true))
            txfBio?.isEditable = false
            updateInfoKnowMe.updateKnowMe = true
        }
        
    }
    @IBAction func btnEditGoToKnowMeAction(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        let info = profileModel?.data?.info
        if sender.isSelected { //Make content editable
            btnCrossGoKnowOption?.isHidden = false
            isEditInfoEnabled = true
            
            //Remove the KG & cm from the value
            txfWeight?.text = info?.weight?.toString
            txfHeight?.text = info?.height?.toString
        }
        else {
            
            view.endEditing(true)
            
            let isValid = self.checkGetToKnowMeValidation()
            
            if isValid{
                apiSaveProfile(routerObj(false))
            }
            
        }
    }
    func checkGetToKnowMeValidation() -> Bool{
        
        if txfWeight.text == ""{
            
            self.btnEditGoKnowOption?.isSelected = !(^(self.btnEditGoKnowOption!.isSelected))
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال الوزن" : "Weight can't be empty.".localized, type: .info)
            return false

        }
         else if txfHeight?.text == ""{
            
            self.btnEditGoKnowOption?.isSelected = !(^(self.btnEditGoKnowOption!.isSelected))
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال الطول" : "Height can't be empty.".localized, type: .info)
            return false
            
        }
        
//         else if txfJerseyNumber?.text == "" && !isFromTryout{
//            self.btnEditGoKnowOption?.isSelected = !(/(self.btnEditGoKnowOption!.isSelected))
//            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: L102Language.isRTL ? "الرجاء ادخال رقم التيشرت" : "Tshirt number can't be empty.".localized, type: .info)
//            return false
//        }
        
        return true
    }
    
    
    func pushToBrandAndClub(isClub:Bool){
        
       
        self.btnCrossBioAction()
        updateInfoKnowMe.updateKnowMe = false
        
        guard let vc = storyboard?.instantiateVC(ClubAndBrandViewController.self) else { fatalError()}
        let _ = isClub ? (vc.arrClubs = self.arrClubs) : (vc.arrBrands = self.arrBrands)
        let title = isClub ? "Pick Club" : "Pick Brand"
        vc.titleText = title
        vc.delegate = self
        vc.isClubs = isClub
        ez.topMostVC?.pushVC(vc)
        
    }
    
    @objc func pushWithClub() {
        if ^btnEditGoKnowOption?.isSelected{
          
            if ((self.arrClubs ?? []).isEmpty){
            
                self.getClubs { [weak self] in
                    
                    self?.pushToBrandAndClub(isClub: true)
                    
                }
                
            }else{
                
                self.pushToBrandAndClub(isClub: true)
                
            }
             
        }
    }
    
    @objc func pushWithBrand() {
        if ^btnEditGoKnowOption?.isSelected{
            
            if ((self.arrBrands ?? []).isEmpty){
            
            self.getBrands { [weak self] in
                
                self?.pushToBrandAndClub(isClub: false)

                
            }
            }else{
                
                self.pushToBrandAndClub(isClub: false)

            }
            
        }
    }
    
    @IBAction func btnEditWhoIPlayedForAction(_ sender: UIButton) {
        
        self.btnCrossBioAction()
        self.btnCrossGoKnowOptionAction()
        
        guard let vc = storyboard?.instantiateVC(EditWhoIPlayedForVC.self) else { fatalError()}
        vc.teams = profileModel?.data?.info?.teams ?? []
        vc.profileModel = profileModel
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func btnCrossGoKnowOptionAction() {
        
        btnCrossGoKnowOption?.isHidden = true
        btnEditGoKnowOption?.isSelected = false
        self.selectedClub = nil
        self.selectedBrand = nil
        isEditInfoEnabled = false
        dobChosen = nil
        footSelected = .other
        
        //Reset the values with KG & cm
        txfWeight?.text = [^profileModel?.data?.info?.weight?.toString, "KG".localized].joined()
        txfHeight?.text = [^profileModel?.data?.info?.height?.toString, "cm".localized].joined()
    }
    
    @IBAction func btnCrossBioAction() {
        btnCrossBio?.isHidden = true
        btnEditBio?.isSelected = false
        txfBio?.text = profileModel?.data?.bio
        txfBio?.resignFirstResponder()
        txfBio?.isEditable = false
    }
    
    @IBAction func btnChoseFoot(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        
        if sender.isSelected{
            footSelected = .right
        }
        else{
            footSelected = .left
        }
    }
    
    func selectedvalue(clubSelected: Clubs?, brandSelected: Brands?) {
        if let val =  clubSelected{
            let imgUrl = URL(string : ^val.image)
            btnFavClub?.loadImageWithUrl(with: imgUrl)
            selectedClub = val
        }
        if let val =  brandSelected{
            let imgUrl = URL(string : ^val.image)
            btnFavBrand?.loadImageWithUrl(with: imgUrl)
            selectedBrand = val
        }
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        
        if  textField == self.txfWeight{
            guard let preText = textField.text as NSString?,
                preText.replacingCharacters(in: range, with: string).count <= 3 else { return false}
        }
        
       else if  textField == self.txfJerseyNumber{
            guard let preText = textField.text as NSString?,
                preText.replacingCharacters(in: range, with: string).count <= 2 else { return false}
        }
        else if  textField == self.txfHeight{
            guard let preText = textField.text as NSString?,
                preText.replacingCharacters(in: range, with: string).count <= 3 else { return false}
        }
        
        
    

        //        if let textField = self.txfHeight{
        //            guard let preText = textField.text as NSString?,
        //                preText.replacingCharacters(in: range, with: string).count <= 3 else { return false}
        //        }
        
        return true
        
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if let textField = self.txfJerseyNumber{
            if textField.text == "0"{
                txfJerseyNumber?.text = ""
            }
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
//        let nc = NotificationCenter.default
//        nc.post(name: Notification.Name("resetHeaderHeight"), object: nil)
        delegate?.didClickOnEditBio()
        
    }
    func textViewDidEndEditing(_ textView: UITextView) {
//        let nc = NotificationCenter.default
//        nc.post(name: Notification.Name("resetHeaderHeight"), object: nil)
    }
    
    func textViewDidChange(_ textView: UITextView) {
        
        if self.heightTextViewBio.constant < 100.0{
            self.heightTextViewBio.constant =  self.txfBio.contentSize.height
        }
    }
    
}



extension ProfileInfoVC{

    fileprivate func setupAlignmentLanguageChange(){
        
        txfHeight?.textAlignment = .center  //L102Language.isRTL ? .center : .right
        txfAge?.textAlignment = .center  //L102Language.isRTL ? .center : .right
        txfWeight?.textAlignment = .center //L102Language.isRTL ? .center : .right
        textFieldYearOfEstb.textAlignment = .center
        textFieldChampion.textAlignment = .center
        textFieldCity.textAlignment = L102Language.isRTL ? .left : .right
        lblYearOfTitle.textAlignment = L102Language.isRTL ? .right : .left
        lblChampionTitle.textAlignment = L102Language.isRTL ? .right : .left
    }
}

extension ProfileInfoVC{
    
    
    
}
