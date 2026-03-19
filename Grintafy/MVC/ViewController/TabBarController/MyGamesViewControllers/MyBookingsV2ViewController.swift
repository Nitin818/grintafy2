//
//  MyBookingsV2ViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 11/04/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import CoreMedia
import EZSwiftExtensions

class MyBookingsV2ViewController: MyGamesNewViewController {

    @IBOutlet weak var viewMainPlaceholder: UIView!
    var myBookingData:MyBookingsData?
    
    override func setUpTheme() {
        super.setUpTheme()
        
        imgVwUpcomingDiscvoer.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_no_bookings") : #imageLiteral(resourceName: "ic_no_bookings")

    }
    
    override func viewDidLoad() {

        setUpTheme()

        configureCollectionViewForUpcoming()
        configureCollectionViewForPast()
        
        viewCreatedPlaceHolder?.isHidden = true
        viewUpcomingPlaceHolder?.isHidden = true
        
        viiewPast?.isHidden = false
        
        scrollViewMyGames?.isHidden = true
       
        if !Utility.shared.guestLogin() {
            self.apiMyBookings()
        }

        subViewDownloadGames.isHidden = true
        btnGliveButton?.isHidden = true

        tableViewHeaderRefresh(scrollViewMyGames)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        
    }
    
    override func refreshOnTabTapped() {
        if Utility.shared.guestLogin() {
            setupUIForGuest()
            
        } else {
            refreshAndReorder()
        }
    }
    
    @IBAction func didTapDiscoverFields(_ sender: UIButton) {
        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()

        if UserSingleton.shared.isWorkOutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else if UserSingleton.shared.isWorkOutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
      
        vc.isWorkoutEnabled = UserSingleton.shared.isWorkOutEnabled
        ez.topMostVC?.pushVC(vc)
        
    }
    
