//
//  CreatePostV2ViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/04/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift
//import GrowingTextView
import SideMenu
import Photos
import EZSwiftExtensions
import DropDown

class CreatePostV2ViewController: CreatePostViewController,ABCAutoCompleteTextViewDelegate {
    
    func didChangeMentionText(_ mention: String!) {
        print(textViewIdentifier)
        apiFollowingListSearch(search: mention,textview: textViewIdentifier == "description" ? txtViewPost : textViewChallengedUserName)
    }
    
    // MARK: - Outlets
    @IBOutlet weak var viewPlayerContainer: UIView!
    @IBOutlet weak var viewChallengeList: UIView!
    @IBOutlet weak var imageViewFromVideo: UIImageView!
    @IBOutlet weak var collectionViewChallenges: UICollectionView!
    @IBOutlet weak var labelCategory: UILabel!
    @IBOutlet weak var labelAddCategoryTitle: UILabel!
    @IBOutlet weak var labelAddLocationTitle: UILabel!
    @IBOutlet weak var viewBackground: ViewMainBackground!

    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var btnCheckBoxChallenge: UIButton!
    @IBOutlet weak var viewChallengeOption: UIView!
    @IBOutlet weak var lblTitleCategory: UILabel!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var topConstraintView: NSLayoutConstraint!
    @IBOutlet weak var accessoryViewHashTag: UIView!
    @IBOutlet weak var heightConstraintCollectionView: NSLayoutConstraint!
    @IBOutlet weak var viewCategory: UIView!
    @IBOutlet weak var collectionViewCategory: UICollectionView!
    @IBOutlet weak var collectionViewHashTag: UICollectionView!
    @IBOutlet weak var viewDescription: UIView!
    @IBOutlet weak var viewCategoryPopup: UIView!
    @IBOutlet weak var buttonPlay: UIButton!
    @IBOutlet weak var buttonTrim: UIButton!
    
    @IBOutlet weak var viewSingleImage: UIView!
    @IBOutlet weak var labelPostDescription: UILabel!
    
    @IBOutlet weak var labelChallenegeHeader: UILabel!
    
    @IBOutlet weak var viewParentSegment: UIView!
    @IBOutlet weak var viewSegment: UISegmentedControl!
    
    @IBOutlet weak var viewStackBottom: UIStackView!
    @IBOutlet weak var viewChallengedUser: UIView!
    @IBOutlet weak var labelChallengedUserTitle: UILabel!
    @IBOutlet weak var textViewChallengedUserName: ABCAutoCompleteTextView!
    
    @IBOutlet weak var viewProgresNewContainer: UIView!
    @IBOutlet weak var imageViewPlayPause: UIImageView!
    
    @IBOutlet weak var linearProgressView: LinearProgressView!
    
    @IBOutlet weak var buttonCategory: UIButton!
    @IBOutlet weak var buttonCategoryArrow: UIButton!
    @IBOutlet weak var viewCategoryTitle: UIView!
    
    @IBOutlet weak var lblUploadingBar: UILabel!
    // MARK: - Properties
    var dataSourceChallengeCollectionView:CollectionViewDataSource?
    var dataSourceCategoryCollectionView:CollectionViewDataSource?
    var dataSourceHashTagCollectionView:CollectionViewDataSource?
    
    var keyboardHeight:CGFloat = 0.0
    var isKeyboardShow = false
    var isFromCamera:Bool = false
    var dropDownCategory = DropDown()
    var arrayCategories:[FeedCategories] = [] {
        didSet{
            
//            self.configureCategoryCollectionView(arr: arrayCategories)
//            self.categoryDropDown(arr:arrayCategories)
        }
    }
    var pasteText = false
    var categories:[FeedCategories] = []
    
    var challengeCategories:[FeedCategories] = []
    
    var challengeDataFromApi:Challenge?
    
    var arrayTags:[FeedTags] = [] {
        didSet {
            dataSourceHashTagCollectionView?.items = arrayTags
            self.collectionViewHashTag.reloadData()
            
        }
    }
    var blockCameraDataBack:(()->())?
    var isFromPostChallenge:Bool = false
    var isFromCreatePost:Bool = false
    var weekChallengeData:Challenge?
    var activeChallenges:[Challenge] = []
    var selectedChallenge:FeedCategories? = nil
    var selectedChallengeDropDown:[FeedCategories]? = []
    var challengeObject: ChallengeModel?
    var notificationId: String? = nil
    private var timer: Timer?
    private var startTime: CMTime = .zero
    private var endTime: CMTime = .zero
    private var durationTime: CMTime = .zero
    var submissionNew = false

    private let playerLayer: AVPlayerLayer = {
        return AVPlayerLayer()
    }()
    
    private var player: AVPlayer? {
        return self.playerLayer.player
    }
    
    private var isPlaying: Bool {
        guard let player = self.player else { return false }
        return player.rate != 0 && player.error == nil
    }
    
    private var url: URL? {
        didSet {
            if let url = self.url {
                self.playerLayer.player = AVPlayer(url: url)
                self.playerLayer.frame = self.viewPlayerContainer.bounds
                self.playerLayer.videoGravity = .resizeAspectFill
                
            }
        }
    }
    
    private var asset: AVAsset? {
        didSet {
            if let asset = self.asset {
                self.playerLayer.player = AVPlayer(playerItem: AVPlayerItem(asset: asset))
                self.playerLayer.frame = self.viewPlayerContainer.bounds
                self.playerLayer.videoGravity = .resizeAspectFill
            }
        }
    }
    var comeFrom: Comefrom?
    var textViewIdentifier = ""
    var feed: Feeds?

