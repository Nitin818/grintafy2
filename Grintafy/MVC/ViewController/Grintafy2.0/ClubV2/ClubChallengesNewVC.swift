//
//  ClubChallengesNewVC.swift
//  Grintafy
//
//  Created by admin on 18/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubChallengesNewVC: UIViewController {
    
    // MARK: - Outlets
  //  @IBOutlet weak var textFieldSearch: UITextField!
//    @IBOutlet weak var collectionViewClubChallenges: UICollectionView!
    @IBOutlet weak var labelNoDataFound: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNoDataTxt: UILabel!
//    @IBOutlet weak var collectionViewChallengeTopConstraint: NSLayoutConstraint! //22
    @IBOutlet weak var clubChallengeTV: UITableView!
    
    // MARK: - Properties
    let collectionViewHeaderFooterReuseIdentifier = "ChallengeNewCollectionReusableView"
    let clubChallengeWinnerIdentifier = "ClubChallengeWinnerCollectionCVCell"
    var challengeType = "upcoming"
 //   let clubChallengeIdentifier = "ClubChallengesCVC"
    let clubChallengeIdentifier = "ClubChallengeNewCVCell"
    
  //  var sectionArray = ["club.upcomingChallenge".localized,"club.expiredChallenge".localized]//,"Winner in Challenges".localized]"Live Challenges"
    var clubHomeModel: ClubHomeModel?
    var index : Double  = 0.0
    var checkFirstMenuClubTab = true
    var arrayPastChallenge: [ChallengeModel]?
    var arrayUpcomingChallenge: [ChallengeModel]?
    var pageNo = 1
    var arrayChallenge: [ChallengeModel]?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        localizationSetup()
        registerCell()
        apiGetClubChallenge()
        //   getClubHome()
 //       getAllChallengeWithSection(isLoader: false, type: challengeType)
        //  AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        //  self.tabBarItem.title = ""
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
     //   setTabBarIcon()
    }
}


// MARK: - Custom Methods
extension ClubChallengesNewVC {
    
//    func registerCell() {
//      
//        collectionViewClubChallenges.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
//        collectionViewClubChallenges.register(UINib(nibName: clubChallengeWinnerIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeWinnerIdentifier)
//        if L102Language.isRTL{
//            collectionViewClubChallenges.semanticContentAttribute = .forceRightToLeft
//        }
//        
//        collectionViewClubChallenges.register(UINib(nibName: collectionViewHeaderFooterReuseIdentifier, bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier)
//        collectionViewClubChallenges.es.addPullToRefresh { [weak self] in
//            self?.getAllChallengeWithSection(isLoader: false)
//        }
//    }
    
    func registerCell(){
//        collectionViewClubChallenges.register(UINib(nibName: clubChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubChallengeIdentifier)
//        collectionViewClubChallenges.register(UINib(nibName: collectionViewHeaderFooterReuseIdentifier, bundle: nil), forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier:collectionViewHeaderFooterReuseIdentifier)

//        collectionViewClubChallenges.delegate = self
//        collectionViewClubChallenges.dataSource = self
        

//        collectionViewClubChallenges.es.addPullToRefresh { [weak self] in
//            self?.pageNo = 1
//            
//            self?.getAllChallengeWithSection(isLoader: false, type: self?.challengeType ?? "")
//        }
//        
//        collectionViewClubChallenges.es.addInfiniteScrolling { [weak self] in
//            self?.pageNo += 1
//            self?.getAllChallengeWithSection(isLoader: false, type: self?.challengeType ?? "")
//        }
        
        clubChallengeTV.register(UINib(nibName: "LiveChallengeTVCell", bundle: nil), forCellReuseIdentifier: "LiveChallengeTVCell")
        clubChallengeTV.register(UINib(nibName: "ExpiredChallengeTVCell", bundle: nil), forCellReuseIdentifier: "ExpiredChallengeTVCell")
        clubChallengeTV.register(UINib(nibName: "WinnerChallengeTVCell", bundle: nil), forCellReuseIdentifier: "WinnerChallengeTVCell")
        
        

    }
    
