//
//  NewSearchVC.swift
//  Grintafy
//
//  Created by admin on 01/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//



/*import UIKit
import SquareMosaicLayout
import EZSwiftExtensions
import Alamofire
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class NewSearchVC: SJSegmentedViewController, DelegateGetSearchText , SearchResultsViewControllerDelegate, SearchHeaderUpdateDelegate  {
 
    @IBOutlet var collectionViewSearch: UICollectionView!
    
    var selectedSegment         : SJSegmentTab?
    var headerController        : NewSearchHeaderVC?
    var gamesSearchResultVC     : NewSearchResultsVC?
    var fieldsSearchResultVC    : NewSearchResultsVC?
    var usersSearchResultVC     : NewSearchResultsVC?
    var tryoutsSearchResultVC   : NewSearchResultsVC?

    
    // MARK: - Property
    var fromTag:ENUM_TAG_TYPE?
    var searchText = ""
    var previousSearchText = ""
    var previousSearchFieldText = ""
    var previousSearchGameText = ""
    var previousSearchTryoutText = ""
    var pagination = false
    var paginationField = false
    var paginationGame = false
    var paginationTryout = false
    var pageNo: Int = 1
    var pageNoField: Int = 1
    var pageNoGames: Int = 1
    var pageNoTryout: Int = 1
//    var searchPlayerResults = [PlayerIdData]()
    var isLoadingMoreData = false
    var totalCount: Int = 0
    var totalCountField: Int = 0
    var totalCountGame:Int = 0
    var totalCountTryout:Int = 0
    let disposeBag = DisposeBag()
    var searchPlayerResults = [PlayerIdData]()
    var searchFieldResults = [DescriptionData]()
    var searchGameResults = [GameDetailData]()
    var searchTryoutResults = [GameDetailData]()
    var type : NewSearchType = .users
    var firstTime = true
    var firstTimeField = true
    var firstTimeGame = true
    var firstTimeTryout = true
    
    var hasTopNotch: Bool {
            if #available(iOS 11.0, tvOS 11.0, *) {
                // with notch: 44.0 on iPhone X, XS, XS Max, XR.
                // without notch: 24.0 on iPad Pro 12.9" 3rd generation, 20.0 on iPhone 8 on iOS 12+.
                return UIApplication.shared.delegate?.window??.safeAreaInsets.top ?? 0 > 24
            }
            return false
        }
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    override func viewDidLoad() {
        
        self.segmentSelectedTitleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        self.segmentTitleColor = AppMode.isDarkMode ? UIColor.lightGray : UIColor.darkGray
        setupChilds()
        headerController?.delegateGetSearchText = self
        
        super.viewDidLoad()
        setUpTheme()
        
        self.intialSetUp()
        
//        let mosaicLayout = Layout(.vertical, pattern: VerticalMosaicPattern())
//        self.collectionViewSearch?.collectionViewLayout = mosaicLayout
//        self.collectionViewSearch.contentInset = .zero
//        self.view.bringSubviewToFront(self.collectionViewSearch)
       
        
        if !searchText.isBlank{
            
            headerController?.searchBar?.text = searchText
            getSearchText(text: searchText)
            
            ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
                
                if self?.fromTag == .hash{
                    
//                    if ^L102Language.isRTL{
//
////                        self?.setSelectedSegmentAtArabic(4,animated: true)/^todo sj
//
//                    }else{
                        
                        self?.setSelectedSegmentAt(0, animated: true)
                        
//                    }
                    
                    
                }else if self?.fromTag == .mention{
                    
//                    if ^L102Language.isRTL{
//
////                        self?.setSelectedSegmentAtArabic(1, animated: true)//todo sj
//
//
//                    }else{
                        
                        self?.setSelectedSegmentAt(4, animated: true)
                        
                        
                        
//                    }
                    
                }
            }
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        NotificationCenter.default.removeObserver(self)
    }
    
    func setupChilds() {
        
        gamesSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        gamesSearchResultVC?.type = NewSearchType.games
        gamesSearchResultVC?.delegate = self
        gamesSearchResultVC?.delegate1 = self
        gamesSearchResultVC?.title = "Games".localized //+ "(0)"
        
        fieldsSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        fieldsSearchResultVC?.type = NewSearchType.fields
        fieldsSearchResultVC?.delegate = self
        fieldsSearchResultVC?.delegate1 = self
        fieldsSearchResultVC?.title = "string.fields".localized //+ "(0)"
        
        usersSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        usersSearchResultVC?.type = NewSearchType.users
        usersSearchResultVC?.delegate = self
        usersSearchResultVC?.delegate1 = self
        usersSearchResultVC?.title = "Users".localized //+ "(0)"
        
        tryoutsSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        tryoutsSearchResultVC?.type = NewSearchType.tryouts
        tryoutsSearchResultVC?.delegate = self
        tryoutsSearchResultVC?.delegate1 = self
        tryoutsSearchResultVC?.title = "Tryouts".localized //+ "(0)"
        
        setUpPagination()
    }
    
    
    func intialSetUp() {
        
        if L102Language.isRTL {
            
          //  self.delegate?.didMoveToPage!(usersSearchResultVC!, segment: self.segments[4], index: 0)
//            self.setSelectedSegmentAtArabic(4 , animated: true)//todo sj
            
        }
    }
    
    func searchTitleWithCount (titleText : String ,titleCount : String , index : Int) {
        segments[index].setTitle(titleText)
    }
    
    
   /* func setUpPagination() {
        headerController =  StoryboardScene.Home2.searchHeaderViewController.instantiate()
        headerViewController = headerController
        headerViewHeight = UIScreen.main.bounds.height >= 812 ? 100.0 : 76.0  //NavigationBar Height + Status Bar Height
        
        guard let gamesVC = gamesSearchResultVC, let fieldVC = fieldsSearchResultVC , let userVC = usersSearchResultVC ,let tryoutsVC = tryoutsSearchResultVC else {return}
        headerViewOffsetHeight = UIScreen.main.bounds.height >= 812 ? 100.0 : 76.0
        segmentControllers = [userVC, fieldVC, gamesVC, tryoutsVC]
        self.segmentViewHeight = 44
        guard let font = UIFont(name: HelperNames.fontName.get(), size: 14) else {return}
        segmentTitleFont = font
        selectedSegmentViewColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)  //.white
        segmentBackgroundColor = UIColor(r: 26, g: 26, b: 26, a: 1)
        selectedSegmentViewHeight = 1.0
        //        segmentViewOffsetWidth = 50.0//todo sj
        segmentTitleColor = AppMode.isDarkMode ? .white :#colorLiteral(red: 0.1726308763, green: 0.1726359427, blue: 0.1726332307, alpha: 0.6612264555)
        // selectedSegmentViewColor = AppMode.isDarkMode ? .white :.black
        segmentShadow = AppMode.isDarkMode ? SJShadow.dark(): SJShadow.light()
 
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.segmentedScrollView.frame.origin.y = 20
            self.segmentedScrollView.layoutIfNeeded()
        }
        
        showsHorizontalScrollIndicator = false
        showsVerticalScrollIndicator   = false
        delegate = self
    }*/
    
    func setUpPagination() {
            headerController =  StoryboardScene.Home2.newSearchHeaderViewController.instantiate()
            headerViewController = headerController
            headerViewHeight = hasTopNotch ? 120 : 76.0//UIScreen.main.bounds.height >= 812 ? 100.0 : 76.0  //NavigationBar Height + Status Bar Height
            
            guard let gamesVC = gamesSearchResultVC, let fieldVC = fieldsSearchResultVC , let userVC = usersSearchResultVC ,let tryoutsVC = tryoutsSearchResultVC else {return}
            headerViewOffsetHeight = hasTopNotch ? 120 : 76.0//UIScreen.main.bounds.height >= 812 ? 100.0 : 76.0
            segmentControllers = [userVC, gamesVC, tryoutsVC] //[userVC, fieldVC, gamesVC, tryoutsVC]
            self.segmentViewHeight = 44
            guard let font = UIFont(name: HelperNames.fontName.get(), size: 14) else {return}
            segmentTitleFont = font
            selectedSegmentViewColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)  //.white
       
            segmentBackgroundColor = UIColor(r: 26, g: 26, b: 26, a: 1)
            selectedSegmentViewHeight = 1.0
            //        segmentViewOffsetWidth = 50.0//todo sj
            segmentSelectedTitleColor = AppMode.isDarkMode ? .white :#colorLiteral(red: 0.1726308763, green: 0.1726359427, blue: 0.1726332307, alpha: 0.6612264555)
            segmentTitleColor = UIColor(hexString: "CCCCCC")
            // selectedSegmentViewColor = AppMode.isDarkMode ? .white :.black
           // segmentShadow = AppMode.isDarkMode ? SJShadow.dark(): SJShadow.light()
        segmentShadow = SJShadow.init(offset: CGSize.init(width: 1, height: 1), color: UIColor(hexString: "#333333"), radius: 0.5, opacity: 1)
              //segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
     
    //        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
    //            self.segmentedScrollView.frame.origin.y = 20
    //            self.segmentedScrollView.layoutIfNeeded()
    //        }
            
            showsHorizontalScrollIndicator = false
            showsVerticalScrollIndicator   = false
            delegate = self
        }
    
    var clickSearchBar  = false
    
    //MARK: - Search Text Delegate
    func getSearchText(text: String) {
        
       
        if previousSearchText == ""{
            previousSearchText = text
        }
        
        if previousSearchFieldText == ""{
            previousSearchFieldText = text
        }
        
        if previousSearchGameText == ""{
            previousSearchGameText = text
        }
        
        if previousSearchTryoutText == ""{
            previousSearchTryoutText = text
        }
        
        searchText = text
        
        clickSearchBar = true
        
        if text.isEmpty {
            headerController?.searchBar?.resignFirstResponder()
            self.EmptyTableData()
        } else {
            switch self.type {
            case .games:
                searchGameResults.removeAll()
                gamesSearchResultVC?.searchGameResults.removeAll()
                paginationGame = false
                pageNoGames = 1
                totalCountGame = 0
//                gamesSearchResultVC?.lblSearchCount.text = ""
//                gamesSearchResultVC?.viewNoData.isHidden = true
                searchGameApi(txtSearch: text)
            case .fields:
                searchFieldResults.removeAll()
                fieldsSearchResultVC?.searchFieldResults.removeAll()
                paginationField = false
                pageNoField = 1
                totalCountField = 0
                searchFieldApi(txtSearch: text)
            case .users:
                searchPlayerResults.removeAll()
                usersSearchResultVC?.searchPlayerResults.removeAll()
                pagination = false
                pageNo = 1
                totalCount = 0
                searchUserApi(txtSearch: text)
//                usersSearchResultVC?.pagination = false
//                usersSearchResultVC?.pageNo = 1
//                usersSearchResultVC?.searchPreviousText = text
//                usersSearchResultVC?.searchApi(txtSearch: text)
            case .tryouts:
                searchTryoutResults.removeAll()
                tryoutsSearchResultVC?.searchTryoutResults.removeAll()
                paginationTryout = false
                pageNoTryout = 1
                totalCountTryout = 0
                searchTryoutApi(txtSearch: text)
            }
        }
    }
    
    func EmptyTableData () {
        self.gamesSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.gamesSearchResultVC?.searchTblview.reloadData()
        self.gamesSearchResultVC?.SetupEmptySearchResultLabel()
        self.gamesSearchResultVC?.lblSearchCount.text = ""
        self.gamesSearchResultVC?.viewNoData.isHidden = true
        
        self.fieldsSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.fieldsSearchResultVC?.searchTblview.reloadData()
        self.fieldsSearchResultVC?.SetupEmptySearchResultLabel()
        self.fieldsSearchResultVC?.lblSearchCount.text = ""
        self.fieldsSearchResultVC?.viewNoData.isHidden = true
        
        self.usersSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.usersSearchResultVC?.searchTblview.reloadData()
        self.usersSearchResultVC?.SetupEmptySearchResultLabel()
        self.usersSearchResultVC?.lblSearchCount.text = ""
        self.usersSearchResultVC?.viewNoData.isHidden = true
        
        self.tryoutsSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.tryoutsSearchResultVC?.searchTblview.reloadData()
        self.tryoutsSearchResultVC?.SetupEmptySearchResultLabel()
        self.tryoutsSearchResultVC?.lblSearchCount.text = ""
        self.tryoutsSearchResultVC?.viewNoData.isHidden = true
    }
    
    //MARK: - refreshSearchViewControllerDelegate
    func refreshSearchViewController() {
        self.getSearchText(text: searchText)
    }
    
    //MARK: UpdateSearchDataDelegate
    func updateSearchData(type: NewSearchType) {
        pagination = false
        searchUserApi(txtSearch: searchText)
    }
    
    func updateUI() {
//        self.segmentedScrollView.frame.origin.y = 20
//        self.segmentedScrollView.layoutIfNeeded()
    }
}