    // MARK: - View Life Cycle
    override func viewDidLoad() {
        initialSetup()
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewBackground.backgroundColor = UIColor.clear
        
//        IQKeyboardManager.shared.enable = false
        hidePreviousUI()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.pause()
//        IQKeyboardManager.shared.enable = true
//        IQKeyboardManager.shared.enableAutoToolbar = true
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        textViewChallengedUserName.tableView.frame = viewSuggestionList.frame
        textViewChallengedUserName.updatePlaceholderFrame()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.01) {
//            if self.isKeyboardShow {
//                UIView.animate(withDuration: 0.1, animations: { [weak self] in
//                    let viewDescriptionCalculate = ((^self?.viewStackBottom.frame.origin.y + 40) + ^self?.textViewDescription.contentSize.height + 20)
//                    let scrollCalculateValue = (viewDescriptionCalculate - (^self?.keyboardHeight - 112))
//                    self?.topConstraintView?.constant = -scrollCalculateValue
//                    self?.view.layoutIfNeeded()
//                })
//            }
        }
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if self.view.frame.origin.y == 0 {
            if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                self.view.frame.origin.y -= keyboardSize.height / 2 // Or fixed value
            }
        }
    }
    
    override func setUpTheme() {
        textViewDescription.textColor = UIColor.white
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    func initialSetup() {
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        activeChallenges = UserSingleton.shared.discoverhomeData?.sections?.filter({$0.type == "challengesV2"}).first?.activeChallenges ?? []
        
        scrollView.bounces = true
        setUpTheme()
        
        if L102Language.isRTL {
            btnBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        txtViewPost.textAlignment = L102Language.isRTL ? .right : .left
        textViewDescription?.textAlignment = L102Language.isRTL ? .right : .left
        textViewDescription?.contentMode = L102Language.isRTL ? .right : .left
        
        initialSetUp()
        
//        IQKeyboardManager.shared.enable = false
        
        textViewDescription.keyboardAppearance = AppMode.isDarkMode ? .dark : .light
        
        NotificationCenter.default.addObserver(forName: NSNotification.Name("TEXT_VIEW_UPDATE"), object: nil, queue: nil) { [weak self] (_) in
            self?.textViewDescription.text = ^self?.txtViewPost.text
            self?.textViewDescription.resolveHashTags2()
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.viewPlayerContainer.layer.addSublayer(self.playerLayer)
            self.playerLayer.frame = self.viewPlayerContainer.bounds
            self.viewPlayerContainer.bringSubviewToFront(self.imageViewPlayPause)
            self.viewPlayerContainer.bringSubviewToFront(self.buttonPlay)
            self.viewPlayerContainer.bringSubviewToFront(self.buttonTrim)
        }
      
        NotificationCenter.default.addObserver(self, selector: #selector(itemDidFinishPlaying(_:)) , name: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: player?.currentItem)
        addTapOnScrollView()
        setupVideoImage()
        localizationSetup()
        hideShowUiChallengeOrFeed()
        segmentTheme()
        setupChallengeUserTextView()
        
                APIManager.shared.httpClient.uploadProgress = { [weak self] (progress1) in
        
                    DispatchQueue.main.async {
        
        
        
                        self?.linearProgressView.maximumValue = 1.0
                        self?.linearProgressView.progressLinear = Float(progress1.fractionCompleted)
        
                        if self?.selectedMedia == .image{
        
                            self?.lblUploadingBar.text = "Uploading..."
        
                        }else{
        
//                            self?.lblUploadingBar.text = "Uploading \(/self?.dicPostMediaForJsonSeries.count + 1) of \(/self?.choosenAssetsNew.count)"
                            var progressValue = (Float(progress1.fractionCompleted) * 100)
                                                 
                            let valuee = String(format: "%.0f", ^(progressValue))
                            
                            self?.lblUploadingBar.text = "Uploading \(valuee)" + "/100"
                            
                            
                          //  Float(progress1.fractionCompleted)
        
                        }
        
        
                    }
        
                }
        
    }
    
 
    
    func setupVideoImage() {
//        let size = CGSize(width: UIScreen.main.bounds.width, height: self.view.bounds.height)
        if isFromCamera {
            if (cameraVideoDataUrl.count > 0) {
                let url = cameraVideoDataUrl[0]
                self.selectedVideoUrl = url
                self.url = url
            }
            
        } else {
            if (choosenAssetsNew.count > 0) {
                let asset = choosenAssetsNew[0] as? PHAsset
                if let asset = asset {
                    self.imageViewFromVideo?.image = nil
                   
                    //                asset.getAssetThumbnail(size: size) { (image) in
                    //                    //                if self.representedAssetIdentifier == asset.localIdentifier {
                    //                    self.imageViewFromVideo?.image = image
                    //                    //                }
                    //                }
                    let options: PHVideoRequestOptions = PHVideoRequestOptions()
                    options.version = .original
                    PHImageManager.default().requestAVAsset(forVideo: asset, options: options, resultHandler: { (asset, audioMix, info) in
                        DispatchQueue.main.async {
                            
                            if let urlAsset = asset as? AVURLAsset {
                                self.selectedVideoUrl = urlAsset.url
                                self.url = urlAsset.url
                            } else if let asset = asset {
                                self.asset = asset
                            }
                        }
                    })
                }
            }
        }
    }
    

    
    func addTapOnScrollView(){
        let singleTap = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        singleTap.cancelsTouchesInView = false
        singleTap.numberOfTapsRequired = 1
        scrollView.addGestureRecognizer(singleTap)
    }
    
    @objc func hideKeyboard(){
        accessoryViewHashTag.isHidden = true
        self.view.endEditing(true)
    }
    
    func validateChallengePlayer() -> Bool {
        
        let profileData = UserSingleton.shared.loggedInUser?.data
        
        let dob = profileData?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
        
        let selectedChallengeData = challengeDataFromApi
        let arrayValidAgeToPost = challengeDataFromApi?.ages ?? [] //["12","13","14","15"]
        
        if (!arrayValidAgeToPost.contains(myAge) && arrayValidAgeToPost.isEmpty == false){
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge.This competition is for players from \(^selectedChallengeData?.ages?.first) to \(^selectedChallengeData?.ages?.last) years old..".localized, type: .info)
            
            return false
        }
        
        
        if (profileData?.nationalityCC != ^selectedChallengeData?.nationality && selectedChallengeData?.nationality != nil){
            
            let c = Country.countryBy(countryCode: ^selectedChallengeData?.nationality)
            
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge. This competition is open for players with \(^c.name) Nationality".localized, type: .info)
            return false
        }
        
        return true
        
        
        //        let profileData = UserSingleton.shared.loggedInUser?.data
        //
        //        let dob = profileData?.dob?.stringToFullDateFormat()
        //        let myAge = /dob?.yearDifference
        //
        //        let arrayValidAgeToPost = ["12","13","14","15"]
        //
        //        if (!arrayValidAgeToPost.contains(myAge.toString)){
        //
        //            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge.This competition is for players from 12 to 15 years old..".localized, type: .info)
        //            return false
        //        }
        //
        //        if (profileData?.nationalityCC != "SA"){
        //            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "You cannot apply for this challenge. This competition is open for players with Saudi Nationality".localized, type: .info)
        //            return false
        //        }
        //
        //        return true
        
    }
    

    
    @IBAction func didTapParticipateInChallenge(_ sender: UIButton) {
        
        
        sender.isSelected = !sender.isSelected
        
        if (sender.isSelected) {
            
            collectionViewChallenges.superview?.isHidden = false
            collectionViewCategory.superview?.isHidden = true
            
            self.selectedChallenge = nil
            self.selectedCategory = nil
            
            var arrayConversions:[FeedCategories] = []
            
            activeChallenges.forEach { item in
                arrayConversions.append(FeedCategories(_id: item._id, en: item.title, ar: item.title, darkMode: nil, lightMode: nil))
            }
            
            self.configureChallengeCollectionView(arr: arrayConversions)
            
            //            if (self.challengeCategories.isEmpty){
            //
            //                self.apiGetChallengeVideos(pageNo: 1, challengeId: UserSingleton.shared.challenge?._id, categoryId: nil)
            //
            //            }else{
            //
            //                if (validateChallengePlayer() == false){
            //                    return
            //                }
            //
            //                self.selectedCategory = nil
            //
            //                self.arrayCategories = self.challengeCategories
            //
            //            }
            
        } else {
            
            collectionViewChallenges.superview?.isHidden = true
            collectionViewCategory.superview?.isHidden = false
            
            self.selectedCategory = nil
            
            if (self.categories.isEmpty){
                
                self.apiGetFeedCategories()
                
            }else{
                
                self.arrayCategories = self.categories
                
            }
            
        }
        
    }
    

    override func btnBack(_ sender: UIButton) {
        accessoryViewHashTag.isHidden = true
        self.view.endEditing(true)
        
        if ^textViewDescription.text.trimmed().isBlank{
            
            self.popVC()
            
        }else{
            
            UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "Do you really want to go back?, all the data related to this page will be lost".localized, buttonText: "Yes".localized) { [unowned self] in
                
                self.popVC()
                
            }
        }
        
    }
    
    override func keyboardWillHide(_ notification: NSNotification) {
//        if self.view.frame.origin.y != 0 {
//            self.view.frame.origin.y = 0
//        }
        isKeyboardShow = true
        
        if let userInfo = notification.userInfo {
            
            if let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                
                
                keyboardHeight = keyboardSize.height
                
                UIView.animate(withDuration: 0.1, animations: { [weak self] in
                    self?.topConstraintView?.constant = -((^self?.viewDescription.frame.origin.y + ^self?.textViewDescription.contentSize.height) - (^self?.keyboardHeight - 112))
                    //                    self?.topConstraintView?.constant = -(/self?.textViewDescription.frame.origin.y - 56)
                    self?.view.layoutIfNeeded()
                })
            }
        }
        
        textViewDescription.resolveHashTags2()
    }
    
    override func dismissKeyBoard(_ notification: NSNotification) {
        
        isKeyboardShow = false
        
        
        UIView.animate(withDuration: 0.20) { [weak self] in
            self?.topConstraintView?.constant = 0
            
            self?.view.layoutIfNeeded()
        }
    }
    
    override func initialSetUp() {
        
        txtViewPost.delegatenew = self
        self.apiGetFeedCategories()
        if isFromPostChallenge || comeFrom == .acceptChallenge {
            
//            if let challengeCategory = self.selectedCategory { //when came from one selected challenge category
//                self.arrayCategories = [challengeCategory]
//                
//            } else { //when came from challenge and here need to choose challenge category
//                
////                self.arrayCategories = self.weekChallengeData?.categories ?? []
//                var arrayConversions:[FeedCategories] = []
//                
//                activeChallenges.forEach { item in
//                    arrayConversions.append(FeedCategories(_id: item._id, en: item.title, ar: item.title, darkMode: nil, lightMode: nil))
//                }
//                self.arrayCategories = arrayConversions
//            }
            
            self.apiGetTags()
            //            self.apiFollowingList()
            
            self.configureCollectionViewNew(arr: self.choosenAssetsNew)
            self.configureHashTagCollectionView(arr: [])
            
            self.lblTitleCategory.text = "Challenge Category".localized
            
            textViewDescription.inputAccessoryView = accessoryViewHashTag
            textViewDescription.delegate = self
            
            viewChallengeOption.isHidden = true
            
        } else {
            
            
            self.apiGetTags()
         //   self.lblTitleCategory.text = "SelectcategoryPost".localized
            viewCategory.isHidden = selectedMediaNew == .image
            viewChallengeOption.isHidden = (selectedMediaNew == .image || activeChallenges.count == 0) //!(UserSingleton.shared.challenge?._id != nil && selectedMediaNew != .image)
            
            self.configureCollectionViewNew(arr: self.choosenAssetsNew)
            self.configureCategoryCollectionView(arr: [])
            self.configureHashTagCollectionView(arr: [])
            
            textViewDescription.inputAccessoryView = accessoryViewHashTag
            textViewDescription.delegate = self
        }
        
        textViewDescription.textAlignment = L102Language.isRTL ? .right : .left
        
    }
    
    
    override func updateScoreButton(isMedia: Bool, isMediaScoreEnable: Bool) {
        
    }
    
    func configureChallengeCollectionView(arr: [Any]){
        
        
        let width = ((UIScreen.main.bounds.width - 48)/2) - 8
        
        dataSourceChallengeCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewChallenges, cellIdentifier: CellIdentifiers.PostCategoryCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 36, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? PostCategoryCollectionViewCell
            cell?.selectedCategory = self.selectedChallenge
            cell?.configureCell(model: (item as! FeedCategories))
            cell?.btnTitle.tag = ^indexPath?.row
            cell?.btnTitle.addTarget(self, action: #selector(self.didTapChallenge(sender:)), for: .touchUpInside)
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        self.collectionViewChallenges?.dataSource = dataSourceChallengeCollectionView
        self.collectionViewChallenges?.delegate   = dataSourceChallengeCollectionView
        self.collectionViewChallenges.reloadData()
        
    }
    
    func configureCategoryCollectionView(arr: [Any]) {
        
        self.heightConstraintCollectionView.constant = self.calculateCategoryCollectionHeight(arr: arr)
        let width = ((UIScreen.main.bounds.width - 48)/2) - 8
        dataSourceCategoryCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewCategory, cellIdentifier: CellIdentifiers.PostCategoryCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 36, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            let cell = cell as? PostCategoryCollectionViewCell
            cell?.selectedCategory = self.selectedCategory
            cell?.configureCell(model: (item as! FeedCategories))
            cell?.btnTitle.tag = ^indexPath?.row
            cell?.btnTitle.addTarget(self, action: #selector(self.didTapCategory(sender:)), for: .touchUpInside)
        }, aRowSelectedListener: { (indexPath, item) in
        }, willDisplayCell: { (indexPath) in
        }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewCategory?.dataSource = dataSourceCategoryCollectionView
        self.collectionViewCategory?.delegate   = dataSourceCategoryCollectionView
        self.collectionViewCategory.reloadData()
        
    }
    
    @objc func didTapCategory(sender:UIButton) {
        
        if (isFromPostChallenge && weekChallengeCategory != nil){
            return
        }
        
        if self.selectedCategory != nil {
            
            if let indexPath = self.arrayCategories.firstIndex(where: {$0._id == self.selectedCategory?._id}){
                
                
                if indexPath == sender.tag{
                    
                    self.selectedCategory = nil
                    self.collectionViewCategory?.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0)])
                    
                }else{
                    
                    self.selectedCategory = self.arrayCategories[sender.tag]
                    self.collectionViewCategory?.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0),IndexPath.init(row: indexPath, section: 0)])
                    
                }
            }
            
        } else {
            
            self.selectedCategory = self.arrayCategories[sender.tag]
            self.collectionViewCategory?.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0)])
            
        }
    }
    
    
    @objc func didTapChallenge(sender:UIButton){
        
        
        if self.selectedChallenge != nil{
            
            if let indexPath = self.dataSourceChallengeCollectionView?.items?.firstIndex(where: {($0 as? FeedCategories)?._id == (self.selectedChallenge)?._id}){
                
                
                if indexPath == sender.tag{
                    
                    //already selected
                    //                    self.selectedChallenge = nil
                    //                    self.collectionViewChallenges?.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0)])
                    //
                }else{
                    
                    self.selectedChallenge = self.dataSourceChallengeCollectionView?.items?[sender.tag] as? FeedCategories
                    self.collectionViewChallenges?.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0),IndexPath.init(row: indexPath, section: 0)])
                    self.apiGetChallengeVideos(pageNo: 1, challengeId:selectedChallenge?._id, categoryId: nil)
                    
                }
            }
            
        }else{
            
            self.selectedChallenge = self.dataSourceChallengeCollectionView?.items?[sender.tag] as? FeedCategories
            self.collectionViewChallenges?.reloadItems(at: [IndexPath.init(row: sender.tag, section: 0)])
            self.apiGetChallengeVideos(pageNo: 1, challengeId:selectedChallenge?._id, categoryId: nil)
            
        }
        
    }
    
    func calculateCategoryCollectionHeight(arr:[Any])-> CGFloat{
        
        let roundNo = 2.0//CGFloat(CGFloat(arr.count)/2.0).rounded()
        debugPrint("round-----",roundNo)
        let height:CGFloat = roundNo * CGFloat(32 + 16) //+ 16)
        return height
    }
    
    
    func configureHashTagCollectionView(arr: [Any]){
        
        if let layout = collectionViewHashTag.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = CGSize(width: 1.0, height: 1.0)
            layout.scrollDirection = .horizontal
        }
        
        
        let width = ((UIScreen.main.bounds.width - 48)/2)
        
        dataSourceHashTagCollectionView = CollectionViewDataSource.init(items: arr , collectionView: collectionViewHashTag, cellIdentifier: CellIdentifiers.HashTagCollectionViewCell.rawValue, headerIdentifier: nil, cellHeight: 32, cellWidth: width, configureCellBlock: {[unowned self] (cell, item, indexPath) in
            
            let cell = cell as? HashTagCollectionViewCell
            cell?.btnTitle.tag = ^indexPath?.row
            cell?.btnTitle.addTarget(self, action: #selector(self.didTapHashTag(sender:)), for: .touchUpInside)
            cell?.btnTitle.setTitle(^(item as? FeedTags)?.tag, for: .normal)
            
        }, aRowSelectedListener: { (indexPath, item) in
            
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewDelegate: {  (scrollView) in
            
        })
        
        dataSourceHashTagCollectionView?.sizeForItemAt = { (indexPath)-> CGSize in
            
            
           /* let cell = self.collectionViewHashTag.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.HashTagCollectionViewCell.rawValue, for: indexPath) as? HashTagCollectionViewCell
            
            let size: CGSize = cell?.contentView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize) ?? CGSize.zero
            return CGSize(width: size.width, height: 32)*/
            
            guard let item = self.dataSourceHashTagCollectionView?.items?[indexPath.row] as? FeedTags,
                     let text = item.tag else {
                   return CGSize(width: 100, height: 32)
               }

               let font = UIFont.systemFont(ofSize: 14) // Update to your button's font
               let padding: CGFloat = 32 // Button left + right padding
               let textWidth = (text as NSString).size(withAttributes: [.font: font]).width

               return CGSize(width: textWidth + padding, height: 32)
            
        }
        
        self.collectionViewHashTag?.dataSource = dataSourceHashTagCollectionView
        self.collectionViewHashTag?.delegate   = dataSourceHashTagCollectionView
        
    }
    
    @objc func didTapHashTag(sender:UIButton){
        
        textViewDescription.text += ^self.arrayTags[sender.tag].tag + " "
        textViewDescription.resolveHashTags2()
    }
    
    override func textViewDidBeginEditing(_ textView: UITextView) {
        if textView == textViewDescription{
            accessoryViewHashTag.isHidden = false
        }
    }
    
    override func textViewDidChange(_ textView: UITextView) {
        if textView == textViewChallengedUserName {
            textViewIdentifier = "user"
            textViewChallengedUserName.checkPlaceholder()
            textViewChallengedUserName.resolveHashTags2()
            textViewChallengedUserName.hashtagsArray = []
            textViewChallengedUserName.usernamesArray = []
        } else {
            textViewIdentifier = "description"
            textViewDescription.resolveHashTags2()
        }
    }
    
    override func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        
        if text.contains(UIPasteboard.general.string ?? "") {
            pasteText = true
           // return false
        }
       /* else if text.contains("_") || text.contains("-"){
            return false
        }*/
        let currentText = textView.text ?? ""
        

        // attempt to read the range they are trying to change, or exit if we can't
        guard let stringRange = Range(range, in: currentText) else { return false }
        
        // add their new text to the existing text
        let updatedText = currentText.replacingCharacters(in: stringRange, with: text)
        print(updatedText)
        
   
        
        if textView == textViewChallengedUserName {
            //            textViewChallengedUserName.text = updatedText
            let splitText = updatedText.split(separator: " ")
            for word in splitText {
                if word.hasPrefix("@") {
                    print(word) // call whatever function you need here
                } else {
                    print("NOPE")
                    return false
                }
            }
            textViewChallengedUserName.resolveHashTags2()
            
            updateSuggestionTextView(text: text, range: range, textView: textViewChallengedUserName)
            
        } else {
            txtViewPost.text = updatedText
            textViewDescription.resolveHashTags2()
            updateSuggestionTextView(text: text, range: range, textView: txtViewPost)
        }
        //
        return true
    }
     
     override func textViewDidEndEditing(_ textView: UITextView) {
         if textView == textViewChallengedUserName {
             textViewChallengedUserName.tableView.isHidden = true
         } else {
             txtViewPost.tableView.isHidden = true
         }
     }
    
    func updateSuggestionTextView(text:String,range:NSRange,textView:UITextView){
        print(text)
        if text == "" && range.length > 0 { //Backspace
            
            
        }else if text == "" {
            let results = textView.text.components(separatedBy: .whitespacesAndNewlines)
            textView.selectedRange = range
            let str = textView.text(in: textView.selectedTextRange!)
            
            for (index, obj) in results.enumerated() {
                let secondLastIndex = index - 1
                if results.count > secondLastIndex  && secondLastIndex >= 0{
                    let objStr = results[secondLastIndex]
                    print(objStr)
                    if (obj == str || (obj == "" && str == " ")) && objStr.contains("@") {
                        if textView == textViewChallengedUserName {
                            self.textViewChallengedUserName.shouldHide = false
                        } else {
                            self.txtViewPost.shouldHide = false
                        }
                    }
                }
            }
            if textView == textViewChallengedUserName {
                
                self.textViewChallengedUserName.check(forRemovedUser: self.textViewChallengedUserName.text.components(separatedBy: CharacterSet.whitespacesAndNewlines))
            } else {
                self.txtViewPost.check(forRemovedUser: self.txtViewPost.text.components(separatedBy: CharacterSet.whitespacesAndNewlines))
            }
            
        } else if text == " " {
            if textView == textViewChallengedUserName {
                self.textViewChallengedUserName.shouldHide = true
                self.textViewChallengedUserName.hideTableView()
            } else{
                self.txtViewPost.shouldHide = true
                self.txtViewPost.hideTableView()
            }
        }  else if text == "@" {
            if textView == textViewChallengedUserName {
                self.textViewChallengedUserName.shouldHide = false
            } else {
                self.txtViewPost.shouldHide = false
            }
        }
    }
    
    override func actionPost(_ sender: Any) {
        
        if  !checkDurationValidation() {
            return
        }
        
//        if (self.btnCheckBoxChallenge.isSelected && self.validateChallengePlayer() == false){
//            return
//        }
        
        if isFromPostChallenge,viewSegment.selectedSegmentIndex == 0 ,textViewChallengedUserName.usernamesRemoved.count == 0 {
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "challenge.selecttaguser".localized, type: .info)
            return
        }
        
        if isFromPostChallenge || comeFrom == .acceptChallenge {
            if  (selectedChallengeDropDown?.count ?? 0 == 0) {
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Please select category".localized, type: .info)
                return
            }
        }
        
        let isChallenge = comeFrom == .acceptChallenge || isFromPostChallenge || comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail ? true : false
