//
//  DailyStreakCoinVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 23/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class DailyStreakCoinVc: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var labelTitle: UILabel!
    @IBOutlet weak var labelSubTitle: UILabel!
    @IBOutlet weak var labelCurrentStreak: UILabel!
    @IBOutlet weak var collectionViewStreak: UICollectionView!
    @IBOutlet weak var viewStreakParent: UIView!
    @IBOutlet weak var imageViewStreakBorder: UIImageView!
    
    // MARK: - Properties
    var cellIdentifier = "DailyStreakCVC"
    var arrayDailyStreak: [DailyStreak]?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerXib()
        handleLocalization()
        // Do any additional setup after loading the view.
        getCoinDetail()
    }
  
}

// MARK: - Custom Methods
extension DailyStreakCoinVc {
    
    func registerXib() {
        collectionViewStreak.registerNibCollectionCell(nibName: cellIdentifier)
        collectionViewStreak.contentInset = UIEdgeInsets(top: 0, left: L102Language.isRTL ? 33 : 16, bottom: 0, right: 16)
    }
    
    func handleLocalization() {
        labelTitle.text = "streak.dailyStreak".localized
        labelSubTitle.text = "streak.dailyStreakDesc".localized
        labelCurrentStreak.text = "streak.currentStreak".localized
        labelTitle.textAlignment = L102Language.isRTL ? .right : .left
        labelSubTitle.textAlignment = L102Language.isRTL ? .right : .left
        labelCurrentStreak.textAlignment = L102Language.isRTL ? .right : .left
    }
}

// MARK: - Action
extension DailyStreakCoinVc {
    @IBAction func actionCancel(_ sender: UIButton) {
        self.dismissVC(completion: nil)
    }
}

// MARK: - Collectionview Delegate and Datasources
extension DailyStreakCoinVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayDailyStreak?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath) as? DailyStreakCVC else {return UICollectionViewCell()}
        cell.labelCount.text = "\(indexPath.row + 1)"
        cell.object = arrayDailyStreak?[indexPath.row]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.collectionViewStreak.frame.size.width
        return CGSize(width: cellWidth, height: 55)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
      
    }
}

// MARK: - Service Implementation
extension DailyStreakCoinVc {
    func getCoinDetail(isLoader:Bool=false) {
        APIManager.shared.request(with: ClubEndPoint.getUserCoins, completion: { [weak self] (response) in
            guard let _ = self else {return}
          
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsHistoryDataModel {
                    if let user = UserSingleton.shared.loggedInUser {
                        user.data?.coins = data.data?.coinsSingle
                        UserSingleton.shared.loggedInUser = user
                    }
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isLoader)
    }
}
