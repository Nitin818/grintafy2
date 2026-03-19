//
//  ProfileVisitListViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 27/02/23.
//  Copyright © 2023 com.example. All rights reserved.
//


import UIKit
import PullToRefreshKit
import EZSwiftExtensions

class ProfileVisitListViewController: BaseViewController{
    
   
    enum Section: CaseIterable {
        case all
        
    }
 
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var heightConstraintBottom: NSLayoutConstraint!
    //MARK:- Outlets
    @IBOutlet weak var viewMainHeader: UIView!
    
    //MARK:- Properties
    private let cellReuseIdentifier = "ProfileViewerTableViewCell"
    private lazy var dataSource = makeDataSource()
    
    var arrayList:[ProfileViewerData] = []{
        
        didSet{
            
//            self.viewMainPlaceholder.isHidden = arrayTransactions.isEmpty == false
            
        }
        
    }
    var isFirstTime:Bool = true
    var pageNo:Int = 1
    var totalViews:Int?{
        didSet{
//            lblTitle.text = [String(describing: ^totalViews),"Views".localized].joined(separator: " ")
        }
    }
    var date:String?
    //MARK:- View controller lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
    
        EventsManager.logEvent(withNameString: "profile_view_people", infoDictionary: nil)
//        if (UserSingleton.shared.isGrintafyPlus){
//            heightConstraintBottom.constant = 0
//            viewBottom.isHidden = true
//        }else{
//            heightConstraintBottom.constant = 148
//            viewBottom.isHidden = false
//        }
        
        tableView.registerCell(cellReuseIdentifier)
        tableView.dataSource = dataSource
        tableView.delegate = self
        footerRefresh()
        getList()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tableView.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            self?.pageNo += 1
            self?.getList()
            
        }
        
    }
    
    func update(items:[ProfileViewerData], animate: Bool = true) {
        
        let filteredItems = items.filter { $0._id != nil }

           // Remove duplicates based on _id
           var uniqueItemsDict = [String: ProfileViewerData]()
           for item in filteredItems {
               if let id = item._id {
                   uniqueItemsDict[id] = item
               }
           }
        
        let uniqueItems = Array(uniqueItemsDict.values)


        var snapshot = NSDiffableDataSourceSnapshot<Section, ProfileViewerData>()
        snapshot.appendSections([.all])
        
        snapshot.appendItems(uniqueItems, toSection: .all)
        
        dataSource.apply(snapshot, animatingDifferences: animate)
    }
    
    func makeDataSource() -> UITableViewDiffableDataSource<Section, ProfileViewerData> {
        let reuseIdentifier = cellReuseIdentifier
        
        return UITableViewDiffableDataSource(
            tableView: tableView,
            cellProvider: { tableView, indexPath, contact in
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? ProfileViewerTableViewCell
                
                cell?.configureCell(data: contact)
//                cell?.configureCell(data: contact)
                
                
                return cell
            }
        )
    }
    
    //MARK:- Button Actions
    
    @IBAction func didTapSubscribe(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)
        
    }
    
    func getList() {
        
        APIManager.shared.request(with: HomeEndPoint.profileVisits(pageNo: pageNo, date: date) , completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ProfileViewerRoot else {return}
                guard let list = responses.list else {return}
                
                self?.totalViews = ^responses.count
                
                if (^self?.pageNo == 1){
                    
                    self?.arrayList = list
                    
                }else{
                    
                    self?.arrayList.append(contentsOf: list)
                    
                }
                
                if (list.isEmpty){
                    
                    self?.tableView.switchRefreshFooter(to: .noMoreData)
                    
                }else{
                    
                    self?.tableView.switchRefreshFooter(to: .normal)
                    
                }
                self?.update(items: self?.arrayList ?? [], animate: false)
                

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: self.pageNo == 1)
 
    }
}

extension ProfileVisitListViewController:UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 56
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        
    }
}