extension NewSearchVC: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
//        if selectedSegment != nil {
//            selectedSegment?.titleColor(AppMode.isDarkMode ? .white : #colorLiteral(red: 0.1726308763, green: 0.1726359427, blue: 0.1726332307, alpha: 0.6612264555))
//        }
//        
//        if segments.count > 0 {
//            selectedSegment = segments[index]
//            selectedSegment?.titleColor(AppMode.isDarkMode ? .white : .black)
//        }
        
        
        if selectedSegment != nil {
            selectedSegment?.titleColor(UIColor(hexString: "CCCCCC"))
            //selectedSegment?.titleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.4397474315))
        }
        
        if segments.count > 0 {
            selectedSegment = segments[index]
            selectedSegment?.titleColor(.white)
        }
        
        
        if let typeValue = controller as? NewSearchResultsVC{
            self.type = typeValue.type
            switch type {
            case .games:
                if clickSearchBar == true{
                    pageNoGames = 1
                }
                paginationGame = false
                searchGameApi(txtSearch: searchText)
            case .fields:
                if clickSearchBar == true{
                    pageNoField = 1
                }
                paginationField = false
                searchFieldApi(txtSearch: searchText)
            case .users:
                if clickSearchBar == true{
                    pageNo = 1
                }
                pagination = false
                searchUserApi(txtSearch: searchText)
            case .tryouts:
                if clickSearchBar == true{
                    pageNoTryout = 1
                }
                paginationTryout = false
                searchTryoutApi(txtSearch: searchText)
            }
        }
    }
}


