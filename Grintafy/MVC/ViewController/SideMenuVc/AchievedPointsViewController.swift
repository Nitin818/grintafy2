//
//  AchievedPointsViewController.swift
//  Grintafy
//
//  Created by admin on 01/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//  Sonu

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

class AchievedPointsViewController: BaseTabViewController, AchivedPointsResultVCDelegate ,  UpComingBookingViewControllerDelegate , fieldRatingViewControllerDelegate {
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet var btnCollectionPoints: [UIButton]?
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var vwBg: UIView!
    @IBOutlet weak var lblPageTitle: UILabel!

    //MARK: -Properties
    
    var isAllApiHit = false
    var isEarnedApiHit = false
    var isUsedApiHit = false
    var pageNo: Int = 1
    var segmentedViewController = SJSegmentedViewController()
    var selectedSegment : SJSegmentTab?
    var allPointsVC : AchivedPointsResultVC?
    var earnedPointsVC : AchivedPointsResultVC?
    var usedPointsVC : AchivedPointsResultVC?
    var playerId:String?
    var isShowLoader = true

    override func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwBg.rx.backgroundColor))

            .disposed(by: self.disposeBag)


    }

    
    //MARK: -Life Cycle Function
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        self.intialSetUp()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        apiGetAchievedPoints()
    }
    
    //MARK: - intialSetUp()
    
    func intialSetUp() {
    
        setUpPagination()
        
        self.viewSlider.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        
        self.viewSlider.alpha = 0
        
        btnCollectionPoints?.forEach { (button) in
            
            if L102Language.isRTL && button.tag == 2 {
                button.setTitleColor(.white, for: .normal)
            } else if !L102Language.isRTL && button.tag == 0 {
                button.setTitleColor(.white, for: .normal)
            }
        }
        
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(allPointsVC!, segment: segmentedViewController.segments[2], index: 0)
            
            //todo sj
            //segmentedViewController.setSelectedSegmentAtArabic(2 , animated: true)

        } else {
        
            segmentedViewController.delegate?.didMoveToPage!(allPointsVC!, segment: segmentedViewController.segments[0], index: 0)
            //todo sj
//            segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)

        }
        
        ez.runThisAfterDelay(seconds: 0.1) {
            self.moveSegment((self.btnCollectionPoints?[0])!)
        }
        
        
        segmentedViewController.segmentedScrollView.layoutIfNeeded()
        
        automaticallyAdjustsScrollViewInsets = false
        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .refreshMyBookingScreen, object: nil)
        
        
    }
    
    //MARK: - Setup SJSegmentedScrollView
    
    func setUpPagination () {
        
        allPointsVC = StoryboardScene.SideMenu.achivedPointsResultVC.instantiate()
        allPointsVC?.delegate = self
        allPointsVC?.pointType = .All
        
        earnedPointsVC = StoryboardScene.SideMenu.achivedPointsResultVC.instantiate()
        earnedPointsVC?.delegate = self
        earnedPointsVC?.pointType = .Earned
        
        usedPointsVC = StoryboardScene.SideMenu.achivedPointsResultVC.instantiate()
        usedPointsVC?.delegate = self
        usedPointsVC?.pointType = .Used
        
        
        guard let allVC = allPointsVC , let earnedVC = earnedPointsVC , let usedVC = usedPointsVC  else {return}
        
        segmentedViewController.segmentControllers = [allVC , earnedVC , usedVC]
        
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        segmentedViewController.delegate = self
        
        containerView.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = containerView.bounds
        
    }
    
    
    //MARK: - Select Segment Title Action
    func moveSegment(_ sender: UIButton) {
        
        btnCollectionPoints?[sender.tag].setTitleColor(.white, for: .normal)
        var count = 0
        
        btnCollectionPoints?.forEach { (button) in
            
            if count != sender.tag {
                button.setTitleColor(.lightGray, for: .normal)
            } else {
                button.setTitleColor(.white, for: .normal)

            }
            count += 1
        }
        scrollViewAnimate(sender)
    }
    
    //MARK: - Scroll selected segment View
    func scrollViewAnimate(_ sender : UIButton) {
        
        if sender.tag == 0 {
            self.allPointsVC?.listFetchedOnce = false
            self.allPointsVC?.pointType = .All
            if !self.isAllApiHit {
                self.allPointsVC?.updatedListOneTime()
                self.isAllApiHit = true
            }
        } else if sender.tag == 1 {
            self.earnedPointsVC?.listFetchedOnce = false
            self.earnedPointsVC?.pointType = .Earned
            if !self.isEarnedApiHit {
                self.earnedPointsVC?.updatedListOneTime()
                self.isEarnedApiHit = true
            }
        } else if sender.tag == 2 {
            self.usedPointsVC?.listFetchedOnce = false
            self.usedPointsVC?.pointType = .Used
            if !self.isUsedApiHit {
                self.usedPointsVC?.updatedListOneTime()
                self.isUsedApiHit = true
            }
        }
        
        
        UIView.animate(withDuration: 0.25) {
            
            if let frame = self.viewSlider?.frame {
                
                var barFrame = frame
                barFrame.origin.x = sender.frame.origin.x
                barFrame.size.width = sender.frame.size.width
                self.viewSlider?.frame = barFrame
            }
        }
        
        self.viewSlider.alpha = 1
        
        self.view.layoutIfNeeded()

    }
    
    //MARK:- API My Bookings
    func apiGetAchievedPoints() {
        
        debugPrint("player id",playerId)
        
        APIManager.shared.request(with: LoginEndpoint.getAchievedPoints(pageNo: pageNo, playerId: playerId), completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue as? AchievedPointsModel else {return}
                guard let model = responses.data else {return}
                
                self?.lblPageTitle.text = "\(^model.points) " + "points".localized
                
                self?.isShowLoader = false

  
                self?.btnCollectionPoints?[0].setTitle( "All".localized, for: .normal)
                self?.btnCollectionPoints?[1].setTitle("Earned".localized, for: .normal)
                self?.btnCollectionPoints?[2].setTitle("Used".localized, for: .normal)

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
            
        }, loader: isShowLoader)
    }
    
    //MARK:- SET UP data In Child VC
    func setupDataInChilds(vc : AchivedPointsResultVC? , array : [PointAchievements]) {
        
        vc?.myBookingDataSource?.items = []
        vc?.tblViewMyBooking.isHidden = false
        vc?.viewBackgroundPlaceHolder.isHidden = true
        
        vc?.myBookingDataSource?.items = array
        vc?.arrMyBookings = array
        vc?.tblViewMyBooking.reloadData()
    }
    
    
    //MARK: - MyBookingResultsViewControllerDelegate
    func openMyBookingDetail (modelData : MyBookingsList? , isPast : Bool) {
    
        let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
        vc.bookingData = modelData
        vc.isPast = isPast
        vc.delegate = self
        self.pushVC(vc)
    }
    
    
    func openFieldRatingVc (isFromMyBooking : Bool? ,model : MyBookingsList?) {
    
        let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
        vc.isFromMyBooking = true
        vc.delegate = self
        vc.bookingModel = model
        
        pushVC(vc)
    }
    
    func updateBookingListModel() {
        self.apiGetAchievedPoints()
    }
    

    @IBAction func actionMyBookingCalender(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.MyBooking.myBookingCalenderViewController.instantiate()
        pushVC(vc)
    }
 
    
    //MARK: - fieldRatingViewControllerDelegate
    func UpdateBookingModel() {
        self.apiGetAchievedPoints()
    }
    
    //MARK: -  UpComingBookingViewControllerDelegate
    func updatedBookingFieldData() {
        self.apiGetAchievedPoints()
    }
    
    //MARK: - Function Notification Recieved from Order Summary to refresh Screen Data
    @objc func notificationReceived(_ notification: Notification) {
        apiGetAchievedPoints()
    }
}


//MARK:-  SJSegmented ViewController Delegate

extension AchievedPointsViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        self.moveSegment((btnCollectionPoints?[index])!)
    }
}

extension AchievedPointsViewController {
    
    //MARK:- Button Action
    
    //MARK: - Btn Action of PlaceHolderView
    @IBAction func actionChat(_ sender: UIButton) {
        showChatVC()
    }
    
    
    @IBAction func actionMyBookings(_ sender: UIButton) {
        
        segmentedViewController.setSelectedSegmentAt(L102Language.isRTL ? segmentedViewController.segments.count - 1 - sender.tag : sender.tag , animated: true)
    }
}

