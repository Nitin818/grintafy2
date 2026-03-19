//
//  ProfileAchievementsVC.swift
//  Grintafy
//
//  Created by admin on 24/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit
import EZSwiftExtensions

class ProfileAchievementsVC: UIViewController {

    var achievementData: AchievementsData?
    var arryJourney : [AchievementJourney]?
    var dataSource:TableViewDataSource?
    
    
    //MARK: -  IBOutlet
    @IBOutlet weak var journeyCollectionView: UICollectionView!{
        didSet{
            self.journeyCollectionView?.register(UINib(nibName: "AchivementJourneyCVCell", bundle: nil), forCellWithReuseIdentifier: CellIdentifiers.AchivementJourneyCVCell.rawValue)
        }
    }
    
    @IBOutlet weak var tableView: UITableView!{
        didSet{
            tableView.register(UINib(nibName: "AchievementCategoriesTableCell", bundle: nil), forCellReuseIdentifier: "AchievementCategoriesTableCell")
        }
    }
    
    @IBOutlet weak var lblAchievmentSummary: UILabel!
    @IBOutlet weak var lblAchievmentJourney: UILabel!
    @IBOutlet weak var lblSummaryTaskCompletedTitle: UILabel!
    @IBOutlet weak var lblSummaryXPEarnedTitle: UILabel!
    @IBOutlet weak var lblSummaryTaskCompleted: UILabel!
    @IBOutlet weak var lblSummaryXPEarned: UILabel!
    @IBOutlet weak var btnSummary: UIButton!
    
    @IBOutlet weak var headerVW: UIView!
    
    
    //MARK:- PROPERTIES
    var isFirst = false
    var playerId : String?{
        didSet{
           // tableView.reloadData()
        }
    }
    var isFirstTime:Bool = true
    deinit {
        debugPrint("Deinit ", self.className)
        NotificationCenter.default.removeObserver(self)
    }
    //MARK:- VIEW LIFE CYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if L102Language.isRTL {
            btnSummary.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.journeyCollectionView.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        lblAchievmentSummary.text = "Achievments Summary".localized
        lblAchievmentJourney.text = "Achievments Journey".localized
        lblSummaryTaskCompletedTitle.text = "Task Completed".localized
        lblSummaryXPEarnedTitle.text = "XP Earned".localized
                
//        self.getAchievements(playerId: playerId ?? /UserSingleton.shared.loggedInUser?.data?._id)
        
        self.tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: -232, right: 0)
        self.tableView.tableHeaderView = self.headerVW
