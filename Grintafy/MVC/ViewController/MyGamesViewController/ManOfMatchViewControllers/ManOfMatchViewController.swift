//
//  ManOfMatchViewController.swift
//  Grintafy
//
//  Created by OSX on 14/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class ManOfMatchViewController: BaseViewController {
    
    //MARK:- IBOutlets
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var collectionViewPlayerList : UICollectionView!
    @IBOutlet weak var lblVotedListCount: UILabel!
    @IBOutlet weak var collectionViewVotersList: UICollectionView!
    @IBOutlet weak var heightConstraintBottomBar: NSLayoutConstraint!
    @IBOutlet weak var lblTimer: UILabel!
    @IBOutlet weak var btnBottom: UIButton!
    @IBOutlet var subViewVoterList: UIView!
    @IBOutlet var subViewTimer: UIView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblLeftVotetxt: UILabel!
    
    //MARK:- Property
    var collectionDataSourcePlayerList : CollectionViewDataSource?
    var collectionDataSource : CollectionViewDataSource?
    
    var gameSectionType : GameSectionType?
    var isCreator = false
    var gameDetailModel : GameDetailModel?
    
    var isOwner = false
    var gameId : String?
    var gameCompleted = false
    var timeLeft : CLongLong?
    var status :  Bool?
    
    var momDeclared = false
    
    var totalPlayerVoted  = 0
    
    var arrDataSource = [ManOfMatchListingData2]()
    var selectedIndex : Int?
    var seconds = 60
    
    //Timer
    var timer = Timer()
    var isTimerRunning = false
    
    var arrVotedPeople : [JoinedPeopleProfilePicURL]?
    var blockOpenLeftForVoting:((GameDetailModel?)->())?
    let disposeBag = DisposeBag()
    var achievementData:AchievementsData?
    var updateGameMOMData:(()->())?

    func setUpTheme() {

        /*
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblVotedListCount.rx.textColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (lblTimeAndDuration.rx.textColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (lblFieldName.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (textViewReview.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnBottom.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        */
    }

    //MARK: - ViewController Life cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

      //  self.addBottomView()

        // Do any additional setup after loading the view.
        initialSetUp()
        heightConstraintBottomBar.constant = 45 + (UIScreen.main.safeAreaHeightBottom/2)
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        //timer.invalidate()
        //isTimerRunning = false
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    //MARK: - Initial SetUp
    func initialSetUp() {
        
//        lblTitle.text =  UserSingleton.isClubAccount ? "Tryout details".localized : "Game details".localized
        
        lblTitle.text = "Choose Man of the match".localized
        lblLeftVotetxt?.text = "left for voting Man".localized
        self.configureCollectionView()
        self.apiManOfMatchPlayerListing()
        btnBottom.isHidden = true
//        self.isOwner = true
        subViewVoterList.isHidden = !isOwner
//        subViewTimer.isHidden = !gameCompleted
//        btnBottom.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
        if L102Language.isRTL {
            lblVotedListCount.textAlignment = .left
        }
    }
    
    func runTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(ManOfMatchViewController.updateTimer)), userInfo: nil, repeats: true)
        isTimerRunning = true
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            timer.invalidate()
            
            self.subViewTimer.isHidden = true
