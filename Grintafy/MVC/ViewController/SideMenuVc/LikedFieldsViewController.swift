//
//  LikedFieldsViewController.swift
//  Grintafy
//
//  Created by OSX on 20/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class LikedFieldsViewController: BaseViewController , fieldDetailViewControllerDelegate , FieldCellDelegate {
    
    //MARK: - Outlets
    @IBOutlet weak var viewMainPlaceholder: UIView!
    @IBOutlet weak var likedFieldsTblView: UITableView!
    @IBOutlet weak var imageViewProfilePic: GrintafyPlayerCardImageView!
    @IBOutlet weak var vwHeader: UIView!

    //MARK: - Properties
    
    var likedFieldsDataSource : TableViewDataSource?
    var arrLikedFields = [FieldsData]()
    var pageNo = 1
    
    var isLoaderNeeded  = true
    var isReloadApi = false
    
    let disposeBag = DisposeBag()
    var isFirstTime:Bool = true
    var isFetching = false
    var isNoMoreData = false
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.otherHeaderViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        }

    //MARK: - Life Cycle Function
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        configureLikedFieldsTable()
        footerRefresh()
        tableViewHeaderRefresh(likedFieldsTblView)
        self.apiLikedFields(pageNo: 1)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let model = UserSingleton.shared.loggedInUser?.data {
            imageViewProfilePic.data = model
            imageViewProfilePic?.loadImageWithUrl(with: URL.init(string: model.profilePicURL?.thumbnail ?? ""), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
            imageViewProfilePic?.shield = ^model.shield
            imageViewProfilePic?.isFemale = ^model.isFemale
        }
        
        if (isReloadApi && isFirstTime == false){
            self.pageNo = 1
            self.apiLikedFields(pageNo: 1)
            
        }
        
        isFirstTime = false
    }
    
    //Header Refresh for Table View for post request
    func tableViewHeaderRefresh(_ table: UIScrollView?) {
        
        let header = table?.setUpHeaderRefresh { [weak self] in
        

            self?.isLoaderNeeded = false
            self?.pageNo = 1
            self?.apiLikedFields(pageNo: 1)
            
            
        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }

    
    //MARK: - API's
    func apiLikedFields(pageNo : Int) {
        
        if (pageNo == 1){
            isNoMoreData = false
        }
        
        if (isNoMoreData){
            self.likedFieldsTblView.endFooterRefreshing()
            return
        }
        
        self.isFetching = true
        
        APIManager.shared.request(with: HomeEndPoint.likedFields(pageNo: nil,fieldId: pageNo == 1 ? nil : self.arrLikedFields.last?._id), completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                self.likedFieldsTblView.endHeaderRefreshing()
                guard let model = responseValue  as? LikedFieldsModel else {return}
                
                guard let arr = model.data else {return}
                
                self.isFetching = false
                
                if(^self.arrLikedFields.count == 0 || self.pageNo == 1) {
                    self.arrLikedFields = arr
                    
                }else {
                    arr.forEach({ (element) in
                        self.arrLikedFields.append(element)
                    })
                }
                
                if (pageNo > 1 && arr.count == 0){
                    self.isNoMoreData = true
                }
                
                self.likedFieldsDataSource?.items = self.arrLikedFields
                self.likedFieldsTblView.reloadData()
                
                self.setTableViewBgView()
                self.likedFieldsTblView.endFooterRefreshing()


                
            case.failure(let str, let msg):
                
                self.likedFieldsTblView.endHeaderRefreshing()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: isLoaderNeeded)
        
    }
    
    // Api Fields Like
    
    func apiLikeField (isLike : String? , fieldId: String?) {
        
        APIManager.shared.request(with: BookAFieldEndPoint.likeFields(fieldId: fieldId, isLike: isLike) , completion: { (response) in
            switch response {
                
            case .success(_):
                
                self.likedFieldsTblView.reloadData()
                self.setTableViewBgView()
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }

    
    
    //MARk: - Function Refresh footer
    func footerRefresh() {
        
        let footer = likedFieldsTblView.setUpFooterRefresh { [weak self] in
            
            //MARK: - Change title pullToRefresh
            
            if (^self?.isFetching == false){
                
                self?.pageNo += 1
                
                guard let page = self?.pageNo else {return}
                self?.isLoaderNeeded = false
                self?.apiLikedFields(pageNo: page)
                
                ez.dispatchDelay(0.8, closure: {
                    self?.likedFieldsTblView.endFooterRefreshing()
                })
            }else{
                self?.likedFieldsTblView.endFooterRefreshing()
                
            }
            
            }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
        }
        
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    //MARK: - Configure Table View
    func configureLikedFieldsTable() {
        
        likedFieldsTblView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 0, right: 0)
        
        likedFieldsDataSource = TableViewDataSource.init(items:  arrLikedFields , tableView: likedFieldsTblView, cellIdentifier: CellIdentifiers.FieldListTableCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            let cell = cell as? FieldListTableViewCell
            
            if let indexPath = indexpath  {
                
                cell?.configureCell (model : item as? FieldsData , indexPath : indexPath)
                cell?.delegate = self
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            if let dateJson = self.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString]) {
            
                self.getFieldDetails(grpId: ^self.arrLikedFields[indexPath.row].fieldId , index: indexPath.row , dates : dateJson ,  isFromDiscoverTab : true , bookingDetail: (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil) , delegate : self , indexPath : indexPath, isHideBottomBtn: false) // definition in Base Class
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
            if indexPath.row >= self.likedFieldsTblView.numberOfRows(inSection: 0) - 1 && !self.isFetching {
                
                self.isLoaderNeeded = false
                self.pageNo += 1
                
                self.apiLikedFields(pageNo: self.pageNo)
                
            }
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            
            return nil
        })
        likedFieldsTblView.delegate = likedFieldsDataSource
        likedFieldsTblView.dataSource = likedFieldsDataSource
    }
    
    
    // TableView Handling
    func setTableViewBgView () {
        
        if (self.likedFieldsDataSource?.items?.count == 0) {
            
            self.viewMainPlaceholder.isHidden = false
            
            self.likedFieldsDataSource?.items = []
            self.likedFieldsTblView.reloadData()
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RELOAD_MY_ACTIVITIES_STATUS"), object: nil)
            
        } else {
            
            self.viewMainPlaceholder.isHidden = true
            
        }
        
    }
    
    //MARK: - Fields Cell Delegate
    
    func actionLikeAndShare(indexpath : IndexPath? , tag : Int?) {
        
        guard let indexPath = indexpath else {return}
        
        if let model = self.likedFieldsDataSource?.items?[indexPath.row] as? FieldsData  {
            
            switch tag {
            case 1?:
                self.handleFieldsLikeFeature(indexPath : indexPath , model : model)
                
            case 2?:
                self.handleShare(indexPath : indexPath , model : model)
                
            default: break
            }
        }
    }
    
    // MARK: - Handle Fields Feature - Like  Share
    func handleFieldsLikeFeature (indexPath  : IndexPath , model : FieldsData) {
        
        arrLikedFields.remove(at: indexPath.row)
        likedFieldsDataSource?.items?.remove(at: indexPath.row)
        
        apiLikeField(isLike : "false" , fieldId: model.fieldId)
    }
    
    
    // Field share feature
    func handleShare(indexPath  : IndexPath , model : FieldsData) {
        
        guard let fieldId = model.fieldId else {return}
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.fieldShared.rawValue , id : fieldId, txt: ^model.name)
    }

    
    //MARK: - fieldDetailViewControllerDelegate
    func fieldLike (indexPath : IndexPath , isLiked : Bool?) {
    
        let model = self.arrLikedFields[indexPath.row]
        model.isLiked = isLiked
        likedFieldsTblView.reloadRows(at: [indexPath], with: .none)
    }
}
