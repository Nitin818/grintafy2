

import UIKit
import SquareMosaicLayout
import EZSwiftExtensions
import Alamofire
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class SearchViewController: SJSegmentedViewController, DelegateGetSearchText , SearchResultsViewControllerDelegate, fieldDetailViewControllerDelegate  {
    
    @IBOutlet var collectionViewSearch: UICollectionView!
    
    var selectedSegment      : SJSegmentTab?
    var headerController     : SearchHeaderViewController?
    var allSearchResultVC    : SearchResultsViewController?
    var postsSearchResultVC  : SearchResultsViewController?
    var fieldsSearchResultVC : SearchResultsViewController?
    var campSearchResultVC : SearchResultsViewController?
    var peopleSearchResultVC : SearchResultsViewController?
    var gamesSearchResultVC  : SearchResultsViewController?
    
    // MARK: - Property
    var fromTag:ENUM_TAG_TYPE?
    var searchText = ""
    var pageNo: Int = 1
    var searchResults = [SearchFeed]()
    var isLoadingMoreData = false
    var totalCount: Int = 0
    let disposeBag = DisposeBag()
    
    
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
        
        let mosaicLayout = Layout(.vertical, pattern: VerticalMosaicPattern())
        self.collectionViewSearch?.collectionViewLayout = mosaicLayout
        self.collectionViewSearch.contentInset = .zero
        self.view.bringSubviewToFront(self.collectionViewSearch)
        searchAllApi()
        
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
        
        allSearchResultVC = StoryboardScene.Home2.searchResultsViewController.instantiate()
        allSearchResultVC?.type = SearchType.all
        allSearchResultVC?.delegate = self
        allSearchResultVC?.title = "All".localized + "(0)"
        
        fieldsSearchResultVC = StoryboardScene.Home2.searchResultsViewController.instantiate()
        fieldsSearchResultVC?.type = SearchType.fields
        fieldsSearchResultVC?.delegate = self
        fieldsSearchResultVC?.title = "string.fields".localized + "(0)"
        
        campSearchResultVC = StoryboardScene.Home2.searchResultsViewController.instantiate()
        campSearchResultVC?.type = SearchType.camp
        campSearchResultVC?.delegate = self
        campSearchResultVC?.title = "Camps".localized + "(0)"
        
        gamesSearchResultVC = StoryboardScene.Home2.searchResultsViewController.instantiate()
        gamesSearchResultVC?.type = SearchType.games
        gamesSearchResultVC?.delegate = self
        gamesSearchResultVC?.title = "string.games".localized + "(0)"
        
        peopleSearchResultVC = StoryboardScene.Home2.searchResultsViewController.instantiate()
        peopleSearchResultVC?.type = SearchType.people
        peopleSearchResultVC?.delegate = self
        peopleSearchResultVC?.title = "string.people".localized + "     " + "(0)" //just give this spacing because we want to increase all segments width because all segment width adjust according to max text size width
        
        postsSearchResultVC = StoryboardScene.Home2.searchResultsViewController.instantiate()
        postsSearchResultVC?.type = SearchType.posts
        postsSearchResultVC?.delegate = self
        postsSearchResultVC?.title = "string.posts".localized + "(0)"
        
        setUpPagination()
    }
    
    
    func intialSetUp() {
        
        if L102Language.isRTL {
            
            self.delegate?.didMoveToPage!(allSearchResultVC!, segment: self.segments[4], index: 0)
//            self.setSelectedSegmentAtArabic(4 , animated: true)//todo sj
            
        }
        self.segmentedScrollView.layoutIfNeeded()
    }
    
    func searchTitleWithCount (titleText : String ,titleCount : String , index : Int) {
        
        segments[index].setTitle(titleText + " (" + titleCount + ")")
    }
    
    
    func setUpPagination() {
        
        headerController =  StoryboardScene.Home2.searchHeaderViewController.instantiate()
        headerViewController = headerController
        headerViewHeight = UIScreen.main.bounds.height >= 812 ? 100.0 : 76.0  //NavigationBar Height + Status Bar Height
        
        guard let allSearchVC = allSearchResultVC, let fieldVC = fieldsSearchResultVC , let gameVC = gamesSearchResultVC ,let peopleVC = peopleSearchResultVC, let postsVC = postsSearchResultVC,let campVC = campSearchResultVC else {return}
        
        headerViewOffsetHeight = UIScreen.main.bounds.height >= 812 ? 100.0 : 76.0
        
        segmentControllers = [allSearchVC, fieldVC, gameVC,campVC, peopleVC, postsVC]
        segmentBackgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.09803921569, green: 0.09803921569, blue: 0.09803921569, alpha: 1) : .white
        selectedSegmentViewHeight = 2.0
