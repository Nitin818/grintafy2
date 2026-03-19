//
//  UpComingBookingViewController.swift
//  Grintafy
//
//  Created by NAVEEN on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//
import UIKit
import SDWebImage
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol UpComingBookingViewControllerDelegate {
    
    func updatedBookingFieldData()
    func updatedBookingFieldData(model:MyBookingsList?)
    func cancelBooking(model:MyBookingsList?)
}

extension UpComingBookingViewControllerDelegate{
 
    func updatedBookingFieldData(model:MyBookingsList?){}
    func cancelBooking(model:MyBookingsList?){}
}

class UpComingBookingViewController: BaseViewController  , myBookedGameViewControllerDelagte , bookingCancelViewControllerDelegate {
    
    //MARK: - IBOutlets
    @IBOutlet weak var lblBookingDate : UILabel!
    @IBOutlet weak var lblBookingTime : UILabel!
    @IBOutlet weak var lblBookingVenue: UILabel!
    @IBOutlet weak var lblGameStatus  : UILabel!
    
    @IBOutlet weak var tabelViewUpcomingBooking: UITableView!
    @IBOutlet weak var imageViewField: UIImageView!
    @IBOutlet weak var lblTopBarTitle: UILabel!
    @IBOutlet weak var vwHeader: UIView!

    //MARK: - Property
    var tableDataSource :  TableViewDataSource?
    var bookingData     : MyBookingsList?
    var gameId: String?
    var isPast = false
    
    var delegate : UpComingBookingViewControllerDelegate?
    
    var isAlreadyLinkedGame = false
    
    var arrCellTitle = [String]()
    let disposeBag = DisposeBag()

     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

            //            .bind({ $0.editProfileButtonTitleColor }, to: (lblAnyQuery.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblConnectWithUs.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblCanReach.rx.textColor))

