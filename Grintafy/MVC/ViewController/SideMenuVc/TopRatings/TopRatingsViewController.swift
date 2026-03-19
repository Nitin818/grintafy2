//

//  TopRatingsViewController.swift

//  Grintafy

//

//  Created by MACMINI_CBL on 1/24/19.

//  Copyright © 2019 com.example. All rights reserved.

//



import UIKit

//import Branch
import BranchSDK

import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class TopRatingsViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate, PlayerListTableViewCellDelegate, ProfileVcDelegate, FeedsCellDelegate, CommentViewControllerDelegate,TopRatingFilterDelegate {


    @IBOutlet var tableViewTopRatings: UITableView!

    @IBOutlet var subViewInfoPopup: UIView!

    @IBOutlet var lblCityName: UILabel!

    @IBOutlet weak var vwHeader: UIView!


    var arrCityListing = [LanguageHandlerString]()

    var selectedCityId: String? {

        didSet {

            topRankingApi()

        }

    }

    var dataArray = [Any]()

    var topRankingData: TopRankingResponse?

    var pickerView = UIPickerView()

    var pickerViewDataSource: PickerViewCustomDataSource?

    var selectedAgeGroup = [Int]()

    var selectedAgeGroupString: String?

    var selectedFilter: Int?

    var selectedMonthFilter: Int?

    var selectedWeekFilter: String?

    var selectedWeekMonthFilter: Int?

    var isFromMonthWeekFilter: Bool = false

    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        imageViewProfilePic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
//            .bind({ $0.tableBackgroundColor }, to: (tableViewSettings.rx.backgroundColor))
//            .bind({ $0.tableSeparatorColor }, to: (tableViewSettings.rx.separatorColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
//            .bind({ $0.headerViewTitleColor }, to: (lblTitle.rx.textColor))
//            .bind({ $0.headerProfilePicBorderColor }, to: (imageViewProfilePic.rx.borderColor))
            .disposed(by: self.disposeBag)

    }

    override func viewDidLoad() {

        super.viewDidLoad()
        setUpTheme()

        self.selectedAgeGroup.append(0)

        tableViewTopRatings.register(UINib.init(nibName: "TopPlayersCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.TopPlayersCell.rawValue)

        tableViewTopRatings.register(UINib.init(nibName: "TeamOfTheWeekMonthCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.teamOfTheMonthWeek.rawValue)

        subViewInfoPopup.isHidden = true

        tableViewTopRatings.isHidden = true

        topRankingApi()

        apiGetAllCities(shouldOpenList: false)

    }

    

    @IBAction func infoBtnClicked(_ sender: Any) {

        subViewInfoPopup.isHidden = false

        self.view.bringSubviewToFront(subViewInfoPopup)

    }

    

    @IBAction func popupTapped(_ sender: Any) {

        subViewInfoPopup.isHidden = true

    }

    

    @IBAction func btnActionFilter(_ sender: Any) {

        let vc = self.storyboard?.instantiateViewController(withIdentifier: "TopRatingsFilterVC") as! TopRatingsFilterVC

        vc.selectedAgeGroup = self.selectedAgeGroup

        vc.selectedCityId = self.selectedCityId

        vc.arrCityListing = self.arrCityListing

        vc.delegate = self

        self.navigationController?.pushViewController(vc, animated: true)

        

    }

    

    func actionFilterBtnPressed(senderTag: Int?) {

        

        let vc: MonthWeekFilterVC = StoryboardScene.SideMenu.monthWeekFilterVC.instantiate()

        vc.comingFromMonthOrWeekVC = dataArray.count == 3 ? senderTag == 1 ? ComingFrom.month : ComingFrom.week : senderTag == 0 ? ComingFrom.month : ComingFrom.week

        vc.selectedMonthIndex = dataArray.count == 3 ? senderTag == 1 ? self.topRankingData?.totm?.selectedMonthFilter : self.topRankingData?.totw?.selectedMonthFilter : senderTag == 0 ? self.topRankingData?.totm?.selectedMonthFilter : self.topRankingData?.totw?.selectedMonthFilter

        vc.selectedWeekMonthIndex = dataArray.count == 3 ? senderTag == 1 ? self.topRankingData?.totm?.selectedMonthFilter : self.topRankingData?.totw?.selectedMonthFilter : senderTag == 0 ? self.topRankingData?.totm?.selectedMonthFilter : self.topRankingData?.totw?.selectedMonthFilter

        vc.selectedWeekIndex = dataArray.count == 3 ? senderTag == 1 ? "\(self.topRankingData?.totm?.selectedWeekFilter ?? 0)" : "\(self.topRankingData?.totw?.selectedWeekFilter ?? 0)" : senderTag == 0 ? "\(self.topRankingData?.totm?.selectedWeekFilter ?? 0)" : "\(self.topRankingData?.totw?.selectedWeekFilter ?? 0)"

        vc.delegate = self

        pushVC(vc)

    }

    

    //MARK: tableview delegates

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        return dataArray.count

    }

    

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let item: Any = dataArray[indexPath.row]

        

        let identifier = (item is [PlayerData]) ? CellIdentifiers.TopPlayersCell.rawValue : CellIdentifiers.teamOfTheMonthWeek.rawValue

        let cell = tableView.dequeueReusableCell(withIdentifier: identifier, for: indexPath)

        

        if (item is [PlayerData])  {

            (cell as? TopPlayersCell)?.delegate = self

            (cell as? TopPlayersCell)?.selectedAgeGroup = self.selectedAgeGroup

            (cell as? TopPlayersCell)?.isFromElite = true

            (cell as? TopPlayersCell)?.topPlayers = topRankingData?.topPlayers

        } else {

            let isForMonth = ^(item as? Feeds)?.feedType == "TOTM"

            

            if let item: Feeds = item as? Feeds {

                (cell as? TeamOfTheWeekMonthCell)?.isFromElite = true

                (cell as? TeamOfTheWeekMonthCell)?.selectedAgeGroup = self.selectedAgeGroup

                (cell as? TeamOfTheWeekMonthCell)?.configureFeedCell(model: item, indexpath: indexPath, isForMonth: isForMonth)

                (cell as? TeamOfTheWeekMonthCell)?.delegate = self

                (cell as? TeamOfTheWeekMonthCell)?.lblImagePostTypeDescription.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.lblCommentUserName1?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.lblCommentUserName2?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.lblCommentUser1?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.lblCommentUser2?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.lblCommentCount?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.lblLikeCount?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black
                (cell as? TeamOfTheWeekMonthCell)?.btnReadMore1?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black, for: .normal)
                (cell as? TeamOfTheWeekMonthCell)?.btnReadMore2?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black, for: .normal)
                (cell as? TeamOfTheWeekMonthCell)?.btnLoadPrevious?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1) : .black, for: .normal)
                (cell as? TeamOfTheWeekMonthCell)?.selectedIndexPath = indexPath

            }

        }

        

        return cell

    }

    

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let item: Any = dataArray[indexPath.row]

        guard let model: Feeds = item as? Feeds else {

            return

        }

        

        let isForMonth = ^model.feedType == "TOTM"

        

        if let teamVC = R.storyboard.sideMenu.teamOfTheMonthViewController() {

            teamVC.modelFeeds = model

            teamVC.isForMonth = isForMonth

            self.pushVC(teamVC)

            self.view.endEditing(true)

        }

    }

    

    

    

    //MARK: APIs

    func topRankingApi() {

        APIManager.shared.request(with: GameEndPoint.topRankings(cityId: selectedCityId, ageGroup: selectedAgeGroupString, totmDate: self.selectedMonthFilter != nil && isFromMonthWeekFilter ? (self.selectedMonthFilter ?? 1 < 10 ? "2020-0\(self.selectedMonthFilter ?? 1)-01T12:00:16" : "2020-\(self.selectedMonthFilter ?? 1)-01T12:00:16") : self.selectedWeekMonthFilter != nil && isFromMonthWeekFilter ? (self.selectedWeekMonthFilter ?? 1 < 10 ? "2020-0\(self.selectedWeekMonthFilter ?? 1)-01T12:00:16" : "2020-\(self.selectedWeekMonthFilter ?? 1)-01T12:00:16") : topRankingData?.totm?.createdOn, totwDate: isFromMonthWeekFilter ? self.selectedWeekFilter != nil ? self.selectedWeekFilter : nil : topRankingData?.totw?.createdOn), completion: { [weak self] (response) in

            

            self?.handleTopRanking(response: response)

            

            }, loader: true)

    }

    

    func handleTopRanking(response: Response) {

        switch response {

        case .success(let data):

            guard let obj = data as? TopRankingResponse else { return }

            

            if ^obj.filter {

                self.topRankingData?.totm?.team = obj.totm?.team

                self.topRankingData?.totw?.team = obj.totw?.team

                self.topRankingData?.totm?.orderedTeam = obj.totm?.orderedTeam

                self.topRankingData?.totw?.orderedTeam = obj.totw?.orderedTeam

                self.topRankingData?.topPlayers = obj.topPlayers

                self.topRankingData?.filter = true

                self.topRankingData?.totm?.selectedFilter = self.selectedFilter

                self.topRankingData?.totw?.selectedFilter = self.selectedFilter

            }else if isFromMonthWeekFilter {

                if self.selectedMonthFilter != nil{

                    self.topRankingData?.totm?.team = obj.totm?.team

                    self.topRankingData?.totm?.orderedTeam = obj.totm?.orderedTeam

                    self.topRankingData?.totm?.selectedMonthFilter = self.selectedMonthFilter

                }

                if self.selectedWeekMonthFilter != nil{

                    self.topRankingData?.totw?.team = obj.totw?.team

                    self.topRankingData?.totw?.orderedTeam = obj.totw?.orderedTeam

                    self.topRankingData?.totw?.selectedWeekFilter = Int(self.selectedWeekFilter ?? "0")

                    self.topRankingData?.totw?.selectedMonthFilter = self.selectedWeekMonthFilter



                }

            }else{

                self.topRankingData = obj

            }

            

            dataArray.removeAll()

            

            if let topPlayers = obj.topPlayers, !topPlayers.isEmpty {

                dataArray.append(topPlayers)

            }

            

            if let totm = obj.totm, !(totm._id?.isEmpty ?? true) {

                dataArray.append(totm)

            } else {

                dataArray.append(self.topRankingData!.totm!)

            }

            

            if let totw = obj.totw, !(totw._id?.isEmpty ?? true) {

                dataArray.append(totw)

            } else {

                dataArray.append(self.topRankingData!.totw!)

            }

            

            tableViewTopRatings.reloadData()

            tableViewTopRatings.isHidden = false

            

        case .failure(let errorMsg, _):

            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)

        }

    }

    

    //MARK: PlayerListTableViewCellDelegate

    func openOtherUserProfile(model: PlayerData? , indexPath : IndexPath?) {

        

        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()

        vc.otherUserId = model?._id

        vc.delegate = self

        vc.indexPath = indexPath

        self.pushVC(vc)

        self.view.endEditing(true)

    }

    

    //MARK: FeedsCellDelegate

    func actionPostLikeCommentAndShare(indexpath: IndexPath?, tag: Int?) {

        guard let indexPath = indexpath else {return}

        

        let item: Any = dataArray[indexPath.row]

        guard let model: Feeds = item as? Feeds else {

            return

        }

        

        switch tag {

            

        case 1?:

            self.handleFeedsLikeFeature(indexPath : indexPath , model : model)

            

        case 2?:

            self.handleCommentFeature(indexPath : indexPath , model : model)

            

        case 3?:

            self.handleShare(indexPath: indexPath, model: model)

            

        case 4?:

            

            let vc = StoryboardScene.SideMenu.followersListViewController.instantiate()

            vc.feedId = model._id

            vc.listCount = ^model.likes

//            self.pushVC(vc)
//            presentVC(vc)
            let navigationController = UINavigationController.init()
            navigationController.isNavigationBarHidden = true
            navigationController.viewControllers = [vc]
            navigationController.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(navigationController)
            self.view.endEditing(true)

            

        default: break

        }

    }

    

    func handleFeedsLikeFeature (indexPath  : IndexPath , model : Feeds) {

        

        let isLiked = model.isLikedPost == true ? "false" : "true"

        

        model.isLikedPost = isLiked.toBool()

        

        if var countLike = model.likes {

            

            if (isLiked == "true") {

                countLike += 1

            }else {

                countLike -= 1

            }

            model.likes = countLike

        }

        

        if let cell = tableViewTopRatings.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell {

            cell.likeCountUpdate(selected: ^model.isLikedPost)

        }

        

        apiLikeANDDeleteFeeds(router: HomeEndPoint.likeFeeds(feedId: model._id, isLike: isLiked))

        //        tableViewTopRatings.reloadRows(at: [indexPath], with: .none)

    }

    

    // comment Feature

    func handleCommentFeature (indexPath  : IndexPath , model : Feeds) {

        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        let vc = StoryboardScene.Home2.commentsViewController.instantiate()

        vc.postId = model._id

        vc.delegate = self

        vc.indexPath = indexPath
//        vc.modalPresentationStyle = .overFullScreen
//
//        presentVC(vc)
        
        navigationController.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        ez.topMostVC?.presentVC(navigationController)

//        pushVC(vc)

        self.view.endEditing(true)

    }

    

    // post share feature

    func handleShare(indexPath  : IndexPath , model : Feeds) {

        

        guard let postId = model._id else  {return}

        GIFLoader.shared.showGIFLoaderXib()

        EventsManager.logEvent(withNameString: "SharingFeed", infoDictionary: nil)

        

        //        let type = model.feedType == "TOTM" ? DeeplinkType.totm.rawValue : DeeplinkType.totw.rawValue

        //        let textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed

        //    //    self.CreateBranchIOLink(type: type , id : postId, txt: textMsg)

        //

        //        let cell = self.tableViewTopRatings.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell

        //        let image = cell?.getCardImage() ?? UIImage()

        //        self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)

        

        

        var type = DeeplinkType.postShared.rawValue

        var textMsg = ^model.textFeed

        let arr = arrCityListing.filter({$0._id == ^self.selectedCityId})

        let selectedAgeGroupp = selectedAgeGroup.sorted(by: <)

        let selectedAgeGroupArray = selectedAgeGroupp.map{"u \($0)"}

        let str = selectedAgeGroupp.first != 0 ? self.convertArrayIntoJsonForFilterShare(array: selectedAgeGroupArray) : nil

        

        if model.feedType == "TOTM" {

            type = DeeplinkType.totm.rawValue

            let cell = self.tableViewTopRatings.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell

            let image = cell?.getCardImage() ?? UIImage()

            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed

            textMsg = ^IndividualFilterText(rawValue: ^model.selectedFilter)?.tomMessage(city: L102Language.isRTL ?  ^arr.first?.ar : ^arr.first?.en, age: ^str)

            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)

            return

        } else if model.feedType == "TOTW" {

            type = DeeplinkType.totw.rawValue

            let cell = self.tableViewTopRatings.cellForRow(at: indexPath) as? TeamOfTheWeekMonthCell

            let image = cell?.getCardImage() ?? UIImage()

            //            textMsg = L102Language.isRTL ? /model.textFeedAr : /model.textFeed

            textMsg = ^IndividualFilterText(rawValue: ^model.selectedFilter)?.towMessage(city: L102Language.isRTL ?  ^arr.first?.ar : ^arr.first?.en, age: ^str)

            self.createTeamCardBranchLink(type:type,id:postId,txt:textMsg,image:image)

            return

        }

        

        self.CreateBranchIOLink(type: type , id : postId, txt: textMsg)

        

    }

    

    //MARK: - BranchIO Func

    func createTeamCardBranchLink(type: String , id : String , txt : String,image:UIImage) {

        

        let branchUniversalObject: BranchUniversalObject = BranchUniversalObject(canonicalIdentifier: "item/12345")

        branchUniversalObject.title = "Grintafy"

        

        branchUniversalObject.contentDescription =  "Checkout this link"

        branchUniversalObject.contentMetadata.customMetadata.setValue(type, forKey: "type")//.addMetadataKey("type", value: type)

        branchUniversalObject.contentMetadata.customMetadata.setValue(id, forKey: "productId")//.addMetadataKey("productId", value: id)

        

        let linkProperties: BranchLinkProperties = BranchLinkProperties()

        linkProperties.feature = "sharing"

        linkProperties.channel = "facebook"

        

        //        linkProperties.addControlParam("$ios_url", withValue: APIConstants.ituneLink)

        linkProperties.addControlParam("$andriod_url", withValue: APIConstants.playStoreLink)

        linkProperties.addControlParam("$desktop_url" , withValue: APIConstants.desktopLink)

        //

        branchUniversalObject.getShortUrl(with: linkProperties) { [weak self] (url, error) in

            

            if error == nil {


                GIFLoader.shared.hideGIFLoaderXib()

                var isTxtNeeded = txt != nil ? txt + "\n" : ""

                self?.openShareSheet(url : isTxtNeeded + url!,image:image )

                isTxtNeeded = ""

            }

        }

    }

    

    func openShareSheet(url : String,image:UIImage) {

        

        var feedToShare: [Any] = []

        feedToShare.append(image)

        feedToShare.append(url)

        

        

        let activityViewController = UIActivityViewController(activityItems: feedToShare , applicationActivities: nil)

        activityViewController.popoverPresentationController?.sourceView = self.view // so that iPads won't crash

        

        // exclude some activity types from the list (optional)

        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop, UIActivity.ActivityType.postToFacebook]

        

        ez.runThisInMainThread {

            // present the view controller

            ez.topMostVC?.present(activityViewController, animated: true, completion: nil)

        }

    }

    

    func apiLikeANDDeleteFeeds (router : Router) {

        

        APIManager.shared.request(with: router , completion: { (response) in

            

            switch response {

                

            case .success(let responses):

                

                if let dict = responses as? Dictionary<AnyHashable, Any> {

                    

                    if router.route == APIConstants.deletePost {

                        Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)

                    }

                }

                

            case.failure(let str, let msg):

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)

            }

        }, loader: router.route != APIConstants.likeFeeds)

    }

    

    func actionViewProfile(id: String?) {

        guard let userId = id else {return}

        self.openOtherUserProfile(userId: userId)

    }

    

    func openOtherUserProfile(userId: String?) {

        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()

        vc.otherUserId = userId

        self.pushVC(vc)

        self.view.endEditing(true)

    }

    

    //MARK: - CommentViewControllerDelegate

    func postComment(commentArray: [CommentList], indexPath: IndexPath , commentCount : Int) {

        if indexPath.row >= self.dataArray.count {

            return

        }

        let item: Any = dataArray[indexPath.row]

        guard let model: Feeds = item as? Feeds else {

            return

        }

        

        model.commentList = commentArray

        model.comments = commentCount

        self.tableViewTopRatings.reloadRows(at: [indexPath], with: .automatic)

    }

    

    //MARK: - Select city

    @IBAction func actionSelectCity(_ sender: UIButton) {

        if !arrCityListing.isEmpty {

            self.configurePickerViews(array : self.arrCityListing)

            

        } else {

            apiGetAllCities(shouldOpenList: true)

        }

    }

    

    func apiGetAllCities(shouldOpenList: Bool) {

        

        APIManager.shared.request(with: DiscoverPlayerEndPoint.getAllCites , completion: { [weak self] (response) in

            

            switch response {

            case .success(let responseValue):

                guard let responses = responseValue  as? LocationModal else {return}

                guard var arr = responses.data else {return}

                

                let model = LanguageHandlerString.init()

                model._id = nil

                model.ar = "الكل"

                model.en = "All"

                

                arr.insert(model, at: 0)

                self?.arrCityListing = arr

                

                if self?.selectedCityId == nil {

                    self?.lblCityName.text = L102Language.isRTL ? model.ar : model.en

                }

                else {

                    guard let arr = self?.arrCityListing else { return }

                    for model in arr {

                        if self?.selectedCityId == model._id {

                            self?.lblCityName.text = L102Language.isRTL ? model.ar : model.en

                        }

                    }

                }

                

                if shouldOpenList, !arr.isEmpty {

                    self?.configurePickerViews(array: arr)

                }

                

            case.failure(let str, let msg):

                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)

            }

            }, loader: shouldOpenList)

    }

    

    func configurePickerViews(array : [LanguageHandlerString]) {

        

        var textField: UITextField? = self.view.viewWithTag(-455) as? UITextField

        if textField == nil {

            textField = UITextField(frame: CGRect.init(x: -1, y: 0, width: 1, height: 1))

            textField?.tag = -455

            textField?.delegate = self

            self.view.addSubview(textField!)

        }

        textField?.inputView = self.pickerView

        textField?.becomeFirstResponder()

        

        lblCityName?.text = L102Language.isRTL ?  array[0].ar : array[0].en

        self.pickerView.selectRow(0, inComponent: 0, animated: false)

        

        pickerView.addKeyboardToolBar()

        

        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { [weak self] (index , item) in

            let item = array[index]

            self?.lblCityName?.text = L102Language.isRTL ? item.ar : item.en

            self?.selectedCityId = item._id

            

        })

    }

    

    func textFieldDidEndEditing(_ textField: UITextField) {

        if textField.tag == -455 {

            self.topRankingApi()

        }

    }

    

    func actionViewMore(model: Advertisement) {

        

    }

    

    func filterSelected(selectedCityId: String?, selectedAgeGroup: [Int], selectedTomTowId: String?,selectedTomCreatedOn:String?,selectedTowCreatedOn:String?,selectedFilter:Int?) {

        //        self.selectedCityId = selectedCityId

        self.selectedAgeGroup = selectedAgeGroup

        self.selectedFilter = selectedFilter

        let selectedAgeGroupArray = selectedAgeGroup.map{"\($0)"}

        //        self.selectedAgeGroupString = "\(selectedAgeGroupArray)"

        if self.selectedAgeGroup.first != 0{ self.selectedAgeGroupString = self.convertArrayIntoJsonIncludingRemovalOfBackslash(array: selectedAgeGroupArray) }

        else { self.selectedAgeGroupString = "[]" }

        self.selectedCityId = selectedCityId

    }

}



extension TopRatingsViewController: MonthWeekFilterVCDelegate{

    

    

    func monthWeekFilterSelected(selectedMonthIndex: Int?, selectedWeekIndex: String?, selectedWeekMonthIndex: Int?, comingFrom: Int?) {

        

        self.selectedMonthFilter = comingFrom == ComingFrom.month ? selectedMonthIndex ?? 0 == 0 ? 1 : selectedMonthIndex : nil

        self.selectedWeekMonthFilter = comingFrom == ComingFrom.week ? selectedWeekMonthIndex ?? 0 == 0 ? 1 : selectedWeekMonthIndex : nil

        self.selectedWeekFilter = comingFrom == ComingFrom.week ? selectedWeekIndex : nil

        

        isFromMonthWeekFilter = true

        self.topRankingApi()

    }

    

}

