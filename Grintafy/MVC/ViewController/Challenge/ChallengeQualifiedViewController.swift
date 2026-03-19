//
//  ChallengeQualifiedViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 03/01/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import RxCocoa
import EZSwiftExtensions
import PullToRefreshKit


class ChallengeQualifiedViewController: BaseViewController {

    enum ENUM_LISTING_TYPE{
        case page
        case grid
    }
    @IBOutlet weak var lblTitleGridView: LabelRadioTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var centerConstraintSkills: NSLayoutConstraint!
    @IBOutlet weak var lblNoDataFound: LabelRadioTitle!
    @IBOutlet weak var lblTitleShooting: LabelSubTitle!
    
    @IBOutlet weak var lblTitleDribbling: LabelSubTitle!
    @IBOutlet weak var lblAttitude: LabelRadioTitle!
    @IBOutlet weak var lblStamina: LabelRadioTitle!
    @IBOutlet weak var lblPassing: LabelRadioTitle!
    @IBOutlet weak var lblShootinh: LabelRadioTitle!
    @IBOutlet weak var lblDribbling: LabelRadioTitle!
    @IBOutlet weak var lblSpeed: LabelRadioTitle!
    //MARK:- Outlets
    @IBOutlet weak var lblUserNam: LabelRadioTitle!
    
    @IBOutlet weak var lblName: LabelRadioTitle!
    @IBOutlet weak var topConstraintPagerView: NSLayoutConstraint!
    @IBOutlet weak var topConstraintStats: NSLayoutConstraint!
    @IBOutlet weak var pagerViewQualified: FSPagerView!{
        didSet{
            
            let width = UIScreen.main.bounds.width - 90
            let height = 332/320 * width
            
            
            pagerViewQualified?.itemSize = CGSize(width: width, height: height)
            pagerViewQualified?.interitemSpacing = -56
            pagerViewQualified?.transformer = FSPagerViewTransformer(type: .linear)

            
            let nib = UINib(nibName: ChallengeQualifiedPagerCollectionViewCell.className, bundle: nil)
            
            self.pagerViewQualified?.register(nib, forCellWithReuseIdentifier: ChallengeQualifiedPagerCollectionViewCell.className)

        }
    }
    @IBOutlet weak var viewPageView: UIView!
    @IBOutlet weak var btnViewType: UIButton!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var dotFilter: UIImageView!
    @IBOutlet weak var btnFilter: UIButton!
    @IBOutlet weak var collectionViewQualified: UICollectionView!
    
    //MARK:- Properties
    
    private var collectionDataSourceGrid:CollectionViewDataSource?
    
