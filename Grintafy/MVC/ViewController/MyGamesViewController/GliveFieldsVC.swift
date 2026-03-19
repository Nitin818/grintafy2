//
//  GliveFieldsVC.swift
//  Grintafy
//
//  Created by Kamal on 12/06/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class GliveFieldsVC: FieldsListViewController {

    @IBOutlet var vwHeader: UIView!

    var fieldId: String?

    override func viewDidLoad() {
        super.viewDidLoad()

        vwHeader.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)  : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        tableViewFieldList?.tableFooterView = UIView()
        // Do any additional setup after loading the view.
    }
    
    override func initialSetUp() {
        configureBookTableView(arr: arrayFieldsList)
        footerRefresh()
        apiListFields()
        isDiscoverFields  = true
        
        if let dateJson = self.convertArrayIntoJson(array: isDiscoverFields ? [(Date().millisecondsSince1970).toString] : bookAFieldData?.dateArray as? [String]) {
            
            if let millsec = bookAFieldData?.dateArray as? [String]{
                
                selectedDay =  millsec[0].miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : "en_US")
            }
            
            dateArrayDateString = dateJson
        }
    }
    
    override func footerRefresh() {
        _ = tableViewFieldList?.setUpFooterRefresh { [weak self] in
            
            self?.index += 10.0 // skip Limit
            
            self?.isFooterRefresh = true
            self?.apiListFields()
        }
    }
    
    
    //=> API Requests
    func apiListFields() {
        let router = GLiveEndPoint.bookNextGameListing(fieldId: fieldId, limit: 10, skip: Int(index))
        APIManager.shared.request(with: router , completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? FieldsListModel else {return}
                guard let arr = responses.data?.fields else {return}
   //             self.arrayFieldsList = []
                if(^self.arrayFieldsList.count == 0) {
                    self.arrayFieldsList = arr
                }else {
                    arr.forEach({ (element) in
                        self.arrayFieldsList.append(element)
                    })
                }
                
                if(self.arrayFieldsList.count == 0) {
                    self.setTableViewBgView()
                    
                }else {
                    if arr.count != 0 {
                        
                        self.fieldListDataSource?.items = self.arrayFieldsList
                        self.fieldListDataSource?.tableView?.reloadData()
                    }
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: index == 1 ? true : false)
    }
}
