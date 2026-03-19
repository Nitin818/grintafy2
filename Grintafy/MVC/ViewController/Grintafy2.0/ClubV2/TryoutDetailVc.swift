//
//  TryoutDetailVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class TryoutDetailVc: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var tableViewCoaches: UITableView!
    @IBOutlet weak var labelHeaderTtitle: UILabel!
    @IBOutlet weak var buttonSendRequest: UIButton!
    @IBOutlet weak var labelPlayers: UILabel!
    @IBOutlet weak var viewPlayerHidden: UIView!
    @IBOutlet weak var labelPlayerhidden: UILabel!
    
    @IBOutlet weak var labelDate: UILabel!
    @IBOutlet weak var labelTime: UILabel!
    @IBOutlet weak var labelYearBirth: UILabel!
    
    @IBOutlet weak var labelTryoutTitle: UILabel!
    @IBOutlet weak var labelLocation: UILabel!
    @IBOutlet weak var labelDistance: UILabel!
    
    @IBOutlet weak var labelOrganizer: UILabel!
    @IBOutlet weak var labelClubName: UILabel!
    
    @IBOutlet weak var imageViewTryout: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewCoverPic: UIImageView!
    
    @IBOutlet weak var labelJoinedCount: UILabel!
    
    // MARK: - Properties
    var cellIdentifier = "CampCoachesTVC"
    var gameDetailModel : GameDetailModel?
    var tryoutObject: GameDetailData?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerXib()
        localizationSetup()
        apiGetGameDetail()
    }


}

// MARK: - Custom Methods
extension TryoutDetailVc {
    func registerXib() {
        tableViewCoaches.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tableViewCoaches.estimatedRowHeight = 100
        tableViewCoaches.rowHeight = UITableView.automaticDimension
    }
    
    func localizationSetup() {
        viewPlayerHidden.isHidden = true
        labelPlayers.text = "Players".localized
        buttonSendRequest.setTitle("tryout.sendrequest".localized, for: .normal)
        labelPlayerhidden.text = "tryout.playerHidden".localized
        labelHeaderTtitle.text = "Tryout details".localized
    }
    
    func handleData() {
        if let gameData = gameDetailModel?.data {
            
            labelJoinedCount.text = ^gameData.joinedPositionNew?.count.toString + "/" + ^gameData.playersNeeded?.toString
            
            labelTryoutTitle?.text = gameData.title
            
            setDate(gameData: gameData)
            
            guard let lat = gameData.location?[1] , let long = gameData.location?[0] else {return}
            
            Utility.shared.calculateAddress(lat: lat, long: long) { [weak self] (coordinates, fullAddress, name, city, state, subLocality) in
                
                if !(city?.isEmpty ?? true) {
                    
                    self?.labelLocation.text = ^city
                    self?.labelLocation.underlineText()
                }
                
            }
            
            if let distance = gameData.distance {
                
                labelDistance.text = String(format: "%.1f", distance/1000) + " " + "kmAway".localized
            }
            
            labelTime.text = " " + ^gameDetailModel?.data?.duration + " " + "string.hrs".localized
            labelClubName.text = ^gameData.createdBy?.userName?.usernameFormat
            
            imageViewTryout.isRedShield = true
            imageViewTryout.data = gameDetailModel?.data?.createdBy
            imageViewTryout.updateProfileImage(gameDetailModel?.data?.createdBy?.profilePicURL?.thumbnail)

            imageViewTryout?.shield = ^gameDetailModel?.data?.shield
            imageViewTryout?.isFemale = ^gameDetailModel?.data?.isFemale
            viewPlayerHidden.isHidden = gameDetailModel?.data?.settings?.showPlayers ?? false
            tableViewCoaches.isHidden = !(gameDetailModel?.data?.settings?.showPlayers ?? false) 
          
            if let url = URL.init(string: ^self.gameDetailModel?.data?.coverPic?.original) {
                imageViewCoverPic.loadImageWithUrl(with: url)
            }
        }
    }
    
    func setDate(gameData:GameDetailData){
        
        let dateVar = Date.init(timeIntervalSince1970: TimeInterval((Int(gameData.date ?? "0") ?? 0)/1000))
        if Calendar.current.isDateInToday(dateVar) {
            
            if L102Language.isRTL {
                labelDate?.text =  "Today".localized.lowercased()
            }
            else {
                labelDate?.text =  "Today".localized.lowercased()
            }
            
        }else{
            
            let date = gameData.date?.miliSecondToDateStringWithLocale(format: "dd MMM EEE"
                                                                       , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            labelDate?.text =  ^date
            
        }
        
    }
}

// MARK: - Action
extension TryoutDetailVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionShare(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func actionSendRequest(_ sender: UIButton) {
       
    }
    
    @IBAction func actionLocation(_ sender: UIButton) {
        guard let lat = self.gameDetailModel?.data?.location?[1] , let long = self.gameDetailModel?.data?.location?[0] else {return}
        self.openGoogleMap(latitude: lat , longitude: long)
    }
}


// MARK: - Tableview Delegates and Datasource
extension TryoutDetailVc: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? CampCoachesTVC else {return UITableViewCell()}
        return cell
    }
    
}

// MARK: - Service Implementation

extension TryoutDetailVc {
    func apiGetGameDetail() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: tryoutObject?._id ?? "", gameType:nil, isCreator: nil, timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: tryoutObject?._id ?? "", timeZone:  String(format:"%i", dateOffset)) , completion: { [weak self] (response) in
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? GameDetailModel else {return}
                
                self?.gameDetailModel = response
                self?.handleData()
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
}