//MARK: Search Api's
extension NewSearchVC {
    func searchUserApi(txtSearch:String) {
        if txtSearch != ""{
            if pagination == false{
                //                if searchText == txtSearch{
                //                    return
                //                }
//                if !searchPlayerResults.isEmpty, totalCount <= searchPlayerResults.count {
//                    return
//                }
                if firstTime == true{
                    firstTime = false
                    APIManager.shared.request(with: HomeEndPoint.searchNewPlayer(pageNo: pageNo, search: txtSearch, type: "player"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchResponse(response: response)
                        
                    }, loader: (pageNo == 1))
                }else{
                    if previousSearchText == searchText{
                        return
                    }
                    previousSearchText = searchText
                    APIManager.shared.request(with: HomeEndPoint.searchNewPlayer(pageNo: pageNo, search: txtSearch, type: "player"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchResponse(response: response)
                        
                    }, loader: (pageNo == 1))
                }
            }else{
                if pagination == true{
                    APIManager.shared.request(with: HomeEndPoint.searchNewPlayer(pageNo: pageNo, search: txtSearch, type: "player"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchResponse(response: response)
                        
                    }, loader: (pageNo == 1))
                }
            }
        }
    }
    
    func searchFieldApi(txtSearch:String) {
        if txtSearch != ""{
//            fieldsSearchResultVC?.lblSearchCount.text = "\(totalCountField)" + " Fields found for you"
            if paginationField == false{
//                if !searchFieldResults.isEmpty, totalCountField <= searchFieldResults.count {
//                    return
//                }
                
                if firstTimeField == true{
                    firstTimeField = false
                    APIManager.shared.request(with: HomeEndPoint.searchNewField(pageNo: pageNoField, search: txtSearch, type: "field"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchFieldResponse(response: response)
                        
                    }, loader: (pageNoField == 1))
                }else{
                    if previousSearchFieldText == searchText{
                        return
                    }
                    previousSearchFieldText = searchText
                    APIManager.shared.request(with: HomeEndPoint.searchNewField(pageNo: pageNoField, search: txtSearch, type: "field"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchFieldResponse(response: response)
                        
                    }, loader: (pageNoField == 1))
                }
                
            }else{
                if paginationField == true{
                    APIManager.shared.request(with: HomeEndPoint.searchNewField(pageNo: pageNoField, search: txtSearch, type: "field"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchFieldResponse(response: response)
                        
                    }, loader: (pageNoField == 1))
                }
                
                
            }
        }
    }
    
    func searchGameApi(txtSearch:String) {
        if txtSearch != ""{
            if paginationGame == false{
//                if !searchGameResults.isEmpty, totalCountGame <= searchGameResults.count {
//                    return
//                }
                
                if firstTimeGame == true{
                    firstTimeGame = false
                    APIManager.shared.request(with: HomeEndPoint.searchNewGame(pageNo: pageNoGames, search: txtSearch, type: "game"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchGameResponse(response: response)
                        
                    }, loader: (pageNoGames == 1))
                }else{
                    if previousSearchGameText == searchText{
                        return
                    }
                    previousSearchGameText = searchText
                    APIManager.shared.request(with: HomeEndPoint.searchNewGame(pageNo: pageNoGames, search: txtSearch, type: "game"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchGameResponse(response: response)
                        
                    }, loader: (pageNoGames == 1))
                }
                
            }else{
                if paginationGame == true{
                    APIManager.shared.request(with: HomeEndPoint.searchNewGame(pageNo: pageNoGames, search: txtSearch, type: "game"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchGameResponse(response: response)
                        
                    }, loader: (pageNoGames == 1))
                }
            }
        }
    }
    
    
    func searchTryoutApi(txtSearch:String) {
        if txtSearch != ""{
            //            if !searchPlayerResults.isEmpty, totalCount <= searchPlayerResults.count {
            //                return
            //            }
            if paginationTryout == false{
                
                if firstTimeTryout == true{
                    firstTimeTryout = false
                    APIManager.shared.request(with: HomeEndPoint.searchNewTryout(pageNo: pageNoTryout, search: txtSearch, type: "tryout"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchTryoutResponse(response: response)
                        
                    }, loader: (pageNoTryout == 1))
                }else{
                    if previousSearchTryoutText == searchText{
                        return
                    }
                    previousSearchTryoutText = searchText
                    APIManager.shared.request(with: HomeEndPoint.searchNewTryout(pageNo: pageNoTryout, search: txtSearch, type: "tryout"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchTryoutResponse(response: response)
                        
                    }, loader: (pageNoTryout == 1))
                }
            }else{
                if paginationTryout == true{
                    APIManager.shared.request(with: HomeEndPoint.searchNewTryout(pageNo: pageNoTryout, search: txtSearch, type: "tryout"), completion: { [weak self] (response) in
                        //  self?.isLoadingMoreData = false
                        self?.handleSearchTryoutResponse(response: response)
                        
                    }, loader: (pageNoTryout == 1))
                }
            }
        }
    }
    
