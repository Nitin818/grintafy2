//
//  ManOfTheMatchViewController.swift
//  Grintafy
//
//  Created by admin on 01/06/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import MBCircularProgressBar
import EZSwiftExtensions

class ManOfTheMatchViewController: BaseViewController {

    @IBOutlet weak var lblPlayersVotedTotal: LabelTitle!
    @IBOutlet weak var lblVotePercentage: LabelTitle!
    @IBOutlet weak var imageViewManOfTheMatchPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblUsername: LabelTitle!
    @IBOutlet weak var heightConstraintBackgroundImage: NSLayoutConstraint!
    @IBOutlet weak var stackViewTimer: UIView!
    @IBOutlet weak var stackViewManOfTheMatch: UIStackView!
    @IBOutlet weak var lblUnder: UILabel!
    @IBOutlet weak var imageViewClubLogo: UIImageView!
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var imageViewCrown: UIImageView!
    @IBOutlet weak var imageViewBackground: UIImageView!
    @IBOutlet weak var heightConstraintTimer: NSLayoutConstraint!
    @IBOutlet weak var grintaManOfMatchCard: GrintafyPlayerCard!
    @IBOutlet weak var lblTotalManOfMatchVotes: UILabel!
    @IBOutlet weak var imageViewManOfMatch: UIImageView!
    @IBOutlet weak var manOfMatchVoteProgess: MKMagneticProgress!
    @IBOutlet var subViewTimer: UIView!
    @IBOutlet weak var lblTimer: UILabel!
    @IBOutlet weak var btnBottom: UIButton!
    
    var momDeclared = false

   
    var isOwner = false
    var gameId : String?
    var gameCompleted = true
    var timeLeft : CLongLong?
    var status :  Bool?
    
    
    var totalPlayerVoted  = 0
    
    var arrDataSource = [Any]()
    var selectedIndex : Int?
    var seconds = 60
    
