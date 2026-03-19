//
//  FieldRatingViewController.swift
//  Grintafy
//
//  Created by NAVEEN on 09/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

protocol fieldRatingViewControllerDelegate {
    func UpdateBookingModel()
    func UpdateBookingModel(model:MyBookingsList?)
}

extension fieldRatingViewControllerDelegate{
    func UpdateBookingModel(model:MyBookingsList?){}
}

class FieldRatingViewController: BaseViewController , UITextViewDelegate {

    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblTimeAndDuration: UILabel!
    @IBOutlet weak var lblFieldName: UILabel!

    @IBOutlet weak var raintgViewField: FixedCosmosView!
    @IBOutlet weak var textViewReview: AnimatableTextView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnSubmit: UIButton!

    //MARK:- property
    
    var groundId : String?

    var isFromMyBooking = false
    
    var gameDetailModel : GameDetailData?
    
    var bookingModel : MyBookingsList?
    
    var delegate : fieldRatingViewControllerDelegate?
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblDate.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblTimeAndDuration.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblFieldName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (textViewReview.rx.textColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSubmit.rx.backgroundColor))

            .disposed(by: self.disposeBag)
        
        raintgViewField.parentView = raintgViewField
        raintgViewField.emptyColor = UIColor.lightGray
        raintgViewField.emptyBorderColor = UIColor.clear
        raintgViewField.filledBorderColor = UIColor.clear
        raintgViewField.filledColor = UIColor.colorRed
        raintgViewField.didTouchCosmos = didTouchCosmos
        raintgViewField.didFinishTouchingCosmos = didFinishTouchingCosmos
        raintgViewField.settings.disablePanGestures = false

    }

    private func didTouchCosmos(_ rating: Double,_ view:FixedCosmosView?) {
        
        if let ratingView = view{
            raintgViewField.rating = rating
//            lblPercentageTotal.text = String(describing: Int(round((rating/5.0) * 100.0))).withPercentage
        }
        
    }
    
    private func didFinishTouchingCosmos(_ rating: Double) {
    
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        intialSetUp()
        self.addBottomView()
    }
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    //MARK: - RatingField Api's
    
    func apiFieldRating () {
        
        // automatically handel gameId(nil) when come from isMyBooking Screen
        
        APIManager.shared.request(with: GameEndPoint.rateFields (groundId : groundId , rating: String(format: "%.1f", raintgViewField.rating), review : textViewReview.text == "" ? nil :  textViewReview.text, gameId: gameDetailModel?._id )  , completion: { (response) in
            
            switch response {
                
            case .success(_) :
                
                if (self.isFromMyBooking) {
                    self.delegate?.UpdateBookingModel()
                    self.bookingModel?.rating = Rating(rating: String(format: "%.1f", ^self.raintgViewField.rating).toFloat(), review: ^self.textViewReview.text, ratedBy: UserSingleton.shared.loggedInUser?.data?._id)
                    
                    self.delegate?.UpdateBookingModel(model: self.bookingModel)
                }
                self.popVC()
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            }, loader: true)

    }
    
    
    //MARK: - Custom Method
    func intialSetUp() {
        
        textViewReview.delegate = self
        
        ez.runThisAfterDelay(seconds: 0.1) {
            self.textViewReview.setPlaceholder(str: "WriteYourReviewOfTheField".localized , fontSize: 22)
        }
        
        
        
//        if L102Language.isRTL {
//            raintgViewField.transform = CGAffineTransform(scaleX: -1, y: 1)
//        }
        
        raintgViewField.rating = 0.0
        
        if isFromMyBooking {
            
            groundId =  bookingModel?.fieldId
            
            lblDate.text = bookingModel?.date?.miliSecondToDateStringWithLocale(format: "dd MMM YYYY" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            let duration = bookingModel?.duration?.contains("hrs") == true ? ^bookingModel?.duration : ^bookingModel?.duration + " " + "string.hrs".localized
            lblTimeAndDuration.text = ^bookingModel?.time + " · " + duration
            lblFieldName.text = bookingModel?.fieldName
            
        } else {
            
            groundId = gameDetailModel?.fieldId
            
            if(gameDetailModel?.duration?.contains("hrs") == true) {
                
                lblTimeAndDuration.text = ^gameDetailModel?.time + " · " + ^gameDetailModel?.duration
                
            }else {
                
                lblTimeAndDuration.text = ^gameDetailModel?.time + " · " + ^gameDetailModel?.duration + " " + "string.hrs".localized

            }
            
            lblDate.text = gameDetailModel?.date?.miliSecondToDateStringWithLocale(format: "dd MMM YYYY" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            lblFieldName.text = gameDetailModel?.fieldName

        }
        
        if L102Language.isRTL {
            self.textViewReview.textAlignment = .right
            
        } else {
            self.textViewReview.textAlignment = .left
        }
    }
    
    //MARK: - Delegate For Text View
    func textViewDidChange(_ textView: UITextView) {
        
        textViewReview.checkPlaceholder()
    }
    
    //MARK: - Bntn's Action
    
    @IBAction func actionSubmitReview(_ sender: Any) {
        
        if (raintgViewField.rating != 0) {
            self.apiFieldRating()
        }
    }

}
