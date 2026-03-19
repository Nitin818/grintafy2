//
//  DiscoverTabNewViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import SideMenu
import FirebaseAnalytics
import EZSwiftExtensions
import FirebaseAppCheck

class DiscoverTabNewViewController: DiscoverTabViewController {

    @IBOutlet weak var grintaPlusIconDiscover: UIImageView!
    @IBOutlet weak var redDotChatSupport: UIView!
    @IBOutlet weak var btnChatSupport: UIButton!
    @IBOutlet weak var tableViewDiscover: UITableView!
    
    var tableDataSourceDiscover:TableViewDataSourceWithMultipleTypeCells2? = nil
    var arrayTableItems:[TableCellLayoutModel] = []

    var spacing = 16.0
    var page:[String]? = nil
    var offsets = [IndexPath:CGFloat]()
    var isFetching = true{
        didSet{
            self.tableViewDiscover.tableFooterView?.isHidden = isFetching ? false : true
        }
    }
    var isFromNewUserSignUp = false
    
    deinit {
        debugPrint("Deinit ",self.className)
        NotificationCenter.default.removeObserver(self)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setTabBarIcon()
        
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
   
       // CreateBranchIOLinkForManually(type: "56", id: "", txt: "", alias: "Feed_battle_page", challengeId: "")
        
//        AppCheck.appCheck().token(forcingRefresh: false) { token, error in
//            guard error == nil else {
//                // Handle any errors if the token was not retrieved.
//                print("Unable to retrieve App Check token: \(error!)")
//                return
//            }
//            guard let token = token else {
//                print("Unable to retrieve App Check token.")
//                return
//            }
//
//            // Get the raw App Check token string.
//            let tokenString = token.token
//
//
//        }
        
//        var type = DeeplinkType.postShared.rawValue
//
//        self.CreateBranchIOLink(type: type , id : "633ae214ed73152abd434732", txt: "633ae214ed73152abd434732")
//        self.CreateBranchIOLink(type: type , id : "633d4eaf1e4fb56f574da2fc", txt: "633d4eaf1e4fb56f574da2fc")

//        CreateBranchIOLinkForManually(type: "31", id: "62c56cf8446fb4f094acc054", txt: "", alias: "ALHILAL", challengeId: "611deaa352690a4938d136f4")
//        CreateBranchIOLinkForManually(type: "31", id: "62c56cf8446fb4f094acc055", txt: "", alias: "ALNASSER", challengeId: "611deaa352690a4938d136f4")
//        CreateBranchIOLinkForManually(type: "31", id: "62c56cf8446fb4f094acc056", txt: "", alias: "SALEM", challengeId: "611deaa352690a4938d136f4")
//        CreateBranchIOLinkForManually(type: "30", id: "", txt: "", alias: "Challenge_main_page", challengeId: "611deaa352690a4938d136f4")

        
        
//        CreateBranchIOLinkForManually(type: "31", id: "62c56cf8446fb4f094acc040", txt: "", alias: "CADIZ_Nico_Challenge", challengeId: "611deaa352690a4938d136e9")
//        CreateBranchIOLinkForManually(type: "31", id: "62c56cf8446fb4f094acc041", txt: "", alias: "CADIZ_Luka_Challenge", challengeId: "611deaa352690a4938d136e9")

//        CreateBranchIOLinkForManually(type: "42", id: "", txt: "", alias: "tdc_challenge_list", challengeId: "611deaa352690a4938d136e8")
//        CreateBranchIOLinkForManually(type: "50", id: "grintafy", txt: "", alias: "grintafy_challenges", challengeId: "")
//        CreateBranchIOLinkForManually(type: "50", id: "grintafyPlus", txt: "", alias: "grintafy_plus_challenges", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "5e09ed0edea3ae7eb1d8e01b", txt: "", alias: "Alwehda_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "5f84158148409b0e310de2b8", txt: "", alias: "Ittihad_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "6037b37b888201678b8a941f", txt: "", alias: "GrintafyEgypt_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "607e9bde2143306a921b79b8", txt: "", alias: "InterDeZamora_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "60926a220d72db4f16a340cf", txt: "", alias: "SpainSPF_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "60b770c52235b365d68af797", txt: "", alias: "AlIttifaq_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "60d98c2ee3698231aec2f25b", txt: "", alias: "WestHam_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "60eefb071a2ca854aca76e4a", txt: "", alias: "PalamosCF_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "6142f68086f9a52eb1d1314a", txt: "", alias: "RealOviedo_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "61b85ae85c24a7640d0c6556", txt: "", alias: "PSA_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "61b9f8f010d63904313ed43e", txt: "", alias: "GetafeIFA_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "61c5b3d62373bc2cf62b9104", txt: "", alias: "RegionalFC_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "6237159ae90d2262518f1a1a", txt: "", alias: "CDLeganes_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "62a6fb10722e2711eea13816", txt: "", alias: "CadizFC_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "62c2eaca44183b7141582817", txt: "", alias: "EgyptTV_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "630371a0315d5c5f1ab26818", txt: "", alias: "Alula_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63593205ff588832124a1d8a", txt: "", alias: "RoyalFC_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63c7f17d1067ff6d2736b57d", txt: "", alias: "FirstDivisionLeague_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63f48ee1329beb1aa6664504", txt: "", alias: "MahdaAcademy_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcf221a26baf2a84d36ed0", txt: "", alias: "Al-Arabi_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcf5e58d16942a8a475f5a", txt: "", alias: "Al-Faisaly_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcf7fb6fcc8b514eb5e372", txt: "", alias: "Al-Jabalin_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcfa076fcc8b514eb5eae1", txt: "", alias: "Al-Orobah_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcfb3ea26baf2a84d3de3a", txt: "", alias: "Najran_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcfbf11d1ddc517eba8b5c", txt: "", alias: "ALQADISIYAH_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcfdd0a26baf2a84d3e69f", txt: "", alias: "Al-Sahel_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcfe155ad12d2ab58f19f0", txt: "", alias: "AL-Okhdood_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fcff3b6fcc8b514eb613eb", txt: "", alias: "Hajer_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd011853bafd2ab461fbca", txt: "", alias: "Al-Qaisumah_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd0349a36f7d51546dcf8c", txt: "", alias: "Al-Hazem_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd0588a26baf2a84d421ed", txt: "", alias: "Al-Kholood_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd23675ad12d2ab58fbebc", txt: "", alias: "AlAhli_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd256cc030975184b99a88", txt: "", alias: "Jeddah_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd272b5ad12d2ab58fcb0b", txt: "", alias: "Ohud_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd2a42a26baf2a84d4a611", txt: "", alias: "Al-Ain_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd2caea36f7d51546e83ee", txt: "", alias: "Riyadh_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "63fd2ead53bafd2ab462daf4", txt: "", alias: "ALSHOULLA_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "6405e6979851ab6ac8f5ef34", txt: "", alias: "Ettifaq_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "6460b7d80f45f07ce4a4586e", txt: "", alias: "LaViena_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "64858e915738792fa36adbee", txt: "", alias: "Railway_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "64e5fcd9d328db5b987042f9", txt: "", alias: "Winners_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "48", id: "64eddf96aa1557193b258280", txt: "", alias: "Dreams_club_chat_page", challengeId: "")
//        CreateBranchIOLinkForManually(type: "33", id: "", txt: "", alias: "TDC_winners_list", challengeId: "611deaa352690a4938d136e8")
        
        setTabBarIcon()
     
        setUpTheme()

        onViewDidLoad()

    }
    