    func localizationSetup() {

        labelNoDataFound.text = "alert.noDataAvailable".localized
        lblNoDataTxt?.text = "No Results Found".localized
    }
    
    func setTabBarIcon() {
        
        self.tabBarItem.imageInsets =  UIScreen.main.bounds.height >= 812 ? .init(top: 8, left: 0, bottom: -8, right: 0) : .init(top: 4, left: 0, bottom: -4, right: 0)
        self.tabBarItem.titlePositionAdjustment = UIScreen.main.bounds.height >= 812 ? UIOffset(horizontal: 0, vertical: 4) : UIOffset(horizontal: 0, vertical: 2)
        
        let normalImageName = "TShirtClub".localized
        let darkImageName = "TShirtClubSelected".localized
        let lightImageName = "TShirtClubSelected".localized
        self.tabBarItem.image = UIImage(named: normalImageName)
        self.tabBarItem.selectedImage = UIImage(named: AppMode.isDarkMode ? darkImageName : lightImageName)
        let attributes = [NSAttributedString.Key.font:UIFont(name: "CircularStd-Book", size: 12),NSAttributedString.Key.foregroundColor: UIColor(hexString: "42C55A")]
        self.tabBarItem.setTitleTextAttributes(attributes as [NSAttributedString.Key : Any], for: .selected)
        self.tabBarItem.title = ""

    }
}


// MARK: - Table View Methods
extension ClubChallengesNewVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "LiveChallengeTVCell", for: indexPath) as? LiveChallengeTVCell{
                cell.selectionStyle = .none
                cell.challenges = clubHomeModel?.upcomings
                cell.registerCell()
                cell.uploadClouser = {
                   // self.tabBarController?.selectedIndex = 0
                    NotificationCenter.default.post(name: .pushHighlightTabNotification, object: nil)
                }
                return cell
            }
        }
        
        if indexPath.row == 1{
            if let cell = tableView.dequeueReusableCell(withIdentifier: "ExpiredChallengeTVCell", for: indexPath) as? ExpiredChallengeTVCell{
                cell.selectionStyle = .none
                cell.challenges = clubHomeModel?.pasts
                cell.registerCell()
                return cell
            }
        }
     
        if let cell = tableView.dequeueReusableCell(withIdentifier: "WinnerChallengeTVCell", for: indexPath) as? WinnerChallengeTVCell{
            cell.selectionStyle = .none
            cell.challenges = clubHomeModel?.winners
            cell.registerCell()
            return cell
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2{
            return 212
        }
        if indexPath.row == 1{
            return 183 + 21
        }
        return 183 + 21
    }
 
}


// MARK: - Collectionview Delegate and Datasources
/*extension ClubChallengesNewVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayChallenge?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengesCVC else {return UICollectionViewCell()}
        let selectedUpcoming = UserDefaults.standard.value(forKey: "selectedChallengeUpcoming") as? Int
      
        cell.viewSubmissionVoting.isHidden = selectedUpcoming == 1
        if arrayChallenge?.count ?? 0 > 0 {
            cell.object = arrayChallenge?[indexPath.row]
            cell.updateTimerCallBack = { [weak self] seconds in
                guard let weakSelf = self else{return}
                if weakSelf.challengeType == "upcoming"{
                    if weakSelf.arrayChallenge?.count ?? 0 > 0 {
                        weakSelf.arrayChallenge?[indexPath.row].seconds = seconds
                    }
                }
            }
        }
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {

        switch kind {

        case UICollectionView.elementKindSectionHeader:
            let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: collectionViewHeaderFooterReuseIdentifier, for: indexPath) as? ChallengeNewCollectionReusableView

            headerView?.selectedBtn = { [self] value in
                //  self.selectedbtnTag = value
                self.pageNo = 1
                self.arrayChallenge?.removeAll()
                if value == 0 {
                    self.challengeType = "upcoming"
                    getAllChallengeWithSection(type: self.challengeType)
                }else{
                    self.challengeType = "past"
                    getAllChallengeWithSection(type: self.challengeType)
                }
            }
            
            return headerView ?? UICollectionReusableView()

        default:
            assert(false, "Unexpected element kind")
        }
    }
    
   /* func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
            return CGSize(width: collectionView.frame.width, height: 50)
    }*/
    
    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//