    override func refreshAndReorder() {
        
        self.apiMyBookings()
        scrollViewMyGames?.setContentOffset(.zero, animated: true)
        if L102Language.isRTL {
            let offsetX1: CGFloat = (^collectionViewCreated?.contentSize.width - ^collectionViewCreated?.frame.size.width)
            //offsetX1 = offsetX1 < 0 ? abs(offsetX1) : offsetX1
            collectionViewCreated?.setContentOffset(CGPoint.init(x: offsetX1, y: 0), animated: true)
            
            let offsetX2: CGFloat = (^collectionViewUpcoming?.contentSize.width - ^collectionViewUpcoming?.frame.size.width)
            //offsetX2 = offsetX2 < 0 ? abs(offsetX2) : offsetX2
            collectionViewUpcoming?.setContentOffset(CGPoint.init(x: offsetX2, y: 0), animated: true)
            
            let offsetX3: CGFloat = (^collectionViewPast?.contentSize.width - ^collectionViewPast?.frame.size.width)
            //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
            collectionViewPast?.setContentOffset(CGPoint.init(x: offsetX3, y: 0), animated: true)
            
            btnViewAllCreated.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllPlayed.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnViewAllUpcoming.transform = CGAffineTransform(scaleX: -1, y: 1)

        } else {
            collectionViewCreated?.setContentOffset(.zero, animated: true)
            collectionViewUpcoming?.setContentOffset(.zero, animated: true)
            collectionViewPast?.setContentOffset(.zero, animated: true)
            
            btnViewAllCreated.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllPlayed.transform = CGAffineTransform(scaleX: 1, y: 1)
            btnViewAllUpcoming.transform = CGAffineTransform(scaleX: 1, y: 1)

        }
        
    }
  
    
    override func configureCollectionViewForUpcoming () {
        
        collectionViewUpcoming?.registerNibs(nibNames: [.myBookingCollectionViewCell])

        collectioDataSourceUpcoming = CollectionViewDataSource(items: nil, collectionView: collectionViewUpcoming, cellIdentifier: CellIdentifiers.myBookingCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 216, cellWidth: UIScreen.main.bounds.width - 58, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? MyBookingCollectionViewCell , let item  = item as? MyBookingsList else {return}
            
            cell.configureCell(isPastBooking: false, item: item)
            cell.delegate = self
           
            
        }, aRowSelectedListener: { [weak self] (indexPath, item) in
            
            if let model = self?.collectioDataSourceUpcoming?.items?[indexPath.row] as? MyBookingsList {
                
                if model.isApproved == false  {
                    
                    Alerts.shared.showConfirmationAlertWithActionBlock(title: "alertCancelBooking".localized, message: "", actionTitleYes: L102Language.isRTL ? "نعم" : "Yes".localized, actionTitleNo: L102Language.isRTL ? "لا" : "No".localized, viewController: self!, actionYes: {
                        
                            self?.apiCancelBooking(model: model, indexPath: indexPath)
                        
                    }, actionNo: {
                    
                    })

                    
                }else{
                    
                    let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
                    vc.bookingData = self?.collectioDataSourceUpcoming?.items?[indexPath.row] as? MyBookingsList
                    vc.isPast = false
                    vc.delegate = self
                    self?.pushVC(vc)
                    
                }
            }
    
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewUpcoming?.delegate   = collectioDataSourceUpcoming
        collectionViewUpcoming?.dataSource = collectioDataSourceUpcoming
    }
    
    override func configureCollectionViewForPast () {
        
        collectionViewPast?.registerNibs(nibNames: [.myBookingCollectionViewCell])
        
        collectioDataSourcePast = CollectionViewDataSource(items: nil, collectionView: collectionViewPast, cellIdentifier: CellIdentifiers.myBookingCollectionViewCell.rawValue, headerIdentifier: "", cellHeight: 216, cellWidth: UIScreen.main.bounds.width - 58, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? MyBookingCollectionViewCell , let item  = item as? MyBookingsList else {return}
            
            cell.configureCell(isPastBooking: true, item: item)
            cell.delegate = self

        }, aRowSelectedListener: { [weak self] (indexPath, item) in
          
            let vc = StoryboardScene.MyBooking.upComingBookingViewController.instantiate()
            vc.bookingData = self?.collectioDataSourcePast?.items?[indexPath.row] as? MyBookingsList
            vc.isPast = true
            vc.delegate = self
            self?.pushVC(vc)
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionViewPast?.delegate   = collectioDataSourcePast
        collectionViewPast?.dataSource = collectioDataSourcePast
    }
    
    //MARK: - Api's Cancel Booking in case of payOnSite before request approved
    func apiCancelBooking (model: MyBookingsList? , indexPath : IndexPath?) {
        
        guard let index = indexPath?.row else {return}
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)
        
        APIManager.shared.request(with: MyBookingsEndPoint.cancelBooking(bookingId: model?._id, isRefund: "false", date: model?.date, offset: String(format:"%i", dateOffset) ), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                self?.collectioDataSourceUpcoming?.items?.remove(at: index)
                self?.collectionViewUpcoming?.reloadData()
                
                self?.setupViewAllButton()
                
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK:- API My Bookings
    func apiMyBookings() {
        
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: MyBookingsEndPoint.myBookings(offset: String(format:"%i", dateOffset)), completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                guard let responses = responseValue  as? MyBookingsModel else {return}
                guard let model = responses.data else {return}
                
                self?.myBookingData = model
                
                guard let upcomingList = model.upcoming , let pastList = model.past else {return}
                                
                if (upcomingList.count == 0) {
                    
                    self?.viewUpcomingPlaceHolder?.isHidden = false
                    
                } else {
                  
                    self?.collectioDataSourceUpcoming?.items = upcomingList
                    self?.collectionViewUpcoming?.reloadData()
                    self?.viewUpComing?.isHidden = false
                    self?.viewUpcomingPlaceHolder?.isHidden = true
                }
                                
                if (pastList.count == 0) {
                    
                    self?.viiewPast?.isHidden = true
                    
                } else {
                   
                    self?.collectioDataSourcePast?.items = pastList
                    self?.collectionViewPast?.reloadData()
                    self?.viiewPast?.isHidden = false
                }
                self?.setupViewAllButton()

                
                
                self?.scrollViewMyGames?.endHeaderRefreshing()
                
                // unhide ScrollView
                self?.scrollViewMyGames?.isHidden = false
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.01 , execute: {
                    self?.rearrangeScreentoRTL()
                })
            

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
            
        }, loader: false)
    }
    
