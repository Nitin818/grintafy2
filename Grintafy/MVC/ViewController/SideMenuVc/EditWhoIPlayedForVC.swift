//
//  EditWhoIPlayedForVC.swift
//  Grintafy
//
//  Created by Apple on 29/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

struct updatedProfileData{
    static var data :ProfileData?
}

class EditWhoIPlayedForVC: BaseViewController{
    
    @IBOutlet weak var txfTeamName: UITextField?
    @IBOutlet weak var txfStartDate: UITextField?
    @IBOutlet weak var txfEndDate: UITextField?
    @IBOutlet weak var imgView: UIImageView?
    @IBOutlet weak var btnCancel: UIButton?
    @IBOutlet weak var btnSave: UIButton?
    @IBOutlet weak var btnCurrentlyPlaying: UIButton?
    @IBOutlet weak var endDateView: UIView?
    @IBOutlet weak var heightConstraintTableView: NSLayoutConstraint?
    @IBOutlet weak var currentlyPlayView: UIView!
    
    @IBOutlet weak var btnCheckImage: UIButton!
    var profileModel : Profilemodel?
    var selectedCheckBox = false
    
    let kExpectedCellHeight: CGFloat = 60.0
    var expectedTableHeight: CGFloat = 0 {
        didSet {
            heightConstraintTableView?.constant = expectedTableHeight
        }
    }
    var tableViewDataSource: TableViewDataSource? {
        didSet {
            tableView?.delegate = tableViewDataSource
            tableView?.dataSource = tableViewDataSource
        }
    }
    var isCurrentlyPlaying: Bool = false {
        didSet {
            btnCurrentlyPlaying?.isSelected = isCurrentlyPlaying
            endDateView?.alpha = isCurrentlyPlaying ? 0.6 : 1.0
            endDateView?.isUserInteractionEnabled = !isCurrentlyPlaying
            //            btnCancel?.isHidden = !isCurrentlyPlaying
        }
    }
    var teamToEdit: Team? {
        didSet {
            txfTeamName?.text = teamToEdit?.name
            txfStartDate?.text = teamToEdit?.fromDate?.string("MMM dd, yyyy")
            txfEndDate?.text = teamToEdit?.toDate?.string("MMM dd, yyyy")
            imgView?.setImage(teamToEdit?.image, completed: { [weak self] (image, _, _, _) in
                self?.imgSelected = image
            })
            isCurrentlyPlaying = ^teamToEdit?.isPresent
            btnCancel?.isHidden = false
            btnSave?.setTitle("Save".localized, for: .normal)
        }
    }
    
    var actionClosure:((Profilemodel)->())?
    
    var teamToDelete: Team?
    lazy var teams: [Team] = [Team]()
    
    var startDate: Date? {
        return txfStartDate?.text?.trimmed().date("MMM dd, yyyy")
    }
    var endDate: Date? {
        return txfEndDate?.text?.trimmed().date("MMM dd, yyyy")
    }
    
    var startDateUTC:String?
    var endDateUTC:String?
    var imgSelected: UIImage?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tableView.isScrollEnabled = false
        tableView.tableFooterView = UIView()
        tableDataSourceConfiguration()
        
        txfStartDate?.inputView = datePicker
        txfEndDate?.inputView = datePicker
        
        isCurrentlyPlaying = false
        
        imgView?.addTapGesture(action: { [weak self] (_) in
            self?.updateImage()
        })
        
        let data = teams.contains(where: {$0.isPresent == true})
        
        if data{
            currentlyPlayView.isHidden = true
        }
        
        
        expectedTableHeight =  teams.count.toCGFloat * kExpectedCellHeight
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("profileModelUpdated"), object: nil)
        
        self.textAlignmentLanguageChange()