//        viewProgresNewContainer?.isHidden = false
        viewProgresNewContainer?.isHidden = true

        postMedia(isFromChallenge: isChallenge)
//        super.actionPost(sender)
    }
    
    override func apiPostFeed(isVideo: Bool = false) {
        
        viewContainerProgress?.removeFromSuperview()
        
        viewProgresNewContainer?.isHidden = true
        var arrayOfMediaJson : Any?
        
        if arrPostMediaForJson.count != 0 {
            arrayOfMediaJson = self.convertArrayOfImageIntoJson(array: arrPostMediaForJson)
        }
        
        var taggedUser = [Any]()
        
        if  let tagUser = self.txtViewPost.usernamesRemoved as? [FollowerFollowingData] {
            
            for model in tagUser {
                
                var dict = [String : Any]()
                dict["tagedId"]  = model._id
                dict["tagedUserName"] = model.userName
                taggedUser.append(dict)
            }
        }
        
        let jsonTagUser = taggedUser.count == 0 ?  nil : self.convertArrayOfImageIntoJson(array: taggedUser)
        
        self.view?.endEditing(true)
        
        let tagsIds = findTagsFromDescription()
        
        let jsonHashTags = tagsIds.count == 0 ? nil : self.convertArrayIntoJson(array: tagsIds)
        
        let categoryIds = selectedCategoryDropDown?.map { object in
            object._id ?? ""
        }.joined(separator: ",")
        
        var route = HomeEndPoint.postFeeds(textFeed: textViewDescription.text.trim() == "" ? nil : textViewDescription.text.trim() , score: nil, activityImage: arrayOfMediaJson == nil ? nil : arrayOfMediaJson , location: lblUserLocation == "" ? nil : lblUserLocation, tagList:  jsonTagUser, lat: self.lat  , lng: self.long,categoryId: categoryIds,tags: jsonHashTags,premium: isPremium, challengeIdV2: comeFrom == .clubChallengeDetail ? challengeObject?._id : comeFrom == .feedClubChallengeDetail ? feed?._id  : nil)
        
        if isFromPostChallenge || comeFrom == .acceptChallenge {
            var taggedChallengedUser = [Any]()
            
            if  let tagUser = self.textViewChallengedUserName.usernamesRemoved as? [FollowerFollowingData] {
                
                for model in tagUser {
                    var dict = [String : Any]()
                    dict["tagedId"]  = model._id
                    dict["tagedUserName"] = model.userName
                    taggedChallengedUser.append(dict)
                }
            }
            
            let jsonTagChallengedUser = taggedChallengedUser.count == 0 ?  nil : self.convertArrayOfImageIntoJson(array: taggedChallengedUser)
            
            let challengesIds = selectedChallengeDropDown?.map { object in
                object._id ?? ""
            }.joined(separator: ",")
        
            if comeFrom == .acceptChallenge {
               
                route = HomeEndPoint.postAcceptChallenge(textFeed: textViewDescription.text.trim() == "" ? nil : textViewDescription.text.trim(), score: nil, activityImage: arrayOfMediaJson == nil ? nil : arrayOfMediaJson , location: lblUserLocation == "" ? nil : lblUserLocation, tagList: jsonTagUser,  lat: self.lat  , lng: self.long,tags: jsonHashTags,categoryId:challengesIds ,premium: isPremium, challengeType: feed?.challengeType ?? "", feedsId: feed?._id ?? "",accepted: true,notificationId: notificationId)
            } else {
                
                route = HomeEndPoint.postChallengeFeeds(textFeed: textViewDescription.text.trim() == "" ? nil : textViewDescription.text.trim() , score: nil, activityImage: arrayOfMediaJson == nil ? nil : arrayOfMediaJson , location: lblUserLocation == "" ? nil : lblUserLocation, tagList:  jsonTagUser, lat: self.lat  , lng: self.long,tags: jsonHashTags,categoryId:challengesIds ,premium: isPremium,challengeType: viewSegment.selectedSegmentIndex == 0 ? "tagPlayer" : "allPlayer",challengeUser: jsonTagChallengedUser)
            }
        }
        
        APIManager.shared.request(with: route, completion: {
            [weak self] (response) in
            
            self?.btnPost?.isUserInteractionEnabled = true
            
            switch response {
            case .success(_):
                
                self?.handlePostFeedResponse(isVideo: isVideo)
                
            case.failure(let str, _):
                self?.btnPost?.isUserInteractionEnabled = true
                GIFLoader.shared.hideGIFLoaderXib()
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: true)
    }
    
    func findTagsFromDescription()-> [String]{
        
        let tags = textViewDescription.text.findMentionText()
        var tagIds:[String] = []
        
        tags.forEach { tag in
            if let item = self.arrayTags.first(where: {/$0.tag == tag}){
                tagIds.append(^item._id)
            }
        }
        return tagIds
    }
    
    override func handlePostFeedResponse(isVideo: Bool) {
        
        GIFLoader.shared.hideGIFLoaderXib()
        if !(self.arrPostMedia.isEmpty ) {
            EventsManager.logEvent(withNameString: "PostMediaFeed", infoDictionary: nil)
            
        } else if !((^self.lblUserLocation).isEmpty) {
            EventsManager.logEvent(withNameString: "PostLocationFeed", infoDictionary: nil)
            
        } else {
            EventsManager.logEvent(withNameString: "PostTextFeed", infoDictionary: nil)
        }
        
        NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: ["isPostCreated" : true])
        
        self.blockPostCreated?(isVideo)
        
//        if (isFromPostChallenge){
//            
//            self.navigationController?.viewControllers.forEach({ (vc) in
//                
//                if (weekChallengeCategory != nil) {
//                    
//                    if (vc.isKind(of: SelectedChallengeFeedViewController.self)){
//                        self.navigationController?.popToViewController(vc, animated: true)
//                    }
//                    
//                }else{
//                    
//                    if (vc.isKind(of: ChallengesMainFeedViewController.self)){
//                        self.navigationController?.popToViewController(vc, animated: true)
//                    }
//                    
//                }
//            })
//            
//            
//            
//        } else {
          
        if submissionNew == true{
            self.navigationController?.viewControllers.forEach({ (vc) in
                if (vc.isKind(of: ChallengeSubmissionMXVC.self)){
                    self.navigationController?.popToViewController(vc, animated: true)
                }
            })
        }else if comeFrom == .clubChallengeDetail {
            self.navigationController?.viewControllers.forEach({ (vc) in
                if (vc.isKind(of: ClubChallengeDetailVc.self)){
                    self.navigationController?.popToViewController(vc, animated: true)
                }
            })
            
        } else {
            self.popToRootVC()
        }
            
//        }
        
        if (isFromPostChallenge || comeFrom == .acceptChallenge) {
            
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = comeFrom == .acceptChallenge ? .acceptBattle : .createBattle
            ez.topMostVC?.presentVC(vc)
        }else{
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = .uploadPost
            ez.topMostVC?.presentVC(vc)
        }
        
        if L102Language.isRTL{
            
            (SideMenuManager.default.rightMenuNavigationController?.viewControllers.first as? GalleryMainViewController)?.photosVC.arraySelectedAsset = []
            
            SideMenuManager.default.rightMenuNavigationController?.dismiss(animated: true, completion: nil)
            
        }else{
            
            (SideMenuManager.default.leftMenuNavigationController?.viewControllers.first as? GalleryMainViewController)?.photosVC.arraySelectedAsset = []
            
            SideMenuManager.default.leftMenuNavigationController?.dismiss(animated: true, completion: nil)
            
            
        }
        
        
    }
    
    override func deletePostImg(indexpath: Int?) {
        UtilityFunctions.show(alert: "alertTitle.alert".localized, message: "alert.sureToDeleteItem".localized, buttonText: "buttonTitle.delete".localized) { [unowned self] in
            
            if let index = indexpath {
                
                if let _ =  self.choosenAssetsNew[index] as? PHAsset{
                    let isIndexValid = KBPhotos.shared.selectedAssets.indices.contains(index)
                    if isIndexValid{
                        KBPhotos.shared.selectedAssets.remove(at: index)
                    }
                }
                else{
                    self.choosenAssetsImagesNew.remove(at: index)
                }
                
                self.choosenAssetsNew.remove(at: index)
                self.configureCollectionViewNew(arr: self.choosenAssetsNew)
                
                self.resizeCollectionView()
                if self.choosenAssetsNew.count == 0{
                    
                    self.collectionView?.isHidden = false
                    //                    self.heightBottomPickerView.constant = 210
                    self.selectedMedia = nil
                    KBPhotos.shared.selectedAssets = []
                    self.updateScoreButton(isMedia: false, isMediaScoreEnable: true)
                    KBPhotos.shared.maxNumberOfAssets = 5
                }
                else{
                    self.collectionView?.isHidden = true
                    
                }
                
                if self.choosenAssetsNew.isEmpty{
                    self.popVC()
                }
            }
        }
    }
     func apiFollowingListSearch(search:String?,textview:ABCAutoCompleteTextView) {
        
        if (search == "@" || search?.trimmed() == ""){
            return
        }
      
//         var txtData = textview.text
//         txtData = txtData?.replacingOccurrences(of: "@", with: "")
         
         
//         if textview.text == ""{
//             return
//         }
        
       let search2 = search?.replacingOccurrences(of: "@", with: "")
        
        APIManager.shared.request(with: HomeEndPoint.searchForTagging(search: search2), completion:  { (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let followFollowingModel = responseValue  as? FollowerFollowingListModel else {return}
                
                if let playerList = followFollowingModel.data {
                    textview.hashtagsArray  = playerList
                    textview.usernamesArray = playerList
                    textview.refreshSearchResults(withUsername: search)
                }
                
            case.failure(let str, _):
                
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
}

//MARK API
extension CreatePostV2ViewController{
    
    func apiGetChallengeVideos(pageNo: Double,challengeId:String?,categoryId:String?) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getChallengeDetails(challengeId: challengeId, pageNo: nil, categoryId: nil, ageGroup: nil, categoryIds: nil, forPost: true,cityId: nil,position: nil), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                
                guard let responses = responseValue as? ChallengeFeed,let self = self else {
                    return
                }
                
                
                //                self.challengeCategories = responses.challenge?.categories ?? []
                self.challengeDataFromApi = responses.challenge
                
                //                if (self.validateChallengePlayer() == false){
                //                    self.btnCheckBoxChallenge.isSelected = false
                //
                //                    return
                //                }
                
                self.collectionViewCategory.superview?.isHidden = false
                self.arrayCategories = responses.challenge?.categories ?? []
                
                self.selectedCategory = nil
                self.btnCheckBoxChallenge.isSelected = true
                
                
            case.failure(let str, _):
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiGetFeedCategories(){
        
        APIManager.shared.request(with: HomeEndPoint.getFeedCategories, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let model = responseValue  as? FeedMainRoot else {return}
                
                self?.arrayCategories = model.dataCategories ?? []
                self?.categories = model.dataCategories ?? []
                
                if self?.comeFrom == .acceptChallenge {
                    var categoriesName: [String] = []
                    var selectedCategories = [FeedCategories]()
                    for creatorCategory in self?.feed?.multipleCategoryId ?? [] {
                        if let object = self?.arrayCategories.first(where: {$0._id == creatorCategory}) {
                            selectedCategories.append(object)
                            categoriesName.append(object.title ?? "")
                        }
                    }
                    self?.selectedChallengeDropDown = selectedCategories
                    self?.labelCategory.text = categoriesName.joined(separator: ",")
                }
                
                
            case.failure(let str, _):
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    func apiGetTags() {
        
        APIManager.shared.request(with: HomeEndPoint.getFeedTags, completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let model = responseValue  as? FeedMainRoot else {return}
                
                self?.arrayTags = model.dataTags ?? []
                
            case.failure(let str, _):
                Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: false)
    }

}


// MARK: - Action
extension CreatePostV2ViewController {
    
    @IBAction func actionCategory(_ sender: UIButton) {
//        dropDownCategory.show()
        let vc = StoryboardScene.ChallengeV2.postChallengeCategories.instantiate()
        vc.arrayCategories = arrayCategories
        vc.selectedCategoryBlock = { [weak self] (object,text) in
            guard let weakSelf = self else {return}
            if weakSelf.isFromPostChallenge || weakSelf.comeFrom == .acceptChallenge {
                weakSelf.selectedChallengeDropDown = object
            } else {
                weakSelf.selectedCategoryDropDown = object
            }
            self?.labelCategory.text =  text
        }
        presentVcModal(vc,isFullScreen: true,isModalAnimate: true)
    }
    
    @IBAction func actionTrim(_ sender: UIButton) {
//        if !checkDurationValidation() {
//            return
//        }
        
        let vc = StoryboardScene.Feed2.VideoTrimVc.instantiate()
        vc.cropDelegate = self
        vc.selectedUrl = selectedVideoUrl
        
        if (choosenAssetsNew.count > 0) {
            let asset = choosenAssetsNew[0] as? PHAsset
            vc.selectedAsset = asset
        }
        pushVC(vc)
    }
     
    
    @IBAction func actionSegment(_ sender: UISegmentedControl) {
        viewChallengedUser.isHidden = sender.selectedSegmentIndex == 0 ? false : true
    }
    
    @IBAction func actionPlay(_ sender: UIButton) {
        if self.isPlaying {
            self.pause()
        } else {
            self.play()
        }
    }
    
    @objc internal func itemDidFinishPlaying(_ notification: Notification) {
        player?.seek(to: CMTime.zero)
        imageViewPlayPause.image = UIImage(systemName: "play.circle.fill")
        
    }
}

// MARK: - Custom Methods
extension CreatePostV2ViewController {
    
    func setupChallengeUserTextView() {
        textViewChallengedUserName?.tintColor = AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        textViewChallengedUserName?.tableView?.backgroundColor =  #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
        txtViewPost?.tableView?.backgroundColor =  #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
        textViewChallengedUserName?.textAlignment = L102Language.isRTL ? .right : .left
        self.view.addSubview(textViewChallengedUserName.tableView)
        textViewChallengedUserName.delegate = self
        textViewChallengedUserName?.delegatenew = self
        self.textViewChallengedUserName.setPlaceholder(str :"createChallenge.userselect".localized , fontSize : 14.0)
    }
    
    func play() {
        guard let player = self.playerLayer.player else { return }
        player.play()
        imageViewPlayPause.image = UIImage(systemName: "pause.circle.fill")
        
    }
    
    func pause() {
        guard let player = self.playerLayer.player else { return }
        player.pause()
        imageViewPlayPause.image = UIImage(systemName: "play.circle.fill")
    }
    
    func hideShowUiChallengeOrFeed() {
        labelPostDescription.isHidden = !isFromCreatePost
        labelChallenegeHeader.isHidden = !isFromPostChallenge
        viewChallengedUser.isHidden = !isFromPostChallenge
        viewParentSegment.isHidden = !isFromPostChallenge
        
        if comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail {
            viewParentSegment.isHidden = true
            viewChallengedUser.isHidden = true
            viewCategoryPopup.isHidden = true
        }
    }
    
    func hidePreviousUI() {
        collectionViewPostImg.isHidden = true
        viewChallengeOption.isHidden = true
        viewChallengeList.isHidden = true
        viewCategory.isHidden = true
        viewSuggestionList.isHidden = true
    }
    
    func localizationSetup() {
        labelHeaderTitle?.text = comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail ? "clubChallengeDetail.submitVideo".localized : "createPost.adddescription".localized
        labelAddLocationTitle.text = "Add Location".localized
        labelUserLocation.text = "Add Location".localized
        labelAddCategoryTitle.text = isFromPostChallenge || comeFrom == .acceptChallenge ? "createChallenge.challenegetype".localized : "createPost.selectCategory".localized
        let btnPostText = comeFrom == .clubChallengeDetail || comeFrom == .feedClubChallengeDetail ? "buttonTitle.submit".localized : isFromPostChallenge || comeFrom == .acceptChallenge ? "createChallenge.postchallenge".localized : "createPost.postmedia".localized
        btnPost.setTitle(btnPostText, for: .normal)
        textViewDescription.placeholder = "createPost.descriptionplaceholder".localized
        labelPostDescription?.text = "createPost.addpostdescription".localized
        textViewDescription.placeholderColor = UIColor.appColor999999
        labelChallenegeHeader.text = "createChallenge.selectchallengetype".localized
        labelChallengedUserTitle.text = "createChallenge.usernamechallengeduser".localized
        labelChallenegeHeader.textAlignment = L102Language.isRTL ? .right : .left
        if comeFrom == .acceptChallenge {
            viewCategoryTitle.isHidden = true
            buttonCategoryArrow.isHidden = true
            buttonCategory.isEnabled = false
        }
    }
    
    func segmentTheme() {
        guard let font = R.font.circularStdMedium(size: 14.0) else {return}
       
        viewSegment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.font: font], for: .selected)
        viewSegment.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.font: font], for: .normal)
        viewSegment.setTitle("createChallenge.challengeuser".localized, forSegmentAt: 0)
        viewSegment.setTitle("createChallenge.challengeall".localized, forSegmentAt: 1)
    }
    
    func checkDurationValidation() -> Bool {
        guard let url = selectedVideoUrl else{return false}
        let asset = AVAsset(url: url)
        let durationTime = asset.duration.seconds
        if (durationTime > Constants.videoDurationAllowed) {
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "Video duration can't be more than 2 mins".localized, type: .info)
            
            return false
        }
        
        if durationTime > Constants.basicUserVideoDurationAllowed && (^UserSingleton.shared.menuModal?.gplus?.grintafyPlus == false || UserSingleton.shared.menuModal?.packageEnum == .organizer) && UserSingleton.shared.isGrintafyPlusAvail{
            
            let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
            vc.popUpType = .grintafyPlusOrPremiumAccountAlert
            vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.video
            ez.topMostVC?.present(vc, animated: false)
            
            return false
        }
        
        isPremium = durationTime > Constants.basicUserVideoDurationAllowed
        
        return true
    }
    
    func categoryDropDown(arr:[FeedCategories]) {
        
        var arrayTitle = [String]()
        for i in 0..<arr.count {
            let object = arr[i]
            let titleFeed = L102Language.isRTL ? object.ar : object.en
            arrayTitle.append(titleFeed ?? "")
        }
        labelCategory.text = ""
        if arr.count > 0 {
            labelCategory.text = arrayTitle[0]
            if isFromPostChallenge || comeFrom == .acceptChallenge {
                self.selectedChallengeDropDown?.append(self.arrayCategories[0])
            }
            else {
                self.selectedCategoryDropDown?.append(self.arrayCategories[0])
            }
        }
        
        dropDownCategory.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        //        dropDownCategory.textColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        dropDownCategory.bottomOffset = CGPoint(x: 10.0, y: -30.0)
        dropDownCategory.cellHeight = 50.0
        dropDownCategory.textFont = R.font.circularStdMedium(size: 12.0)!
        
        if isFromCreatePost && comeFrom != .acceptChallenge {
            dropDownCategory.cellNib = UINib(nibName: "CategoryDropDownTVC", bundle: nil)
            
            dropDownCategory.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
//                guard let cell = cell as? CategoryDropDownTVC else { return }
//                
//                // Setup your custom UI components
//                let object = arr[index]
//                let url = URL.init(string: AppMode.isDarkMode ? ^object.darkMode?.active :  ^object.lightMode?.active)
//                cell.logoImageView.sd_setImage(with: url, placeholderImage: nil, options: .highPriority, completed: nil)
            }
        }
        
        dropDownCategory.anchorView =  viewCategoryPopup
        dropDownCategory.dataSource = arrayTitle

        dropDownCategory.selectionAction = { [unowned self] (index: Int, item: String) in
          
            if isFromPostChallenge || comeFrom == .acceptChallenge {
                
                if self.labelCategory.text == "" || (self.labelCategory.text?.contains(",") ?? false) {
                    self.labelCategory.text = item
                    self.selectedChallengeDropDown = []
                    self.selectedChallengeDropDown?.append(self.arrayCategories[index])
                } else {
                    self.labelCategory.text = (self.labelCategory.text ?? "") + ", " + item
                    self.selectedChallengeDropDown?.append(self.arrayCategories[index])
                }
               
                
            } else {
                if self.labelCategory.text == "" || (self.labelCategory.text?.contains(",") ?? false) {
                    self.labelCategory.text = item
                    self.selectedCategoryDropDown = []
                    self.selectedCategoryDropDown?.append(self.arrayCategories[index])
                } else {
                    self.labelCategory.text = (self.labelCategory.text ?? "") + ", " + item
                    self.selectedCategoryDropDown?.append(self.arrayCategories[index])
                }
            }
            
            self.dropDownCategory.hide()
        }
    }
}

// MARK: - CropDelegate
extension CreatePostV2ViewController:VideoCropDelegate {
    
    func cropVideo(url: URL) {
        DispatchQueue.main.async {[weak self] in
            self?.selectedVideoUrl = url
            self?.url = url
            self?.popVC()
        }
    }
}