//       // let cellWidth = self.view.frame.size.width-24
//        return CGSize(width: self.view.frame.size.width, height: 172)
//    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 16, right: 12)
    }
    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, willBeginDraggingWithVelocity velocity: CGPoint) {
//            if let flowLayout = collectionViewLayout as? UICollectionViewFlowLayout {
//                flowLayout.sectionHeadersPinToVisibleBounds = true // Pin header to visible bounds when scrolling starts
//            }
//        }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        /*if self.arrayChallenge?.count ?? 0 > 0 {
            let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
            vc.isExpired = challengeType == "past"
            vc.challengeId = arrayChallenge?[indexPath.row]._id
            ez.topMostVC?.pushVC(vc)
        }*/
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
          if let flowLayout = collectionViewClubChallenges.collectionViewLayout as? UICollectionViewFlowLayout {
              flowLayout.sectionHeadersPinToVisibleBounds = true // Pin header to visible bounds
          }
      }

/*   func scrollViewDidScroll(_ scrollView: UIScrollView) {
        print(scrollView.contentOffset.y)
        
        if scrollView.contentOffset.y < 23{
            let per:CGFloat = (scrollView.contentOffset.y - 7) * 1.5   //(scrollView.contentOffset.y * 2)
            let cal:CGFloat = 22 - per
            print(cal)
            if cal < 0{
                collectionViewChallengeTopConstraint.constant = 0
            }else if cal > 22{
                collectionViewChallengeTopConstraint.constant = 22
            }else{
                collectionViewChallengeTopConstraint.constant = cal
            }
        }else if scrollView.contentOffset.y > 30{
            collectionViewChallengeTopConstraint.constant = 0
        }
    }*/
 
}*/

// MARK: - Service Implementation
extension ClubChallengesNewVC {
    func apiGetClubChallenge(){
        APIManager.shared.request(with: ClubEndPoint.getClubChallenge(userId: nil, lat: nil, lng: nil,pageNo: nil,challengeType: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    
                    if let challenges = data.data?.upcomings {
                        let updateCallenges  = challenges
                        for i in 0..<updateCallenges.count {
                            let object =  updateCallenges[i]
                            let seconds = CLong((object.timer ?? 0)) / 1000
                            updateCallenges[i].seconds = seconds
                        }
                        data.data?.upcomings = updateCallenges
                    }
                    
                    weakSelf.clubHomeModel = data.data

                    weakSelf.labelNoDataFound.isHidden = true
                    weakSelf.clubChallengeTV.isHidden = false
                    weakSelf.clubChallengeTV.reloadData()
                }
                break
            case.failure(let str, _):
                weakSelf.labelNoDataFound.isHidden = false
                weakSelf.clubChallengeTV.isHidden = true
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    
    
    func getAllChallengeWithSection(isLoader:Bool=true,type :String) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: ClubEndPoint.getClubProfileChallenge(userId: nil, lat: lat, lng: lng,pageNo: pageNo,challengeType: type), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubChallengeDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayChallenge = data.data?.list
                    } else {
                        data.data?.list?.forEach({ detail in
                            weakSelf.arrayChallenge?.append(detail)
                        })
                    }
                    if weakSelf.challengeType != "past" {
                        if let challenges = weakSelf.arrayChallenge {
                            let updateCallenges  = challenges
                            for i in 0..<updateCallenges.count {
                                let object =  updateCallenges[i]
                                let seconds = CLong((object.timer ?? 0)) / 1000
                                updateCallenges[i].seconds = seconds
                            }
                            weakSelf.arrayChallenge = updateCallenges
                        }
                    }
                    
//                    for cell in weakSelf.collectionViewClubChallenges.visibleCells {
//                        if let myCell = cell as? ClubChallengesCVC {
//                            myCell.stopTimer()
//                        }
//                    }
                    
                    
                  //  weakSelf.collectionViewClubChallenges.reloadData()
                }
              
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
//            weakSelf.collectionViewClubChallenges.es.stopPullToRefresh()
//            weakSelf.collectionViewClubChallenges.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
}