    func handleSearchResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let playerData = data as? SearchPlayerData, let list = playerData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            self.pagination = false
            if pageNo == 1{
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
               totalCount = list.count
                searchPlayerResults = list
                usersSearchResultVC?.searchPlayerResults = list
                usersSearchResultVC?.usersSearchTableViewSetup(arr: usersSearchResultVC!.searchPlayerResults,count: totalCount)
                
                    //usersSearchResultVC?.lblSearchCount.text = "\(totalCount)" + " Users found for you"
                }
            }else{
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCount = totalCount + list.count
                searchPlayerResults = searchPlayerResults + list
                usersSearchResultVC?.searchPlayerResults = usersSearchResultVC!.searchPlayerResults + list
                usersSearchResultVC?.usersSearchTableViewSetup(arr: usersSearchResultVC!.searchPlayerResults,count: totalCount)
              
                   // usersSearchResultVC?.lblSearchCount.text = "\(totalCount)" + " Users found for you"
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                if searchPlayerResults.count == 0 {
                   // usersSearchResultVC?.lblSearchCount.isHidden = true
                    usersSearchResultVC?.viewNoData.isHidden = false
                }else{
                   // usersSearchResultVC?.lblSearchCount.isHidden = false
                    usersSearchResultVC?.viewNoData.isHidden = true
                }
            }
            if list.isEmpty{
                self.usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            }else{
                self.usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)
            }
            
            let footerRefreshView = Utility.GetRefreshFooterView()
            usersSearchResultVC?.searchTblview.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                self?.pageNo += 1
                self?.pagination = true
                self?.searchUserApi(txtSearch: self?.searchText ?? "")
            }
            
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.3) {
//                self.segmentedScrollView.frame.origin.y = 20
//                self.segmentedScrollView.layoutIfNeeded()
            }
            // usersSearchResultVC?.searchTblview.reloadData()
            
            searchPlayerResults = searchPlayerResults + list
          //  collectionViewSearch.reloadData()
            
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func handleSearchFieldResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let fieldData = data as? SearchFieldData, let list = fieldData.list else {
                if pageNoField > 1 {
                    pageNoField -= 1
                }
                return
            }
            paginationField = false
            if pageNoField == 1{
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCountField =  list.count
                fieldsSearchResultVC?.searchFieldResults = list
                searchFieldResults = list
                fieldsSearchResultVC?.fieldsSearchTableViewSetup(arr: fieldsSearchResultVC!.searchFieldResults,count: totalCountField)
             
                   // fieldsSearchResultVC?.lblSearchCount.text = "\(totalCountField)" + " Fields found for you"
                }
            }else{
                
                totalCountField = totalCountField + list.count
                fieldsSearchResultVC?.searchFieldResults = fieldsSearchResultVC!.searchFieldResults + list
                searchFieldResults = searchFieldResults + list
                fieldsSearchResultVC?.fieldsSearchTableViewSetup(arr: fieldsSearchResultVC!.searchFieldResults,count: totalCountField)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [self] in
                   // fieldsSearchResultVC?.lblSearchCount.text = "\(totalCountField)" + " Fields found for you"
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                if searchFieldResults.count == 0 {
                  //  fieldsSearchResultVC?.lblSearchCount.isHidden = true
                    fieldsSearchResultVC?.viewNoData.isHidden = false
                }else{
                   // fieldsSearchResultVC?.lblSearchCount.isHidden = false
                    fieldsSearchResultVC?.viewNoData.isHidden = true
                }
            }
            
            if list.isEmpty{
                self.fieldsSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            }else{
                self.fieldsSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)
            }
            
            let footerRefreshView = Utility.GetRefreshFooterView()
            fieldsSearchResultVC?.searchTblview.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                self?.pageNoField += 1
                self?.paginationField = true
                self?.searchFieldApi(txtSearch: self?.searchText ?? "")
            }

            
        case .failure(let str, _):
            if pageNoField > 1 {
                pageNoField -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func handleSearchGameResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let gameData = data as? SearchGameData, let list = gameData.list else {
                if pageNoGames > 1 {
                    pageNoGames -= 1
                }
                return
            }
            paginationGame = false
            
            if pageNoGames == 1{
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCountGame = list.count
                gamesSearchResultVC?.searchGameResults = list
                searchGameResults = list
                gamesSearchResultVC?.gamesSearchTableViewSetup(arr: gamesSearchResultVC!.searchGameResults,count: totalCountGame)
               
                   // self.gamesSearchResultVC?.lblSearchCount.text = "\(self.totalCountGame)" + " Games found for you"
                }
            }else{
                totalCountGame = totalCountGame + list.count
                gamesSearchResultVC?.searchGameResults = gamesSearchResultVC!.searchGameResults + list
                searchGameResults = searchGameResults + list
                gamesSearchResultVC?.gamesSearchTableViewSetup(arr: gamesSearchResultVC!.searchGameResults,count: totalCountGame)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                   // self.gamesSearchResultVC?.lblSearchCount.text = "\(self.totalCountGame)" + " Games found for you"
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                if searchGameResults.count == 0 {
                   // gamesSearchResultVC?.lblSearchCount.isHidden = true
                    gamesSearchResultVC?.viewNoData.isHidden = false
                }else{
                   // gamesSearchResultVC?.lblSearchCount.isHidden = false
                    gamesSearchResultVC?.viewNoData.isHidden = true
                }
            }

            if list.isEmpty{
                self.gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            }else{
                self.gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)
            }
            
            if !list.isEmpty{
                let footerRefreshView = Utility.GetRefreshFooterView()
                gamesSearchResultVC?.searchTblview.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                    self?.pageNoGames += 1
                    self?.paginationGame = true
                    self?.searchGameApi(txtSearch: self?.searchText ?? "")
                }
            }
            
        case .failure(let str, _):
            if pageNoGames > 1 {
                pageNoGames -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    func handleSearchTryoutResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let tryoutData = data as? SearchTryoutData, let list = tryoutData.list else {
                if pageNoTryout > 1 {
                    pageNoTryout -= 1
                }
                return
            }

            paginationTryout = false
            
            if pageNoTryout == 1{
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                totalCountTryout = list.count
                tryoutsSearchResultVC?.searchTryoutResults = list
                searchTryoutResults = list
                tryoutsSearchResultVC?.tryoutSearchTableViewSetup(arr: tryoutsSearchResultVC!.searchTryoutResults,count: totalCountTryout)
                    //tryoutsSearchResultVC?.lblSearchCount.text = "\(totalCountTryout)" + " Tryouts found for you"
                }
            }else{
                totalCountTryout = totalCountTryout + list.count
                tryoutsSearchResultVC?.searchTryoutResults = tryoutsSearchResultVC!.searchTryoutResults + list
                searchTryoutResults = searchTryoutResults + list
                tryoutsSearchResultVC?.tryoutSearchTableViewSetup(arr: tryoutsSearchResultVC!.searchTryoutResults,count: totalCountTryout)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                    //tryoutsSearchResultVC?.lblSearchCount.text = "\(totalCountTryout)" + " Tryouts found for you"
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [self] in
                if searchTryoutResults.count == 0 {
                    //tryoutsSearchResultVC?.lblSearchCount.isHidden = true
                    tryoutsSearchResultVC?.viewNoData.isHidden = false
                }else{
                   // tryoutsSearchResultVC?.lblSearchCount.isHidden = false
                    tryoutsSearchResultVC?.viewNoData.isHidden = true
                }
            }
                
            if list.isEmpty{
                self.tryoutsSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            }else{
                self.tryoutsSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)
            }
            
            let footerRefreshView = Utility.GetRefreshFooterView()
            tryoutsSearchResultVC?.searchTblview.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
                self?.pageNoTryout += 1
                self?.paginationTryout = true
                self?.searchTryoutApi(txtSearch: self?.searchText ?? "")
            }
            
        case .failure(let str, _):
            if pageNoTryout > 1 {
                pageNoTryout -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    func convertArrayIntoJson(array: [String]?) -> String? {
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            
            var string = String(data: jsonData, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue)) ?? ""
            string = string.replacingOccurrences(of: "\n", with: "") as String
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as String
            string = string.replacingOccurrences(of: "\\", with: "") as String // removes \
            // string = string.replacingOccurrences(of: " ", with: "") as String
            string = string.replacingOccurrences(of: "/", with: "") as String
            
            return string as String
        }
            
        catch let error as NSError {
            
            print(error.description)
            return ""
        }
    }
}*/

