//
//  PredictionsMatchesInnerVC.swift
//  Grintafy
//
//  Created by admin on 22/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import FirebaseAppCheck

class PredictionsMatchesInnerVC: UIViewController {
    
    @IBOutlet var btnSegmentCollection:[UIButton]!
    @IBOutlet weak var viewMatch: UIView!
    @IBOutlet weak var viewStanding: UIView!
    @IBOutlet weak var imgViewMatch: UIImageView!
    @IBOutlet weak var imgViewStanding: UIImageView!
    @IBOutlet weak var roundCV: UICollectionView!
    @IBOutlet weak var matchTV: UITableView!
    @IBOutlet weak var standingTV: UITableView!
    @IBOutlet weak var lblSeasonYear: UILabel!
    @IBOutlet weak var viewStandingTeam: UIView!
    @IBOutlet weak var lblMatches: UILabel!
    @IBOutlet weak var lblStanding: UILabel!
    
    let roundCellIdentifier = "RoundCVCell"
    let matchPredictCellIdentifier = "MatchPredictTVCell"
    var roundDigitArr = [Int]()
    var selectedItem: Int?    // at the top of the view controller
    var activeRound: Int?    // at the top of the view controller
    var defaultActiveRound: Int?    // at the top of the view controller
    var totalRound:Int?
    var scores: [MatchScore] = Array(repeating: MatchScore(teamAScore: nil, teamBScore: nil, showArrows: false), count: 10)
  //  var openArrowRow: IndexPath?      // which row currently shows arrows
    let cellIdentifier = "StandingClubTVC"
    let headerIdentifier = "StandingClubHeader"
    var teams: [Team1]?
    var matchPredictionDataArr = MatchesPredictionData()
    var copyMatchPredictionDataArr = MatchesPredictionData()
    var openArrow: (index: IndexPath, team: String)?
    var roundSelected = 8768
    var selectedTeamId = ""
    var selectedLeagueId:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    //    roundDigitArr = Array(1...(totalRound ?? 34))//Array(1...34)
        registerCell()
    }
    
    func registerCell(){
        roundCV.register(UINib(nibName: roundCellIdentifier, bundle: nil), forCellWithReuseIdentifier: roundCellIdentifier)
        roundCV.delegate = self
        roundCV.dataSource = self
        if let layout = roundCV.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
        }
        matchTV.register(UINib(nibName: matchPredictCellIdentifier, bundle: nil), forCellReuseIdentifier: matchPredictCellIdentifier)
        matchTV.dataSource = self
        matchTV.delegate = self
        standingTV.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
       // standingTV.register(UINib(nibName: headerIdentifier, bundle: nil), forHeaderFooterViewReuseIdentifier: headerIdentifier)
        standingTV.dataSource = self
        standingTV.delegate = self
        standingTV.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 50, right: 0)
//
//        standingTV.estimatedRowHeight = 100
//        standingTV.rowHeight = UITableView.automaticDimension
        
     //  matchPredictionDataArr
     //   selectedItem = matchPredictionDataArr?.activeRound
    }
    
//    func openArrows(at indexPath: IndexPath) {
//        // Close the old one and open the new one
//        let old = openArrowRow
//        openArrowRow = indexPath
//
//        var reload: [IndexPath] = [indexPath]
//        if let old = old, old != indexPath { reload.append(old) }
//
//        matchTV.reloadRows(at: reload, with: .none)
//    }
    
    private func isMatchExpired(for indexPath: IndexPath) -> Bool {
        guard
            let raw = matchPredictionDataArr?.matches?[indexPath.row].date
        else { return false }

        let isoFormatter = DateFormatter()
        isoFormatter.locale = Locale(identifier: "en_US_POSIX")
        isoFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        isoFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

        guard let fullDate = isoFormatter.date(from: raw) else { return false }
        return fullDate < Date()
    }
    
    @IBAction func segmentClicked(_ sender: UIButton) {
       // btnSegmentMethod(tag: sender.tag)
        switch sender.tag {
        case 0:
            viewMatch.backgroundColor = UIColor(hexString: "42C55A")
            viewMatch.layer.borderColor = UIColor.clear.cgColor
            viewStanding.backgroundColor = UIColor.clear
            viewStanding.layer.borderColor = UIColor(hexString: "42C55A").cgColor
            imgViewMatch.image = UIImage(named: "ic_matchesPred")
            imgViewStanding.image = UIImage(named: "ic_standingPred")
            lblMatches.textColor = UIColor.white
            lblStanding.textColor = UIColor(hexString: "42C55A")
            matchTV.isHidden = false
            standingTV.isHidden = true
            roundCV.isHidden = false
            lblSeasonYear.isHidden = false
            viewStandingTeam.isHidden = true
        case 1:
            viewStanding.backgroundColor = UIColor(hexString: "42C55A")
            viewStanding.layer.borderColor = UIColor.clear.cgColor
            viewMatch.backgroundColor = UIColor.clear
            viewMatch.layer.borderColor = UIColor(hexString: "42C55A").cgColor
            imgViewMatch.image = UIImage(named: "ic_matches_unselected")
            imgViewStanding.image = UIImage(named: "ic_standing_selected")
            lblStanding.textColor = UIColor.white
            lblMatches.textColor = UIColor(hexString: "42C55A")
            matchTV.isHidden = true
            standingTV.isHidden = false
            roundCV.isHidden = true
            lblSeasonYear.isHidden = true
            viewStandingTeam.isHidden = false
        default:
            break
        }
    }
}