//        if L102Language.isRTL{
//            btnCurrentlyPlaying?.titleEdgeInsets = UIEdgeInsets(top: 5,left: 0,bottom: 5,right: 30)
//        }
        
    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
        print("Value of notification : ", notification.object ?? "")
    }
    
    //MARK: => Custom Methods
    private func tableDataSourceConfiguration() {
        
        if teams.isEmpty {
            self.selectedCheckBox = true
        }
        
        tableViewDataSource = TableViewDataSource(items: teams,
                                                  tableView: tableView,
                                                  cellIdentifier: "WhoIPlayedForCell1",
                                                  configureCellBlock: { (cell, item, indexPath) in
                                                    
                                                    (cell as? WhoIPlayedForCell)?.team = (item as? Team)
                                                    (cell as? WhoIPlayedForCell)?.moreOptionClicked = {(val,isEdit) in
                                                        
                                                        if isEdit{
                                                            if val?.isPresent == true{
                                                                self.currentlyPlayView.isHidden = false
                                                                self.btnCheckImage.isSelected = true
                                                                self.selectedCheckBox = true
                                                            }else{
                                                                self.selectedCheckBox = false
                                                                self.currentlyPlayView.isHidden = true
                                                                self.btnCheckImage.isSelected = false
                                                            }
                                                            self.teamToEdit = val
                                                            self.startDateUTC = val?.fromDate?.dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                                                            if let val = val?.toDate{
                                                                self.endDateUTC = val.dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
                                                            }
                                                            else{
                                                                self.btnCheckImage.isSelected = true
                                                            }
                                                        }
                                                        else{
                                                            if val?.isPresent == false{
                                                                self.selectedCheckBox = true
                                                            }
                                                            
                                                            self.teamToDelete = val
                                                            self.apiAddEditExperience(true)
                                                        }
                                                    }
                                                    
        }, aRowSelectedListener: { (indexPath, cell) in
        }, willDisplayCell: nil, viewforHeaderInSection: nil)
        tableViewDataSource?.cellHeight = kExpectedCellHeight
    }
    
    private var datePicker: UIDatePicker {
        let datePicker = UIDatePicker()
        let maxDate = Date()
        datePicker.date = ^maxDate
        datePicker.maximumDate = maxDate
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
        if ^txfStartDate?.isFirstResponder {
            txfStartDate?.text = datePicker.date.string("MMM dd, yyyy")
            startDateUTC = datePicker.date.dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
        }
        else if ^txfEndDate?.isFirstResponder {
            txfEndDate?.text = datePicker.date.string("MMM dd, yyyy")
            endDateUTC = datePicker.date.dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
        }
    }
    
    private func checkValidations() -> Valid {
        if txfTeamName?.text?.trimmed() == "" {
            return Valid.failure("alert.teamName".localized)
        }
        else if txfStartDate?.text?.trimmed() == "" {
            return Valid.failure("alert.startDate".localized)
        }
//        else if imgSelected == nil{
//            return Valid.failure("alert.selectImage".localized)
//        }

        else if !(^btnCurrentlyPlaying?.isSelected) { // If not presently playing.
            if txfEndDate?.text?.trimmed() == "" {
                return Valid.failure("alert.endDate".localized)
            }
            //Date is entered - need to confirm if date order is correct
            if ^startDate > ^endDate {
                return Valid.failure("alert.dateOrder".localized)
            }
        }
        return Valid.success
    }
    
    private func updateImage() {
        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { (img, _, _, _) in
            self.imgSelected = img
            self.imgView?.image = img
        }) { }
    }
    
    //MARK: => API Call Methods
    private func apiAddEditExperience(_ isRequestForDelete: Bool = false) {
        
        if isCurrentlyPlaying{
            endDateUTC = nil
        }
        
        var router: HomeEndPoint?
        
        if isRequestForDelete{
            router = HomeEndPoint.addEditPlayedTeam(teamId: teamToDelete?.id,
                                                    name:nil,
                                                    to: nil,
                                                    from: nil,
                                                    delete: isRequestForDelete ? "true" : "false",
                                                    present: nil)
            
        }
        else{
            router = HomeEndPoint.addEditPlayedTeam(teamId: teamToEdit?.id,
                                                    name: txfTeamName?.text?.trimmed(),
                                                    to: isCurrentlyPlaying ? nil : ^endDateUTC,
                                                    from: ^startDateUTC,
                                                    delete: isRequestForDelete ? "true" : "false",
                                                    present: isCurrentlyPlaying ? "true" : "false")
        }
        
        if let router = router {
            self.createRequest(router: router)
        }
    }
    
    private func createRequest(router:HomeEndPoint){
        APIManager.shared.request(withImage: router, image: imgSelected, imageName: "image") { (response) in
            switch response {
            case .success(let date):
                self.selectedCheckBox = false
                self.isCurrentlyPlaying = true
                self.btnCheckImage.isSelected = false
                self.apiUserProfileData()
                self.clearAllFields()
            case .failure(let err, _): err?.toast()
            }
        }
    }
    
    private func clearAllFields(){
        for obj in [txfStartDate, txfEndDate, txfTeamName] {
            obj?.text = ""
        }
        imgSelected = nil
        imgView?.image = #imageLiteral(resourceName: "ic_img_attach")
        isCurrentlyPlaying = false
        self.btnCancel?.isHidden = true
        btnSave?.setTitle("addnew".localized, for: .normal)
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if  ^txfStartDate?.isFirstResponder{
            if startDateUTC == nil{
                txfStartDate?.text = Date().string("MMM dd, yyyy")
                startDateUTC = Date().dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
            }
         
        }
        if ^txfEndDate?.isFirstResponder{
            if endDateUTC == nil{
                txfEndDate?.text = Date().string("MMM dd, yyyy")
                endDateUTC = Date().dateToString(format: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
            }
        }
    }
    
    //MARK: => Action Methods
    @IBAction func btnAddOrUpdateAction() {
        switch checkValidations() {
        case .success:
            //=> All cases are good to go - hit api
            apiAddEditExperience()
        case .failure(let msg): msg.toast()
        }
    }
    
    @IBAction func btnCancelAction() {
        self.clearAllFields()
        self.btnCancel?.isHidden = true
    }
    
    @IBAction func presentlyPlayingAction(_ sender: UIButton) {
        //        sender.isSelected = !sender.isSelected
        if self.selectedCheckBox == true {
            isCurrentlyPlaying = !sender.isSelected
            btnCheckImage.isSelected = sender.isSelected
            return
        }
        if ((tableViewDataSource?.items as? [Team])?.first(where: {^$0.isPresent})) != nil{
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Present already exists".localized, type: .info)
            return;
        }
        
      
    }
    
    //MARK: - Api userProfile
    func apiUserProfileData () {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: HomeEndPoint.userProfileData(playerId: profileModel?.data?._id ,offset: String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response
            {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? Profilemodel else {return}
                updatedProfileData.data = responses.data
                let nc = NotificationCenter.default
                nc.post(name: Notification.Name("updateHeader"), object: nil)
                self?.teams = responses.data?.info?.teams?.reversed() ?? []
                self?.expectedTableHeight =  ^self?.teams.count.toCGFloat * ^self?.kExpectedCellHeight
                self?.tableViewDataSource?.items = self?.teams
                self?.tableViewDataSource?.tableView?.reloadData()
                
                self?.actionClosure?(responses)
                
            case.failure(let str, let msg):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }  }, loader: false)
    }
}



//MARK:- FUNCTION
extension EditWhoIPlayedForVC{
    
    fileprivate func textAlignmentLanguageChange(){
        
        if L102Language.isRTL {
            txfTeamName?.textAlignment = .right
            txfStartDate?.textAlignment = .right
            txfEndDate?.textAlignment = .right
        
        } else {
            txfTeamName?.textAlignment = .left
            txfStartDate?.textAlignment = .left
            txfEndDate?.textAlignment = .left
           
            
        }
        
    }
    
    
}