    private var viewType:ENUM_LISTING_TYPE = .page{
        didSet{
            switch viewType{
            case .page:
                
                pagerViewQualified?.reloadData()
                if arrayQualifiedPlayers.isEmpty == false{
                    pagerViewQualified?.scrollToItem(at: 0, animated: false)
                }
                viewPageView?.isHidden = arrayQualifiedPlayers.isEmpty
                collectionViewQualified?.isHidden = true
                btnViewType.setImage(UIImage(named: "ic_grid_qualified"), for: .normal)
                
                
            case .grid:
 
                btnViewType.setImage(UIImage(named: "ic_page_qualified"), for: .normal)
                viewPageView?.isHidden = true
                collectionViewQualified?.isHidden = arrayQualifiedPlayers.isEmpty
                
                ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
                    //for grid
                    self?.collectionDataSourceGrid?.items = self?.arrayQualifiedPlayers
                    self?.collectionViewQualified.reloadData()
                }
                
            }
        }
    }
    
    private var pageNo:Int = 1
    
    
    //Pager Type listing
    private var arrayQualifiedPlayers:[VoteFeed] = []{
        didSet{
            
            lblNoDataFound.isHidden = arrayQualifiedPlayers.count > 0
            
            if (self.viewType == .page){
                
                self.viewPageView.isHidden = arrayQualifiedPlayers.isEmpty
                
            }else{
                
                self.collectionViewQualified.isHidden = arrayQualifiedPlayers.isEmpty
                
            }
            
            self.pagerViewQualified.reloadData()
        }
    }
    private var isApiHitDone = false
    private var isNoMoreData = false
    private var currentCenteredIndex = -1{
        didSet{
//            if (oldValue != currentCenteredIndex){
                
                
                
                if (self.arrayQualifiedPlayers.count > 0){
                    
                    self.pagerViewQualified.collectionView.indexPathsForVisibleItems.forEach { indexPath in
                        
                        (self.pagerViewQualified.cellForItem(at: indexPath.item) as? ChallengeQualifiedPagerCollectionViewCell)?.imageViewFrame.image =  indexPath.item != self.currentCenteredIndex ? UIImage(named: "shield_without_wing") : UIImage(named: "ic_challenge_sheild_gold")
                        
                    }
                    
                    setPlayerData()
                }
                
//            }
        }
    }
    var totalCount:Int = 0
    var challenge:Challenge?{
        didSet{
            imageViewChallengeLogo?.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)
        }
    }
    var filterData:FeedFilterData?{
        didSet{
            
            self.dotFilter.isHidden = filterData == nil
            self.pageNo = 1
            self.isNoMoreData = false
            self.apiQualifieldList(loaderNeeded: true)
        }
    }
    
    //MARK:- View Controller lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkModeTwo : ^challenge?.logo?.lightModeTwo,placeHolderImage: nil)
        
        apiQualifieldList()
        configureCollectionViewVotes()
        configureLayout()
        
        
    }
    
    func footerRefresh() {
        
        let footerRefreshView = Utility.GetRefreshFooterView()
        
        self.collectionViewQualified.configRefreshFooter(with: footerRefreshView, container: self) { [weak self] in
            
            self?.pageNo += 1
            self?.apiQualifieldList(loaderNeeded: false)
            
        }

    }
    
    func setPlayerData(){
        
        func updateSkills(obj: VoteFeed?) {
            lblSpeed?.text = obj?.speed?.ratingMultiplyTwenty
           lblShootinh?.text = obj?.shooting?.ratingMultiplyTwenty
           lblDribbling?.text = obj?.dribbling?.ratingMultiplyTwenty
           lblPassing?.text = obj?.passing?.ratingMultiplyTwenty
           lblStamina?.text = obj?.stamina?.ratingMultiplyTwenty
           
           lblAttitude?.text = obj?.attitude?.ratingMultiplyTwenty
           lblTitleDribbling.text = "DRIBBLING".localized
           lblTitleShooting.text = "SHOOTING".localized
           
           let primaryPositionCode = ^obj?.position?.primary?.codeEn
           let secondaryPositionCode = ^obj?.position?.secondary?.codeEn

           let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
           let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")

           if isDefend && isGoalKeeping {
               lblDribbling?.text = obj?.defense?.ratingMultiplyTwenty
               lblShootinh?.text = obj?.goalKeeping?.ratingMultiplyTwenty
               lblTitleShooting.text = "GOAL KEEPING".localized
               lblTitleDribbling.text = "DEFENSE".localized
           }
           else if isDefend || isGoalKeeping {
               
               lblDribbling?.text = isDefend ? obj?.defense?.ratingMultiplyTwenty : obj?.goalKeeping?.ratingMultiplyTwenty

               lblTitleDribbling.text = isDefend ? "DEFENSE".localized : "GOAL KEEPING".localized
               
           }else{

               lblTitleDribbling.text = "DRIBBLING".localized
               lblDribbling.text = obj?.dribbling?.ratingMultiplyTwenty
           }
       }
        
        let userData = self.arrayQualifiedPlayers[currentCenteredIndex]
        
        let dob = userData.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        let age = "\(myDOB.age) " + "years".localized
        lblName?.text = [^userData.fullName,age].joined(separator: " · ")
        
        lblUserNam?.text = ["@\(^userData.userName)",L102Language.isRTL ? ^userData.position?.primary?.codeAr : ^userData.position?.primary?.codeEn].joined(separator: " · ")
        
        updateSkills(obj: userData)
        
    }
    
    func configureLayout(){
        
        if L102Language.isRTL{
            
            pagerViewQualified.transform = CGAffineTransform(scaleX: -1, y: 1)
            centerConstraintSkills?.constant = -8
            
        }
        
        if UIDevice().userInterfaceIdiom == .phone {
            switch UIScreen.main.nativeBounds.height {
                
            case 1136:
                print("iPhone 5 or 5S or 5C or SE")
                
                topConstraintPagerView.constant = 16
                
            case 1334:
                print("iPhone 6/6S/7/8")
               
                topConstraintPagerView.constant = 16
                
                
            default:
                
                topConstraintStats.constant = 24

                print("Unknown")
            }
        }
        
    }
    
    
    @IBAction func didTapFilter(_ sender: Any) {
        
        let vc = StoryboardScene.New.challengeQualifiedFilterViewController.instantiate()
        
        vc.modalPresentationStyle = .overCurrentContext
        vc.filterData = self.filterData
        
        vc.arrayChallengeAges = ["12","13","14","15"]

        
        vc.callBackFilterUpdate = { (filterData) in
                
            self.filterData = filterData
            
            
        }
        self.presentVC(vc)
        
    }
    
    @IBAction func didTapViewType(_ sender: Any) {
        
        viewType = viewType == .page ? .grid : .page
        
    }
    
    func configureCollectionViewVotes() {
      
        footerRefresh()
        collectionViewQualified.registerNibCollectionCell(nibName: ChallengeQualifiedCollectionViewCell.className)


        let cellWidth = (UIScreen.main.bounds.width)/2 - 8
        let cellHeight = cellWidth + 12

        collectionDataSourceGrid?.headerIdentifier = "QualifiedTitle"

        collectionDataSourceGrid = CollectionViewDataSource.init(items: arrayQualifiedPlayers ,
                                                             collectionView: collectionViewQualified,
                                                             cellIdentifier: ChallengeQualifiedCollectionViewCell.className,
                                                             headerIdentifier: "QualifiedTitle",
                                                             cellHeight:cellHeight,
                                                             cellWidth: cellWidth, configureCellBlock: { [weak self] (cell, item, indexPath) in

            guard let cell = cell as? ChallengeQualifiedCollectionViewCell else { return }
            cell.configureCell(model: item as? VoteFeed)


            }, aRowSelectedListener: { (indexPath, item) in
                
                (item as? VoteFeed)?.openProfile()
                

        }, willDisplayCell: { [weak self] (indexPath) in


            }, scrollViewDelegate: {  (scrollView) in
        })

        collectionDataSourceGrid?.reusableHeaderView = { (section,view) in

            (view as? QualifiedCollectionReusableView)?.lblTitle.text = ["Qualified Players".localized,/(^self.totalCount).toString].joined(separator: " · ")
            
            
        }

        collectionDataSourceGrid?.headerSize = CGSize(width: UIScreen.main.bounds.width, height: 48)

        self.collectionViewQualified.dataSource = collectionDataSourceGrid
        self.collectionViewQualified.delegate   = collectionDataSourceGrid
        self.collectionViewQualified.reloadData()
    }
    
    
    
    func apiQualifieldList(loaderNeeded:Bool = true){
        
        isApiHitDone = false
        
        let filterPosition = filterData?.jsonSelectedPositions
        let ages = filterData?.jsonSelectedAgeGroups
        let cityId = filterData?.selectedCityId
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getQualifiedPlayers(pageNo: pageNo,position: filterPosition,age: ages,city: cityId), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                self?.collectionViewQualified.switchRefreshFooter(to: .normal)
                self?.isApiHitDone = true
                
                guard let responses = responseValue  as? ChallengeQualified, let list = responses.players else {
                    return
                }
                
                self?.challenge = responses.challenge
                self?.totalCount = ^responses.count
                
                self?.lblTitle.text = ["Qualified Players".localized,/(^responses.count).toString].joined(separator: " · ")
                
                if (list.isEmpty){
                    self?.isNoMoreData = true
                }
                
                if ^self?.pageNo == 1{
                    
                    //for page
                    self?.arrayQualifiedPlayers = list
                    self?.currentCenteredIndex = 0
                    
                    if (self?.viewType == .grid){
                        
                        //for grid
                        self?.collectionDataSourceGrid?.items = self?.arrayQualifiedPlayers
                        self?.collectionViewQualified.reloadData()
                        
                    }else{
                        
                        ez.runThisAfterDelay(seconds: 0.1) {
                            if self?.arrayQualifiedPlayers.isEmpty == false{
                                
                                if (^self?.arrayQualifiedPlayers.count > 1){
                                    
                                    self?.pagerViewQualified?.scrollToItem(at: 1, animated: false)
                                    self?.currentCenteredIndex = 1
                                    
                                }else{
                                    
                                    self?.pagerViewQualified?.scrollToItem(at: 0, animated: false)
                                    self?.currentCenteredIndex = 0
                                }

                            }
                        }
                        
                    }
                    
                }else{
                    
                    //for page
                    self?.arrayQualifiedPlayers.append(contentsOf: list)
                    
                    if (self?.viewType == .grid){
                        
                        //for grid
                        self?.collectionDataSourceGrid?.items = self?.arrayQualifiedPlayers
                        self?.collectionViewQualified.reloadData()
                        
                    }
                    
                }
                
                
            case.failure(let str, let msg):
                
                self?.isApiHitDone = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: loaderNeeded)
        
    }
    

}