//        self.tableView.tableHeaderView?.bounds.size.height = self.headerVW.bounds.size.height
        
      
        journeyCollectionView.dataSource = self
        journeyCollectionView.delegate = self
 
        self.tableView.dataSource = self
        self.tableView.delegate = self
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        print("Appeared============")
        getAchievements(playerId: playerId ?? ^UserSingleton.shared.loggedInUser?.data?._id)
        isFirstTime = false
    }
    
    func updateData(loaderNeeded:Bool = false,delay:CGFloat = 1.0) {
        
        ez.runThisAfterDelay(seconds: Double(delay), after: {
            self.getAchievements(playerId: self.playerId ?? ^UserSingleton.shared.loggedInUser?.data?._id,loaderNeeded:loaderNeeded)
        })
    }
    
    func setData() {
        
        let taskAchieved = ^self.achievementData?.tasks?.achieved?.roundedWithAbbreviations// >= 1000 ? "\(/self.achievementData?.tasks?.achieved / 1000)" + "k".localized : "\(/self.achievementData?.tasks?.achieved)"
        let taskTotal = "/"  +  ^self.achievementData?.tasks?.total?.roundedWithAbbreviations// >= 1000 ? "/\(/self.achievementData?.tasks?.total / 1000)" + "k".localized : "/\(/self.achievementData?.tasks?.total)"
        self.lblSummaryTaskCompleted?.attributedText = self.setSummaryAttributedText(text1: taskAchieved, text2: taskTotal, size1: 28, size2: 16)
        
        let xpEarned = ^self.achievementData?.xp?.achieved?.roundedWithAbbreviations// >= 1000 ? "\((Double(/self.achievementData?.xp?.achieved) / 1000).removeZerosFromEnd())" + "k".localized : "\((Double(/self.achievementData?.xp?.achieved)).removeZerosFromEnd())"
        let xpTotal = "/" + ^self.achievementData?.xp?.total?.roundedWithAbbreviations// >= 1000 ? "/\((Double(/self.achievementData?.xp?.total) / 1000).removeZerosFromEnd())" + "k".localized : "/\((Double(/self.achievementData?.xp?.total)).removeZerosFromEnd())"
      //  self.lblSummaryXPEarned?.attributedText = self.setSummaryAttributedText(text1: xpEarned, text2: xpTotal, size1: 28, size2: 16)
        
    }
    
    
    //MARK:- Button Actions
    @IBAction func actionAchievementSummary(_ sender: UIButton) {
        DispatchQueue.main.async{
            let vc = StoryboardScene.SideMenu.achivedPointsResultVC.instantiate()
            vc.playerId = self.playerId
            ez.topMostVC?.pushVC(vc)
        }
    }
    @IBAction func actionAchievementJourneyInfo(_ sender: UIButton) {
        DispatchQueue.main.async{
            let vc = StoryboardScene.SideMenu.achievmentJourneyInfoShieldPopupVC.instantiate()
//            vc.arrJourneyData = self.achievementData?.journey
            vc.isModalInPresentation = true
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.present(vc, animated: false, completion: nil)
        }
    }
    @IBAction func actionAchievementSummaryInfo(_ sender: UIButton) {
        DispatchQueue.main.async{
            let vc = StoryboardScene.SideMenu.achievmentSummaryInfoPopupVC.instantiate()
            vc.arrSummaryData = self.achievementData?.categories
            vc.xpTotal = ^self.achievementData?.xp?.total
            vc.isModalInPresentation = true
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.present(vc, animated: false, completion: nil)
        }
    }

    
    
    //MARK:- API NETWORK REQUEST TO GET DASHBOARD DATA
    
    func getAchievements(playerId: String,loaderNeeded:Bool = false,isFromTabBar:Bool = false){
        
        APIManager.shared.request(with: LoginEndpoint.getAchievements(playerId: playerId) , completion: {[weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                
//                print(response)
                guard let responses = responseValue  as? AchievementsDataModel else {return}
//                print(responses.data?.categories?.first?.subCategory?.first?.achievements?.first?._id)
                
                //only reload if any change in data
                if (isFromTabBar && self?.achievementData != nil){
                    
                    if responses.data?.compareData(data: (self?.achievementData)!) == false{
                        
                        return
                    }
                    
                }
                
                self?.achievementData = responses.data
                self?.arryJourney = responses.data?.journey
               
                
                
                let cc = ^responses.data?.journey?.count*2
                
                for i in 0..<cc {
                    if i % 2 == 0 {
                        self?.arryJourney?.insert(AchievementJourney(), at: i)
                    }
                }
                
             //   self?.setData()

              //  self?.tableView.reloadData()
              //  self?.journeyCollectionView.reloadData()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: loaderNeeded || isFirstTime)
    }
    
    
    //MARK:- SET ATTRIBUTED TEXT FORMAT
    func setSummaryAttributedText(text1: String, text2: String, size1: CGFloat, size2: CGFloat) -> NSMutableAttributedString {
        let attibutedString = NSMutableAttributedString()
        let attributes = [NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: size1)!,
                          NSMutableAttributedString.Key.foregroundColor: UIColor.white]
        
        let atriString = NSAttributedString(string:text1, attributes: attributes)
        attibutedString.append(atriString)
        
        let attributes2 = [NSMutableAttributedString.Key.font: UIFont(name: "CircularStd-Book", size: size2)!,
                           NSMutableAttributedString.Key.foregroundColor: Color.init(hexString: "757575")]
        let atriString2 = NSAttributedString(string:text2, attributes: attributes2)
        attibutedString.append(atriString2)
        
        return attibutedString
    }
    
}

//MARK:- JUORNEY COLLECTIONVIEW DATA

extension ProfileAchievementsVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return self.arryJourney?.count ?? 0 
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let processCell =  collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.AchiveJourneyProcessCVCell.rawValue, for: indexPath) as! AchiveJourneyProcessCVCell
        
        let activeCell =  collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.AchivementJourneyCVCell.rawValue, for: indexPath) as! AchivementJourneyCVCell
       
        
        let data = self.arryJourney?[indexPath.row]
        
        
        let name = ^data?.title
        let points = ^data?.target
        let ac = ^data?.achieved
        
        activeCell.lblPointName.textColor = ac ? .white : .lightGray
        
        let achievedValue = ^self.achievementData?.xp?.achieved?.roundedWithAbbreviations
        
        let point = Int(points)
        let pointValue = point >= 1000 ? "\((Double(point) / 1000).removeZerosFromEnd())" + "k".localized : "\(point)"
        
        activeCell.lblPointName.text = name
        activeCell.lblPoints.text = pointValue
        activeCell.lblPendingPoints.text = pointValue
        processCell.lblAchived.text = achievedValue
        
        if L102Language.isRTL {
            activeCell.lblPointName.transform = CGAffineTransform(scaleX: -1, y: 1)
            activeCell.lblPoints.transform = CGAffineTransform(scaleX: -1, y: 1)
            activeCell.lblPendingPoints.transform = CGAffineTransform(scaleX: -1, y: 1)
            processCell.lblAchived.transform = CGAffineTransform(scaleX: -1, y: 1)
            activeCell.viewPoints.transform = CGAffineTransform(scaleX: -1, y: 1)
          
        }
        
        if let img = data?.logo {
            let imgUrl = URL(string : img)
            activeCell.imageViewPoint.loadImageWithUrl(with: imgUrl)
        }
        
        // Previous journey point
        var acPre = false
        if indexPath.row > 0 {
            acPre = ^self.arryJourney?[indexPath.row-1].achieved
        }
        
        var acPrevious = false
        if indexPath.row > 1 {
            acPrevious = ^self.arryJourney?[indexPath.row-2].achieved
        }
        
        // Next journey point
        var acNext = false
        if indexPath.row < ^self.arryJourney?.count-2 {
            acNext = ^self.arryJourney?[indexPath.row+2].achieved
        }
        
        
        //***** Calculating progress width ******
        
        let progressWidthPA = 15+22+15 //(startActiveCell + processCell + endActiveCell)
        var prevTarget = 0
        let achievedTarget = ^self.achievementData?.xp?.achieved
        var nextTarget = ^self.arryJourney?.last(where: {$0.target != nil})?.target
     
        //***** Calculating progress width ******
        
        processCell.lblAchived.isHidden = true
        
        processCell.widthConstraintProgressBar.constant = 0
        activeCell.widthConstraintEndProgressBar.constant = 0
        activeCell.widthConstraintStartProgressBar.constant = 0
        