    override func setTabBarIcon(){
        
       
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "ic_discover".localized
        let darkImageName = "ic_discover_dark".localized
        let lightImageName = "ic_discover_light".localized
        
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        
        self.tabBarItem.title = ""
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        self.tabBarItem.title = ""//"Hello"
        Analytics.logEvent("open_discover_page", parameters: nil)

        grintafyPlusIcon?.isHidden = UserSingleton.shared.isGrintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false

        redDotNotification?.isHidden = UserSingleton.shared.unreadNotificationCount == 0

        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil

    }
    
    override func viewWillLayoutSubviews() {
        
        btnLiveGames?.isHidden = !(GLiveConstants.isGliveEnabled && ^discoverhomeData?.gliveGames)

    }
    
    override func onViewDidLoad() {
        
        let blurEffect = UIBlurEffect(style: UIBlurEffect.Style.dark)
        let blurEffectView = UIVisualEffectView(effect: blurEffect)
        blurEffectView.frame = view.bounds
        blurEffectView.tag = 9
        blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(blurEffectView)
        
        LocationManager.shared.delegate = self
        
        tableViewHeaderRefresh(tableViewDiscover)
        
        configureDiscoverTableView()
        
        tableViewDiscover.prefetchDataSource = self
        
        appDel?.checkPendingRating()
       
        NotificationCenter.default.addObserver(self, selector: #selector(self.checkForRegistrationMissingDetails), name: NSNotification.Name(rawValue: "CONFIRM_DETAILS"), object: nil)
        
        checkForLocationPermissoion()

        btnChatSupport.superview?.isHidden = Utility.shared.guestLogin()
    }
    
    override func setUpTheme() {
        
    }
    
    override func tableViewHeaderRefresh(_ table: UIScrollView?) {
        
        let header = table?.setUpHeaderRefresh { [weak self] in
            
            guard let self = self else {return}
            self.isFirstTime = true
            
            self.pageNo = 1
            self.page = nil
            self.offsets = [:]
            
//            await self?.getHomeData()
            Task.detached {
                unowned let selfRef = self
                await selfRef.getHomeData()
            }
        }
        
        header?.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageRenderingWithTintColor = true
        header?.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
        header?.imageView.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.tableViewDiscover.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            guard let self = self else {return}
            
            if ^self.discoverhomeData?.page?.isEmpty == false && !(^self.isFetching){
                
                self.pageNo += 1
                self.page = Array(self.discoverhomeData?.page?.prefix(3) ?? [])
                self.discoverhomeData?.page =  Array(self.discoverhomeData?.page?.dropFirst(3) ?? [])
//                self?.getHomeData()
                
                Task.detached {
                    unowned let selfRef = self
                    await selfRef.getHomeData()
                }
                
            }else{
                
                self.tableViewDiscover.switchRefreshFooter(to: .noMoreData)
                
            }
            
        }
        
    }
    
