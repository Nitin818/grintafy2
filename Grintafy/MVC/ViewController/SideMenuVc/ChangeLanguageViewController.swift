//
//  ChangeLanguageViewController.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 14/05/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

struct IsComingFrom {
    static let changeLanguageVC = 1
    static let nearByGameNotificationVC = 2
    static let changeAppMode = 3
    static let profilePostVC = 4
    static let profileVideosVC = 5
    static let discoverPopularVideos = 6
    static let newDiscoverVideos = 7
    static let featuredGoal = 8
    static let featuredSkill = 9
    static let successStories = 10
    static let challengeMainFeed = 11
    static let BiometricNotificationVC = 12
    static let clubVideoFeed = 13
}

class ChangeLanguageViewController: BaseViewController {
    
    var isComingFromVC:Int? = 1
    var nearbyGameValue:Bool? = false
    
    //MARK: - IBOutlets
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var vwHeader: UIView!

    
    @IBOutlet weak var btnDone: UIButton!
    
    //MARK: - Variable
    var arrDataSource = [String]()
    var ChangeLanguageDataSource : TableViewDataSource?
    var idxTapped:Int? = -1
    let disposeBag = DisposeBag()

    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         

        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnDone.rx.backgroundColor))
            .bind({ $0.tableSeparatorColor }, to: (tblView.rx.separatorColor))

            .disposed(by: self.disposeBag)

        }


    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
        getNoNearByPush()
        
    }

    
    func setupVw() {
        arrDataSource = isComingFromVC == IsComingFrom.changeLanguageVC ? ["English" , "عربي","Spanish"] : (isComingFromVC == IsComingFrom.changeAppMode ? L102Language.isRTL ? ["الوضع النهاري","الوضع الداكن"] : ["Light mode".localized , "Dark mode".localized] : ["receive_nearby_game_notifications".localized])
        lblTitle.text = isComingFromVC == IsComingFrom.changeLanguageVC ?  "change_language".localized : (isComingFromVC == IsComingFrom.changeAppMode ? "change_app_mode".localized : "change_nearby_game_notifications".localized)
   
        btnDone.isHidden = isComingFromVC == IsComingFrom.changeLanguageVC || isComingFromVC == IsComingFrom.changeAppMode ? false : true
        
        configureChangeLanguageTableView()
    }
    
    func changeLanguageWithoutApi (language : String?) {
        
        if language == "EN" {

            L102Language.setAppleLAnguageTo(lang: "en")
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight

        } else if language == "ES"{

            L102Language.setAppleLAnguageTo(lang: "es")
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            UINavigationBar.appearance().semanticContentAttribute = .forceLeftToRight

        }else{

            L102Language.setAppleLAnguageTo(lang: "ar")
            UIView.appearance().semanticContentAttribute = .forceRightToLeft
            UINavigationBar.appearance().semanticContentAttribute = .forceRightToLeft
        }
        
        self.reloadApp()
    }
    
    
    func getNoNearByPush() {
        
        APIManager.shared.request(with: GameEndPoint.getNoNearbyPush, completion: { [weak self](response) in
            switch response{
                
            case .success(let responseValue):
                self?.nearbyGameValue = (responseValue as? NoNearByPush)?.noNearByPush
                self?.nearbyGameValue =  self?.nearbyGameValue ?? false ? false : true
                self?.setupVw()
            case .failure(let err):
                 Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^err.0 , type: .info)
            }
            }, loader: false)
    }
    
    @objc override func reloadApp() {
        redDotNotif = nil
        redDotFeeds = nil
        //TO DO Phase 3
          if let vc = self.navigationController?.viewControllers[0] as? LMRootViewController {
              
              NotificationCenter.default.removeObserver(vc)
              NotificationCenter.default.removeObserver(vc.leftVc as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC as Any)
              
              for index in  0...4 {
                  NotificationCenter.default.removeObserver(vc.leftVc?.homeTabVC?.viewControllers?[index] as Any)
              }
              
              if  let bookVc = vc.leftVc?.homeTabVC?.viewControllers?[1] as? BookingViewController {
                  NotificationCenter.default.removeObserver(bookVc.segmentedViewController)
              }
              
              if  let MyGameVc = vc.leftVc?.homeTabVC?.viewControllers?[3] as? BookingViewController {
                  NotificationCenter.default.removeObserver(MyGameVc.segmentedViewController)
              }
              
              NotificationCenter.default.removeObserver(vc.leftVc?.settingVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.profileVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.promotionVC as Any)
              NotificationCenter.default.removeObserver(vc.leftVc?.LikedFiledVC as Any)
              
              vc.leftVc?.homeTabVC?.setViewControllers([], animated:false)
              
              vc.leftVc = nil
              vc.leftVc?.homeTabVC = nil
              vc.leftVc?.settingVC = nil
              vc.leftVc?.profileVC = nil
              vc.leftVc?.promotionVC = nil
              vc.leftVc?.paymentHistory = nil
              vc.leftVc?.LikedFiledVC = nil
              vc.leftVc?.eliteVC = nil
              vc.leftVc?.displayModeVC = nil
              vc.contentViewController = nil
              
          }
          
          self.navigationController?.popToRootViewController(animated: false)
          let rootviewcontroller: UIWindow = ((UIApplication.shared.delegate?.window)!)!
          
          rootviewcontroller.rootViewController = StoryboardScene.Home.initialScene.instantiate()
          
        
        
          let mainwindow = (UIApplication.shared.delegate?.window!)!
          mainwindow.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //UIColor(hue: 0.6477, saturation: 0.6314, brightness: 0.6077, alpha: 0.8)
          
          mainwindow.makeKeyAndVisible()
          
          UIView.transition(with: mainwindow, duration: 0.2, options: .transitionCrossDissolve, animations: { () -> Void in
          }) { (finished) -> Void in
          }
          
          self.tabBarController?.tabBar.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:0.95) : #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.95)
          
          if #available(iOS 13.0, *) {
              let tag = 3848245
              
              let keyWindow = UIApplication.shared.connectedScenes
                  .map({$0 as? UIWindowScene})
                  .compactMap({$0})
                  .first?.windows.first
              
                keyWindow?.backgroundColor = UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
            
              if let statusBar = keyWindow?.viewWithTag(tag) {
                  statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
              } else {
                  let height = keyWindow?.windowScene?.statusBarManager?.statusBarFrame ?? .zero
                  let statusBarView = UIView(frame: height)
                  statusBarView.tag = tag
                  statusBarView.layer.zPosition = 999999
                  statusBarView.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
                  keyWindow?.addSubview(statusBarView)
                  
              }
              
          }else{
              UIApplication.shared.statusBarStyle = .lightContent
              let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
              statusBar.backgroundColor = AppMode.isDarkMode ? UIColor.init(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : UIColor.init(red: 0.1686, green: 0.1686, blue: 0.1686, alpha: 1)
          }
          
      }
    
    @IBAction func btnDoneIsPressed(_ sender: Any) {

        if self.idxTapped != -1{
            if self.isComingFromVC == IsComingFrom.changeLanguageVC {
                UserDefaults.standard.setValue(true, forKey: "setCenterTabButton")
                UserDefaults.standard.setValue(true, forKey: "checkMiddleTab")
                UserDefaults.standard.setValue(true, forKey: "checkChildTab")
                UserDefaults.standard.removeObject(forKey: "SelectedTabBarIndexx")
                UserDefaults.standard.removeObject(forKey:  "SelectedMenuuOption")
                UserDefaults.standard.removeObject(forKey:  "checkIndexx")
                UserDefaults.standard.removeObject(forKey: "SelectedSubMenu")
                UserDefaults.standard.setValue(true, forKey: "checkFirstMenuProfileTab")
                UserDefaults.standard.removeObject(forKey: "SelectedForYouAll")
                UserDefaults.standard.removeObject(forKey: "selectedUpcoming")
                UserDefaults.standard.removeObject(forKey: "selectedChallengeUpcoming")
                
                UserDefaults.standard.synchronize()
                self.idxTapped == 0 ? (Utility.shared.guestLogin() ? self.changeLanguageWithoutApi(language: "EN") : self.apiLanguageChange(language: "EN")) : self.idxTapped == 1 ? ((Utility.shared.guestLogin() ? self.changeLanguageWithoutApi(language: "AR") :  self.apiLanguageChange(language: "AR"))) : (Utility.shared.guestLogin() ? self.changeLanguageWithoutApi(language: "ES") : self.apiLanguageChange(language: "ES"))
                
                
                
            }else if self.isComingFromVC == IsComingFrom.changeAppMode {
                self.idxTapped == 0 ? self.changeAppMode(mode: "light") : self.changeAppMode(mode: "dark")
            }
            UserDefaults.standard.set(false, forKey: "isGLiveEnabled")

        } else {
            self.popVC()
        }

    }
    
}

