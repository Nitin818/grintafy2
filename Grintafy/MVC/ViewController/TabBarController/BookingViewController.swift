//
//  BookingViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import EZSwiftExtensions

class BookingViewController : BaseTabViewController  , MyBookingResultsViewControllerDelegate ,  UpComingBookingViewControllerDelegate , fieldRatingViewControllerDelegate {
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet var btnCollectionMyBooking: [UIButton]?
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var vwBg: UIView!

    //MARK: -Properties
    
    var segmentedViewController = SJSegmentedViewController()
    
    var selectedSegment  : SJSegmentTab?
    var upcomingResultVC : MyBookingResultsViewController?
    var pastResultVC     : MyBookingResultsViewController?
    
    var isShowLoader = true

    override func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwBg.rx.backgroundColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblAnyQuery.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblConnectWithUs.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblCanReach.rx.textColor))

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
        apiMyBookings()
    }
    
    //MARK: - intialSetUp()
    
    func intialSetUp() {
    
        
        
        setUpPagination()
        
        self.viewSlider.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight
        
        self.viewSlider.alpha = 0
        
        btnCollectionMyBooking?.forEach { (button) in
            
            if L102Language.isRTL && button.tag == 1 {
                button.setTitleColor(.white, for: .normal)
            } else if !L102Language.isRTL && button.tag == 0 {
                button.setTitleColor(.white, for: .normal)
            }
        }
        
        if L102Language.isRTL {
            
            segmentedViewController.delegate?.didMoveToPage!(upcomingResultVC!, segment: segmentedViewController.segments[1], index: 0)
//            segmentedViewController.setSelectedSegmentAtArabic(1 , animated: true) //todo sj
//            self.moveSegment((btnCollectionMyBooking?[0])!)
//            guard let sender = btnCollectionMyBooking[0] else {}
            
           // btnCollectionMyBooking![0].setTitleColor(.lightGray, for: .normal)
            //btnCollectionMyBooking![1].setTitleColor(.white, for: .normal)

            
        } else {
        
            segmentedViewController.delegate?.didMoveToPage!(upcomingResultVC!, segment: segmentedViewController.segments[0], index: 0)
//            segmentedViewController.setSelectedSegmentAtArabic(0 , animated: true)//todo sj
//            self.moveSegment((btnCollectionMyBooking?[0])!)
          //  btnCollectionMyBooking![1].setTitleColor(.white, for: .normal)
        //    btnCollectionMyBooking![0].setTitleColor(.lightGray, for: .normal)
        }
        
        ez.runThisAfterDelay(seconds: 0.1) {
            self.moveSegment((self.btnCollectionMyBooking?[0])!)
        }
        
        
        segmentedViewController.segmentedScrollView.layoutIfNeeded()
        
        automaticallyAdjustsScrollViewInsets = false
        
        NotificationCenter.default.addObserver(self, selector: #selector(notificationReceived), name: .refreshMyBookingScreen, object: nil)
        
        
    }
    
    //MARK: - Setup SJSegmentedScrollView
    
    func setUpPagination () {
        
        upcomingResultVC = StoryboardScene.MyBooking.myBookingResultsViewController.instantiate()
        upcomingResultVC?.delegate = self
        
        pastResultVC     = StoryboardScene.MyBooking.myBookingResultsViewController.instantiate()
        pastResultVC?.delegate = self
        pastResultVC?.isPastBooking = true
        
        guard let upcomingVC = upcomingResultVC , let pastVC = pastResultVC  else {return}
        
        segmentedViewController.segmentControllers = [upcomingVC , pastVC]
        
        segmentedViewController.segmentViewHeight = 0.0
        segmentedViewController.segmentShadow = SJShadow.init(offset: CGSize.init(width: 0, height: 0), color: .clear, radius: 0.0, opacity: 0.0)
        segmentedViewController.delegate = self
        
        containerView.addSubview(segmentedViewController.view)
        segmentedViewController.view.frame = containerView.bounds
        
        segmentedViewController.view.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        segmentedViewController.segmentedScrollView.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
    }
    
    
    //MARK: - Select Segment Title Action
    func moveSegment(_ sender: UIButton) {
        
        btnCollectionMyBooking?[sender.tag].setTitleColor(.white, for: .normal)
        var count = 0
        
        btnCollectionMyBooking?.forEach { (button) in
            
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
    func apiMyBookings() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: MyBookingsEndPoint.myBookings(offset: String(format:"%i", dateOffset)), completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? MyBookingsModel else {return}
                guard let model = responses.data else {return}
                
                self?.isShowLoader = false

                
                guard let upcomingList = model.upcoming , let pastList = model.past else {return}
                
                // Setting upcoming List data
                
                if (upcomingList.count == 0) {
                    
                    self?.upcomingResultVC?.setupEmptySearchHeader()
                    
                } else {
                    
                    self?.upcomingResultVC?.tblViewMyBooking.isHidden = false
                    
                    if let arr = self?.upcomingResultVC {
                        
                        self?.setupDataInChilds(vc : arr, array : upcomingList)
                    }
                }
                self?.upcomingResultVC?.tblViewMyBooking.endHeaderRefreshing()
                
                // Setting past List data
                
                if (pastList.count == 0) {
                    self?.pastResultVC?.setupEmptySearchHeader()
                    
                } else {
                    self?.pastResultVC?.isPastBooking = true
                    
                    if let arr = self?.pastResultVC {
                        
                        self?.setupDataInChilds(vc : arr, array : pastList)
                    }
                }
                
                self?.pastResultVC?.tblViewMyBooking.endHeaderRefreshing()
               
                self?.btnCollectionMyBooking?[0].setTitle( "string.upcoming".localized + " " + (upcomingList.count == 0 ? "0" : upcomingList.count.toString), for: .normal)
                self?.btnCollectionMyBooking?[1].setTitle("string.past".localized + " " + (pastList.count == 0 ? "0" : pastList.count.toString), for: .normal)

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: /str, type: .info)
            }
            
        }, loader: isShowLoader)
    }
    
    //MARK:- SET UP data In Child VC
    func setupDataInChilds(vc : MyBookingResultsViewController? , array : [MyBookingsList]) {
        
        vc?.myBookingDataSource?.items = []
        vc?.tblViewMyBooking.isHidden = false
        vc?.viewBackgroundPlaceHolder.isHidden = true
        
        vc?.viewHeaderTblBooking.frame.size.height = 0.0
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
        self.apiMyBookings()
    }
    

    @IBAction func actionMyBookingCalender(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let vc = StoryboardScene.MyBooking.myBookingCalenderViewController.instantiate()
        pushVC(vc)
    }
    
//    func refreshMyBookingList () {
//        self.apiMyBookings()
//    }
    
    //MARK: - fieldRatingViewControllerDelegate
    func UpdateBookingModel() {
        self.apiMyBookings()
    }
    
    //MARK: -  UpComingBookingViewControllerDelegate
    func updatedBookingFieldData() {
        self.apiMyBookings()
    }
    
    //MARK: - Function Notification Recieved from Order Summary to refresh Screen Data
    @objc func notificationReceived(_ notification: Notification) {
        apiMyBookings()
    }
}


//MARK:-  SJSegmented ViewController Delegate

extension BookingViewController: SJSegmentedViewControllerDelegate {
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        self.moveSegment((btnCollectionMyBooking?[index])!)
    }
}

extension BookingViewController {
    
    //MARK:- Button Action
    
    //MARK: - Btn Action of PlaceHolderView
    @IBAction func actionChat(_ sender: UIButton) {
        showChatVC()        
    }
    
    
    @IBAction func actionMyBookings(_ sender: UIButton) {
        
        segmentedViewController.setSelectedSegmentAt(L102Language.isRTL ? segmentedViewController.segments.count - 1 - sender.tag : sender.tag , animated: true)
    }
}
