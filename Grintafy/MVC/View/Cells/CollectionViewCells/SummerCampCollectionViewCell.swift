//
//  SummerCampCollectionViewCell.swift
//  Grintafy
//
//  Created by admin on 29/08/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class SummerCampCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var btnJoin: UIButtonGreenColor!
    @IBOutlet weak var collectionViewAgeGroups: UICollectionView!
    @IBOutlet weak var imageViewCountry: UIImageView!
    @IBOutlet weak var lblSubtitle: LabelTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblTimer: UILabel!
    @IBOutlet weak var lblDateAndTime: UILabel!
    @IBOutlet weak var btnShare: UIButton!
    @IBOutlet weak var imageViewCover: UIImageView!
    @IBOutlet weak var lblDuration: UILabel!
    
    var ageGroupCollectionDataSource : CollectionViewDataSource?
    var selectedIndexPath : IndexPath?

    var isOngoing:Bool = false
    var campDurationCompleted:Bool = false
    var isWithdraw:Bool = false
    var isCompleted:Bool = false
    var timer:Timer?
    var model:CampData?
    var secondsLeft:Double = 0{
        didSet{
            
 
            let (days,hours,minutes,seconds) = Utility.shared.timeStringfromDays2(time: TimeInterval(secondsLeft))
            
            if (days > 0){
                
                lblTimer.text = String(format: "%02d",days) + " " + (days > 1 ? "day(s)".localized : "day".localized) + " " + "lefttimer".localized
                
            }else if (days <= 0 && hours > 0){
                
                let hrText = (hours > 1 ? "hr(s)".localized : "hr".localized)
                lblTimer.text = String(format: "%02d",hours) + ":" + String(format: "%02d",minutes) + " " + hrText  + " " + "lefttimer".localized
                
            }else{
                
                
                let mins = "min(s)".localized
                lblTimer.text = String(format: "%02d",minutes) + ":" + String(format: "%02d",seconds) + " " + mins  + " " + "lefttimer".localized
                
            }
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        lblDateAndTime.textAlignment = L102Language.isRTL ? .right : .left
        lblTimer.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageViewCover.image = nil
        imageViewCountry.image = nil
    }
    
    func configureCell(data:Any?){
        
        guard let data = data as? CampData else {
            return
        }
        
        btnJoin.isHidden = UserSingleton.canJoinCamp(isCreator: ^data.isCreator) == false

        model = data

        let currency = L102Language.isRTL ? ^data.currencyId?.nameAr : ^data.currencyId?.nameEn

        lblPrice.text =  currency + " \(^data.price)"
        lblTitle.text = ^data.title
        lblSubtitle.text = [^data.location?.city,^data.location?.country].joined(separator: ",")
        configureCollectionViewAmenities (arr:data.filters?.ageGroups ?? [])
        let dateAndTime = data.date?.start?.stringToFullDateFormatForChat().toString(format: "dd MMM yyyy hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        lblDateAndTime.text = dateAndTime
        lblDuration.text = ^data.date?.duration
        
        imageViewCountry.image = data.location?.nationality?.flag
        
        if let img = data.images?.coverPic {
            
            let imgUrl = URL(string : img)
            imageViewCover.loadImageWithUrl(with: imgUrl)
        }
        
        //----------
        let startDateSeconds = ^data.date?.start?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let endDateSeconds = ^data.date?.end?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let joinDateSeconds = ^data.date?.join?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let currentDate = Date().millisecondsSince1970 / 1000
    
        secondsLeft = joinDateSeconds - currentDate
        
        if (secondsLeft > 1){
            
            startTimer()
            
        }else{
            
            self.JoiningExpire()
            
        }
        
         isOngoing = (startDateSeconds - currentDate) <= 0 && ((endDateSeconds - currentDate) > 0)
         campDurationCompleted = ((endDateSeconds - currentDate) <= 0)
         isWithdraw = ^data.joined && isOngoing == false && campDurationCompleted == false
         isCompleted = ^data.joined && campDurationCompleted
        let joinText = isOngoing ? "On Going".localized : isWithdraw ? "Withdraw".localized : isCompleted ? "Completed".localized : "Join".localized
        btnJoin.setTitle(joinText, for: .normal)
        
    }

    @IBAction func didTapShare(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        sender.ownExclusiveTouch()
        
        GIFLoader.shared.showGIFLoaderXib()
        self.CreateBranchIOLink(type: DeeplinkType.summerCampDetail.rawValue , id : ^model?._id, txt: getCampShareText(model: model))
//
//        delegate?.actionLikeAndShare(indexpath :  selectedIndexPath , tag : sender.tag)
    }
    
    //MARK: - CONFIGURE AMENTIES COLECTIONVIEW
    func configureCollectionViewAmenities (arr:[String]) {
        
        collectionViewAgeGroups?.registerNibs(nibNames: [.AcademyAgeGroupCollectionViewCell])
        
        ageGroupCollectionDataSource = CollectionViewDataSource.init(items: arr, collectionView: collectionViewAgeGroups, cellIdentifier: "AcademyAgeGroupCollectionViewCell", headerIdentifier: nil, cellHeight: 28, cellWidth: 28, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? AcademyAgeGroupCollectionViewCell else { return }
            cell.lblAgeGroup.font = R.font.circularStdBook(size: 10)
            cell.configureCell(ageGroup: item as? String)
        
        }, aRowSelectedListener: { (indexPath, item) in
             

            
            
        }, willDisplayCell: { (indexPath) in
        }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.collectionViewAgeGroups.dataSource = ageGroupCollectionDataSource
        self.collectionViewAgeGroups.delegate   = ageGroupCollectionDataSource
        self.collectionViewAgeGroups.reloadData()
    }
}

//MARK:- Timer
extension SummerCampCollectionViewCell{
    
    private func startTimer(){
        
       timer?.invalidate()
        
       timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(self.updateTime), userInfo: nil, repeats: true)
        
    }
    
    @objc private func updateTime(){
        
        if (secondsLeft > 1){
            
            btnJoin.alpha = 1
            secondsLeft -= 1
            
        }else{
            
            btnJoin.alpha = 0.5
            JoiningExpire()
            
        }
       
    }
    
    private func JoiningExpire(){
        
        btnJoin.alpha = isWithdraw ? 1 : 0.5

        timer?.invalidate()
        
        lblTimer.text = "Joining Ended".localized

    }
    
}
