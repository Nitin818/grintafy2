//
//  UploadScoreCardViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 14/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class UploadScoreCardViewController: BaseViewController , GrowingTextViewDelegate {
    
    
    //MARK: - Outlets

    @IBOutlet weak var txtViewCardText: GrowingTextView!
    @IBOutlet weak var btnUploadImage: UIButton!
    @IBOutlet weak var imgViewCard: UIImageView!
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnSave: UIButton!
    let disposeBag = DisposeBag()

    
    //MARK: - Properties
    
    var scoreCardData : ScoreCardDetail?
    var arrImageForJson : Any?
    
    var scoreCardFormData : Any?
    var isFromGameDetail = false
    var gameId : String?
    var achievementData:AchievementsData?

    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))

            .disposed(by: self.disposeBag)

    }

    //MARK: - Life Cycle Function
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        setupGrowingTextView()
        initialSetUp()
        self.addBottomView()
    }
    
    
    
    //MARK: - InitialSetUp
    
    func initialSetUp() {
        
        var dict = [String : Any]()
        dict["myTeam"]   = ^scoreCardData?.myTeam
        dict["opponent"] = ^scoreCardData?.opponent
        dict["goals"] = scoreCardData?.goals
        dict["assists"] = ^scoreCardData?.assists
        dict["nutmegs"] = ^scoreCardData?.nutmegs

        scoreCardFormData = dict
    }

    
    //MARK: - Setup growing Text View
    
    func setupGrowingTextView() {
    
    txtViewCardText.minHeight = 40.0
    txtViewCardText.trimWhiteSpaceWhenEndEditing = true
    txtViewCardText.maxHeight = self.view.frame.height / 3
    txtViewCardText.placeholder = "Add text to this card...".localized
        txtViewCardText.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    //MARK:- Growing Text View Delegate
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        
        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.view.layoutIfNeeded()
        }
    }
    

    //MARK: - Api Upload Image & Video & Post

    func apiUploadImageOrVideo(img  : UIImage?) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo , image: img , imageName : "imageToUpload")  { (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                
                var dict = [String : Any]()
                dict["original"]  = model.data?.original
                dict["thumbnail"] = model.data?.thumbnail
                
                self.arrImageForJson = dict
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }
    }
    
    func apiPostScoreCard () {
        
        var ArrayOfImageJson : Any?
        
        if arrImageForJson != nil {
            ArrayOfImageJson = self.toJSON(dict: arrImageForJson as! [String : Any])
        }
        
        APIManager.shared.request(with:  HomeEndPoint.postScoreCard(textFeed: txtViewCardText.text.trim() == "" ? nil : txtViewCardText.text.trim(), score: self.toJSON(dict: scoreCardFormData as! [String : Any]), activityImage: ArrayOfImageJson == nil ? nil : ArrayOfImageJson , gameId : isFromGameDetail ? gameId : nil) , completion: {
            [weak self] (response) in
            
            switch response {
            case .success(_):
                
                self?.achievementData?.gameForScoreCard = nil
                EventsManager.logEvent(withNameString: "PostScoreCard", infoDictionary: nil)
                
                NotificationCenter.default.post(name: .feedCreatedNotificationKey, object: nil, userInfo: nil)
                
                if self?.achievementData == nil{
                    
                    let viewControllers: [UIViewController] = (self?.navigationController!.viewControllers)! as [UIViewController];
                    _ = self?.navigationController!.popToViewController(viewControllers[viewControllers.count - 4], animated: true);
                    
                }else{
                    
                    let viewControllers: [UIViewController] = (self?.navigationController!.viewControllers)! as [UIViewController];
                    _ = self?.navigationController!.popToViewController(viewControllers[0], animated: true);
                }
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
             }
            }, loader: true)
    }
}

//MARK:- Button Actions

extension UploadScoreCardViewController {
    
    // Upload Card
    
    @IBAction func actionUploadCard(_ sender: UIButton) {
        
        
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        CameraGalleryPickerBlock.sharedInstance.isCropRequiredForMessage = false

        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { (img ,_ ,_, videoUrl) in
            
            sender.setTitle("", for: .normal)
            
            self.imgViewCard.image = img
            self.apiUploadImageOrVideo(img: img)
            
        }) {}
    }
    
    
    // Share Card
    @IBAction func actionShare(_ sender: UIButton) {
        
        self.apiPostScoreCard()
    }

    
}