extension ChangeLanguageViewController {
    //MARK: - configureChangeLanguageTableView
    
    func configureChangeLanguageTableView () {
        
        ChangeLanguageDataSource = TableViewDataSource.init(items: arrDataSource , tableView: tblView, cellIdentifier: CellIdentifiers.ChangeLanguageTableCell.rawValue, configureCellBlock: {(cell, item, indexpath) in
            
            let cell = cell as? ChangeLanguageTableCell
            
            cell?.configurCell(title: self.arrDataSource[indexpath!.row], isComingFromVC: self.isComingFromVC, index: indexpath, idxTapped: self.idxTapped, nearByGameValue: self.nearbyGameValue)
            cell?.delegate = self
            themeService.rx
                .bind({ $0.cellBackgroundColor }, to: (cell?.rx.backgroundColor)!)
                .bind({ $0.cellLabelTitleColor }, to: (cell?.lblText.rx.textColor)!)
                .disposed(by: self.disposeBag)

        }, aRowSelectedListener: { (indexPath, cell) in
            if self.isComingFromVC == IsComingFrom.changeLanguageVC || self.isComingFromVC == IsComingFrom.changeAppMode {
                self.idxTapped = indexPath.row
                self.tblView.reloadData()
            }
            
        }, willDisplayCell: { (indexPath,cell,item) in
            
        }, viewforHeaderInSection: { (int) -> UIView? in
            return nil
        })
        
        tblView.delegate = ChangeLanguageDataSource
        tblView.dataSource = ChangeLanguageDataSource
    }
    
    
}

extension ChangeLanguageViewController {
    
    func apiNoNearByPush(value: Bool) {
        let endPoint = GameEndPoint.postNoNearbyPush(noNearbyPush: value)
        APIManager.shared.request(with: endPoint, completion: { [weak self] (response) in
            switch response {
            case .success(_):
                self?.nearbyGameValue = !(^self?.nearbyGameValue)
                self?.tblView.reloadData()
                self?.popVC()
                
            case .failure(let msg, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /msg, type: .info)
            }
            }, loader: true)
    }
}

extension ChangeLanguageViewController: ChangeLanguageTableCellDelegate {
    
    func btnTogglePressed() {
        self.apiNoNearByPush(value: (/self.nearbyGameValue))
    }

    
}