//        segmentViewOffsetWidth = 50.0//todo sj
        segmentTitleColor = AppMode.isDarkMode ? .white :#colorLiteral(red: 0.1726308763, green: 0.1726359427, blue: 0.1726332307, alpha: 0.6612264555)
        selectedSegmentViewColor = AppMode.isDarkMode ? .white :.black
        segmentShadow = AppMode.isDarkMode ? SJShadow.dark(): SJShadow.light()

        showsHorizontalScrollIndicator = false
        showsVerticalScrollIndicator   = false
        delegate = self
    }
    
    //MARK: - Search Text Delegate
    func getSearchText(text: String) {
        
        searchText = text
        
        if text.isEmpty {
            headerController?.searchBar?.resignFirstResponder()
            self.EmptyTableData()
            collectionViewSearch.isHidden = false
            self.view.bringSubviewToFront(self.collectionViewSearch)
            
        } else {
            collectionViewSearch.isHidden = true
            apiSearchByKeyAndroidV2(txtSearch: text)
        }
    }
    
    func EmptyTableData () {
        
        self.searchTitleWithCount(titleText: "All".localized , titleCount: "0", index : 0)
        self.searchTitleWithCount(titleText: "string.fields".localized , titleCount: "0", index : 1)
        self.searchTitleWithCount(titleText: "string.games".localized  , titleCount: "0", index :2)
        self.searchTitleWithCount(titleText: "Camps".localized  , titleCount: "0", index : 3)
        self.searchTitleWithCount(titleText: "string.people".localized , titleCount: "0", index : 4)
        self.searchTitleWithCount(titleText: "string.posts".localized , titleCount: "0", index : 5)
        
        self.allSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.allSearchResultVC?.searchTblview.reloadData()
        self.allSearchResultVC?.SetupEmptySearchResultLabel()
        
        self.peopleSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.peopleSearchResultVC?.searchTblview.reloadData()
        self.peopleSearchResultVC?.SetupEmptySearchResultLabel()
        
        self.fieldsSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.fieldsSearchResultVC?.searchTblview.reloadData()
        self.fieldsSearchResultVC?.SetupEmptySearchResultLabel()
        
        self.campSearchResultVC?.searchResultstDataSource?.items = [Any]()
        self.campSearchResultVC?.searchTblview.reloadData()
        self.campSearchResultVC?.SetupEmptySearchResultLabel()
        
        self.gamesSearchResultVC?.searchResultstDataSource?.items  = [Any]()
        self.gamesSearchResultVC?.searchTblview.reloadData()
        self.gamesSearchResultVC?.SetupEmptySearchResultLabel()
        
        self.postsSearchResultVC?.searchResultstDataSource?.items  = [Any]()
        self.postsSearchResultVC?.searchTblview.reloadData()
        self.postsSearchResultVC?.SetupEmptySearchResultLabel()
    }
    
    
    //MARK: - refreshSearchViewControllerDelegate
    func refreshSearchViewController() {
        
        self.getSearchText(text: searchText)
    }
}


extension SearchViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if selectedSegment != nil {
            selectedSegment?.titleColor(AppMode.isDarkMode ? .white : #colorLiteral(red: 0.1726308763, green: 0.1726359427, blue: 0.1726332307, alpha: 0.6612264555))
        }
        
        if segments.count > 0 {
            selectedSegment = segments[index]
            selectedSegment?.titleColor(AppMode.isDarkMode ? .white : .black)
        }
    }
}

extension SearchViewController {
    