//            popVC()
            //Send alert to indicate time's up.
        } else {
            seconds -= 1
            lblTimer.text = Utility.shared.timeString(time: TimeInterval(seconds))
        }
    }
    
    //MARK: - Configure CollectionView
    func configureCollectionView(status : Bool) {
        
        
        // status == true   ManOfMatchCollectionViewCell2 is coming with percent bar
        
        collectionViewPlayerList.contentInset = .init(top: 4, left: 0, bottom: 16, right: 0)
        
        /*
        var cellHeight = 24 + 80 + 60 + 32  // Top & Bottom Space + image height + (name Label + rating height) + sum of spacing among the elements (Stack)
        if isOwner && status{// In case of owner there will be extra collection view at the bottom
            cellHeight += 40
        }
        if !status {
            cellHeight -= 16
        }
        */
        
        collectionViewPlayerList.registerNibCollectionCell(nibName: "ManOfMatchCollectionViewCell")
        
        collectionDataSourcePlayerList = CollectionViewDataSource(items: arrDataSource,
                                                                  collectionView: collectionViewPlayerList ,
                                                                  cellIdentifier:  CellIdentifiers.ManOfMatchCollectionViewCell.rawValue ,
                                                                  headerIdentifier: "",
                                                                  cellHeight: CGFloat(156),
                                                                  cellWidth: ((Screen.WIDTH - 48) / 2),
                                                                  configureCellBlock: {[weak self] (cell, item, indexPath) in
            
            if let cell = cell as? ManOfMatchCollectionViewCell , let item = item as?  ManOfMatchListingData2 , let indexPath = indexPath {
    
                cell.configureManOfMatchCell (model: item, indexPath: indexPath,
                                              totalCount: self?.totalPlayerVoted,
                                              status: self?.status, isOwner: ^self?.isOwner)
                
                
//                cell.viewSelectionIndicator?.backgroundColor = UIColor.colorRed
//                cell.btnViewAll?.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)
                
//                themeService.rx
//                    .bind({ $0.cellLabelTitleColor }, to: cell.lblUserName.rx.textColor)
//                    .bind({ $0.cellLabelTitleColor }, to: cell.lblPlayerRating.rx.textColor)
////                    .bind({ $0.editProfileButtonBackgroundColor }, to: cell.lblPlayerPosition.rx.textColor)
////                    .bind({ $0.discoverCreateGameBackgoundColor }, to: cell.viewContainer.rx.backgroundColor)
////                    .bind({ $0.editProfileButtonBackgroundColor }, to: (cell.lblVotePercantage?.rx.textColor)!)
//                    .disposed(by: self!.disposeBag)


            }
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            if ^self?.momDeclared{return}
            
            guard let model1 = item as? ManOfMatchListingData2 else {return}
           
            
            if let model = item as? ManOfMatchListingData2 {
                
                var indexPathsToReload:[IndexPath] = []
                if self?.selectedIndex == nil {
                    
                    indexPathsToReload.append(indexPath)
                    self?.selectedIndex = indexPath.row
                    model.isSelect = true
                } else {
                    
                    let model1 = self?.arrDataSource[self?.selectedIndex ?? 0]
                    model1?.isSelect = false
                    model.isSelect = true
                    
                    indexPathsToReload.append(indexPath)
                    indexPathsToReload.append(IndexPath.init(row: ^self?.selectedIndex, section: 0))

                    self?.selectedIndex = indexPath.row
                }
                

                self?.collectionViewPlayerList?.reloadItems(at: indexPathsToReload)
            }
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewPlayerList.delegate   = collectionDataSourcePlayerList
        collectionViewPlayerList.dataSource = collectionDataSourcePlayerList
        
        collectionViewPlayerList.reloadData()
    }
    
    //MARK: - Api's ManOfMatchPlayerListing
    func apiManOfMatchPlayerListing() {
        
        APIManager.shared.request(with: GameEndPoint.manOfTheMatchListing(gameId: gameId, createdBy: nil)  , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let response = responseValue as? ManOfMatchListingModel else { return }
                guard let model = response.data else {return}
                
                guard let arr = model.players else {return}
                self?.timeLeft  = CLongLong(Date().millisecondsSince1970/1000 ) -  abs(CLongLong(model.timeLeft ?? 0))
//                self?.seconds = CLong((model.timeLeft ?? 0)) / 1000 - NSTimeZone.local.secondsFromGMT()
                self?.seconds = Int((^model.timeLeft)/1000)
                self?.status = model.status == "true"
                
                if (self?.gameCompleted ?? false) {
                    self?.runTimer()
                }
                
                if model.status == "true" {
                    let str = ^model.totalUsersVoted.toString  + " " + (L102Language.isRTL ? "المصوتين" : "People Voted".localized)
                    self?.btnBottom.setTitle(str, for: .normal)
                    self?.btnBottom.isHidden = false

                } else {
                    
                    self?.btnBottom.isHidden = false
                    self?.btnBottom.setTitle(L102Language.isRTL ?  "صوت" : "Vote".localized, for: .normal)
                }
                
                self?.arrDataSource = arr
                self?.totalPlayerVoted = model.totalUsersVoted
//                self?.configureCollectionView(status: model.status == "true")
                self?.configureCollectionView(status: model.status == "true")

                
                //voters
                self?.arrVotedPeople = model.voters?.map() { JoinedPeopleProfilePicURL(profilePic: $0.profilePicURL) }
                if let voters = self?.arrVotedPeople, voters.count > 6 {
                    let arrayToShow = Array(voters.prefix(7))
                    self?.collectionDataSource?.items = arrayToShow
                } else {
                    self?.collectionDataSource?.items = self?.arrVotedPeople
                }
                self?.collectionViewVotersList.reloadData()
                self?.lblVotedListCount.text = "\(model.totalUsersVoted)/\(^model.playerListing?.count) " + (L102Language.isRTL ? "لاعب صوت" : "Player voted".localized)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiPlayerToVote(playerId : String? , createdBy: Bool?) {
        
        APIManager.shared.request(with: GameEndPoint.manOfTheMatchVoting(gameId: gameId, playerId: playerId, createdBy: createdBy == true ? "true" : "false", gameOwner: isOwner ? "true" : "false") , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responses) :
                
                if let dict = responses as? Dictionary<AnyHashable, Any> {
                    Alerts.shared.show(alert: Alert.success.getLocalised(), message: dict["data"] as! String, type: .info)
                }
                
                self?.apiManOfMatchPlayerListing()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }

    //MARK: - Btn's Action
    @IBAction func actionVoteForPlayer(_ sender: UIButton) {
  
        sender.ownExclusiveTouch()
        
//        if status != true {
            
            if selectedIndex != nil {
                
                let model = arrDataSource[^selectedIndex]
                
                model.apiToVotePlayer(gameId: gameId, isOwner: isOwner) { [weak self] (status) in
                    if status {
                        self?.achievementData?.gameForVote = nil
                        self?.apiManOfMatchPlayerListing()
                    }
                    
                    self?.apiGetGameDetail(gameId: self?.gameId, gameType: self?.gameSectionType, isCreator: ^self?.isCreator ? "true" : "false")
                    
                }
                
            } else {
                Alerts.shared.show( alert : Alert.success.getLocalised() , message : L102Language.isRTL ? "الرجاء صوت للاعب" : "Please select player for voting".localized  , type : .info)
            }
//        }
    }
    
    @IBAction func openVoterList(_ sender: Any) {
        guard let gameId = self.gameId  else {
            return
        }
        let vc = UIStoryboard(name: "MyGames", bundle: nil).instantiateViewController(withIdentifier: "VotingListContainerViewController") as! VotingListContainerViewController
        vc.gameId = gameId
        pushVC(vc)
    }
}

extension ManOfMatchViewController {
    
    //MARK: -  configureCollectionView()
    func configureCollectionView () {
        
        collectionDataSource = CollectionViewDataSource.init(items: nil ,
                                                             collectionView: collectionViewVotersList,
                                                             cellIdentifier: CellIdentifiers.profileBubbleCollectionCell.rawValue,
                                                             headerIdentifier: nil,
                                                             cellHeight: 28,
                                                             cellWidth: 16, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? profileBubbleCollectionCell else { return }
            
            if let modal = item as? JoinedPeopleProfilePicURL {
                cell.imageViewPlayerPic.data = modal

                cell.configureBubbleCell(imageUrl: modal.profilePicURL?.thumbnail)
                cell.imageViewPlayerPic.layer.borderWidth = 0.0
                cell.imageViewPlayerPic?.shield = ^modal.shield
                cell.imageViewPlayerPic?.isFemale = ^modal.isFemale

                let lblCount = cell.viewWithTag(4) as? UILabel
                if let totalVoters = self?.arrVotedPeople?.count, totalVoters > 6, ^indexPath?.item == (^self?.collectionDataSource?.items?.count - 1) {
                    lblCount?.isHidden = false
                    let extra = totalVoters - 6
                    lblCount?.text = " +\(extra)"
                    ez.runThisAfterDelay(seconds: 0.2, after: {
                        cell.addOpaqueLayer()
                    })
                } else {
                    lblCount?.isHidden = true
                }
            }
                                                                
            cell.imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            self?.collectionViewVotersList.bringSubviewToFront(cell)
            
            }, aRowSelectedListener: { (indexPath, item) in
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            if let cell1 = self?.collectionViewVotersList.cellForItem(at: indexPath) {
                self?.collectionViewVotersList.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewVotersList.dataSource = collectionDataSource
        self.collectionViewVotersList.delegate   = collectionDataSource
    }
    
    //MARK: - APi's Get Detail Of A Game
    func apiGetGameDetail(gameId: String?, gameType: GameSectionType?, isCreator: String? ) {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                self?.updateGameMOMData?()
                self?.navigationController?.popViewController(animated: false)
                self?.blockOpenLeftForVoting?(self?.gameDetailModel)
             
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
}