//        processCell.imageViewProgressBar.image = UIImage (named: "ic_journeyRed")
//        activeCell.imageViewEndProgressBar.image = UIImage (named: "ic_journeyRed")
//        activeCell.imageViewStartProgressBar.image = UIImage (named: "ic_journeyRed")
        
        if indexPath.row % 2 == 0 { //Progress Center cell
            
            if indexPath.row > 0 {
                prevTarget = ^self.arryJourney?[indexPath.row-1].target
            }
            
          
            if indexPath.row < ^self.arryJourney?.count-1 {
                nextTarget = ^self.arryJourney?[indexPath.row + 1].target
            }
            
            let newTotalPointToAchieve = nextTarget - prevTarget
            let newAchievedPoints = achievedTarget - prevTarget
            
            let prgressWidthMultiplier = newTotalPointToAchieve == 0 ? 0 : CGFloat(progressWidthPA)/CGFloat(newTotalPointToAchieve)
            let progressWidth = prgressWidthMultiplier * CGFloat(newAchievedPoints)
            
            
            
            if ac || ^self.arryJourney?[indexPath.row+1].achieved {
                processCell.imageView.image = UIImage (named: "ic_journeyComletedLine")
            } else if (ac || acPre) && !acNext { //if (current achieved || previous achived) && next not achieved
               
                
                let processCellProgressWidth = progressWidth - 15 > 22 ? 22 : progressWidth - 15 < 0 ? 0 : progressWidth - 15
                
                processCell.widthConstraintProgressBar.constant = CGFloat(processCellProgressWidth)
                
                
                processCell.imageView.image = UIImage(named: "ic_journeyPending")
                //processCell.imageView.image = UIImage(named: "ic_journeyHalfDone")
                processCell.lblAchived.isHidden = false
                
            } else {
                processCell.imageView.image = UIImage (named: "ic_journeyPending")
            }
            
            return processCell
        }
        else { //Shield cell
            
            if indexPath.row > 0 {
                prevTarget = ^self.arryJourney?[indexPath.row].target
            }
            
          
            if indexPath.row < ^self.arryJourney?.count-2 {
                nextTarget = ^self.arryJourney?[indexPath.row + 2].target
            }
            
            let newTotalPointToAchieve = nextTarget - prevTarget
            let newAchievedPoints = achievedTarget - prevTarget
            
            let prgressWidthMultiplier = newTotalPointToAchieve == 0 ? 0 : CGFloat(progressWidthPA)/CGFloat(newTotalPointToAchieve)
            let progressWidth = prgressWidthMultiplier * CGFloat(newAchievedPoints)
            
            print("Index==",indexPath.row)
            if ac {
                // Half Done Case
                if !acNext{
                    if L102Language.isRTL {
                        activeCell.imageViewEnd.image = UIImage (named: "ic_journeyComletedLine")
//                        activeCell.imageViewStart.image = UIImage (named: "ic_journeyRed")
                        
                        activeCell.imageViewStart.image = UIImage (named: "ic_journeyPending")
                        let endProgressWidth = progressWidth > 15 ? 15 : 15 - (15 - progressWidth)
//
                        activeCell.widthConstraintStartProgressBar.constant = CGFloat(endProgressWidth)
                    }
                    else {
                        
                        let endProgressWidth = progressWidth > 15 ? 15 : 15 - (15 - progressWidth)
//
                        activeCell.widthConstraintEndProgressBar.constant = CGFloat(endProgressWidth)
                        
                        activeCell.imageViewStart.image = UIImage (named: "ic_journeyComletedLine")
                        activeCell.imageViewEnd.image = UIImage (named: "ic_journeyPending")
                        //activeCell.imageViewEnd.image = UIImage (named: "ic_journeyRed")
                    }
                    
                } else if (acPre) && !acNext {
                    activeCell.imageViewStart.image = UIImage (named: "ic_journeyComletedLine")
                    activeCell.imageViewEnd.image = UIImage (named: "ic_journeyHalfDone")
                    processCell.lblAchived.isHidden = false
                    
                } else {
                    activeCell.imageViewEnd.image = UIImage (named: "ic_journeyComletedLine")
                    activeCell.imageViewStart.image = UIImage (named: "ic_journeyComletedLine")
                }

//                activeCell.lblPoints.isHidden = false
                activeCell.viewPointsAchieved.layer.masksToBounds = false
                activeCell.viewPointsAchieved.isHidden = false
                activeCell.lblPendingPoints.isHidden = true
                activeCell.viewPoints.color = #colorLiteral(red: 0.2588235294, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
                activeCell.viewPoints.progress = 1
                
                if self.arryJourney?.count == indexPath.row+1 {
                    if L102Language.isRTL {
                        activeCell.imageViewStart.image = nil
                    }
                    else {
                        activeCell.imageViewEnd.image = nil
                    }
                }
                
                return activeCell
            } else {
                // Pending case
                
                if indexPath.row > 1 {
                    prevTarget = ^self.arryJourney?[indexPath.row - 2].target
                }
                
              
                if indexPath.row < ^self.arryJourney?.count {
                    nextTarget = ^self.arryJourney?[indexPath.row].target
                }
                
                let newTotalPointToAchieve = nextTarget - prevTarget
                let newAchievedPoints = achievedTarget - prevTarget
                
                let prgressWidthMultiplier = newTotalPointToAchieve == 0 ? 0 : CGFloat(progressWidthPA)/CGFloat(newTotalPointToAchieve)
                let progressWidth = prgressWidthMultiplier * CGFloat(newAchievedPoints)
                
                
                if (acPrevious && !ac){
                    
                    let startProgressWidth = progressWidth <= 15 + 22 ? 0 : progressWidth >= 52 ? 15 : 15 - (52 - progressWidth)
//
                    if (L102Language.isRTL){
                        activeCell.widthConstraintEndProgressBar.constant = CGFloat(startProgressWidth)
                    }else{
                        activeCell.widthConstraintStartProgressBar.constant = CGFloat(startProgressWidth)
                    }
                    
                    activeCell.imageViewStart.image = UIImage (named: "ic_journeyPending")
                    activeCell.imageViewEnd.image = UIImage (named: "ic_journeyPending")
                    
                }else{
                    activeCell.imageViewStart.image = UIImage (named: "ic_journeyPending")
                    activeCell.imageViewEnd.image = UIImage (named: "ic_journeyPending")
                }
                
                activeCell.lblPendingPoints.isHidden = false
//                activeCell.lblPoints.isHidden = true
                activeCell.viewPointsAchieved.isHidden = true
                activeCell.viewPoints.color = #colorLiteral(red: 0.2745098039, green: 0.2745098039, blue: 0.2745098039, alpha: 1)
                
                if self.arryJourney?.count == indexPath.row+1 {
                    if L102Language.isRTL {
                        activeCell.imageViewStart.image = nil
                    }
                    else {
                        activeCell.imageViewEnd.image = nil
                    }
                }
                
                // Processing bar
                if acPrevious {
                    if points > 0 {
                        let prg = ((Double(^self.achievementData?.xp?.achieved) * 100) / Double(points)) / 100 // Double(/data?.percent) / 100
                        activeCell.viewPoints.progress = CGFloat(prg)
                        activeCell.viewPoints.color = .colorRed
                        if L102Language.isRTL {
                            activeCell.viewPoints.transform = CGAffineTransform(scaleX: 1, y: 1)
                        }
                    }
                }
                
                return activeCell
            }
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if indexPath.row == 0 { //for first line
            return CGSize(width: 8.0, height: 80.0)
        }
        
        if indexPath.row % 2 == 0 { //for every progress line
            return CGSize(width: 22, height: 80.0)
        }
        
        return CGSize(width: 65, height: 80.0) //for shield
    }
    
}
extension ProfileAchievementsVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.achievementData?.categories?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       
        let mCell = tableView.dequeueReusableCell(withIdentifier: "AchievementCategoriesTableCell") as! AchievementCategoriesTableCell
        let item = self.achievementData?.categories?[indexPath.row]
        mCell.mainData = self.achievementData
        mCell.item = item
        mCell.isMyProfile = ^self.playerId == ^UserSingleton.shared.loggedInUser?.data?._id
        mCell.lblTitle.text = (item)?.title
        
        let item1 = (item)?.xp?.achieved ?? 0
        let item2 = (item)?.xp?.total ?? 0
        let achievedValue = item1.roundedWithAbbreviations //>= 1000 ? "\(item1/1000)" + "k".localized : "\(item1)"
        
        let totalValue = "/"+item2.roundedWithAbbreviations //>= 1000 ? "/\(item2/1000)" + "k".localized : "/\(item2)"
        
        mCell.lblCompleted.attributedText = self.setSummaryAttributedText(text1: achievedValue, text2: totalValue, size1: 16, size2: 12)
        
//        tblCellHeight = /(item as? AchievementCategories)?.subCategory?.count * 250
//        self.dataSource?.cellHeight = /(item as? AchievementCategories)?.subCategory?.count > 1 ? CGFloat(tblCellHeight) : 290.0
        
        return mCell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let tblCellHeight = ^(self.achievementData?.categories?[indexPath.row])?.subCategory?.count > 3 ? ^(self.achievementData?.categories?[indexPath.row])?.subCategory?.count * 225 : ^(self.achievementData?.categories?[indexPath.row])?.subCategory?.count * 250
        
        let recordPointHeight = tblCellHeight - 48
        let gg = ^(self.achievementData?.categories?[indexPath.row])?.subCategory?.count == 3 ? CGFloat(recordPointHeight) : ^(self.achievementData?.categories?[indexPath.row])?.subCategory?.count > 1 ? CGFloat(tblCellHeight) : 290.0
        
        
        return gg
    }
    
}
