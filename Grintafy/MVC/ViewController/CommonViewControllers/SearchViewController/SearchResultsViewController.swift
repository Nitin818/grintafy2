//
//  SearchResultsViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 05/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol  SearchResultsViewControllerDelegate {
    
     func refreshSearchViewController()
}

class SearchResultsViewController: BaseViewController , GameDetailViewControllerDelegate , fieldDetailViewControllerDelegate {
    
    //MARK: - Outlets
    @IBOutlet weak var searchTblview: UITableView!
    
    //MARK: - Properties
    var searchResultstDataSource : TableViewDataSource?
    var peopleModel : (isPeople :  Bool?, searchPeopleModel : SearchPeopleModel?)
    var fieldModel  : (isFields :  Bool?, searchFieldModel  : SearchFieldsModel?)
    var gamesModel  : (isGames  :  Bool?, searchGamesModel  : SearchGamesModel?)
    var arrSearchResults = [Any]()
    let disposeBag = DisposeBag()

    // property for searching
    var searchText = ""
    var type : SearchType = .all // for all, fields, Games , player
    var pageNo = 2
    
    //MARK : Property
    var delegate : SearchResultsViewControllerDelegate?
    
     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))

            .disposed(by: self.disposeBag)


    }

    //MARK: - Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        
        
        initialSetUp()
    }
    
    
    //MARK: - Custom Method's
    func initialSetUp() {
        
        
        footerRefresh()
        configureSearchResultsTable(arr: arrSearchResults)
    }
    
    
    //MARK: - Footer TableView
    func footerRefresh() {
        
        let footer = searchTblview.setUpFooterRefresh { [weak self] in
            if let _ = self?.searchText , let _ = self?.type {
                
                self?.pageNo += 1 // skip Limit
            
                self?.apiSearchByKey()
            }
        }.SetUp { (footer) in
                
                footer.setText("", mode: .pullToRefresh)
                footer.setText("string.loading".localized, mode: .refreshing)
        }
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
        
    //MARK:- APi's Get Detail Of A Game
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String?) {
        
        //MARK:- Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
                if gameType == .Played {
//                    let vc = R.storyboard.myGames.playedGameDetailsViewController()!
                  //  let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    self.pushVC(vc)
                    
                } else {
                 //   let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                   // let vc =  R.storyboard.play.gameDetailPlayerViewController()!
                 //   vc.gameId = response.data?._id
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                    vc.gameDetailModel = response
//                    vc.gameSectionType = gameType
                    vc.gameId = response.data?._id
                    vc.isCreator = isCreator == "true" ? true : gameType == .Created ? true: false
                    vc.delegate = self
                    self.pushVC(vc)
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    // API Search common for pagination all three tabs
    func apiSearchByKey(){
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: HomeEndPoint.searchByKeyAndroidV2Pagination(type:  (type.get()) , search: searchText , offset: String(format:"%i", dateOffset), skip: pageNo, forChat: false), completion: {[weak self] (response) in
            
            self?.searchTblview.endFooterRefreshing()
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? AllSearchData else {
                    if ^self?.pageNo > 2 {
                        self?.pageNo -= 1
                    }
                    return
                }
                guard let searchTab = self?.type else {return}

                switch searchTab {
                   
                case .camp:
                    guard let results = response.camps, !results.isEmpty else {
                        if ^self?.pageNo > 2 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    self?.arrSearchResults = (self?.arrSearchResults ?? []) + results
                    
                case .fields:
                    guard let results = response.fields, !results.isEmpty else {
                        if ^self?.pageNo > 2 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    self?.arrSearchResults = (self?.arrSearchResults ?? []) + results
                    
                case .people:
                    guard let results = response.players, !results.isEmpty else {
                        if ^self?.pageNo > 2 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    self?.arrSearchResults = (self?.arrSearchResults ?? []) + results
                    
                case .posts:
                    guard let results = response.posts, !results.isEmpty else {
                        if ^self?.pageNo > 2 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    self?.arrSearchResults = (self?.arrSearchResults ?? []) + results
                    
                case .games:
                    guard let results = response.games, !results.isEmpty else {
                        if ^self?.pageNo > 2 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    self?.arrSearchResults = (self?.arrSearchResults ?? []) + results
                    
                case .all:
                    guard let results = response.allResults, !results.isEmpty else {
                        if ^self?.pageNo > 2 {
                            self?.pageNo -= 1
                        }
                        return
                    }
                    self?.arrSearchResults = (self?.arrSearchResults ?? []) + results
                }
                
                self?.searchResultstDataSource?.items = self?.arrSearchResults
                self?.searchTblview.reloadData()
                
            case.failure(let str, let msg):
                if ^self?.pageNo > 2 {
                    self?.pageNo -= 1
                }
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
    
    
    //MARK: - Configure Search TableView
    func configureSearchResultsTable(arr : [Any]?) {
        
        searchResultstDataSource = TableViewDataSource.init(items: arr  , tableView: searchTblview, cellIdentifier: CellIdentifiers.SearchTableViewCell.rawValue, configureCellBlock: { [weak self] (cell, item, indexpath) in
            
            let cell = cell as? SearchTableViewCell
            cell?.item = item
            
            guard let imgHeight = cell?.imgSearchResult.bounds.height else { return }
            
            if let item = item as? Field {
                
                self?.searchTblview.backgroundView = nil
                cell?.lblTitle?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
                cell?.grintafyPlusIcon.isHidden = true
                cell?.lblTitle.text = item.name
                
                cell?.imageviewCard.alpha = 1.0
                cell?.imgSearchResult.alpha = 0.0
                cell?.imgSearchResult.superview?.alpha = 0.0
                
                cell?.imgSearchResult.imageViewShield.isHidden = true
                cell?.imageviewCard.image = #imageLiteral(resourceName: "ic_location_s")
                cell?.lblInformation.text = item.address
                
                
            }else if let item = item as? CampData {
                
                self?.searchTblview.backgroundView = nil
                cell?.lblTitle?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
                cell?.grintafyPlusIcon.isHidden = true
                cell?.lblTitle.text = ^item.title
                
                cell?.imageviewCard.alpha = 1.0
                cell?.imgSearchResult.alpha = 0.0
                cell?.imgSearchResult.superview?.alpha = 0.0
                cell?.imgSearchResult.imageViewShield.isHidden = true
                cell?.imageviewCard.image = UIImage(named: "camp_light_square")
                cell?.lblInformation.text = ^item.campLocation?.customAddress
                
                
            } else if let item = item as? UserDetails {
                cell?.grintafyPlusIcon.isHidden = ^item.grintafyPlus == false
                cell?.imgSearchResult.data = item
                cell?.imageviewCard.alpha = 0.0
                cell?.imgSearchResult.alpha = 1.0
                cell?.imgSearchResult.superview?.alpha = 1.0
                
                self?.searchTblview.backgroundView = nil
                cell?.lblTitle?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)

                cell?.lblTitle.text = item.fullName

                let imgUrl = URL(string : ^item.profilePicURL?.thumbnail)
                let placeholderImage =  cell?.item is Field ? #imageLiteral(resourceName: "ic_location_s") : #imageLiteral(resourceName: "ic_games_s")
                cell?.imgSearchResult.loadImageWithUrl(with: imgUrl, placeholderImage: placeholderImage, options: [], completed: { (image, error, type,url) in
                    if cell?.item is Field {
                        cell?.imgSearchResult.image = #imageLiteral(resourceName: "ic_location_s")
                    } else if cell?.item is GamesListModel {
                        cell?.imgSearchResult.image = #imageLiteral(resourceName: "ic_games_s")
                    }
                })
                cell?.imgSearchResult.shield = item.shield
                cell?.imgSearchResult.isFemale = item.isFemale
                cell?.lblInformation.text = "@" + ^item.userName
                
            } else if let item = item as? GamesListModel {
                
             self?.searchTblview.backgroundView = nil
                cell?.lblTitle?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
                cell?.grintafyPlusIcon.isHidden = true
             cell?.lblTitle.text = item.title
                cell?.imgSearchResult.superview?.alpha = 0.0
             cell?.imageviewCard.alpha = 1.0
             cell?.imgSearchResult.alpha = 0.0
             cell?.imageviewCard.image = #imageLiteral(resourceName: "ic_games_s")
             cell?.imgSearchResult.imageViewShield.isHidden = true

                if let distance = item.distance {
                    let float = String(format: "%.2f", distance / 1000)
                    cell?.lblInformation.text = float + " " + "string.km".localized
                }
            }
            
            else if let item = item as? Feeds {
                cell?.grintafyPlusIcon.isHidden = true
                    cell?.imgSearchResult.superview?.alpha = 1.0
                    cell?.imgSearchResult.data = item
                    cell?.imageviewCard.alpha = 0.0
                    cell?.imgSearchResult.alpha = 1.0
                    
                    self?.searchTblview.backgroundView = nil
                    cell?.lblTitle?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
                    
                    cell?.lblTitle.text = item.createdByUserName
                    cell?.imgSearchResult.updateProfileImage(item.createdByimage?.thumbnail)
                    if (item.feedType == "Media")  ||  (item.feedType == "ScoreCard") {
                        cell?.lblInformation.text = item.textFeed
                        cell?.mediaImage?.setImage(item.activityImage?.first?.thumbnail,placeHolderImage: nil)
                        cell?.mediaImage?.isHidden = false
                    }
                    else { //=> Text may be in arabic if its not user input. i.e. - Score card
                        cell?.lblInformation.text = item.textFeed
                        cell?.mediaImage?.image = nil
                        cell?.mediaImage?.isHidden = true
                    }
                    cell?.imgSearchResult.shield = item.shield
                    cell?.imgSearchResult.isFemale = item.isFemale
                    
                
            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, cell) in
            
            self?.view.endEditing(true)
            
            if let item = self?.arrSearchResults[indexPath.row] as? UserDetails {
                let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
                vc.otherUserId = item._id
                self?.pushVC(vc)
                
            }else if let item = self?.arrSearchResults[indexPath.row] as? CampData {
            
                self?.moveToCampDetailPage(campId: ^item._id)
                
            } else if let item = self?.arrSearchResults[indexPath.row] as? GamesListModel {
                self?.apiGetGameDetails(gameId: ^item._id , gameType: self?.getGameType(keyType : ^item.keyType) , isCreator: ^item.isCreator == 1 ? "true" : "false" )
                
            } else if let item = self?.arrSearchResults[indexPath.row] as? Field {
                if let weakSelf = self {
                    self?.getFieldDetails(grpId: ^item._id , index: indexPath.row , dates : self?.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString]) ,  isFromDiscoverTab : true , bookingDetail: (type :nil , dateArray : nil , frequency : nil , period : nil , timeSlot : nil) , delegate : weakSelf , indexPath : indexPath, isHideBottomBtn: false) // definition in Base Class
                }
            }
            else if let item = self?.arrSearchResults[indexPath.row] as? Feeds {
                
                APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: item._id) , completion:  { (response) in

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

//                let vc = StoryboardScene.Home.postDetailViewController.instantiate()
//                vc.postId = item._id
//                ez.topMostVC?.pushVC(vc)
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        searchTblview.delegate   = searchResultstDataSource
        searchTblview.dataSource = searchResultstDataSource

    }
    
    func moveToCampDetailPage(campId:String){
        
        let vc = StoryboardScene.MarketPlace.summerCampParentDetailViewController.instantiate()
        vc.campId = campId
        ez.topMostVC?.pushVC(vc)
    }
    
    func SetupEmptySearchResultLabel() {
        
        let emptyLabel = UILabel.init(x: 0, y: 0, w: Screen.WIDTH, h: 20.0)
        emptyLabel.font = UIFont(name: HelperNames.fontName.get() , size: 14)
        
        emptyLabel.textColor = .darkGray
        emptyLabel.text = "alert.noDataAvailable".localized
        emptyLabel.textAlignment = .center
        
        self.searchTblview.backgroundView = emptyLabel
        self.searchResultstDataSource?.items = []
        self.searchTblview.reloadData()
    }
    
//    //MARK: - Update Game Screen Data
//
//    func updateGameListModel() {
//
//        self.delegate?.refreshSearchViewController()
//    }
    
    //MARK: - GameDetailViewControllerDelegate
    func updateGameListModel(gameIdFromDiscoverGame: String?) {
        // just only for refresh Game Listing
        self.delegate?.refreshSearchViewController()

    }
    
    
    //MARK: - fieldDetailViewControllerDelegate
    
    func fieldLike (indexPath : IndexPath , isLiked : Bool?) {
        
    }

    
}