   override func setupViewAllButton() {
        
        btnUpcomingViewAll?.isHidden = true//(/self.myBookingData?.upcoming?.count == 0) || (self.myBookingData?.upcoming == nil)
        
       btnPastViewAll?.isHidden = true//(/self.myBookingData?.past?.count == 0) || (self.myBookingData?.past == nil)
       lblUpcoming.isHidden = (^self.collectioDataSourceUpcoming?.items?.count == 0)
        
       var pastList = self.collectioDataSourcePast?.items ?? []
       var upcomingList = self.collectioDataSourceUpcoming?.items ?? []
              
       self.viewMainPlaceholder.isHidden = !(pastList.count == 0 && upcomingList.count == 0)
       
       self.viewUpcomingPlaceHolder?.isHidden = !(pastList.count != 0 && upcomingList.count == 0)
      
       if (pastList.count == 0 && upcomingList.count == 0){
           NotificationCenter.default.post(name: NSNotification.Name(rawValue: "RELOAD_MY_ACTIVITIES_STATUS"), object: nil)
       }
    }
    
    func openFieldRatingVc (isFromMyBooking : Bool? ,model : MyBookingsList?) {
    
        let vc = StoryboardScene.MyGames.fieldRatingViewController.instantiate()
        vc.isFromMyBooking = true
        vc.delegate = self
        vc.bookingModel = model
        
        pushVC(vc)
    }
}

extension MyBookingsV2ViewController:UpComingBookingViewControllerDelegate,fieldRatingViewControllerDelegate,myBookingTableViewCellDelegate{
    
    
    func openRatingFieldVc(model: MyBookingsList?) {
        
        self.openFieldRatingVc(isFromMyBooking: true, model: model)
        
    }
    
    func UpdateBookingModel(model: MyBookingsList?) {
        
        if (self.collectioDataSourcePast?.items?.firstIndex(where: {($0 as? MyBookingsList)?._id == model?._id})) != nil{
            
            self.collectioDataSourcePast?.items?.forEach({ item in
                
                if (^(item as? MyBookingsList)?.fieldId == ^model?._id){
                    
                    (item as? MyBookingsList)?.rating = model?.rating
                  
                }
                
            })
            
            self.collectionViewPast?.reloadData()
            
            
        }
        
    }
    
    func UpdateBookingModel() {
//        self.apiMyBookings()
    }
    
    func updatedBookingFieldData() {
        
//        self.apiMyBookings()
        
    }
    
    func updatedBookingFieldData(model: MyBookingsList?) {
        
        if let index = self.collectioDataSourceUpcoming?.items?.firstIndex(where: {($0 as? MyBookingsList)?._id == model?._id}){
            
            self.collectioDataSourceUpcoming?.items?[index] = model
            self.collectionViewUpcoming?.reloadItems(at: [IndexPath.init(item: index, section: 0)])
            
        }
        
    }
    
    func cancelBooking(model: MyBookingsList?) {
        
        if let index = self.collectioDataSourceUpcoming?.items?.firstIndex(where: {($0 as? MyBookingsList)?._id == model?._id}){
            
            self.collectioDataSourceUpcoming?.items?.remove(at: index)
            self.collectionViewUpcoming?.reloadData()
            self.setupViewAllButton()
            
        }
        
    }
    
}