            .disposed(by: self.disposeBag)


    }

    //MARK: - ViewController LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        setUpBookingData()
        configureTableView()

        // Do any additional setup after loading the view.
    }
    
    //MARK: - Custom Method
    func setUpBookingData() {
        
        
        lblBookingDate.text = bookingData?.date?.miliSecondToDateStringWithLocale(format:L102Language.isRTL ? "dd MMMM yyyy" : "dd MMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        
        lblBookingTime.text = ^bookingData?.time
        lblBookingVenue.text = bookingData?.fieldName
        
        if let value = bookingData?.isGame {
            lblGameStatus.text = value ? bookingData?.gameTitle : "Notselected".localized
        }
        
        if let imageUrl = bookingData?.fieldImage?.original {
            imageViewField?.loadImageWithUrl(with: URL(string: imageUrl) )
        }
        
        if isPast {
            
            lblTopBarTitle.text = "PastBooking".localized
        }
        
        if let value = bookingData?.isGame {
            
            isAlreadyLinkedGame = value
            var arr = Arrays.upComingTableCellTitle.get()
            arr.remove(at: 2) //MARK: - gameDetail
            arr.insert("Gamedetails".localized, at: 2)
            arrCellTitle = value ? arr : Arrays.upComingTableCellTitle.get() 
        }
        
        if L102Language.isRTL {
        
            lblBookingVenue.textAlignment = .right
            
        }else {
            lblBookingVenue.textAlignment = .left

        }
    }
    
    //MARK: - Configure TableView Cell
    func configureTableView() {
        
        tableDataSource = TableViewDataSource.init(items: isPast ? Arrays.pastBookingTableCellTitle.get() : arrCellTitle , tableView: tabelViewUpcomingBooking, cellIdentifier: CellIdentifiers.UpComingBookingTableCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            
            let cell = cell as? UpComingBookingTableCell
            
            guard let indexPath = indexpath else {return}
            
            cell?.configureUpComingBookingCell(indexPath: indexPath, item: item as? String)
            
            if L102Language.isRTL {
                cell?.btnMore.transform = CGAffineTransform(rotationAngle: -CGFloat.pi)
            }
            
        }, aRowSelectedListener: { (indexPath, cell) in
            
            
            switch indexPath.row{
            
            case 0:
                self.apiFieldDetail()
                
            case 1:
                let vc = StoryboardScene.MyBooking.paymentDetailsViewController.instantiate()
                vc.bookingData = self.bookingData
                self.pushVC(vc)

            case 2:
                
                if self.isAlreadyLinkedGame {
                    //UNCOmment when game ID is available
                    self.apiGetGameDetails(gameId:  self.bookingData?.gameId ?? self.gameId)
                
                } else {
                
                    let vc = StoryboardScene.MyBooking.myBookedGameViewController.instantiate()
                    vc.bookingData = self.bookingData
                    vc.delegate = self
                    self.pushVC(vc)
                }
                
            case 3:
                let vc = StoryboardScene.MyBooking.bookingCancelViewController.instantiate()
                vc.bookingData = self.bookingData
                vc.delegate = self
                self.pushVC(vc)
                
            default:
                break
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tabelViewUpcomingBooking.delegate   = tableDataSource
        tabelViewUpcomingBooking.dataSource = tableDataSource
    }
    
    //MARK: - Api's Field Detail
    func apiFieldDetail () {
        
        if let date = bookingData?.date  {
        
            let dates = ^self.convertArrayIntoJson(array: [date])
            
            APIManager.shared.request(with: BookAFieldEndPoint.getFieldDetails(groundId: bookingData?.fieldId , date: dates , bookingType: nil , frequency: nil , period: nil), completion: {[weak self] (response) in
                switch response {
                    
                case .success(let responseValue):
                    guard let response = responseValue  as? FieldDescriptionModal else {return}
                    
                    let vc = StoryboardScene.BookAField.fieldNewDetailViewController.instantiate()
                    vc.fieldDetailModel = response.data
                    vc.isHideBottomBtn = true
                    self?.pushVC(vc)
                    
                case.failure(let str, let msg):
                    Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                }
            }, loader: true)
        }
    }
    
    func apiAddGameToField (model : GamesListData?) {
    
        APIManager.shared.request(with: MyBookingsEndPoint.addGameToBooking(fieldId: bookingData?.fieldId, gameId: model?._id) , completion: { [weak self] (response) in
            guard let self = self else { return }
            
            switch response {
                
            case .success(_):
                self.bookingData?.isGame = true
                self.bookingData?.gameTitle = model?.title
                self.bookingData?.gameId = model?._id
                self.delegate?.updatedBookingFieldData(model: self.bookingData)
                
                self.delegate?.updatedBookingFieldData()
                self.isAlreadyLinkedGame = true
                self.gameId = model?._id
                self.popVC()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    
    //MARK: - APi's Get Detail Of A Game
     func apiGetGameDetails(gameId: String?) {
        
        //MARK: - Convert date into ******* Format
        let dateOffset = (NSTimeZone.local.secondsFromGMT() * 1000)

        APIManager.shared.request(with: GameEndPoint.getGameDetails(gameId: gameId, timeZone: String(format:"%i", dateOffset)) , completion: { (response) in
            switch response {
                
            case .success(let responseValue):
                guard let response = responseValue  as? GameDetailModel else {return}
                
               // let vc = StoryboardScene.MyGames.gameDetailViewController.instantiate()
             //   let vc =  R.storyboard.play.gameDetailPlayerViewController()!
               // vc.gameId = response.data?._id
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
//                vc.gameDetailModel = response
//                vc.gameSectionType = .Created
                vc.gameId = response.data?._id
                vc.isCreator = true
                self.pushVC(vc)
                
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    //MARK: -  updatedBookingFieldData
    
    func updatedBookingFieldData(createPickupModal : CreatePickupData?) {
        
        lblGameStatus.text = createPickupModal?.title
        //MARK: - gameDetail
        var arr = Arrays.upComingTableCellTitle.get()
        arr.remove(at: 2)
        arr.insert("Gamedetails".localized, at: 2)
        
        self.arrCellTitle = arr
        
        self.tableDataSource?.items = self.arrCellTitle
        self.tabelViewUpcomingBooking.reloadData()

        
        self.bookingData?.isGame = true
        self.bookingData?.gameTitle = createPickupModal?.title
        self.bookingData?.gameId = createPickupModal?._id
        self.delegate?.updatedBookingFieldData(model: self.bookingData)
        self.delegate?.updatedBookingFieldData()
    }
    
    //MARK: - myBookedGameViewControllerDelagte
    func addGameToBookedField(model : GamesListData?) {
    
        lblGameStatus.text = model?.title
        
        //MARK: - gameDetail
        var arr = Arrays.upComingTableCellTitle.get()
        arr.remove(at: 2)
        arr.insert("Gamedetails".localized, at: 2)
        
        self.arrCellTitle = arr
        
        self.tableDataSource?.items = self.arrCellTitle
        self.tabelViewUpcomingBooking.reloadData()
        
        self.apiAddGameToField(model : model)
    }
    
    //MARK: - Cancel Booking Delegate
    func bookingCanceled() {
        self.delegate?.updatedBookingFieldData()
    }
   
    func bookingCanceled(model: MyBookingsList?) {
        
        self.delegate?.cancelBooking(model: model)
        
    }
}