// MARK: - Collectionview Delegate and Datasources
extension PredictionsMatchesInnerVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return roundDigitArr.count
    }
    
  /*  func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: roundCellIdentifier, for: indexPath) as? RoundCVCell else {return UICollectionViewCell()}
        cell.lblRound.text = "Round".localized + " \(roundDigitArr[indexPath.item])"
        
        
        let isSelected = (indexPath.item == selectedItem)
        cell.viewMain.borderColor = isSelected ? UIColor(hexString: "42C55A") : UIColor(hexString: "2C6637")
        cell.lblRound.textColor = isSelected ? UIColor(hexString: "42C55A") : UIColor(hexString: "2C6637")
        
        return cell
        
    }*/
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: roundCellIdentifier,
            for: indexPath
        ) as? RoundCVCell else {
            return UICollectionViewCell()
        }

        cell.lblRound.text = "Round".localized + " \(roundDigitArr[indexPath.item])"

        let index = indexPath.item

        if index == selectedItem {
            // 🔥 Selected (always WHITE)
            cell.viewMain.borderColor = .white
            cell.lblRound.textColor = .white

        } else if index == defaultActiveRound {
            // Default active but NOT selected
            cell.viewMain.borderColor = UIColor(hexString: "42C55A")
            cell.lblRound.textColor = UIColor(hexString: "42C55A")

        } else {
            // Other rounds
            cell.viewMain.borderColor = UIColor(hexString: "2C6637")
            cell.lblRound.textColor = UIColor(hexString: "2C6637")
        }

        return cell
    }

    
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 77, height: 30)
    }
    
  /*  func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        
        // Remember the old index
        let previousIndex = selectedItem
        
        // Update selection
        selectedItem = indexPath.item
        
        // Build list of cells to reload
        var reloadPaths: [IndexPath] = [indexPath]
        if let old = previousIndex, old != indexPath.item {
            reloadPaths.append(IndexPath(item: old, section: 0))
        }
        roundSelected = roundDigitArr[indexPath.item]
        getRoundMatches(round: roundSelected, selectedLeagueId: selectedLeagueId)
        
        // Reload only those two
        roundCV.reloadItems(at: reloadPaths)
    }*/
    
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {

        let previousIndex = selectedItem
        selectedItem = indexPath.item

        var reloadPaths: Set<IndexPath> = []
        reloadPaths.insert(indexPath)

        if let old = previousIndex {
            reloadPaths.insert(IndexPath(item: old, section: 0))
        }

        // defaultActiveRound may change color
        reloadPaths.insert(IndexPath(item: ^defaultActiveRound, section: 0))

        roundSelected = roundDigitArr[indexPath.item]
        getRoundMatches(round: roundSelected, selectedLeagueId: selectedLeagueId)

        roundCV.reloadItems(at: Array(reloadPaths))
    }

    
}