    //Timer
    var timer = Timer()
    var isTimerRunning = false
    var manOfTheMatch : ManOfMatchDetail?
    var isFromVoteManOfTheMatch:Bool = false
    var isNeedToReloadOnDeclareManOfTheMatch:Bool = false
    var isFromChallengeResult:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupTheme()
        initialSetup()
   
    }
    
    func setupTheme(){
        
        stackViewManOfTheMatch.isHidden = isFromVoteManOfTheMatch
        imageViewCrown.isHidden = isFromVoteManOfTheMatch
        stackViewTimer.isHidden = !isFromVoteManOfTheMatch
        imageViewBackground.isHidden = isFromVoteManOfTheMatch
        
//        manOfMatchVoteProgess?.font = R.font.circularStdBold(size: 24.0)!
        manOfMatchVoteProgess?.titleColor = UIColor.clear//AppMode.isDarkMode ? UIColor.white : UIColor.black
        manOfMatchVoteProgess.percentColor = UIColor.clear//AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        manOfMatchVoteProgess?.progressShapeColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        manOfMatchVoteProgess?.backgroundShapeColor = UIColor(hexString: "FFFFFF").withAlphaComponent(0.35)
        manOfMatchVoteProgess.orientation = .top

//        imageViewLogo?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
//        imageViewLogo?.borderColor = ^manOfTheMatch?.isDeleted ?  UIColor.init(hexString: "#656565") : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        imageViewCrown.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))
        grintaManOfMatchCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

    }
    
    func initialSetup(){
        
//        heightConstraintBackgroundImage?.constant = isFromVoteManOfTheMatch ? 200 : 350
        
        let HEADER_HEIGHT = isFromVoteManOfTheMatch ? 92 : 464
        tableView.tableHeaderView?.frame.size = CGSize(width: tableView.frame.width, height: CGFloat(HEADER_HEIGHT))
        
        self.apiManOfMatchPlayerListing()
        btnBottom.isHidden = true
//        self.isOwner = true
//        heightConstraintTimer.constant = subViewTimer.isHidden ? 0 : 56
        btnBottom.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
//        imageViewBackground.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_mom_bg_dark-1") : #imageLiteral(resourceName: "ic_mom_bg-1")
//        imageViewManOfMatch.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "mom_text_arabic_white") : #imageLiteral(resourceName: "mom_text_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "mom_text_white") : #imageLiteral(resourceName: "mom_text"))
        self.grintaManOfMatchCard?.updateManOfTheMatchData(userData: manOfTheMatch,isCheckFemale: false)

    }
    
    func runTimer() {
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: (#selector(ManOfMatchViewController.updateTimer)), userInfo: nil, repeats: true)
        isTimerRunning = true
    }
    
    @objc func updateTimer() {
        
        if seconds < 1 {
            
            timer.invalidate()
            
            self.subViewTimer.isHidden = true
            heightConstraintTimer.constant = 0

        } else {
            
            self.subViewTimer.isHidden = true
            seconds -= 1
            lblTimer.text = Utility.shared.timeString(time: TimeInterval(seconds))
        }
    }
    
    
    func configureManOfTheMatchTable() {
        
        tableView.registerCell(CellIdentifiers.ManOfTheMatchNewTableViewCell.rawValue)
        
        tableDatasource = TableViewDataSource(items: arrDataSource, tableView: tableView, cellIdentifier: CellIdentifiers.ManOfTheMatchNewTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath)
            in
            
            guard let cell = cell as? ManOfTheMatchNewTableViewCell else { return }
            cell.viewTopRound.isHidden = true
            cell.isFromVoteManOfTheMatch = self.isFromVoteManOfTheMatch
//            let isMakeGreen = ^(self.arrDataSource[0] as? ManOfMatchListingData)?.totalVotesReceived == (item as? ManOfMatchListingData2)?.totalVotesReceived

            cell.configureNormalManOfCell(model: item as? ManOfMatchListingData2, indexPath: indexpath, totalCount: ^self.totalPlayerVoted)

        }, aRowSelectedListener: {[weak self] (indexPath, item) in

        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
    }

    func apiManOfMatchPlayerListing() {
        
        APIManager.shared.request(with: GameEndPoint.manOfTheMatchListing(gameId: gameId, createdBy: nil)  , completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let response = responseValue as? ManOfMatchListingModel else { return }
                guard let model = response.data else {return}
                
                guard let arr = model.players else {return}
//                self?.timeLeft  = model.timeLeft//CLongLong(Date().millisecondsSince1970/1000 ) -  abs(CLongLong(model.timeLeft ?? 0))
                self?.seconds = Int(^model.timeLeft/1000.0)//CLong((model.timeLeft ?? 0)) / 1000 - NSTimeZone.local.secondsFromGMT()
                self?.status = model.status == "true"
                
                
                if (^self?.seconds > 10){
                    
                    self?.isNeedToReloadOnDeclareManOfTheMatch = true
                    
                }
                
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
                
                self?.lblPlayersVotedTotal.text = "\(^model.totalUsersVoted)/\(^model.players?.count) " + (L102Language.isRTL ? "لاعب صوت" : "Player voted".localized)
                
                if (model.manOfTheMatch != nil ||
                    ^model.timeLeft <= 0) {
                    self?.lblPlayersVotedTotal.text = "\(^model.totalUsersVoted)/\(^model.players?.count + 1) " + (L102Language.isRTL ? "لاعب صوت" : "Player voted".localized)
                }
                
                
                self?.totalPlayerVoted = model.totalUsersVoted
                
                if !(^self?.isFromVoteManOfTheMatch){
                    
//                    self?.setUpManOfTheMatchVoters(model: self?.arrDataSource.removeFirst() as? ManOfMatchListingData2)
                    self?.setupManOfTheMatchPlayer(data: model.manOfTheMatch,mainData: response)
                    
                }

                self?.configureManOfTheMatchTable()
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func setupManOfTheMatchPlayer(data:ManOfMatchListingData2?,mainData:ManOfMatchListingModel){
        
        imageViewManOfTheMatchPlayer.data = data?.playerId
        imageViewManOfTheMatchPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        if let thumbnailURl = data?.playerId?.profilePicURL?.thumbnail {
            imageViewManOfTheMatchPlayer.loadImageWithUrl(with: URL.init(string: thumbnailURl), completed: nil)
        } else {
            imageViewManOfTheMatchPlayer.image = ^data?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        self.imageViewManOfTheMatchPlayer?.shield = ^data?.playerId?.shield
        self.imageViewManOfTheMatchPlayer?.isFemale = ^data?.playerId?.isFemale
        lblUsername.text = ^data?.playerId?.userName?.usernameFormat
        
        let percentage =  String(format:"%.1f", (Float(^data?.votes)/Float(^mainData.data?.totalUsersVoted)) * 100)
        
        
//        if totalPlayerVoted == 0 {
//            percentage = "0"
//        }
        lblVotePercentage.text = "% \(percentage)"
        manOfMatchVoteProgess.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat)
        lblTotalManOfMatchVotes.text = ^data?.votes?.toString + " " + "Votes".localized
        
    }
    
//    func setUpManOfTheMatchVoters(model:ManOfMatchListingData2?){
//
//        var percentage =  String(format:"%.1f", (Float(^model?.votedBy?.count)/Float(^self.totalPlayerVoted)) * 100)
//
//
//        if totalPlayerVoted == 0 {
//            percentage = "0"
//        }
//
//        manOfMatchVoteProgess.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat)
//
//        let voteText = ^model?.votedBy?.count == 1 ? "Vote".localized : "Votes".localized
//        lblTotalManOfMatchVotes.text = ^model?.votedBy?.count.toString + " " + voteText
//    }
    
    func setUpManOfTheMatchVoters(model:ManOfMatchListingData2?){
        
        /*
        var percentage =  String(format:"%.1f", (Float(^model?.votedBy?.count)/Float(^self.totalPlayerVoted)) * 100)
        
        
        if totalPlayerVoted == 0 {
            percentage = "0"
        }
        
        manOfMatchVoteProgess.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat)

        let voteText = ^model?.votedBy?.count == 1 ? "Vote".localized : "Votes".localized
        lblTotalManOfMatchVotes.text = ^model?.votedBy?.count.toString + " " + voteText
        */
        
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
    
    @IBAction func openVoterList(_ sender: Any) {
        
        guard let gameId = self.gameId  else {
            return
        }
        
        let vc = UIStoryboard(name: "MyGames", bundle: nil).instantiateViewController(withIdentifier: "VotingListContainerViewController") as! VotingListContainerViewController
        vc.gameId = gameId
        pushVC(vc)
        
    }
    
 
}
