//
//  ChallengeResultViewController.swift
//  Grintafy
//
//  Created by admin on 10/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import AVKit

class ChallengeResultViewController: ManOfTheMatchViewController {

    func getBackgroundImage(type:ENUM_FEED_TYPES )-> UIImage?{
        
        switch (type){
            
        case .grintafy,.feedTab:
            
           return AppMode.isDarkMode ? UIImage(named: "ic_best_bg") : UIImage(named: "ic_best_bg_light")
            
        case .saff:
            
            return AppMode.isDarkMode ? UIImage(named: "ic_bg_vote-1") : UIImage(named: "ic_bg_vote_white")
        }
        
    }
    
    @IBOutlet weak var imageViewBGVote: UIImageViewCustom!
    @IBOutlet weak var btnWatchBestVideo: UIButtonGreenColor!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var lblBestVideo: LabelRadioTitle!
    
    var challenge:Challenge?{
        didSet{
            imageViewChallengeLogo?.setImage(AppMode.isDarkMode ? ^challenge?.logo?.lightModeTwo : ^challenge?.logo?.darkModeTwo, placeHolderImage: nil)
        }
    }
    var category:FeedCategories?
    
    private var arrayVideos:[VoteFeed] = []
    var selectedVideo:VoteFeed?
    var pageNo:Int = 1
    var isFirstTime:Bool = true
    var data:ChallengeFeed?
    var isResultDeclared:Bool = false
    var winnerVideoFeed:VoteFeed?
    var isCameDirectFromVote:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

       
        imageViewBGVote.image = getBackgroundImage(type: ENUM_FEED_TYPES(rawValue: ^challenge?.type) ?? .saff)
        // Do any additional setup after loading the view.
    }

    override func setupTheme() {
        
        lblTimer.font = lblTimer.font.withSize(20)
        
        stackViewManOfTheMatch.isHidden = !isResultDeclared
        imageViewCrown.isHidden = !isResultDeclared
        stackViewTimer.isHidden = isResultDeclared
        
        manOfMatchVoteProgess?.font = R.font.circularStdBold(size: 24.0)!
        manOfMatchVoteProgess?.titleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        manOfMatchVoteProgess.percentColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        manOfMatchVoteProgess?.progressShapeColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
        manOfMatchVoteProgess?.backgroundShapeColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)).withAlphaComponent(0.3)
        manOfMatchVoteProgess.orientation = .top
        
        imageViewLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imageViewCrown.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))
        grintaManOfMatchCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }

    override func initialSetup() {
        
        footerRefresh()
        
        tableView.bounces = true
        
        imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.lightModeTwo : ^challenge?.logo?.darkModeTwo, placeHolderImage: nil)

        heightConstraintBackgroundImage?.constant = isResultDeclared == false ? 200 : 350
        btnWatchBestVideo.isHidden = isResultDeclared == false
        
        let HEADER_HEIGHT = isResultDeclared == false ? 156 : 386
        tableView.tableHeaderView?.frame.size = CGSize(width: tableView.frame.width, height: CGFloat(HEADER_HEIGHT))
        btnBottom.isHidden = true
        heightConstraintTimer.constant = subViewTimer.isHidden ? 0 : 56
        btnBottom.contentHorizontalAlignment = L102Language.isRTL ? .right : .left
        //imageViewBackground.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_mom_bg_dark-1") : #imageLiteral(resourceName: "ic_mom_bg-1")
        //imageViewManOfMatch.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "mom_text_arabic_white") : #imageLiteral(resourceName: "mom_text_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "mom_text_white") : #imageLiteral(resourceName: "mom_text"))

        if (data != nil){
            self.handleResponseData(responses: data!)
        }else{
            self.apiGetChallengeVideos(pageNo: pageNo)
        }
        
        if (isCameDirectFromVote){
            
            Alerts.shared.popUp(with: "Voted Successfully".localized,
                                message: "Thank you for your votes! The lucky winner will be announced soon".localized,
                                btnTitle: nil,isPopOnClick: false)
        }
        
    }
    
    func footerRefresh() {
        
        let footer = tableView.setUpFooterRefresh { [weak self] in
            
            self?.pageNo += 1
            self?.apiGetChallengeVideos(pageNo: ^self?.pageNo)
            
        }.SetUp { (footer) in
            
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    
    func apiGetChallengeVideos(pageNo: Int) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getFeedForVote(challengeId: challenge?._id, categoryId: category?._id, pageNo: pageNo,forVote: nil), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeFeed else {
                    return
                }
                
                self?.handleResponseData(responses: responses)
                self?.tableView.endFooterRefreshing()
                
            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isFirstTime)
    }
    
    func handleResponseData(responses:ChallengeFeed){
        
        self.isFirstTime = false

        guard let arr = responses.challengeFeeds,arr.isEmpty == false else {return}
        
        if pageNo == 1{
            
            self.challenge = responses.challenge
            self.arrDataSource = arr
            
            self.seconds = ^responses.challenge?.category?.timeLeft

            if (^self.seconds > 0) {
                self.runTimer()
            }
      
            self.totalPlayerVoted = ^responses.challenge?.category?.votes
            
            if (^self.isResultDeclared){
                
                self.setupResultDeclaredVoters(model: self.arrDataSource.removeFirst() as? VoteFeed)
            }
            
            self.configureManOfTheMatchTable()
            
        }else{
            
            self.arrDataSource.append(contentsOf: arr)
            self.tableDatasource?.items = self.arrDataSource
            self.tableView.reloadData()
            
        }
        
    }
    
    @objc override func updateTimer() {
        
        if seconds < 1 {
            
            timer.invalidate()
            
            self.subViewTimer.isHidden = true
            heightConstraintTimer.constant = 0
            
        } else {
            
            self.subViewTimer.isHidden = true
            seconds -= 1
            lblTimer.text = Utility.shared.timeStringfromDays(time: TimeInterval(seconds))
        }
        
    }
    
    //COnfigure Video voter list table from inherit
    override func configureManOfTheMatchTable() {
        
        tableView.registerCell(CellIdentifiers.ManOfTheMatchNewTableViewCell.rawValue)
        
        tableDatasource = TableViewDataSource(items: arrDataSource, tableView: tableView, cellIdentifier: CellIdentifiers.ManOfTheMatchNewTableViewCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            guard let cell = cell as? ManOfTheMatchNewTableViewCell else { return }
            
            cell.viewTopRound.isHidden = true
            cell.isResultDeclared = self.isResultDeclared
            let isMakeGreen = ^(self.arrDataSource[0] as? VoteFeed)?.votes == (item as? VoteFeed)?.votes

            cell.configureNormalManOfCell(model: item as? VoteFeed, indexPath: indexpath, totalCount: ^self.totalPlayerVoted, status: self.status, isOwner: ^self.isOwner,isMakeGreen: isMakeGreen)

        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tableDatasource?.scrollViewDidScroll = { [weak self] (scrollView) in
            
            if scrollView.contentOffset.y <= 0
            {
                self?.tableView.contentOffset = CGPoint.zero
            }
            
        }
   
    }
    
    func setupResultDeclaredVoters(model:VoteFeed?){
        
        var percentage =  String(format:"%.1f", (Float(^model?.votes)/Float(^self.totalPlayerVoted)) * 100)
        
        
        if totalPlayerVoted == 0 {
            percentage = "0"
        }
        
        manOfMatchVoteProgess.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat)
        winnerVideoFeed = model
        let voteText = ^model?.votes == 1 ? "Vote".localized : "Votes".localized
        lblTotalManOfMatchVotes.text = ^model?.votes?.toString + " " + voteText
        self.grintaManOfMatchCard?.updateManOfTheMatchData(userData: model,isCheckFemale: false)
    }
    
    @IBAction func didTapWatchBestVideo(_ sender: UIButton) {
        
        play(identifier: ^self.winnerVideoFeed?.activityImage?.first?.original)
        
    }
    
    func play(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        guard let videoURL = URL(string: identifier) else { return }
        let player = AVPlayer(url: videoURL)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        self.present(playerViewController, animated: true) {
            
            playerViewController.player!.play()
            
        }
        
    }
}


