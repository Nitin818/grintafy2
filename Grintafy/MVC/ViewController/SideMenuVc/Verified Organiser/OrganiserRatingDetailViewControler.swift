//
//  OrganiserRatingDetailViewControler.swift
//  Grintafy
//
//  Created by Apple on 14/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class OrganiserRatingDetailViewControler: UIViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var lblGameName: UILabel!
    @IBOutlet weak var lblGameTime: UILabel!
    @IBOutlet weak var imgView2: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgView1: GrintafyPlayerCardImageView!
    @IBOutlet weak var txtViewCommen: UITextView!
    @IBOutlet weak var ratingView: HCSStarRatingView!
    @IBOutlet weak var position1: UILabel!
    @IBOutlet weak var posiiton2: UILabel!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet var imgArrow: UIImageView!

    @IBOutlet weak var btnBack: UIButton!
//    @IBOutlet weak var imgArrow: UIImageView!
    
    @IBOutlet weak var vwContainer: UIView!
    //MARK: - Properties
    var ratingId = ""
    var ratedByData:RatedByData?
    var ratingDetail : RatingDetail?{
        didSet{
            self.updateDataInView()
        }
    }
    
        let disposeBag = DisposeBag()

        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
                         
            imgView1.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            imgView2.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            position1.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            posiiton2.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

            imgArrow.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_arrow_rating_dark") : #imageLiteral(resourceName: "ic_arrow_rating")

            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblGameName.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTime.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (txtViewCommen.rx.textColor))

                .disposed(by: self.disposeBag)

            themeService.rx
                .bind({ $0.myGamesCardBgColor }, to: (position1.rx.textColor))
                .bind({ $0.chatSliderColor }, to: (position1.rx.backgroundColor))
                .bind({ $0.myGamesCardBgColor }, to: (posiiton2.rx.textColor))
                .bind({ $0.chatSliderColor }, to: (posiiton2.rx.backgroundColor))
                .disposed(by: self.disposeBag)

        }

    
    //MARK: - View Life Cycle
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        setUpTheme()

        vwContainer.isHidden = true
        self.intialSetUp()
    }
    
    deinit {
        print("Deinit ",self.className)
    }
    
  
    //MARK: - View Setup
    func intialSetUp () {
        
        self.getDetailedOrganiserating()
        
        if L102Language.isRTL{
            if let btn = btnBack {
                btn.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
            
            if let arrow = imgArrow {
                arrow.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
            
            
            if let rateView = ratingView {
                rateView.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        
        }
        
    }
    
    func updateDataInView(){
        self.lblGameName.text = ratingDetail?.title
        
        let date = ratingDetail?.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        let dayName = ratingDetail?.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
            
            let stringCompleted = ^date  +  " · " + "\u{200E}"
            lblGameTime.text = stringCompleted   + ^ratingDetail?.time  +  " · " + ^dayName
            
        } else {
            
            let dateToAdd = ^date  +  " · "
            lblGameTime.text =   dateToAdd  + ^ratingDetail?.time + " · " +  ^dayName
            
        }
        
        imgView1?.data = ratingDetail?.ratedBy
        
        if let img = ratingDetail?.ratedBy?.profilePicURL?.thumbnail {
            imgView1?.updateProfileImage(img)
        } else {
            imgView1?.image = ratingDetail?.ratedBy?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        imgView2.data = ratingDetail?.ratedTo
        
        if let img = ratingDetail?.ratedTo?.profilePicURL?.thumbnail {
            imgView2?.updateProfileImage(img)
        } else {
            imgView2?.image = ratingDetail?.ratedTo?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        }
        
        imgView2?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgView1?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        imgView1.loadImageWithUrl(with: URL.init(string: ^ratingDetail?.ratedBy?.profilePicURL?.thumbnail), completed: nil)
//        imgView2.loadImageWithUrl(with: URL.init(string: ^ratingDetail?.ratedTo?.profilePicURL?.thumbnail), completed: nil)
        imgView1?.shield = ^ratingDetail?.ratedBy?.shield
        imgView1?.isFemale = ^ratingDetail?.ratedBy?.isFemale
        imgView2?.shield = ^ratingDetail?.ratedTo?.shield
        imgView2?.isFemale = ^ratingDetail?.ratedTo?.isFemale

        txtViewCommen.text = ^ratingDetail?.review
        ratingView.value = CGFloat(^ratingDetail?.stars)
        ratingView.isUserInteractionEnabled = false
        
        txtViewCommen.isEditable = false
        position1.text =  L102Language.isRTL ? ratingDetail?.ratedBy?.position?.primary?.codeAr : ratingDetail?.ratedBy?.position?.primary?.codeEn
        posiiton2.text = L102Language.isRTL ? ratingDetail?.ratedTo?.position?.primary?.codeAr : ratingDetail?.ratedTo?.position?.primary?.codeEn

    }
    
    //MARK: - IBActions
    
    @IBAction func actionBack(_ sender: Any) {
        ez.topMostVC?.popVC()
    }
    
    //MARK: - Navigation
    
    //MARK: - Network Manager Calls
    
    func getDetailedOrganiserating(){
        APIManager.shared.request(with: GameEndPoint.getIndividualOrgRating(id: ratingId), completion: { [weak self ](response) in
            switch response{
            case .success(let responseValue):
                
                 guard let model = responseValue  as? RatingDetail else {return}
                 self?.ratingDetail = model
                 self?.vwContainer.isHidden = false
            case .failure(let str, _):
                print(str)
            }
        }, loader: true)
    }
   
}