import UIKit
import SquareMosaicLayout
import EZSwiftExtensions
import Alamofire
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class NewSearchVC: SJSegmentedViewController,
                   DelegateGetSearchText,
                   SearchResultsViewControllerDelegate,
                   SearchHeaderUpdateDelegate {
    
    //MARK: - refreshSearchViewControllerDelegate
    func refreshSearchViewController() {
     //   self.getSearchText(text: searchText)
    }
    
    //MARK: UpdateSearchDataDelegate
    func updateSearchData(type: NewSearchType) {
        pagination = false
       // searchUserApi(txtSearch: searchText)
    }
    
    func updateUI() {
//        self.segmentedScrollView.frame.origin.y = 20
//        self.segmentedScrollView.layoutIfNeeded()
    }
    

    @IBOutlet var collectionViewSearch: UICollectionView!

    var selectedSegment: SJSegmentTab?
    var headerController: NewSearchHeaderVC?
    var gamesSearchResultVC: NewSearchResultsVC?
    var fieldsSearchResultVC: NewSearchResultsVC?
    var usersSearchResultVC: NewSearchResultsVC?
    var tryoutsSearchResultVC: NewSearchResultsVC?

    // MARK: - Property
    var fromTag: ENUM_TAG_TYPE?
    var searchText = ""
    var previousSearchText = ""
    var previousSearchFieldText = ""
    var previousSearchGameText = ""
    var previousSearchTryoutText = ""

    var pagination = false
    var paginationField = false
    var paginationGame = false
    var paginationTryout = false

    var pageNo = 1
    var pageNoField = 1
    var pageNoGames = 1
    var pageNoTryout = 1

    var totalCount = 0
    var totalCountField = 0
    var totalCountGame = 0
    var totalCountTryout = 0

    let disposeBag = DisposeBag()

    var searchPlayerResults = [PlayerIdData]()
    var searchFieldResults = [DescriptionData]()
    var searchGameResults = [GameDetailData]()
    var searchTryoutResults = [GameDetailData]()

    var type: NewSearchType = .users
    var firstTime = true
    var firstTimeField = true
    var firstTimeGame = true
    var firstTimeTryout = true

    // 🔒 FIX: API RUNNING LOCKS
    private var isUserApiRunning = false
    private var isFieldApiRunning = false
    private var isGameApiRunning = false
    private var isTryoutApiRunning = false
    
    // 🔒 Pagination stop flags
    private var hasMoreUsersData = true
    private var hasMoreFieldsData = true
    private var hasMoreGamesData = true
    private var hasMoreTryoutsData = true

    // 🔒 FIX: LAST SEARCH TEXT
    private var lastProcessedSearchText = ""

    var clickSearchBar = false

    var hasTopNotch: Bool {
        if #available(iOS 11.0, *) {
            return UIApplication.shared.delegate?.window??.safeAreaInsets.top ?? 0 > 24
        }
        return false
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        self.segmentSelectedTitleColor = AppMode.isDarkMode ? .white : .black
        self.segmentTitleColor = AppMode.isDarkMode ? .lightGray : .darkGray

        setupChilds()
        headerController?.delegateGetSearchText = self

        super.viewDidLoad()
        setUpTheme()
    }

    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        themeService.rx
            .bind({ $0.backgroundColor }, to: view.rx.backgroundColor)
            .disposed(by: disposeBag)
    }

    func setupChilds() {
        gamesSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        gamesSearchResultVC?.type = .games
        gamesSearchResultVC?.delegate = self
        gamesSearchResultVC?.delegate1 = self
        gamesSearchResultVC?.title = "Games".localized

        fieldsSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        fieldsSearchResultVC?.type = .fields
        fieldsSearchResultVC?.delegate = self
        fieldsSearchResultVC?.delegate1 = self
        fieldsSearchResultVC?.title = "string.fields".localized

        usersSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        usersSearchResultVC?.type = .users
        usersSearchResultVC?.delegate = self
        usersSearchResultVC?.delegate1 = self
        usersSearchResultVC?.title = "Users".localized

        tryoutsSearchResultVC = StoryboardScene.Home2.newSearchResultsViewController.instantiate()
        tryoutsSearchResultVC?.type = .tryouts
        tryoutsSearchResultVC?.delegate = self
        tryoutsSearchResultVC?.delegate1 = self
        tryoutsSearchResultVC?.title = "Tryouts".localized

        setUpPagination()
    }

    func setUpPagination() {
        headerController = StoryboardScene.Home2.newSearchHeaderViewController.instantiate()
        headerViewController = headerController
        headerViewHeight = hasTopNotch ? 120 : 76
        headerViewOffsetHeight = headerViewHeight

        segmentControllers = [usersSearchResultVC!,
                              gamesSearchResultVC!,
                              tryoutsSearchResultVC!]

        segmentViewHeight = 44
        segmentSelectedTitleColor = .white
        segmentTitleColor = UIColor(hexString: "CCCCCC")
        selectedSegmentViewColor = UIColor.green
        selectedSegmentViewHeight = 1
        segmentBackgroundColor = UIColor(r: 26, g: 26, b: 26, a: 1)
        segmentShadow = SJShadow(offset: CGSize(width: 1, height: 1),
                                 color: UIColor(hexString: "#333333"),
                                 radius: 0.5,
                                 opacity: 1)

        delegate = self
    }
    
    func EmptyTableData() {

        if let vc = gamesSearchResultVC, vc.isViewLoaded {
            vc.searchResultstDataSource?.items = []
            vc.searchTblview.reloadData()
            vc.SetupEmptySearchResultLabel()
            vc.lblSearchCount.text = ""
            vc.viewNoData.isHidden = true
        }

        if let vc = fieldsSearchResultVC, vc.isViewLoaded {
            vc.searchResultstDataSource?.items = []
            vc.searchTblview.reloadData()
            vc.SetupEmptySearchResultLabel()
            vc.lblSearchCount.text = ""
            vc.viewNoData.isHidden = true
        }

        if let vc = usersSearchResultVC, vc.isViewLoaded {
            vc.searchResultstDataSource?.items = []
            vc.searchTblview.reloadData()
            vc.SetupEmptySearchResultLabel()
            vc.lblSearchCount.text = ""
            vc.viewNoData.isHidden = true
        }

        if let vc = tryoutsSearchResultVC, vc.isViewLoaded {
            vc.searchResultstDataSource?.items = []
            vc.searchTblview.reloadData()
            vc.SetupEmptySearchResultLabel()
            vc.lblSearchCount.text = ""
            vc.viewNoData.isHidden = true
        }
    }


    // MARK: - Search Delegate
    func getSearchText(text: String) {

        let trimmed = text.trim()

        // 🔒 SAME TEXT → IGNORE
        if trimmed == lastProcessedSearchText { return }
        lastProcessedSearchText = trimmed

        // 🔴 SEARCH CLEARED
        if trimmed.isEmpty {

            searchText = ""
            clickSearchBar = false

            // 🔒 RESET PAGINATION
            pagination = false
            paginationField = false
            paginationGame = false
            paginationTryout = false

            // 🔒 STOP FUTURE PAGINATION
            hasMoreUsersData = false
            hasMoreFieldsData = false
            hasMoreGamesData = false
            hasMoreTryoutsData = false

            pageNo = 1
            pageNoField = 1
            pageNoGames = 1
            pageNoTryout = 1

            EmptyTableData()
            return
        }

        // ✅ VALID SEARCH
        clickSearchBar = true
        searchText = trimmed

        hasMoreUsersData = true
        hasMoreFieldsData = true
        hasMoreGamesData = true
        hasMoreTryoutsData = true

        pageNo = 1
        pageNoField = 1
        pageNoGames = 1
        pageNoTryout = 1

        switch type {
        case .users:
            searchPlayerResults.removeAll()
            usersSearchResultVC?.searchPlayerResults.removeAll()
            searchUserApi(txtSearch: trimmed)

        case .fields:
            searchFieldResults.removeAll()
            fieldsSearchResultVC?.searchFieldResults.removeAll()
            searchFieldApi(txtSearch: trimmed)

        case .games:
            searchGameResults.removeAll()
            gamesSearchResultVC?.searchGameResults.removeAll()
            searchGameApi(txtSearch: trimmed)

        case .tryouts:
            searchTryoutResults.removeAll()
            tryoutsSearchResultVC?.searchTryoutResults.removeAll()
            searchTryoutApi(txtSearch: trimmed)
        }
    }


    // MARK: - API CALLS WITH LOCKS

    func searchUserApi(txtSearch: String) {
        guard !isUserApiRunning else { return }
        guard hasMoreUsersData else {
            usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            return
        }
        
        isUserApiRunning = true

        APIManager.shared.request(
            with: HomeEndPoint.searchNewPlayer(pageNo: pageNo, search: txtSearch, type: "player"),
            completion: { [weak self] response in
                self?.isUserApiRunning = false
                self?.handleSearchResponse(response: response)
            },
            loader: pageNo == 1
        )
    }
    
    // MARK: - API RESPONSE HANDLERS

    func handleSearchResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let playerData = data as? SearchPlayerData,
                  let list = playerData.list else {
                if pageNo > 1 { pageNo -= 1 }
                return
            }

            pagination = false

            if pageNo == 1 {
                totalCount = list.count
                searchPlayerResults = list
                usersSearchResultVC?.searchPlayerResults = list
            } else {
                totalCount += list.count
                searchPlayerResults.append(contentsOf: list)
                usersSearchResultVC?.searchPlayerResults.append(contentsOf: list)
            }

            usersSearchResultVC?.usersSearchTableViewSetup(
                arr: usersSearchResultVC?.searchPlayerResults ?? [],
                count: totalCount
            )

            usersSearchResultVC?.viewNoData.isHidden = !searchPlayerResults.isEmpty

