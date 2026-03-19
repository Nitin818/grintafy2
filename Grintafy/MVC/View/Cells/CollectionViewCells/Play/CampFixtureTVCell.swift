//
//  CampFixtureTVCell.swift
//  Grintafy
//
//  Created by admin on 07/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class CampFixtureTVCell: UITableViewCell {
    
    @IBOutlet weak var imageViewCampbg: UIImageView!
    @IBOutlet weak var imageViewCamp: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelCampName: UILabel!
    @IBOutlet weak var labelDays: UILabel!
    @IBOutlet weak var labelKmAway: UILabel!
    @IBOutlet weak var labelDate: UILabel!
    @IBOutlet weak var labelCoin: UILabel!
    @IBOutlet weak var labelJoin: UILabel!
    @IBOutlet weak var collectonViewAgeGroup: UICollectionView!
    @IBOutlet weak var viewJoin: UIView!
    
    @IBOutlet weak var imgCoinCampPrice: UIImageView!
    @IBOutlet weak var lblFixtureCampTxt: UILabel!
    @IBOutlet weak var lblCampFixtureDate: UILabel!
    
    var isOngoing:Bool = false
    var campDurationCompleted:Bool = false
    var isWithdraw:Bool = false
    var isCompleted:Bool = false
    
    // MARK: - Properties
    var object: CampData? {
        didSet {

            guard let data = object else {return}
            
            if ^data.played{
                viewJoin?.isHidden = true
            }else{
                viewJoin?.isHidden = false
                let startDateSeconds = ^data.date?.start?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
                let endDateSeconds = ^data.date?.end?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
                let joinDateSeconds = ^data.date?.join?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
                let currentDate = Date().millisecondsSince1970 / 1000
                
                isOngoing = (startDateSeconds - currentDate) <= 0 && ((endDateSeconds - currentDate) > 0)
                campDurationCompleted = ((endDateSeconds - currentDate) <= 0)
                isWithdraw = ^data.joined && isOngoing == false && campDurationCompleted == false
                isCompleted = ^data.joined && campDurationCompleted
                let joinText = isOngoing ? "On Going".localized : isWithdraw ? "Withdraw".localized : isCompleted ? "Completed".localized : "Join".localized
                labelJoin.text = joinText
            }
            
            collectonViewAgeGroup.reloadData()
            lblFixtureCampTxt?.text = "Camp".localized
            let currency = L102Language.isRTL ? ^data.currencyId?.nameAr : ^data.currencyId?.nameEn

            labelCoin.text = "\(^data.price) " + currency
            labelCampName.text = ^data.title
            
         //   if data.paymentType == "stcPay"{
                imgCoinCampPrice?.image = UIImage(named: "CreditCardNewIconss")
           // }else{
                imgCoinCampPrice?.image = UIImage(named: "ic_game_cash")
         //   }

            let dateAndTime = data.date?.start?.stringToFullDateFormatForChat().toString(format: "dd MMM yyyy hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            labelDate.text = dateAndTime

            if let img = data.images?.coverPic {
                let imgUrl = URL(string : img)
                imageViewCampbg.loadImageWithUrl(with: imgUrl)
            }
            
            imageViewCamp?.addTapGesture { [weak self] (gesture) in
                self?.openOtherUserProfile2(userId: data.clubId?._id)
            }
            imageViewCamp.data = data.clubId?.profilePicURL?.thumbnail

            
            let strKmAway = ^L102Language.isRTL ? "على بعد كم" : "km away".localized
            if let distance = data.distance {
                if L102Language.isRTL{
                    labelKmAway?.text = "على بعد \(String(describing: (distance/1000).rounded(toPlaces: 1))) كم";
                }else{
                    labelKmAway?.text = "\(String(describing: (distance/1000).rounded(toPlaces: 1) )) " + strKmAway
                }
              
            }
            
            
            let endDateSeconds = ^data.date?.join?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
            let startDateSeconds = Date().millisecondsSince1970 / 1000
            
            debugPrint("start ", startDateSeconds)
            debugPrint("end ", endDateSeconds)
            
            secondsLeft = endDateSeconds - startDateSeconds
            
            if (secondsLeft > 1){
                viewJoin.isHidden = false
//                startTimer()
                
            }else{
                viewJoin.isHidden = true
                labelDays.text = "Joining Ended".localized
                
            }
        }
    }
    
    var secondsLeft:Double = 0{
        didSet{
            
 
            let (days,hours,minutes,seconds) = Utility.shared.timeStringfromDays2(time: TimeInterval(secondsLeft))
            
            if (days > 0){
                
                labelDays.text = String(format: "%02d",days) + " " + (days > 1 ? "day(s)".localized : "day".localized) + " " + "lefttimer".localized
                
            }else if (days <= 0 && hours > 0){
                
                let hrText = (hours > 1 ? "hr(s)".localized : "hr".localized)
                labelDays.text = String(format: "%02d",hours) + ":" + String(format: "%02d",minutes) + " " + hrText  + " " + "lefttimer".localized
                
            }else{
                
                
                let mins = "min(s)".localized
                labelDays.text = String(format: "%02d",minutes) + ":" + String(format: "%02d",seconds) + " " + mins  + " " + "lefttimer".localized
                
            }
            
        }
    }
    var cellIdentifier = "AgeGroupCVC"
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        registerCell()
        localizationSetup()
        labelDate.textAlignment = L102Language.isRTL ? .right : .left
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

// MARK: - Custom Methods
extension CampFixtureTVCell {
    
    func registerCell() {
        collectonViewAgeGroup.register(UINib(nibName: cellIdentifier, bundle: nil), forCellWithReuseIdentifier: cellIdentifier)
        
    }
    
    func localizationSetup() {

        
        
        
       // labelJoin.text = "Join".localized
    }
}

// MARK: - Action
extension CampFixtureTVCell {
    @IBAction func actionJoin(_ sender: UIButton) {
        
    }
}

// MARK: - Collectionview Delegate and Datasources
extension CampFixtureTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return object?.filters?.ageGroups?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath) as? AgeGroupCVC else {return UICollectionViewCell()}
        let ageGroup = object?.filters?.ageGroups ?? []
        cell.labelAgeGroup.text = ageGroup[indexPath.row]
        cell.viewDot.isHidden = ageGroup.count == (indexPath.row+1)
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 33, height: 30)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
      
    }
}
