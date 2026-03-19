//
//  TopViewController.swift
//  Grintafy
//
//  Created by Apple on 07/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import MXSegmentedPager
import IBAnimatable
import EZSwiftExtensions

class TopViewController: MXSegmentedPagerController {
    
    //MARK: - Outlets
    @IBOutlet var viewHeader: UIView!
    @IBOutlet weak var lblnavTitle: UILabel!
    @IBOutlet weak var tfCityInputView: UITextField!
    @IBOutlet weak var btnBack: UIButton!
    
    //MARK: - Properties
    var topListViewController  =  StoryboardScene.SideMenu.topListViewController.instantiate()
    var type :EliteType?
    var allCityList : [LanguageHandlerString]?
    var arrYearsPastToCurrent:[Int] = []
    
    var pickerView = UIPickerView()
    var pickerViewDataSource: PickerViewCustomDataSource?
    var titleNav = ""
    
    var isFromDiscover:Bool = false
    var isFirstTimeScreeen = true
    
    var hasTopNotch: Bool {
        if #available(iOS 11.0, tvOS 11.0, *) {
            // with notch: 44.0 on iPhone X, XS, XS Max, XR.
            // without notch: 24.0 on iPad Pro 12.9" 3rd generation, 20.0 on iPhone 8 on iOS 12+.
            return UIApplication.shared.delegate?.window??.safeAreaInsets.top ?? 0 > 24
        }
        return false
    }
    
    //MARK: - View Life Cycle
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        if Date().year < 2017{
            
            Alerts.shared.show(alert: "Alert", message: "Please set your clock to current time", type: .info)
            return
        }
        
        arrYearsPastToCurrent = Array(2017...Date().year)
        
        self.intialSetUp()
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
    }
    
    override func viewDidAppear(_ animated: Bool) {
        //        if L102Language.isRTL{
        //            self.segmentedPager.pager.showPage(at: 1, animated: false)
        //            self.segmentedPager.pager.showPage(at: 0, animated: false)
        //        }
        //        else{
        //            self.segmentedPager.pager.showPage(at: /self.arrYearsPastToCurrent.count, animated: false)
        //        }
        
        self.segmentedPager.pager.showPage(at: ^self.arrYearsPastToCurrent.count, animated: false)
        
        if isFromDiscover{
            
            selectedEliteType.citySelected = UserSingleton.shared.loggedInUser?.data?.city
            NotificationCenter.default.post(name: Notification.Name(rawValue: "citySelected") , object: nil , userInfo: nil)
        }
    }
    
    deinit {
        print("Deinit ",self.className)
        
    }
    
    //MARK: - View Setup
    func intialSetUp() {
        
        topListViewController.isFromDiscover = isFromDiscover
        
        self.lblnavTitle.text = titleNav
        self.segmentPagerSetup()
        self.getCities()
        
        if L102Language.isRTL{
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(updateResult), name: NSNotification.Name(rawValue:"showCityPicker"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(hidePicker), name: NSNotification.Name(rawValue:"hideCityPicker"), object: nil)
        
    }
    
    @objc func hidePicker(){
        tfCityInputView.resignFirstResponder()
    }
    
    @objc func updateResult(){
        
        let arrCity = selectedEliteType.allCityList
        
        var  arr = [String]()
        if  L102Language.isRTL {
            arr = arrCity.compactMap{($0.ar)}
        }
        else{
            arr = arrCity.compactMap{($0.en)}
        }
        
        arr.insert("All".localized, at: 0)
        self.configurePickerViewsPlayer(array : arr , textField : tfCityInputView)
    }
    
    func segmentPagerSetup () {
        
        // Parallax Header
        
        segmentedPager.parallaxHeader.view = viewHeader
        
        if hasTopNotch{
            segmentedPager.parallaxHeader.height = 94
            segmentedPager.parallaxHeader.minimumHeight = 94
        }
        else{
            segmentedPager.parallaxHeader.height = 70
            segmentedPager.parallaxHeader.minimumHeight = 70
        }
        
        segmentedPager.pager.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
        
        if #available(iOS 11.0, *) {
            segmentedPager.parallaxHeader.view?.insetsLayoutMarginsFromSafeArea = true
        }
        
        segmentedPager.parallaxHeader.mode = .topFill
        segmentedPager.bounces = false
        
        // Segmented Control customization selectionIndicatorHeight
        segmentedPager.segmentedControl.selectionIndicatorHeight = 1.0
        segmentedPager.segmentedControl.selectionIndicatorEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: -2, right: 0)
        segmentedPager.segmentedControl.selectionIndicatorLocation = .down
        segmentedPager.segmentedControl.backgroundColor = #colorLiteral(red: 0.1674376428, green: 0.1674425602, blue: 0.167439878, alpha: 1)
        self.view.backgroundColor = #colorLiteral(red: 0.1674376428, green: 0.1674425602, blue: 0.167439878, alpha: 1)
        
        //        if L102Language.isRTL{
        //            segmentedPager.segmentedControl.setSelectedSegmentIndex(0, animated: false)
        //        }
        //        else{
        //            segmentedPager.segmentedControl.setSelectedSegmentIndex(UInt(arrYearsPastToCurrent.count), animated: false)
        //        }
        
        //            segmentedPager.segmentedControl.setSelectedSegmentIndex(UInt(arrYearsPastToCurrent.count), animated: false)
        
        
        segmentedPager.segmentedControl.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white.withAlphaComponent(0.44) , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectedTitleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.white , NSAttributedString.Key.font: UIFont(name:AppFontName.bold.get(), size: 14.0)! ]
        segmentedPager.segmentedControl.selectionStyle = .textWidthStripe
        segmentedPager.segmentedControl.selectionIndicatorColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        
        segmentedPager.backgroundColor = #colorLiteral(red: 0.1674376428, green: 0.1674425602, blue: 0.167439878, alpha: 1) //UIColor.KoyomiColor.appDefaultBgColor
        
        //        let screenWidth =   ez.screenWidth - 160.0
        //        segmentedPager.segmentedControlEdgeInsets.left = screenWidth/2
        //        segmentedPager.segmentedControlEdgeInsets.right = screenWidth/2
        
        segmentedPager.segmentedControlEdgeInsets.left = 50.0
        segmentedPager.segmentedControlEdgeInsets.right = 50.0
        segmentedPager.segmentedControl.isHidden = false
        
    }
    
    //MARK:- Configure Picker View -  No Of Players Needed
    func configurePickerViewsPlayer(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = array[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: true)
        pickerView.addKeyboardToolBar()
        
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            
            print(array[index])
            
            if index == 0{
                selectedEliteType.citySelected = nil
            }
            else{
                
                if selectedEliteType.allCityList.count > 0{
                    selectedEliteType.citySelected = selectedEliteType.allCityList[index - 1]
                }
            }
            selectedEliteType.pageNo = 1
            NotificationCenter.default.post(name: Notification.Name(rawValue: "citySelected") , object: nil , userInfo: nil)
            
        })
        
    }
    
    //MARK: - IBActions
    
    @IBAction func actionBack(_ sender: Any) {
        selectedEliteType.pageNo = 1
        self.popVC()
    }
    
    //MARK: - Navigation
    
    //MARK: - Network Manager Calls
    
    func getCities(){
        APIManager.shared.request(with: LoginEndpoint.citiesList(stateId: nil), completion: { [weak self](response) in
            switch response{
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? LocationModal else {return}
                if let list = responses.data{
                    selectedEliteType.allCityList = list
                }
                
            case .failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
        
    }
    
    //MARK: -  Delegate Mehtod Pager
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, titleForSectionAt index: Int) -> String {
        
        //        var arrYearsPast =  L102Language.isRTL ?  (Array(Array(2017...Date().year).reversed())) : (Array(2017...Date().year))
        //
        //        if  L102Language.isRTL{
        //            if index == 0 {
        //                return "All".localized
        //            }
        //            selectedEliteType.year = arrYearsPast[index - 1]
        //            return "\(arrYearsPast[index - 1])"
        //        }
        //        else{
        //            if index == arrYearsPast.count{
        //                return "All".localized
        //            }
        //            selectedEliteType.year = arrYearsPast[index]
        //            return "\(arrYearsPast[index])"
        //        }
        
        
        var arrYearsPast = Array(2017...Date().year)
        
        
        if index == arrYearsPast.count{
            return "All".localized
        }
        selectedEliteType.year = arrYearsPast[index]
        return "\(arrYearsPast[index])"
        
        
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, didScrollWith parallaxHeader: MXParallaxHeader) {
        var alphaColor: CGFloat = 0.1
    }
    
    public override func segmentedPager(_ segmentedPager: MXSegmentedPager, didSelectViewWith index: Int) {
        
        tfCityInputView.resignFirstResponder()
        //
        //        if L102Language.isRTL{
        //
        //            if isFirstTimeScreeen && (index != 0 ){
        //                return
        //            }
        //
        //            isFirstTimeScreeen = false
        //            selectedEliteType.pageNo = 1
        //            selectedEliteType.indx = index
        //
        //        }
        //        else{
        //            if isFirstTimeScreeen && (index != arrYearsPastToCurrent.count ){
        //                return
        //            }
        //
        //            isFirstTimeScreeen = false
        //            selectedEliteType.pageNo = 1
        //            selectedEliteType.indx = index
        //        }
        
        if isFirstTimeScreeen && (index != arrYearsPastToCurrent.count ){
            return
        }
        
        isFirstTimeScreeen = false
        selectedEliteType.pageNo = 1
        selectedEliteType.indx = index
        
        NotificationCenter.default.post(name: Notification.Name(rawValue: "updateEliteResults") , object: nil , userInfo: nil)
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, willDisplayPage page: UIView, at index: Int) {
        
    }
    
    public override func numberOfPages(in segmentedPager: MXSegmentedPager) -> Int {
        
        if (Date().year <= 2017){
            
            let arrYearsPast = Array(2017...2022)
            return arrYearsPast.count + 1
            
        }else{
            
            let arrYearsPast = Array(2017...Date().year)
            return arrYearsPast.count + 1
            
        }
        
    }
    
    override func segmentedPager(_ segmentedPager: MXSegmentedPager, segueIdentifierForPageAt index: Int) -> String {
        return "mx_segue"
    }
}