//            if list.isEmpty {
//                usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
//            } else {
//                usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)
//            }
            
            if list.isEmpty {

                // 🔒 STOP pagination forever
                hasMoreUsersData = false
                pagination = false

                usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)

            } else {

                hasMoreUsersData = true
                usersSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)

                let footer = Utility.GetRefreshFooterView()
                usersSearchResultVC?.searchTblview.configRefreshFooter(
                    with: footer,
                    container: self
                ) { [weak self] in
                    guard let self = self else { return }

                    // 🔒 Extra safety
                    guard self.hasMoreUsersData else { return }

                    self.pageNo += 1
                    self.pagination = true
                    self.searchUserApi(txtSearch: self.searchText)
                }
            }

            let footer = Utility.GetRefreshFooterView()
            usersSearchResultVC?.searchTblview.configRefreshFooter(
                with: footer,
                container: self
            ) { [weak self] in
                self?.pageNo += 1
                self?.pagination = true
                self?.searchUserApi(txtSearch: self?.searchText ?? "")
            }

        case .failure(let msg, _):
            if pageNo > 1 { pageNo -= 1 }
            Alerts.shared.show(
                alert: Alert.oops.getLocalised(),
                message: ^msg,
                type: .info
            )
        }
    }


    func searchFieldApi(txtSearch: String) {
        guard !isFieldApiRunning else { return }
        guard hasMoreFieldsData else {
            fieldsSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            return }

        isFieldApiRunning = true

        APIManager.shared.request(
            with: HomeEndPoint.searchNewField(pageNo: pageNoField, search: txtSearch, type: "field"),
            completion: { [weak self] response in
                self?.isFieldApiRunning = false
                self?.handleSearchFieldResponse(response: response)
            },
            loader: pageNoField == 1
        )
    }
    
    func handleSearchFieldResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let fieldData = data as? SearchFieldData,
                  let list = fieldData.list else {
                if pageNoField > 1 { pageNoField -= 1 }
                return
            }

            paginationField = false

            if pageNoField == 1 {
                totalCountField = list.count
                searchFieldResults = list
                fieldsSearchResultVC?.searchFieldResults = list
            } else {
                totalCountField += list.count
                searchFieldResults.append(contentsOf: list)
                fieldsSearchResultVC?.searchFieldResults.append(contentsOf: list)
            }

            fieldsSearchResultVC?.fieldsSearchTableViewSetup(
                arr: fieldsSearchResultVC?.searchFieldResults ?? [],
                count: totalCountField
            )

            fieldsSearchResultVC?.viewNoData.isHidden = !searchFieldResults.isEmpty
            
            
            if list.isEmpty {

                // 🔒 STOP pagination forever
                hasMoreFieldsData = false
                paginationField = false

                fieldsSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)

            } else {

                hasMoreFieldsData = true
                fieldsSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)

                let footer = Utility.GetRefreshFooterView()
                fieldsSearchResultVC?.searchTblview.configRefreshFooter(
                    with: footer,
                    container: self
                ) { [weak self] in
                    guard let self = self else { return }

                    // 🔒 Extra safety
                    guard self.hasMoreFieldsData else { return }

                    self.pageNo += 1
                    self.paginationField = true
                    self.searchFieldApi(txtSearch: self.searchText)
                }
            }
            

            let footer = Utility.GetRefreshFooterView()
            fieldsSearchResultVC?.searchTblview.configRefreshFooter(
                with: footer,
                container: self
            ) { [weak self] in
                self?.pageNoField += 1
                self?.paginationField = true
                self?.searchFieldApi(txtSearch: self?.searchText ?? "")
            }

        case .failure(let msg, _):
            if pageNoField > 1 { pageNoField -= 1 }
            Alerts.shared.show(
                alert: Alert.oops.getLocalised(),
                message: ^msg,
                type: .info
            )
        }
    }


    func searchGameApi(txtSearch: String) {
        guard !isGameApiRunning else { return }
        guard hasMoreGamesData else {
            gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            return }
        isGameApiRunning = true

        APIManager.shared.request(
            with: HomeEndPoint.searchNewGame(pageNo: pageNoGames, search: txtSearch, type: "game"),
            completion: { [weak self] response in
                self?.isGameApiRunning = false
                self?.handleSearchGameResponse(response: response)
            },
            loader: pageNoGames == 1
        )
    }
    
    func handleSearchGameResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let gameData = data as? SearchGameData,
                  let list = gameData.list else {
                if pageNoGames > 1 { pageNoGames -= 1 }
                return
            }

            paginationGame = false

            if pageNoGames == 1 {
                totalCountGame = list.count
                searchGameResults = list
                gamesSearchResultVC?.searchGameResults = list
            } else {
                totalCountGame += list.count
                searchGameResults.append(contentsOf: list)
                gamesSearchResultVC?.searchGameResults.append(contentsOf: list)
            }

            gamesSearchResultVC?.gamesSearchTableViewSetup(
                arr: gamesSearchResultVC?.searchGameResults ?? [],
                count: totalCountGame
            )

            gamesSearchResultVC?.viewNoData.isHidden = !searchGameResults.isEmpty

