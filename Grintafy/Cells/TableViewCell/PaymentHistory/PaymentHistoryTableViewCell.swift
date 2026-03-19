//
//  PaymentHistoryTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 11/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class PaymentHistoryTableViewCell: UITableViewCell {

    @IBOutlet weak var btnDownload: UIButton!
    @IBOutlet weak var lblAmount: LabelTitleGreen!
    @IBOutlet weak var lblDateTime: LabelSubTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var imageViewPlayer: UIImageView!
    
    var data:Transaction?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnDownload.setImage(AppMode.isDarkMode ? UIImage(named: "ic_download_dark") : UIImage(named: "ic_download"), for: .normal)
        
        imageViewPlayer.addTapGesture { [weak self]  _ in
            
            if (self?.data?.fieldId != nil){
                
                let vc = StoryboardScene.Feed2.bookingViewController.instantiate()
                ez.topMostVC?.pushVC(vc)
//                self?.getFieldDetail(fieldId: /self?.data?.fieldId)
                
            }
            
            if (self?.data?.gameId != nil){
                
                self?.apiGetGameDetails(gameId: self?.data?.gameId, gameType: nil, isCreator: "false")
            }
            
            if (self?.data?.academyId != nil){
                
                self?.getAcademyDetails(isFromDiscoverTab: true, id: self?.data?.academyId)
                
            }
            
        }
        
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
//        imageViewPlayer.imageData = nil
        imageViewPlayer.image = nil
        
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCell(data:Transaction){
        
        self.data = data
        
        btnDownload.isHidden = self.data?.receiptId == nil
        
        switch (data.amount ?? 0).sign{
            
        case .minus:
            
            lblAmount.textColor = UIColor.colorRed
       
        default:
            
            lblAmount.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
        }
        
        
        lblAmount.text = String(format: "%.2f", ^data.amount) + " " + "string.SAR".localized
        lblTitle.text = ^data.title
        lblDateTime.text = data.createdOn?.stringToFullDateFormatForChat().string("MMM d,yyyy hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
    
        imageViewPlayer.loadImageWithUrl(with: URL.init(string: ^data.image))
//        imageViewPlayer.isFemale = false
        
    }
    
    
    func getFieldDetail(fieldId : String ,_ isFromNoti : Bool = false) {
        
//        let dates = UtilityFunctions.convertArrayIntoJson(array: [(Date().millisecondsSince1970).toString])
//
//        APIManager.shared.request(with: BookAFieldEndPoint.getFieldDetails(groundId: fieldId, date: dates ?? "" , bookingType:  nil , frequency: nil , period: nil), completion: { (response) in
//            switch response {
//
//            case .success(let responseValue):
//
//                guard let response = responseValue  as? FieldDescriptionModal else {return}
//
//                DispatchQueue.main.async {
//                    let vc = StoryboardScene.BookAField.fieldDetailViewController.instantiate()
//                    vc.fieldDetailModel = response.data
//                    let navigationController = UINavigationController.init()
//                    navigationController.isNavigationBarHidden = true
//                    navigationController.viewControllers = [vc]
//                    navigationController.modalPresentationStyle = .fullScreen
//                    ez.topMostVC?.presentVC(navigationController)
//                }
//
//            case.failure(let str, let msg):
//                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /str, type: .info)
//            }
//        }, loader: true)
    }
    
    
    func apiGetGameDetails(gameId: String?, gameType: GameSectionType?, isCreator: String? , viewController : MyGamesResultsViewController? = nil) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
//        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, gameType: gameType?.rawValue.toString, isCreator: isCreator, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):

                guard let response = responseValue  as? GameDetailModel else {return}
            //    let vc =  R.storyboard.play.gameDetailPlayerViewController()!
               // let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                //vc.gameDetailModel = response
                vc.gameId = response.data?._id
                vc.modalPresentationStyle = .fullScreen
                ez.topMostVC?.pushVC(vc)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func getAcademyDetails(isFromDiscoverTab : Bool,id:String?) {
        
        //MARK: - Convert date into ******* Format
        APIManager.shared.request(with: BookAFieldEndPoint.academiesDetail(_id: id, lat: LocationManager.shared.latitude, lng: LocationManager.shared.longitude), completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let response = responseValue  as? AcademyListModel else {return}
                
                DispatchQueue.main.async {
                    
                    let vc = StoryboardScene.BookAField.academyDetailViewController.instantiate()
                    vc.detailData = response.detailData
                    vc.isFromDiscoverTab = isFromDiscoverTab
                    
                    let navigationController = UINavigationController.init()
                    navigationController.isNavigationBarHidden = true
                    navigationController.viewControllers = [vc]
                    navigationController.modalPresentationStyle = .fullScreen
                    ez.topMostVC?.presentVC(navigationController)
                    
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    @IBAction func didTapDownload(_ sender: Any) {
        
        let link = APIConstants.basePath == BasePath.dev ? "https://cdn-assets.grintafy.com/receipts/test/\(^self.data?.receiptId).pdf" : "https://cdn-assets.grintafy.com/receipts/live/\(^self.data?.receiptId).pdf"
        
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        
        Utility.shared.openLinkInBrowser(url: url)
        
    }
}