    func setContentOffsetOfTableCellCollecion(cell:UITableViewCell,indexpath:IndexPath){
        
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            
            guard let self = self else {return}
            
            if let value = self.offsets[indexpath],let cell = (cell as? DiscoverCollectionTableViewCell){
                
                cell.collectionViewOffset = value
                
            }else if let cell = (cell as? DiscoverPagerTableViewCell){
                
//                var defaultIndex = L102Language.isRTL ? (cell.items.count > 1 ? (cell.items.count - 2) : 0) : ((cell.items.count > 1) ? 1 : 0)
                
//                let value = self.offsets[indexpath] ?? ((cell.items.count > 1) ? 1 : 0)
//                cell.scrollIndex = Int(value)
                cell.setInitialPosition()
                
            }else if let cell = (cell as? DiscoverGrintafyPlusTableViewCell){
                
                //                var defaultIndex = L102Language.isRTL ? (cell.items.count > 1 ? (cell.items.count - 2) : 0) : ((cell.items.count > 1) ? 1 : 0)
                
                //                let value = self.offsets[indexpath] ?? ((cell.items.count > 1) ? 1 : 0)
                //                cell.scrollIndex = Int(value)
                cell.setInitialPosition()
                
            }else if let cell = cell as? DisoverSimpleCollectionTableViewCell,self.pageNo == 1{
                
                let offset = cell.collectionView.contentSize.width - cell.collectionView.frame.size.width
                
                cell.collectionView.contentOffset = CGPoint(x: L102Language.isRTL ? offset : 0, y: 0)
                
            }
        }
    }
    
    override func refreshOnTabTapped() {
//        super.refreshOnTabTapped()
        
        DispatchQueue.main.async { [weak self] in
            guard let self = self else {return}
            self.tableViewDiscover?.setContentOffset(.zero, animated: false)
        }
        
        tableViewDiscover.beginHeaderRefreshing()
        
//        self.isFirstTime = true
//
//        self.pageNo = 1
//        self.page = nil
//        self.offsets = [:]
//        self.getHomeData()
    }
    
    @IBAction func didTapSupport(_ sender: UIButton) {
    
        let supportChat = UserSingleton.shared.supportChatData
        initiateGrintaChat(^supportChat?._id, ^supportChat?.fullName, ^supportChat?.profilePicURL?.thumbnail, askedForSupport: true)
        
    }
    
    @objc func toggleSection(sender:UIButton){
        
        if let cell = sender.superview?.superview?.superview as? DiscoverTopCardsTableViewCell,let indexPath = tableViewDiscover.indexPath(for: cell){
            
            (cell).sectionData?.isToggleOn = !((cell).sectionData?.isToggleOn ?? false)
            self.tableViewDiscover.reloadRows(at: [indexPath], with: .fade)
            
        }
        
    }
    
    func configureDiscoverTableView() {
        
//        footerRefresh()
        if #available(iOS 15.0, *) {
            
            tableViewDiscover.sectionHeaderTopPadding = 0
            
        } else {
            // Fallback on earlier versions
        }
        
        tableViewDiscover.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 0, right: 0)
        tableViewDiscover.registerCell("DiscoverTopCardsTableViewCell")
        tableViewDiscover.registerCell("DiscoverChallengeTableViewCell")
        tableViewDiscover.registerCell("DiscoverCollectionTableViewCell")
        tableViewDiscover.registerCell("DiscoverPagerTableViewCell")
        tableViewDiscover.registerCell("DiscoverGrintafyPlusTableViewCell")
        tableViewDiscover.registerCell(DiscoverTOMTOWTableViewCell.className)
        tableViewDiscover.registerCell(DisoverSimpleCollectionTableViewCell.className)
      
        let spinner = UIActivityIndicatorView.init(style: .medium)
        spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black 
        spinner.startAnimating()
        spinner.frame = CGRect(x: CGFloat(0), y: CGFloat(0), width: self.tableViewDiscover.bounds.width, height: CGFloat(44))

        self.tableViewDiscover.tableFooterView = spinner
        self.tableViewDiscover.tableFooterView?.isHidden = true
        
        tableDataSourceDiscover = TableViewDataSourceWithMultipleTypeCells2(arrayItemsLayoutModel: [], tableView: tableViewDiscover, headerHeight: CGFloat.leastNormalMagnitude, configureCellBlock: { [weak self] cell, item, indexpath in
            
            guard let self = self else {return}
            
            let cellData = ((item as? [TableCellLayoutModel])?[^indexpath?.row] as? TableCellLayoutModel)?.cellData as? DiscoverSectionData
            
            switch (^cellData?.type){
                
            case "gplus":
                
                (cell as? DiscoverGrintafyPlusTableViewCell)?.sectionData = cellData
                (cell as? DiscoverGrintafyPlusTableViewCell)?.delegate = self
                if let cell = cell as? UITableViewCell, let indexPath = indexpath {
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
   
                break
                
            case "lookingFor":
                
                (cell as? DiscoverTopCardsTableViewCell)?.sectionData = cellData
                (cell as? DiscoverTopCardsTableViewCell)?.viewSectionCollapse.isHidden = cellData?.isToggleOn ?? false
                (cell as? DiscoverTopCardsTableViewCell)?.btnArrowCollapse.addTarget(self, action: #selector(self.toggleSection(sender:)), for: .touchUpInside)
                break
                
            case "challenges","challengesV2":
                
//                cellData?.challenges = L102Language.isRTL ? cellData?.challenges?.reversed() : cellData?.challenges ?? []
                
                (cell as? DisoverSimpleCollectionTableViewCell)?.sectionData = cellData
                (cell as? DisoverSimpleCollectionTableViewCell)?.bottomConstraintCollectionView.constant = 0
                break
                
            case "totm","totw":
                
                if let feed = cellData?.data,let indexPath = indexpath{
                    (cell as? DiscoverTOMTOWTableViewCell)?.selectedAgeGroup = [0]
                (cell as? DiscoverTOMTOWTableViewCell)?.configureFeedCell(model: feed, indexpath: indexPath, isForMonth: (^cellData?.type) == "totm")
                    (cell as? DiscoverTOMTOWTableViewCell)?.viewBottomPostDes?.isHidden = true
                    (cell as? DiscoverTOMTOWTableViewCell)?.viewCommentSection?.isHidden = true
                    (cell as? DiscoverTOMTOWTableViewCell)?.buttonFilter?.isHidden = true
                }
                break
                
                
            case "game":
                

                (cell as? DiscoverCollectionTableViewCell)?.sectionData = cellData
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = self.spacing
                (cell as? DiscoverCollectionTableViewCell)?.topConstraintToSuperView.constant = 8.0
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                
               
                break
                
            case "tryout":
                
                (cell as? DiscoverCollectionTableViewCell)?.sectionData = cellData
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = 16
                (cell as? DiscoverCollectionTableViewCell)?.topConstraintToSuperView.constant = 8.0
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                
                break
            case "advertisement":
                

                (cell as? DiscoverPagerTableViewCell)?.sectionData = cellData
//                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = self.spacing
                
                if let cell = cell as? UITableViewCell, let indexPath = indexpath {

                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)

                }
                
                break
                
            case "playerToWatch":
                
                (cell as? DiscoverPagerTableViewCell)?.sectionData = cellData
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                
                break
            case "featuredGoal":
                
         
                (cell as? DiscoverCollectionTableViewCell)?.sectionData = cellData
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = self.spacing
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                break
            case "featuredSkill":

                (cell as? DiscoverCollectionTableViewCell)?.sectionData = cellData
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = self.spacing
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                break
            case "successStory":
                
   
                (cell as? DiscoverCollectionTableViewCell)?.sectionData = cellData
                (cell as? DiscoverCollectionTableViewCell)?.bottomConstraintToSuperView.constant = self.spacing
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                break
            case "club":
                
                
                (cell as? DiscoverPagerTableViewCell)?.sectionData = cellData
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                break
            case "playerNearMe":
                
                
                (cell as? DiscoverPagerTableViewCell)?.sectionData = cellData
                if let cell = cell as? UITableViewCell, let indexPath = indexpath{
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath: indexPath)
                }
                break
                
            default:
                break
            }
            
            
        }, viewForHeader: nil, viewForFooter: nil, aRowSelectedListener: { indexPath, cell in
            
            
        })
        
        tableDataSourceDiscover?.didEndDisplayCell = { [weak self] (cell,indexPath)  in

            if let cell = cell as? DiscoverCollectionTableViewCell{
                
                self?.offsets[indexPath] = cell.collectionViewOffset
                debugPrint("\(indexPath.section) - \(cell.collectionViewOffset)")
                
            }else if let cell = cell as? DiscoverPagerTableViewCell{
                
                self?.offsets[indexPath] = CGFloat(cell.scrollIndex)
                
            }else if let cell = cell as? DiscoverGrintafyPlusTableViewCell{
                
                self?.offsets[indexPath] = CGFloat(cell.scrollIndex)
                
            }
            
        }
        
        tableDataSourceDiscover?.scrollViewScroll = { [weak self] (scrollView) in

            if (scrollView.contentOffset.y > 0) { //+ scrollView.frame.size.height >= scrollView.contentSize.height){
                
                self?.btnGoDown?.isHidden = true
                
            }else{
                
                self?.btnGoDown?.isHidden = false
            }
            
        }
        
        tableDataSourceDiscover?.willDisplayCell = { [weak self] (indexPath,cell,item) in
                
            guard let self = self else {return}

            if indexPath.section >= self.tableViewDiscover.numberOfSections - 1 && !self.isFetching{
                
                if ^self.discoverhomeData?.page?.isEmpty == false {
                    
                    self.isFetching = true
                    self.pageNo += 1
                    self.page = Array(self.discoverhomeData?.page?.prefix(3) ?? [])
                    self.discoverhomeData?.page =  Array(self.discoverhomeData?.page?.dropFirst(3) ?? [])
//                    self.getHomeData()
                    
                    Task.detached {
                        unowned let selfRef = self
                        await selfRef.getHomeData()
                    }
      
                }else{

                }
                
            }
            
            
        }
        
        
        tableViewDiscover.delegate = tableDataSourceDiscover
        tableViewDiscover.dataSource = tableDataSourceDiscover
        tableViewDiscover.reloadData()
    }
    
    override func getHomeData() async {
        
        
        if isContactSynced == false{
            
            self.syncContacts()
            
        }
        
        
        isFetching = true
        
        if pageNo == 1 && Utility.shared.guestLogin() == false && isFromNewUserSignUp == false {
            _ = await apiProfileForcePopupCheck()
        }
        
        self.view.viewWithTag(9)?.removeFromSuperview()
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
      
        let json = convertArrayIntoJson(array: page)
                
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        APIManager.shared.request(with: DiscoverPlayerEndPoint.discoverHomeV5(offset: String(format:"%i", dateOffset), lat: lat, lng: lng, noPromo: UserSingleton.shared.isCameFromNotification, pageNo: self.pageNo.toInt, page: page == nil ? nil : json), completion: { [weak self] (response) in
            
            DispatchQueue.main.async { [weak self] in
                
//                self?.tableViewDiscover.switchRefreshFooter(to: .normal)
                
                self?.tableViewDiscover.endHeaderRefreshing()
                
                self?.handleDiscoverDataResponse(response: response)
                self?.shouldShowLoader = false
                self?.isFetching = false
            }
            
        }, loader: shouldShowLoader)
        
    }
    
    func handleDiscoverDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            
            guard let homeData = data as? DiscoverHomeData else {
                return
            }
            
            if (self.pageNo == 1){
                
                self.discoverhomeData = homeData
                UserSingleton.shared.discoverhomeData = self.discoverhomeData
                
                self.isFirstTime = false
                self.setConstants(homeData: homeData)
                self.checkPopups()
                
            }
            
            self.setTableData(homeData: homeData)

            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
        
    }
    
    
    func setTableData(homeData:DiscoverHomeData?){
        
        self.tableViewDiscover.estimatedRowHeight = 100
        
        if (self.pageNo == 1){
            self.arrayTableItems = []
        }
        
        var newItems:[TableCellLayoutModel] = []
        
//        let json = "{\"type\" : \"gplus\",
//            "image" : "https:\/\/cdn-assets.grintafy.com\/grintafyPlus\/popup\/EN_v1.png",
//            "aspectRatio" : "0.23999999999999999"}"
//
//        var sectionData = DiscoverSectionData()
//        sectionData.type = "gplus"
//        sectionData.image = "https://cdn-assets.grintafy.com/grintafyPlus/popup/EN_v1.png"
//        sectionData.aspectRatio = 0.23999999999999999
//
//
//        homeData?.sections?.insertFirst(sectionData)
//        
        
        homeData?.sections?.forEach({ [weak self] section in
        
            guard self != nil else {return}
            
            switch (section.type){
                
            case "lookingFor":
                
                section.isToggleOn = UserSingleton.shared.expandLookingFor == false

                let firstItem = TableCellLayoutModel(identifier: "DiscoverTopCardsTableViewCell", cellHeight: UITableView.automaticDimension, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
              
                
            case "gplus":
                
                let aspectRatio = ^section.aspectRatio
                let cellHeight = (aspectRatio * (Screen.WIDTH)) + 16
                let firstItem = TableCellLayoutModel(identifier: "DiscoverGrintafyPlusTableViewCell", cellHeight: cellHeight, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                
                break
                
            case "grintafyPlus":
                
                let aspectRatio = ^section.aspectRatio
                let cellHeight = aspectRatio * (Screen.WIDTH - 24.0)
                let firstItem = TableCellLayoutModel(identifier: "DiscoverGrintafyPlusTableViewCell", cellHeight: cellHeight, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "challenges":
                
                let (grintaDorItem,_,dynamicHeight) = getHeightOfChallenges(items: section.challenges ?? [])
                
                let firstItem = TableCellLayoutModel(identifier: DisoverSimpleCollectionTableViewCell.className, cellHeight: grintaDorItem == nil ? 120 : dynamicHeight + 24, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "challengesV2":
                
                let (grintaDorItem,_,dynamicHeight) = getHeightOfThreeChallenges(items: section.challenges ?? [])
                
                let firstItem = TableCellLayoutModel(identifier: DisoverSimpleCollectionTableViewCell.className, cellHeight: dynamicHeight + 24, cellData: section)//grintaDorItem == nil ? 120 : dynamicHeight + 24, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "totm","totw":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverTOMTOWTableViewCell", cellHeight: 412, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                
                break
                
            case "game":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 300, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "tryout":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 328, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
              
            case "advertisement":
                                
//                var sectionnew = section
//                sectionnew.ads = [(section.ads?.first)!,(section.ads?.first)!]
                let collectionViewHeight = ((section.ads?.first?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width - 32))
                let finalHeight = collectionViewHeight + 222
                let firstItem = TableCellLayoutModel(identifier: "DiscoverPagerTableViewCell", cellHeight: finalHeight, cellData: section)
                
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "playerToWatch":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverPagerTableViewCell", cellHeight: 320, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "featuredGoal":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 294, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "featuredSkill":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 294, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "successStory":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverCollectionTableViewCell", cellHeight: 288, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "club":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverPagerTableViewCell", cellHeight: 320, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            case "playerNearMe":
                
                let firstItem = TableCellLayoutModel(identifier: "DiscoverPagerTableViewCell", cellHeight: 320, cellData: section)
                let firstSection = TableCellLayoutModel(arrayItems: [firstItem], headerName: ^section.type)
                arrayTableItems.append(firstSection)
                newItems.append(firstSection)
                break
                
            default:
                break
            }
           
        })
        
        if (self.pageNo == 1){
            
            tableDataSourceDiscover?.dataItems = arrayTableItems
            tableViewDiscover.reloadData()
            
            self.tableViewDiscover.visibleCells.forEach { [weak self] cell in
                guard let self = self else {return}
//                if let indexPath = cell as? DiscoverTopCardsTableViewCell{
//                    self.tableViewDiscover.reloadRows(at: [indexPath], with: .none)
//                }
                
                if let indexPath = tableViewDiscover.indexPath(for: cell){
                    self.setContentOffsetOfTableCellCollecion(cell: cell, indexpath:indexPath)
                }
            }
            
            
        }else{
  
            
            let startIndex = ^tableDataSourceDiscover?.dataItems?.count
            
            tableDataSourceDiscover?.dataItems = (tableDataSourceDiscover?.dataItems ?? []) + newItems
            
            let endIndex = ^tableDataSourceDiscover?.dataItems?.count
            
            self.tableViewDiscover.insertSections(IndexSet(startIndex..<endIndex), with: .none)

        }
        
        
        
    }
    
    func checkPopups(){
        
        debugPrint("came from notification",UserSingleton.shared.isCameFromNotification)
        debugPrint("is show promo",UserSingleton.shared.isShowPromo)
        
        if (UserSingleton.shared.isCardChangedFromEditProfile){
            UserSingleton.shared.isCardChangedFromEditProfile = false
            let vc = StoryboardScene.LoginAndSignup.customPopUpViewController.instantiate()
            vc.popUpType = .cardChangedSuccess
            vc.delegate = self
            ez.topMostVC?.presentVC(vc)
            
        }else if (UserSingleton.shared.subcribtionBrought != nil){
            
            openSubscribtionCongratulations()
            UserSingleton.shared.subcribtionBrought = nil

            
        }else if (UserSingleton.shared.confirmProfilePopupData != nil){
            
            let vc = StoryboardScene.MarketPlace.profileForcePopupViewController.instantiate()
            vc.popUpType = .campRegisterConfirmDetails
            vc.delegate = self
            vc.profilePopupData = UserSingleton.shared.confirmProfilePopupData
            ez.topMostVC?.presentVC(vc)
            UserSingleton.shared.confirmProfilePopupData = nil

        }else if (self.discoverhomeData?.survey?._id != nil && UserSingleton.shared.isShowSurvey){
            
            UserSingleton.shared.isShowSurvey = false
            self.openSurvay(survey: self.discoverhomeData?.survey)
            
            
        }else if (self.discoverhomeData?.promo?._id != nil && UserSingleton.shared.isCameFromNotification == false && UserSingleton.shared.isShowPromo){
            
            UserSingleton.shared.isShowPromo = false

            self.openPromo(data: self.discoverhomeData?.promo)
            
        }else if (UserSingleton.shared.popupVoteData != nil && UserSingleton.shared.isShowVoteManOfMatch && ^UserSingleton.shared.popupVoteData?.count > 0) && UserSingleton.shared.isCameFromNotification == false{
            
            UserSingleton.shared.isShowVoteManOfMatch = false
            self.openVoteManOfTheMatch(games: UserSingleton.shared.popupVoteData ?? [])
            
        }
        
        UserSingleton.shared.isCameFromNotification = false
    }
        
    func setConstants(homeData:DiscoverHomeData){
        
//        UserSingleton.shared.adsViewedId = [:] //caching list of discover ads viewed ids here we are resetting again on every discover api hit
        gameCount = ^homeData.constants?.gameCount
        self.isWorkoutEnabled = ^homeData.constants?.showWorkouts
        self.btnLiveGames?.isHidden = !(GLiveConstants.isGliveEnabled && ^self.discoverhomeData?.gliveGames)
        UserSingleton.shared.expandLookingFor = ^homeData.constants?.expandLookingFor
        UserSingleton.shared.isGliveEnabled = ^homeData.constants?.gliveGames
        UserSingleton.shared.isWorkOutEnabled = ^homeData.constants?.showWorkouts
        UserSingleton.shared.isTryoutEnabled = true//homeData.showTryOut
        UserSingleton.shared.isPhoneRequiredPopup = ^homeData.constants?.gamePopup
        UserSingleton.shared.isConfirmDetails = ^homeData.constants?.skip
        UserSingleton.shared.isHideRating = ^homeData.constants?.hideRating
        UserSingleton.shared.isSummaryRating = ^homeData.constants?.summaryRating
        UserSingleton.shared.vatPercent = ^homeData.constants?.vatPercent
        UserSingleton.shared.isAcademiesEnabled = ^homeData.constants?.showAcademy
        UserSingleton.shared.isShowFieldsInDiscover = ^homeData.constants?.showFields
        UserSingleton.shared.isShowMarketPlaceInDiscover = ^homeData.constants?.showMarket
        UserSingleton.shared.sampleSummarCampVideo = ^homeData.constants?.sampleVideoSummerCamp
        self.showAcademy = ^homeData.constants?.showAcademy
        self.redDotChatSupport.isHidden = (^homeData.constants?.firstSupport) == false
        UserSingleton.shared.isShowSurvey = homeData.survey?._id != nil
        UserSingleton.shared.isShowPromo = homeData.promo?._id != nil
        self.grintaPlusIconDiscover.isHidden = UserSingleton.shared.isGrintafyPlus == false
    }
    
    func apiProfileForcePopupCheck() async -> ProfilePopupData? {
        
        return await withCheckedContinuation { continuation in
            APIManager.shared.request(with: DiscoverPlayerEndPoint.profilePopup(placement: "discover"), completion: { [weak self] response in
                switch response {
                case .success(let responseValue):
                    guard let data = responseValue as? ProfilePopupData else {
                        continuation.resume(returning: nil)
                        return
                    }
                    if (^data.popup) {
                        UserSingleton.shared.confirmProfilePopupData = data
                        continuation.resume(returning: data)
                    } else {
                        continuation.resume(returning: nil)
                    }
                case .failure(_, _):
                    continuation.resume(returning: nil)
                }
            }, loader: false)
        }
        
//        APIManager.shared.request(with: DiscoverPlayerEndPoint.profilePopup(placement: "discover"), completion: { [weak self] (response) in
//
//            switch response {
//
//            case .success(let responseValue):
//                guard let self = self else { return }
//                guard let data = responseValue as? ProfilePopupData else {return}
//
//                if ^data.popup{
//
//                    let vc = StoryboardScene.MarketPlace.profileForcePopupViewController.instantiate()
//                    vc.popUpType = .campRegisterConfirmDetails
//                    vc.profilePopupData = data
//                    ez.topMostVC?.presentVC(vc)
//
//                }
//
//            case.failure(let str, let msg):
//
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
//            }
//
//        }, loader: false)
        
    }
}

extension DiscoverTabNewViewController:UITableViewDataSourcePrefetching{

    
    func tableView(_ tableView: UITableView, prefetchRowsAt indexPaths: [IndexPath]) {
        
//        debugPrint(indexPaths.map({$0.section}))
//        for index in indexPaths{
//
//            if index.section >= self.tableViewDiscover.numberOfSections - 1 && !isFetching{
//
//                if /self.discoverhomeData?.page?.isEmpty == false {
//
//                    self.isFetching = true
//                    self.pageNo += 1
//                    self.page = Array(self.discoverhomeData?.page?.prefix(3) ?? [])
//                    self.discoverhomeData?.page =  Array(self.discoverhomeData?.page?.dropFirst(3) ?? [])
//                    self.getHomeData()
//
//                }else{
//
////                    self.isFetching = tr
////                    self.tableViewDiscover.switchRefreshFooter(to: .noMoreData)
//
//                }
//
//            }
//
//
//        }
        
    }
  
    
}


extension DiscoverTabNewViewController{
    
    // initiate Single Chat
    func initiateGrintaChat(_ userId : String ,_  name : String ,_ profilePicURL : String?,askedForSupport:Bool?) {

        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        vc.isAskedForSupport = ^askedForSupport
        vc.isGrintaSupport = true
        vc.isFromDiscover = true
        vc.isFirstTimeOpeningSupport = ^self.discoverhomeData?.constants?.firstSupport
        self.discoverhomeData?.constants?.firstSupport = false
        self.redDotChatSupport?.isHidden = true
        pushVC(vc)
    }
    
    
}

extension DiscoverTabNewViewController:SurvayViewControllerDelegate,PopUpVoteVCDelegate,CustomPopUpViewControllerDelegate{
    
    func didClosePopup(popupType:PopType) {
        
        switch (popupType){
            
        case .cardChangedSuccess:
            
            checkPopups()
            
            break
            
        default:
            break
        }
        
    }
    
    func didConfirmedDetails() {
        
        checkPopups()
        
    }
    
    func openPromo(data:PromoData2?){
        
        if ez.topMostVC is STCPayPopupViewController {
            debugPrint("Returned from promo")
            return
        }
        
        debugPrint("Promo opened")
        
        let vc = StoryboardScene.LoginAndSignup.customSTCPopUpViewController.instantiate()
        vc.popUpType = PopType.promo
        vc.popupData = data
        vc.blockDataUpdate = { [weak self] (dataReturn) in

//            if (dataReturn == nil){ //means closed the popup
//                self?.checkPopups()
//                return
//            }
            if (^data?.tryOut){
                
                let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
                vc.isGames = true
                vc.isWorkoutEnabled = false
                vc.isOpenOnlineTryout = true
                vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
                vc.selectedIndex = 1
                ez.topMostVC?.pushVC(vc)
                
            }else{
                let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
                vc.isGames = true
                vc.isWorkoutEnabled = false
                vc.isHaveAnyGliveGame = (^UserSingleton.shared.discoverhomeData?.gliveGames)
                vc.isOpenOnlineGames = true
                vc.selectedIndex = 0
                ez.topMostVC?.pushVC(vc)
            }
            
          
            
            UserSingleton.shared.currentSelectedPromoId = data?._id
            
        }
        ez.topMostVC?.presentVC(vc)
        
    }
    
    func openVoteManOfTheMatch(games: [GameForVoters]) {
        
        guard let vc = R.storyboard.loginAndSignup().instantiateVC(PopUpVoteVC.self),
            games.count > 0 else { return }
        vc.games = games
        vc.modalPresentationStyle = .overCurrentContext
        ez.topMostVC?.present(vc, animated: false, completion: nil)
        vc.delegate = self
        vc.popViewWithGameData = { (game) in
            let vc = StoryboardScene.MyGames.manOfMatchViewController.instantiate()
            vc.gameId =  ^game._id
            vc.isOwner = Utility.shared.isMe(game.createdBy)
            ez.topMostVC?.pushVC(vc)
        }
    }
    
    func openSurvay(survey:Survey?){
        
        if ez.topMostVC is SurvayViewController {
            return
        }
        
        let vc = StoryboardScene.Popups.survayViewController.instantiate()
        vc.survey = survey
        vc.delegate = self
        ez.topMostVC?.present(vc, animated: false, completion: nil)
        
    }
    
    func openSubscribtionCongratulations(){
        
        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
        vc.popupData = UserSingleton.shared.subcribtionBrought
        vc.popUpType = .subscibtionCongratulations
        
        vc.blockDataUpdate = { [weak self] (_) in
            self?.checkPopups()
        }
        
        ez.topMostVC?.present(vc, animated: false)
        
    }
    
    func didCloseVoteVC() {
        
        self.checkPopups()
    }
    
    func didCompleteSurvey() {
        
        self.checkPopups()
        
    }
    
}
 
extension DiscoverTabNewViewController:DiscoverGrintafyPlusTableViewCellDelegate{
    
    func didClickGrintafyPlusBanner() {
        
        ez.runThisAfterDelay(seconds: 1) { [weak self] in
            
            self?.tableDataSourceDiscover?.dataItems?.remove(at: 0)
            self?.tableViewDiscover.deleteSections(IndexSet(integer: 0), with: .none)
            
        }
        
    }
    
}