    func apiSearchByKeyAndroidV2(txtSearch : String) {
        
        Alamofire.Session.default.session.getAllTasks { (tasks) in
            tasks.forEach({$0.cancel()})
        }
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
                
        APIManager.shared.request(with: HomeEndPoint.searchByKeyAndroidV2(search: txtSearch, offset: String(format:"%i", dateOffset), skip: 0.0, forChat: nil), completion: { [weak self] (response) in
            
            switch response{
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? AllSearchData else { return }
                
                self?.populateAllSection(results: response.allResults, count: ^response.totalCount, txtSearch: txtSearch)
                self?.populateFields(fields: response.fields, count: ^response.fieldCount, txtSearch: txtSearch)
                self?.populateCamps(camps: response.camps, count: ^response.campLength, txtSearch: txtSearch)
                self?.populateGames(games: response.games, count: ^response.gameCount, txtSearch: txtSearch)
                self?.populatePlayers(players: response.players, count: ^response.playerCount, txtSearch: txtSearch)
                self?.populatePosts(feeds: response.posts, count: ^response.postCount, txtSearch: txtSearch)
                
            case.failure(let str, let msg):
                if str != "cancelled" { //not if cancelled
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                } else if msg != "cancelled" { //not if cancelled
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
            }
            }, loader: false)
    }
    
    func populateAllSection(results: [Any]?, count: Int, txtSearch : String) {
        
        if (^results?.count == 0) {
            self.allSearchResultVC?.SetupEmptySearchResultLabel()
            
        } else {
            self.allSearchResultVC?.pageNo = 2
            self.allSearchResultVC?.arrSearchResults = results ?? []
            self.allSearchResultVC?.searchResultstDataSource?.items =  results
            self.allSearchResultVC?.searchTblview.reloadData()
        }
        
        self.allSearchResultVC?.searchText = txtSearch
        self.searchTitleWithCount(titleText: "All".localized , titleCount: ^count.toString , index : 0)
    }
    
    func populateFields(fields: [Field]?, count: Int, txtSearch : String) {
        
        if (^fields?.count == 0) {
            self.fieldsSearchResultVC?.SetupEmptySearchResultLabel()
            
        } else {
            self.fieldsSearchResultVC?.pageNo = 2
            self.fieldsSearchResultVC?.arrSearchResults = fields ?? []
            self.fieldsSearchResultVC?.searchResultstDataSource?.items =  fields
            self.fieldsSearchResultVC?.searchTblview.reloadData()
        }
        
        self.fieldsSearchResultVC?.searchText = txtSearch
        self.searchTitleWithCount(titleText: "string.fields".localized , titleCount: ^count.toString , index : 1)
    }
    
    func populateGames(games: [GamesListModel]?, count: Int, txtSearch : String) {
        
        if (^games?.count == 0) {
            self.gamesSearchResultVC?.SetupEmptySearchResultLabel()
            
        } else {
            self.gamesSearchResultVC?.pageNo = 2
            self.gamesSearchResultVC?.arrSearchResults = games ?? []
            self.gamesSearchResultVC?.searchResultstDataSource?.items =  games
            self.gamesSearchResultVC?.searchTblview.reloadData()
        }
        
        self.gamesSearchResultVC?.searchText = txtSearch
        self.searchTitleWithCount(titleText: "string.games".localized , titleCount: ^count.toString , index : 2)
    }
    
    func populateCamps(camps: [CampData]?, count: Int, txtSearch : String) {
        
        if (^camps?.count == 0) {
            self.campSearchResultVC?.SetupEmptySearchResultLabel()
            
        } else {
            self.campSearchResultVC?.pageNo = 2
            self.campSearchResultVC?.arrSearchResults = camps ?? []
            self.campSearchResultVC?.searchResultstDataSource?.items =  camps
            self.campSearchResultVC?.searchTblview.reloadData()
        }
        
        self.campSearchResultVC?.searchText = txtSearch
        self.searchTitleWithCount(titleText: "Camps".localized , titleCount: ^count.toString , index : 3)
    }
    

    
    func populatePlayers(players: [UserDetails]?, count: Int, txtSearch : String) {
        
        if (^players?.count == 0) {
            self.peopleSearchResultVC?.SetupEmptySearchResultLabel()
            
        } else {
            self.peopleSearchResultVC?.pageNo = 1
            self.peopleSearchResultVC?.arrSearchResults = players ?? []
            self.peopleSearchResultVC?.searchResultstDataSource?.items =  players
            self.peopleSearchResultVC?.searchTblview.reloadData()
        }
        
        self.peopleSearchResultVC?.searchText = txtSearch
        self.searchTitleWithCount(titleText: "string.people".localized , titleCount: ^count.toString , index : 4)
    }
    
    func populatePosts(feeds: [Feeds]?, count: Int, txtSearch : String) {
        
        if (^feeds?.count == 0) {
            self.postsSearchResultVC?.SetupEmptySearchResultLabel()
            
        } else {
            self.postsSearchResultVC?.pageNo = 2
            self.postsSearchResultVC?.arrSearchResults = feeds ?? []
            self.postsSearchResultVC?.searchResultstDataSource?.items =  feeds
            self.postsSearchResultVC?.searchTblview.reloadData()
        }
        
        self.postsSearchResultVC?.searchText = txtSearch
        self.searchTitleWithCount(titleText: "string.posts".localized , titleCount: ^count.toString , index : 5)
    }
}

extension SearchViewController: UICollectionViewDelegate, UICollectionViewDataSource, UIScrollViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return searchResults.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.searchFeedCell.rawValue, for: indexPath) as! SearchFeedCell
        cell.feed = searchResults[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if !isLoadingMoreData && (indexPath.row == (searchResults.count - 1)) {
            isLoadingMoreData = true
            pageNo += 1
            searchAllApi()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let feed = searchResults[indexPath.item]
        
        if (^feed.type == FeedType.camp.rawValue){
        
            moveToCampDetailPage(campId: ^feed._id)
            
        }else if ^feed.type == FeedType.game.rawValue {
            
            apiGetGameDetails(gameId: ^feed._id, gameType: GameSectionType.SendRequest, isCreator: "false")
            
        } else if ^feed.type == FeedType.field.rawValue {
            let dateJson = self.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
            self.getFieldDetails(grpId: ^feed._id , index: indexPath.item , dates : dateJson ,  isFromDiscoverTab : true , bookingDetail: (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil), delegate: self , indexPath : indexPath, isHideBottomBtn: false)
            
        } else if ^feed.type == FeedType.player.rawValue {
            let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
            vc.otherUserId = feed._id
            self.pushVC(vc)
            
        } else {
            //            postDetailVC(postId: /feed._id)
            
            APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: ^feed._id) , completion:  { (response) in
                
                switch response {
                    
                case .success(let responseValue):
                    guard let responses = responseValue  as? PostDetailModel else {return}
                    guard let data = responses.data else {return}
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: { [weak self] in
                        
                        let vc = StoryboardScene.Feed2.feedViewController.instantiate()
                        vc.feed = data
                        vc.pageType = .items
                        
                        vc.shouldBackBtnHide = false
                        ez.topMostVC?.pushVC(vc)
                        
                    })
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
                
                
            }, loader: true)
            
        }
    }
    
    func moveToCampDetailPage(campId:String){
        
        let vc = StoryboardScene.MarketPlace.summerCampParentDetailViewController.instantiate()
        vc.campId = campId
        ez.topMostVC?.pushVC(vc)
    }
    
    // postDetail
    func postDetailVC (postId : String) {
        
        let vc = StoryboardScene.Feed.postDetailViewController.instantiate()
        vc.postId = postId
        ez.topMostVC?.pushVC(vc)
    }
    
    func searchAllApi() {
        if !searchResults.isEmpty, totalCount <= searchResults.count {
            return
        }
        APIManager.shared.request(with: HomeEndPoint.searchAll(pageNo: pageNo), completion: { [weak self] (response) in
            self?.isLoadingMoreData = false
            self?.handleSearchResponse(response: response)
            
            }, loader: (pageNo == 1))
    }
    
    //MARK: fieldDetailViewControllerDelegate
    func fieldLike(indexPath: IndexPath, isLiked: Bool?) {
        
    }
    
    func handleSearchResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let feedsData = data as? SearchFeedsResponse, let list = feedsData.list else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            totalCount = feedsData.totalCount
            searchResults = searchResults + list
            collectionViewSearch.reloadData()
            
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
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
    
    //MARK: - APi's Get Detail Of A Field
    
    func getFieldDetails(grpId : String , index : Int , dates : Any?, isFromDiscoverTab : Bool , bookingDetail : BookingDetail, delegate: fieldDetailViewControllerDelegate , indexPath : IndexPath , isHideBottomBtn : Bool) {
        
        //MARK: - Convert date into ******* Format
        
        let type : Bool = bookingDetail.type == Arrays.bookingType.get()[1]
        
        APIManager.shared.request(with: BookAFieldEndPoint.getFieldDetails(groundId: grpId, date: dates ?? "" , bookingType: type ? bookingDetail.type?.uppercased() : nil , frequency: type ? bookingDetail.frequency : nil , period:  type ? bookingDetail.period?.uppercased() : nil), completion: { (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                if AdsManager.shared.adsFieldsId.contains(grpId) {
                    
                } else {
                    
                    AdsManager.shared.adsFieldsId.append(grpId)
                    AdsManager.shared.apiAdvertisement(type: 2, fieldId:grpId)
                }
                
                
                
                guard let response = responseValue  as? FieldDescriptionModal else { return }
                
                let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
                vc.fieldDetailModel = response.data
                vc.isFromDiscoverTab = isFromDiscoverTab
                vc.isHideBottomBtn = isHideBottomBtn
                vc.bookingDetail = bookingDetail
                vc.delegate = delegate
                vc.prevoiusIndexPath = indexPath
                ez.topMostVC?.pushVC(vc)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else { return }
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                //    let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.isFromDiscover = true
                    self.pushVC(vc)
                    
                } else {
                  //  let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                  //  let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                   // vc.gameId = response.data?._id
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.isFromDiscover = true
                    self.pushVC(vc)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
}