//            if list.isEmpty {
//                gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
//            } else {
//                gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)
//            }
            
            if list.isEmpty {

                // 🔒 STOP pagination forever
                hasMoreGamesData = false
                paginationGame = false

                gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)

            } else {

                hasMoreGamesData = true
                gamesSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)

                let footer = Utility.GetRefreshFooterView()
                gamesSearchResultVC?.searchTblview.configRefreshFooter(
                    with: footer,
                    container: self
                ) { [weak self] in
                    guard let self = self else { return }

                    // 🔒 Extra safety
                    guard self.hasMoreGamesData else { return }

                    self.pageNo += 1
                    self.paginationGame = true
                    self.searchGameApi(txtSearch: self.searchText)
                }
            }
            
            

            let footer = Utility.GetRefreshFooterView()
            gamesSearchResultVC?.searchTblview.configRefreshFooter(
                with: footer,
                container: self
            ) { [weak self] in
                self?.pageNoGames += 1
                self?.paginationGame = true
                self?.searchGameApi(txtSearch: self?.searchText ?? "")
            }

        case .failure(let msg, _):
            if pageNoGames > 1 { pageNoGames -= 1 }
            Alerts.shared.show(
                alert: Alert.oops.getLocalised(),
                message: ^msg,
                type: .info
            )
        }
    }


    func searchTryoutApi(txtSearch: String) {
        guard !isTryoutApiRunning else { return }
        guard hasMoreTryoutsData else {
            tryoutsSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)
            return }
        isTryoutApiRunning = true

        APIManager.shared.request(
            with: HomeEndPoint.searchNewTryout(pageNo: pageNoTryout, search: txtSearch, type: "tryout"),
            completion: { [weak self] response in
                self?.isTryoutApiRunning = false
                self?.handleSearchTryoutResponse(response: response)
            },
            loader: pageNoTryout == 1
        )
    }
    
    func handleSearchTryoutResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let tryoutData = data as? SearchTryoutData,
                  let list = tryoutData.list else {
                if pageNoTryout > 1 { pageNoTryout -= 1 }
                return
            }

            paginationTryout = false

            if pageNoTryout == 1 {
                totalCountTryout = list.count
                searchTryoutResults = list
                tryoutsSearchResultVC?.searchTryoutResults = list
            } else {
                totalCountTryout += list.count
                searchTryoutResults.append(contentsOf: list)
                tryoutsSearchResultVC?.searchTryoutResults.append(contentsOf: list)
            }

            tryoutsSearchResultVC?.tryoutSearchTableViewSetup(
                arr: tryoutsSearchResultVC?.searchTryoutResults ?? [],
                count: totalCountTryout
            )

            tryoutsSearchResultVC?.viewNoData.isHidden = !searchTryoutResults.isEmpty
            
            
            
            if list.isEmpty {

                // 🔒 STOP pagination forever
                hasMoreTryoutsData = false
                paginationTryout = false

                tryoutsSearchResultVC?.searchTblview.switchRefreshFooter(to: .noMoreData)

            } else {

                hasMoreTryoutsData = true
                tryoutsSearchResultVC?.searchTblview.switchRefreshFooter(to: .normal)

                let footer = Utility.GetRefreshFooterView()
                tryoutsSearchResultVC?.searchTblview.configRefreshFooter(
                    with: footer,
                    container: self
                ) { [weak self] in
                    guard let self = self else { return }

                    // 🔒 Extra safety
                    guard self.hasMoreTryoutsData else { return }

                    self.pageNo += 1
                    self.paginationTryout = true
                    self.searchTryoutApi(txtSearch: self.searchText)
                }
            }
            
            

            let footer = Utility.GetRefreshFooterView()
            tryoutsSearchResultVC?.searchTblview.configRefreshFooter(
                with: footer,
                container: self
            ) { [weak self] in
                self?.pageNoTryout += 1
                self?.paginationTryout = true
                self?.searchTryoutApi(txtSearch: self?.searchText ?? "")
            }

        case .failure(let msg, _):
            if pageNoTryout > 1 { pageNoTryout -= 1 }
            Alerts.shared.show(
                alert: Alert.oops.getLocalised(),
                message: ^msg,
                type: .info
            )
        }
    }
}