// MARK: - Table View Methods
extension PredictionsMatchesInnerVC :UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == matchTV{
            return matchPredictionDataArr?.matches?.count ?? 0
        }
        return teams?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == matchTV{
            
            if let cell = tableView.dequeueReusableCell(withIdentifier: matchPredictCellIdentifier, for: indexPath) as? MatchPredictTVCell {
                cell.selectionStyle = .none
                cell.matches = matchPredictionDataArr?.matches?[indexPath.row]
                
                // 1️⃣ Grab the match model
                 guard let match = matchPredictionDataArr?.matches?[indexPath.row] else { return cell }

                if activeRound != roundSelected{
                    
                    cell.btnArrowTeamAUp.isHidden   = true
                    cell.btnArrowTeamADown.isHidden = true
                    cell.btnArrowTeamBUp.isHidden   = true
                    cell.btnArrowTeamBDown.isHidden = true
                }
                
             
                
                cell.btnSubmit.tag = indexPath.item
                
                cell.clouserBtnSubmit = {[self] tag in
                    print(tag)
                    
                    if let data = copyMatchPredictionDataArr?.matches?[tag] {
                        
                        if data.teamOne?.prediction == nil || data.teamTwo?.prediction == nil{
                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select score for both teams.".localized, type: .info)
                            return
                        }
                        
                        if let cell = self.matchTV.cellForRow(at: IndexPath(row: tag, section: 0)) as? MatchPredictTVCell {
                            cell.btnSubmit.isEnabled = false
                            cell.btnSubmit.alpha = 0.5
                            cell.lblTeamAScore.textColor = .white
                            cell.lblTeamBScore.textColor = .white
                            cell.btnArrowTeamAUp.isHidden = true
                            cell.btnArrowTeamADown.isHidden = true
                            cell.btnArrowTeamBUp.isHidden = true
                            cell.btnArrowTeamBDown.isHidden = true
                            cell.imgViewTeamAPredictBG.image = UIImage(named: "MatchValueBG")
                            cell.imgViewTeamBPredictBG.image = UIImage(named: "MatchValueBG")
                           // cell.btnSubmit.setTitle("Submitted".localized, for: .normal)
                        }
                        
                        DispatchQueue.main.async {
                           // GIFLoader.shared.showGIFLoaderXib()
                        }
                        
                        let bodyDict: [String: Any] = [
                            "round": data.round ?? 0,
                            "leagueId":selectedLeagueId ?? "",
                            "match": [
                                "_id": data.id ?? "",
                                "matchId": data.matchId ?? 0
                            ],
                            "teamOne": [
                                "_id": data.teamOne?.id ?? "",
                                "teamId": data.teamOne?.teamId ?? 0,
                                "score": data.teamOne?.prediction ?? 0
                            ],
                            "teamTwo": [
                                "_id": data.teamTwo?.id ?? "",
                                "teamId": data.teamTwo?.teamId ?? 0,
                                "score": data.teamTwo?.prediction ?? 0
                            ]
                        ]
                        
                        AppCheck.appCheck().token(forcingRefresh: false) { token, error in
                            // 1. Get Firebase App Check token
                            let tokenString = token?.token
                            
                            do {
                                let jsonData = try JSONSerialization.data(withJSONObject: bodyDict, options: [])
                                // Send this jsonData directly as HTTP body
                                var request = URLRequest(url: URL(string: APIConstants.basePath.path(isForSocket: false, endPoint: .player) + APIConstants.predictData)!)
                                request.httpMethod = "POST"
                                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
                                request.httpBody = jsonData
                                
                                let accessToken = /UserSingleton.shared.loggedInUser?.data?.accessToken
                                request.setValue("bearer \(accessToken)", forHTTPHeaderField: "Authorization")
                                request.setValue(tokenString, forHTTPHeaderField: "x-firebase-appcheck")
                                
                                let task = URLSession.shared.dataTask(with: request) { data, response, error in
                                    if let error = error {
                                        print("Error:", error)
                                        DispatchQueue.main.async {
                                            GIFLoader.shared.hideGIFLoaderXib()
                                        }
                                        return
                                    }
                                    if let data = data {
                                        print("Response:", String(data: data, encoding: .utf8) ?? "")
                                        
                                        // self.getRoundMatches(round: self.roundSelected)
                                        //  self.getRoundMatches(isLoader: false, round: self.roundSelected)
                                        
                                        do {
                                            if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                                                if let message = json["message"] as? String {
                                                    print("✅ Message:", message)  // 👉 "Success"
                                                    if message == "Success"{
                                                        DispatchQueue.main.async {
                                                            // Update local arrays
                                                            if let match = self.copyMatchPredictionDataArr?.matches?[tag],
                                                               let original = self.matchPredictionDataArr?.matches?[tag] {
                                                                
                                                                original.teamOne?.prediction = match.teamOne?.prediction
                                                                original.teamTwo?.prediction = match.teamTwo?.prediction
                                                            }
                                                            
                                                            // 🔥 Clear openArrow for that row
                                                            if self.openArrow?.index.row == tag {
                                                                self.openArrow = nil
                                                            }
                                                            
                                                            // Reload only this row
                                                            let indexPath = IndexPath(row: tag, section: 0)
                                                            self.matchTV.reloadRows(at: [indexPath], with: .none)
                                                            
                                                            // Disable submit button
                                                            if let cell = self.matchTV.cellForRow(at: indexPath) as? MatchPredictTVCell {
                                                                cell.btnSubmit.isEnabled = false
                                                                cell.btnSubmit.alpha = 0.5
                                                                
                                                                if match.teamOne?.prediction != nil{
                                                                    cell.btnSubmit.setTitle("Submitted".localized, for: .normal)
                                                                }else{
                                                                    cell.btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
                                                                }
                                                            }
//                                                            Alerts.shared.show(alert: "", message: "Prediction successfully submitted.".localized, type: .info)
                                                            
                                                        }
                                                    }else{
                                                        if let error = json["error"] as? String {
                                                            if error == "Bad Request"{
                                                                DispatchQueue.main.async {
                                                                let indexPath = IndexPath(row: tag, section: 0)
                                                                if let cell = self.matchTV.cellForRow(at: indexPath) as? MatchPredictTVCell {
                                                                    cell.btnSubmit.isEnabled = false
                                                                    cell.btnSubmit.alpha = 0.5
                                                                    cell.imgViewSubmit.image = UIImage(named: "matchSubmitBG")
                                                                }
                                                                Alerts.shared.show(alert: error, message: message, type: .info)
                                                            }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        } catch {
                                            print("❌ JSON parse error:", error)
                                            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: error.localizedDescription, type: .info)
                                        }
                                    }
                                }
                                task.resume()
                                
                                
                            } catch {
                                print("Error creating JSON:", error)
                                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: error.localizedDescription, type: .info)
                                DispatchQueue.main.async {
                                    GIFLoader.shared.hideGIFLoaderXib()
                                }
                            }
                        }
                    }

                  /*  let data = copyMatchPredictionDataArr?.matches?[tag]
                    
                    
                    let roundd = data?.round
                    
                    let matchh:[String:Any] = [
                        "match": ["_id": data?.id ?? "", "matchId": data?.matchId ?? 0]
                    ]
                    
                    let teamOne:[String:Any] = [
                        "teamOne": [
                            "_id": data?.teamOne?.id ?? "",
                            "teamId": data?.teamOne?.teamId ?? 0,
                            "score": data?.teamOne?.prediction ?? 0 as Any
                        ]
                    ]
                    
                    let teamTwo:[String:Any] = [
                        "teamTwo": [
                            "_id": data?.teamTwo?.id ?? "",
                            "teamId": data?.teamTwo?.teamId ?? 0,
                            "score": data?.teamTwo?.prediction ?? 0 as Any
                        ]
                    ]
                    
                    let matchSelect = convertDictIntoJson1(dict: matchh)
                    
                    let teamOneSelect = convertDictIntoJson1(dict: teamOne)
                    
                    let teamTwoSelect = convertDictIntoJson1(dict: teamTwo)

                    
                    
                    predictDataApi(round: roundd ?? 0, match: matchSelect, teamOne: teamOneSelect, teamTwo: teamTwoSelect)*/
                    
                    
                }
                
                if let raw = matchPredictionDataArr?.matches?[indexPath.row].date {
                    // 1️⃣ Parse the ISO string (UTC/Z)
                    let isoFormatter = DateFormatter()
                    isoFormatter.locale = Locale(identifier: "en_US_POSIX")
                    isoFormatter.timeZone = TimeZone(secondsFromGMT: 0)
                    isoFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
                    
                    if let fullDate = isoFormatter.date(from: raw) {
                        if activeRound == roundSelected{
                            /*  cell.viewMatch.isHidden = true
                             cell.stopDotAnimation()
                             cell.viewSubmit.isHidden = false
                             cell.btnSubmit.isHidden = false
                             cell.viewNotYet.isHidden = true
                             cell.viewMatchEnd.isHidden = true
                             cell.viewGetCoin.isHidden = true
                             cell.lblDate.isHidden = false*/
                            
                            
                            if matchPredictionDataArr?.matches?[indexPath.row].isPaused == true{
                                cell.lblDate.isHidden = false
                                cell.viewMatchEnd.isHidden = true
                                cell.viewMatch.isHidden = true
                                cell.stopDotAnimation()
                                cell.viewSubmit.isHidden = false
                                cell.btnSubmit.isHidden = true
                                cell.viewNotYet.isHidden = false
                                cell.viewGetCoin.isHidden = true
                            }else{
                                if fullDate < Date() {
                                    cell.viewSubmit.isHidden = true
                                    cell.btnSubmit.isHidden = true
                                    cell.viewNotYet.isHidden = true
                                    if matchPredictionDataArr?.matches?[indexPath.row].played == false{
                                        cell.viewMatch?.isHidden = false
                                        cell.startAnimatingDot()
                                        cell.viewMatchEnd.isHidden = true
                                        cell.viewGetCoin.isHidden = true
                                        cell.lblDate.isHidden = false
                                    }else{
                                        cell.viewMatch?.isHidden = true
                                    cell.stopDotAnimation()
                                    cell.viewMatchEnd.isHidden = false
                                    cell.lblDate.isHidden = true
                                    cell.viewGetCoin.isHidden = false
                                }
                            } else {
                                
                                if activeRound == roundSelected{
                                    cell.viewMatch.isHidden = true
                                    cell.stopDotAnimation()
                                    cell.viewSubmit.isHidden = false
                                    cell.btnSubmit.isHidden = false
                                    cell.viewNotYet.isHidden = true
                                    cell.viewMatchEnd.isHidden = true
                                    cell.viewGetCoin.isHidden = true
                                    cell.lblDate.isHidden = false
                                }
                                
                                
                                //                                cell.lblDate.isHidden = false
                                //                                cell.viewMatchEnd.isHidden = true
                                //                                cell.viewMatch.isHidden = true
                                //                                cell.stopDotAnimation()
                                //                                cell.viewSubmit.isHidden = false
                                //                                cell.btnSubmit.isHidden = true
                                //                                cell.viewNotYet.isHidden = false
                                //                                cell.viewGetCoin.isHidden = true
                            }
                        }
                        }else{
                            if matchPredictionDataArr?.matches?[indexPath.row].isPaused == true{
                                cell.lblDate.isHidden = false
                                cell.viewMatchEnd.isHidden = true
                                cell.viewMatch.isHidden = true
                                cell.stopDotAnimation()
                                cell.viewSubmit.isHidden = false
                                cell.btnSubmit.isHidden = true
                                cell.viewNotYet.isHidden = false
                                cell.viewGetCoin.isHidden = true
                            }else{
                                if fullDate < Date() {
                                    cell.viewSubmit.isHidden = true
                                    cell.btnSubmit.isHidden = true
                                    cell.viewNotYet.isHidden = true
                                    if matchPredictionDataArr?.matches?[indexPath.row].played == false{
                                        cell.viewMatch?.isHidden = false
                                        cell.startAnimatingDot()
                                        cell.viewMatchEnd.isHidden = true
                                        cell.viewGetCoin.isHidden = true
                                        cell.lblDate.isHidden = false
                                    }else{
                                        cell.viewMatch?.isHidden = true
                                        cell.stopDotAnimation()
                                        cell.viewMatchEnd.isHidden = false
                                        cell.lblDate.isHidden = true
                                        cell.viewGetCoin.isHidden = false
                                    }
                                } else {
                                    cell.lblDate.isHidden = false
                                    cell.viewMatchEnd.isHidden = true
                                    cell.viewMatch.isHidden = true
                                    cell.stopDotAnimation()
                                    cell.viewSubmit.isHidden = false
                                    cell.btnSubmit.isHidden = true
                                    cell.viewNotYet.isHidden = false
                                    cell.viewGetCoin.isHidden = true
                                }
                            }
                        }
                    }
                }
                
                
//                let visibleTeam: String? =
//                           (openArrow?.index == indexPath) ? openArrow?.team : nil
                
                if let match = copyMatchPredictionDataArr?.matches?[indexPath.row] {
                    cell.configure(match: match,
                                   visibleTeam: openArrow?.index == indexPath ? openArrow?.team : nil)
                }

                    //   cell.configure(match: match, visibleTeam: visibleTeam)

               /* cell.onScoreTap = { [weak self] tappedCell, side in
                    guard let self = self else { return }

                    // If another round is active, do nothing
                    if self.activeRound != self.roundSelected { return }

                    var rowsToReload: [IndexPath] = []

                    // ----- 1️⃣  Reset PREVIOUS open row back to ORIGINAL prediction -----
                    if let old = self.openArrow, old.index != indexPath {

                        if let original = self.matchPredictionDataArr?.matches?[old.index.row],
                           let working  = self.copyMatchPredictionDataArr?.matches?[old.index.row] {

                            // copy back original predictions (may be nil)
                            working.teamOne?.prediction = original.teamOne?.prediction
                            working.teamTwo?.prediction = original.teamTwo?.prediction
                        }

                        rowsToReload.append(old.index)
                    }

                    // ----- 2️⃣  Make sure current tapped side has a working prediction -----
                    if let match = self.copyMatchPredictionDataArr?.matches?[indexPath.row] {
                        if side == "A", match.teamOne?.prediction == nil {
                            match.teamOne?.prediction = 0
                        } else if side == "B", match.teamTwo?.prediction == nil {
                            match.teamTwo?.prediction = 0
                        }
                    }

                    // ----- 3️⃣  Track current open cell -----
                    self.openArrow = (indexPath, side)
                    rowsToReload.append(indexPath)

                    // ----- 4️⃣  Reload affected rows -----
                    UIView.performWithoutAnimation {
                        self.matchTV.reloadRows(at: rowsToReload, with: .none)
                    }
                }*/
                
                cell.onScoreTap = { [weak self] tappedCell, side in
                    guard let self = self else { return }
                    
                    if self.matchPredictionDataArr?.matches?[indexPath.row].isPaused == true{
                        return
                    }
                    
                    if activeRound == roundSelected{
                        if let raw = self.matchPredictionDataArr?.matches?[indexPath.row].date {
                            let isoFormatter = DateFormatter()
                            isoFormatter.locale = Locale(identifier: "en_US_POSIX")
                            isoFormatter.timeZone = TimeZone(secondsFromGMT: 0)
                            isoFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
                            
                            if let fullDate = isoFormatter.date(from: raw), fullDate < Date() {
                                // Match already started/ended → hide arrows & disable submit
                                tappedCell.btnArrowTeamAUp.isHidden = true
                                tappedCell.btnArrowTeamADown.isHidden = true
                                tappedCell.btnArrowTeamBUp.isHidden = true
                                tappedCell.btnArrowTeamBDown.isHidden = true
                                tappedCell.btnSubmit.isEnabled = false
                                tappedCell.btnSubmit.alpha  = 0.5
                                tappedCell.imgViewSubmit.image = UIImage(named: "matchSubmitBG")
                                tappedCell.lblTeamAScore.textColor = UIColor.white
                                tappedCell.lblTeamBScore.textColor = UIColor.white
                                tappedCell.btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
                                return          // ⬅️ stop here
                            }
                        }
                        
                        // ----- 1️⃣ Reset previous open cell -----
                        if let old = self.openArrow, old.index != indexPath,
                           let oldCell = self.matchTV.cellForRow(at: old.index) as? MatchPredictTVCell,
                           let original = self.matchPredictionDataArr?.matches?[old.index.row] {
                            
                            oldCell.btnSubmit.isEnabled = false
                            oldCell.btnSubmit.alpha = 0.5
                            if original.teamOne?.prediction != nil{
                                oldCell.btnSubmit.setTitle("Submitted".localized, for: .normal)
                            }else{
                                oldCell.btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
                            }
                            oldCell.imgViewSubmit.image = UIImage(named: "matchSubmitBG")
                            oldCell.imgViewTeamAPredictBG.image = UIImage(named: "MatchValueBG")
                            oldCell.imgViewTeamBPredictBG.image = UIImage(named: "MatchValueBG")
                            oldCell.lblTeamAScore.textColor = UIColor.white
                            oldCell.lblTeamBScore.textColor = UIColor.white
                            // reset labels
                            
                            if L102Language.isRTL{
                                oldCell.lblTeamBScore.text = original.teamOne?.prediction != nil ? "\(original.teamOne!.prediction!)" : "-"
                                oldCell.lblTeamAScore.text = original.teamTwo?.prediction != nil ? "\(original.teamTwo!.prediction!)" : "-"
                            }else{
                                oldCell.lblTeamAScore.text = original.teamOne?.prediction != nil ? "\(original.teamOne!.prediction!)" : "-"
                                oldCell.lblTeamBScore.text = original.teamTwo?.prediction != nil ? "\(original.teamTwo!.prediction!)" : "-"
                            }
                            
                            // reset arrows
                            oldCell.btnArrowTeamAUp.isHidden = true
                            oldCell.btnArrowTeamADown.isHidden = true
                            oldCell.btnArrowTeamBUp.isHidden = true
                            oldCell.btnArrowTeamBDown.isHidden = true
                            
                            // reset working copy
                            if let working = self.copyMatchPredictionDataArr?.matches?[old.index.row] {
                                working.teamOne?.prediction = original.teamOne?.prediction
                                working.teamTwo?.prediction = original.teamTwo?.prediction
                            }
                        }
                        
                        // ----- 2️⃣ Update tapped cell UI -----
                        if side == "A" {
                            tappedCell.btnArrowTeamAUp.isHidden = false
                            tappedCell.btnArrowTeamADown.isHidden = false
                            tappedCell.btnArrowTeamBUp.isHidden = true
                            tappedCell.btnArrowTeamBDown.isHidden = true
                            tappedCell.lblTeamAScore.textColor = UIColor(hexString: "42C55A")
                            tappedCell.lblTeamBScore.textColor = UIColor.white
                            tappedCell.btnSubmit.isEnabled = true
                            tappedCell.btnSubmit.alpha = 1.0
                            tappedCell.btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
                            tappedCell.imgViewSubmit.image = UIImage(named: "SubmitSelectedBG")
                            tappedCell.imgViewTeamAPredictBG.image = UIImage(named: "selectPredictBox")
                            tappedCell.imgViewTeamBPredictBG.image = UIImage(named: "MatchValueBG")
                            if let working = self.copyMatchPredictionDataArr?.matches?[indexPath.row], working.teamOne?.prediction == nil {
                                working.teamOne?.prediction = 0
                                tappedCell.lblTeamAScore.text = "0"
                            }
                        } else {
                            tappedCell.btnArrowTeamAUp.isHidden = true
                            tappedCell.btnArrowTeamADown.isHidden = true
                            tappedCell.btnArrowTeamBUp.isHidden = false
                            tappedCell.btnArrowTeamBDown.isHidden = false
                            tappedCell.lblTeamBScore.textColor = UIColor(hexString: "42C55A")
                            tappedCell.lblTeamAScore.textColor = UIColor.white
                            tappedCell.btnSubmit.isEnabled = true
                            tappedCell.btnSubmit.alpha = 1.0
                            tappedCell.btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
                            tappedCell.imgViewSubmit.image = UIImage(named: "SubmitSelectedBG")
                            tappedCell.imgViewTeamBPredictBG.image = UIImage(named: "selectPredictBox")
                            tappedCell.imgViewTeamAPredictBG.image = UIImage(named: "MatchValueBG")
                            if let working = self.copyMatchPredictionDataArr?.matches?[indexPath.row], working.teamTwo?.prediction == nil {
                                working.teamTwo?.prediction = 0
                                tappedCell.lblTeamBScore.text = "0"
                            }
                        }
                        
                        // ----- 3️⃣ Track currently open cell -----
                        self.openArrow = (indexPath, side)
                    }else{
                        tappedCell.btnArrowTeamAUp.isHidden = true
                        tappedCell.btnArrowTeamADown.isHidden = true
                        tappedCell.btnArrowTeamBUp.isHidden = true
                        tappedCell.btnArrowTeamBDown.isHidden = true
                        tappedCell.btnSubmit.isEnabled = false
                        tappedCell.btnSubmit.alpha  = 0.5
                        tappedCell.imgViewSubmit.image = UIImage(named: "matchSubmitBG")
                        tappedCell.lblTeamAScore.textColor = UIColor.white
                        tappedCell.lblTeamBScore.textColor = UIColor.white
                        tappedCell.btnSubmit.setTitle("SubmitPredict".localized, for: .normal)
                    }
                }


              /*  cell.onScoreTap = { [weak self] tappedCell, side in
                    guard let self = self else { return }
                    if self.activeRound != self.roundSelected { return }

                    // ----- 1️⃣ Reset previous open row -----
                    if let old = self.openArrow, old.index != indexPath,
                       let oldCell = self.matchTV.cellForRow(at: old.index) as? MatchPredictTVCell,
                       let original = self.matchPredictionDataArr?.matches?[old.index.row] {

                        oldCell.lblTeamAScore.text = original.teamOne?.prediction != nil ? "\(original.teamOne!.prediction!)" : "-"
                        oldCell.lblTeamBScore.text = original.teamTwo?.prediction != nil ? "\(original.teamTwo!.prediction!)" : "-"

                        oldCell.btnArrowTeamAUp.isHidden   = true
                        oldCell.btnArrowTeamADown.isHidden     = true
                        oldCell.btnArrowTeamBUp.isHidden   = true
                        oldCell.btnArrowTeamBDown.isHidden     = true

                        // Reset working copy as well
                        if let working = self.copyMatchPredictionDataArr?.matches?[old.index.row] {
                            working.teamOne?.prediction = original.teamOne?.prediction
                            working.teamTwo?.prediction = original.teamTwo?.prediction
                        }
                    }

                    // ----- 2️⃣ Initialize current tapped side prediction if nil -----
                    if let workingMatch = self.copyMatchPredictionDataArr?.matches?[indexPath.row] {
                        if side == "A", workingMatch.teamOne?.prediction == nil {
                            workingMatch.teamOne?.prediction = 0
                        } else if side == "B", workingMatch.teamTwo?.prediction == nil {
                            workingMatch.teamTwo?.prediction = 0
                        }
                    }

                    // ----- 3️⃣ Update arrow visibility for tapped cell -----
                    if side == "A" {
                        tappedCell.btnArrowTeamAUp.isHidden = false
                        tappedCell.btnArrowTeamADown.isHidden   = false
                        tappedCell.btnArrowTeamBUp.isHidden = true
                        tappedCell.btnArrowTeamBDown.isHidden   = true
                    } else {
                        tappedCell.btnArrowTeamAUp.isHidden = true
                        tappedCell.btnArrowTeamADown.isHidden   = true
                        tappedCell.btnArrowTeamBUp.isHidden = false
                        tappedCell.btnArrowTeamBDown.isHidden   = false
                    }

                    // Track currently open cell
                    self.openArrow = (indexPath, side)
                }*/




                 // 5️⃣ Handle the *up/down arrow* taps to change the score
                cell.onArrowTap = { [weak self] side, delta in
                    guard
                        let self = self,
                        var match = self.copyMatchPredictionDataArr?.matches?[indexPath.row]
                    else { return }

                    // Decide which team we’re adjusting
                    if side == "A" {
                        
                        if L102Language.isRTL{
                            let current = match.teamTwo?.prediction ?? 0
                            let newVal  = min(max(current + delta, 0), 99)
                            match.teamTwo?.prediction = newVal
                            self.copyMatchPredictionDataArr?.matches?[indexPath.row].teamTwo?.prediction = newVal
                            
                            // Update UI immediately for this visible cell
                            if let visibleCell = tableView.cellForRow(at: indexPath) as? MatchPredictTVCell {
                                visibleCell.lblTeamAScore.text = "\(newVal)"
                            }
                        }else{
                            
                            let current = match.teamOne?.prediction ?? 0
                            let newVal  = min(max(current + delta, 0), 99)
                            match.teamOne?.prediction = newVal
                            self.copyMatchPredictionDataArr?.matches?[indexPath.row].teamOne?.prediction = newVal
                            
                            // Update UI immediately for this visible cell
                            if let visibleCell = tableView.cellForRow(at: indexPath) as? MatchPredictTVCell {
                                visibleCell.lblTeamAScore.text = "\(newVal)"
                            }
                        }

                    } else {
                        if L102Language.isRTL{
                            let current = match.teamOne?.prediction ?? 0
                            let newVal  = min(max(current + delta, 0), 99)
                            match.teamOne?.prediction = newVal
                            self.copyMatchPredictionDataArr?.matches?[indexPath.row].teamOne?.prediction = newVal
                            
                            if let visibleCell = tableView.cellForRow(at: indexPath) as? MatchPredictTVCell {
                                visibleCell.lblTeamBScore.text = "\(newVal)"
                            }
                        }else{
                            let current = match.teamTwo?.prediction ?? 0
                            let newVal  = min(max(current + delta, 0), 99)
                            match.teamTwo?.prediction = newVal
                            self.copyMatchPredictionDataArr?.matches?[indexPath.row].teamTwo?.prediction = newVal
                            
                            if let visibleCell = tableView.cellForRow(at: indexPath) as? MatchPredictTVCell {
                                visibleCell.lblTeamBScore.text = "\(newVal)"
                            }
                        }
                    }
                }
                return cell
            }
        }else{
            
            guard let cell =  tableView.dequeueReusableCell(withIdentifier: cellIdentifier) as? StandingClubTVC else {return UITableViewCell()}
            cell.selectionStyle = .none
            cell.count = indexPath.row + 1
            // cell.object = arrayTeams?[indexPath.row]
            if selectedTeamId != "0"{
                if selectedTeamId == teams?[indexPath.row].id{
                    cell.labelCount.textColor = UIColor.white
                    cell.labelClubName.textColor = UIColor.white
                    cell.labelPMCount.textColor = UIColor.white
                    cell.labelWCount.textColor = UIColor.white
                    cell.labelDCount.textColor = UIColor.white
                    cell.labelLCount.textColor = UIColor.white
                    cell.labelPCount.textColor = UIColor.white
                }else{
                    cell.labelCount.textColor = UIColor(hexString: "999999")
                    cell.labelClubName.textColor = UIColor(hexString: "999999")
                    cell.labelPMCount.textColor = UIColor(hexString: "999999")
                    cell.labelWCount.textColor = UIColor(hexString: "999999")
                    cell.labelDCount.textColor = UIColor(hexString: "999999")
                    cell.labelLCount.textColor = UIColor(hexString: "999999")
                    cell.labelPCount.textColor = UIColor(hexString: "999999")
                }
            }else{
                cell.labelCount.textColor = UIColor(hexString: "999999")
                cell.labelClubName.textColor = UIColor(hexString: "999999")
                cell.labelPMCount.textColor = UIColor(hexString: "999999")
                cell.labelWCount.textColor = UIColor(hexString: "999999")
                cell.labelDCount.textColor = UIColor(hexString: "999999")
                cell.labelLCount.textColor = UIColor(hexString: "999999")
                cell.labelPCount.textColor = UIColor(hexString: "999999")
            }
            cell.object1 = teams?[indexPath.row]
            return cell
            
        }
        
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == standingTV{
            return 56
        }
        return 150
    }
 
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        if tableView == standingTV{
//            let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: headerIdentifier) as? StandingClubHeader
//            return header
//        }
//        return nil
//    }
//    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        if tableView == standingTV{
//            return 16
//        }
//        return 0
//    }
    
}

extension PredictionsMatchesInnerVC{
    func getRoundMatches(isLoader:Bool=true,round:Int,selectedLeagueId:String?) {
        APIManager.shared.request(with: ClubEndPoint.getMatchesPredictions(round: round, leagueId: selectedLeagueId, notification: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
              //  self?.successStoreCV.es.stopPullToRefresh()
                DispatchQueue.main.async {
                    GIFLoader.shared.hideGIFLoaderXib()
                }
                guard let matchData = responseValue as? MatchesPredictionModel, let list = matchData.data?.matches else {
                    return
                }
                print(list.count)
                self?.openArrow = nil
                self?.matchPredictionDataArr = matchData.data
              //  self?.copyMatchPredictionDataArr = matchData.data
                self?.copyMatchPredictionDataArr?.matches?.removeAll()
                if let json = matchData.data?.toJSONString(),
                   let copyData = MatchesPredictionData(JSONString: json) {
                    self?.copyMatchPredictionDataArr = copyData
                }
                
                self?.matchTV.reloadData()
                
                break
            case.failure(let str, _):
                DispatchQueue.main.async {
                    GIFLoader.shared.hideGIFLoaderXib()
                }
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: isLoader)
        
    }
    
    func predictDataApi(round:Int,match:Any?,teamOne:Any?,teamTwo:Any?){
        APIManager.shared.request(with: HomeEndPoint.predictData(round: round, match: match, teamOne: teamOne, teamTwo: teamTwo, leagueId: selectedLeagueId), completion: { [weak self] (response) in
            //  self?.isLoadingMoreData = false
            self?.predictDataResponse(response: response)
        }, loader: true)
    }
    
    func predictDataResponse(response: Response) {
        switch response {
        case .success(let data):
            getRoundMatches(round: roundSelected, selectedLeagueId: selectedLeagueId)
        case .failure(let str, _):
        
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}