extension ChallengeQualifiedViewController:FSPagerViewDelegate,FSPagerViewDataSource{
    
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return self.arrayQualifiedPlayers.count
    }
    
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: "ChallengeQualifiedPagerCollectionViewCell", at: index) as! ChallengeQualifiedPagerCollectionViewCell
        
        cell.configureCell(model: self.arrayQualifiedPlayers[index])
        cell.imageViewFrame.image =  index != self.currentCenteredIndex ? UIImage(named: "shield_without_wing") : UIImage(named: "ic_challenge_sheild_gold")
        
        
        return cell
    }
    
    func pagerView(_ pagerView: FSPagerView, willDisplay cell: FSPagerViewCell, forItemAt index: Int) {
        
        
        if (index == (self.arrayQualifiedPlayers.count - 1) && self.isApiHitDone && isNoMoreData == false){
            
            self.pageNo += 1
            self.apiQualifieldList(loaderNeeded: false)
            
        }
        
//        (cell as? ChallengeQualifiedPagerCollectionViewCell)?.imageViewFrame.isHidden = index != currentCenteredIndex

    }
    
    func pagerViewDidScroll(_ pagerView: FSPagerView) {
        let index = pagerView.centermostIndexPath.row
        debugPrint(index)
        
        self.currentCenteredIndex = index
      
    }
    
    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
        
        debugPrint("Stopped")
        
        (self.pagerViewQualified.cellForItem(at: self.currentCenteredIndex) as? ChallengeQualifiedPagerCollectionViewCell)?.imageViewFrame.image =   UIImage(named: "ic_challenge_sheild_gold")
        
    }
    
    
}