extension NewSearchVC: SJSegmentedViewControllerDelegate {

    func didMoveToPage(_ controller: UIViewController,
                       segment: SJSegmentTab?,
                       index: Int) {

        // UI title color handling (UNCHANGED)
        if selectedSegment != nil {
            selectedSegment?.titleColor(UIColor(hexString: "CCCCCC"))
        }

        if segments.count > 0 {
            selectedSegment = segments[index]
            selectedSegment?.titleColor(.white)
        }

        guard let typeValue = controller as? NewSearchResultsVC else { return }

        self.type = typeValue.type

        // 🔴 No search text → no API
       // guard !searchText.isEmpty else { return }
        
        guard clickSearchBar, !searchText.isEmpty else { return }

        switch type {

        case .games:
            if clickSearchBar {
                pageNoGames = 1
            }
            // 🔒 FIX: call only if empty OR pagination
            if searchGameResults.isEmpty || paginationGame {
                paginationGame = false
                searchGameApi(txtSearch: searchText)
            }

        case .fields:
            if clickSearchBar {
                pageNoField = 1
            }
            if searchFieldResults.isEmpty || paginationField {
                paginationField = false
                searchFieldApi(txtSearch: searchText)
            }

        case .users:
            if clickSearchBar {
                pageNo = 1
            }
            if searchPlayerResults.isEmpty || pagination {
                pagination = false
                searchUserApi(txtSearch: searchText)
            }

        case .tryouts:
            if clickSearchBar {
                pageNoTryout = 1
            }
            if searchTryoutResults.isEmpty || paginationTryout {
                paginationTryout = false
                searchTryoutApi(txtSearch: searchText)
            }
        }
    }
}

