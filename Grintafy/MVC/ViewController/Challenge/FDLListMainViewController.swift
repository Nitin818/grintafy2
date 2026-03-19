//
//  FDLTryoutsViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 18/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit

class FDLListMainViewController: DiscoverFieldsGamesViewController {
    
    var isOpenFDLTryout = false
    var isOpenFDLAcademies = false
    
    override func viewDidLoad() {
        
        btnBack?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)

        isTryoutEnabled = true//UserSingleton.shared.isTryoutEnabled
        
        setUpTheme()
        
        initialSetUp()
        
        self.automaticallyAdjustsScrollViewInsets = false
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        if (isOpenFDLTryout){
            
            currentVc = tryOutVc
            subViewLocationFilter.isHidden = false
            lblScreenTitle.isHidden = true
            
        }
        
        if (isOpenFDLAcademies){
            
            currentVc = academyVC
            subViewLocationFilter.isHidden = false
            lblScreenTitle.isHidden = true
            
        }
        
    }
    
    override func initialSetUp() {
                
        let lat = LocationManager.shared.latitude
        let lng = LocationManager.shared.longitude
        btnGLiveFilter?.isHidden = true//!GLiveConstants.isGliveEnabled
        
        if lat == 0.0 && lng == 0.0 {
            
            self.lblCityName.text = "Select location".localized
            
        } else {
            
            Utility.shared.calculateAddress(lat: lat, long: lng) { [weak self] (coordinates, address, _, _, _, _) in
                self?.lblCityName.text = address
                
                if (^self?.isOpenFDLTryout){
                    self?.tryOutVc.currentAddress = address

                    
                }
                
                if (^self?.isOpenFDLAcademies){
                    
                    self?.academyVC.currentAddress = address

                }

            }
        }
        
        lcConstraintsHeaderTop.constant = UIScreen.main.bounds.height >= 812 ? 24 : 0
        
        self.viewSlider?.isHidden = true
        
        if (isOpenFDLTryout){
            
            tryOutVc.isTryout = true//self.isTryout
            tryOutVc.isFromFDL = true
            self.setupPagination(childVC : self.tryOutVc , button : UIButton(), sender: self.btnTryout )
            subViewLocationFilter.isHidden = false
            lblScreenTitle.isHidden = true
        }
        
        if (isOpenFDLAcademies){
            
            self.academyVC.isDiscoverFields = true
            self.academyVC.isFromFDL  = true
            self.setupPagination(childVC : self.academyVC , button : UIButton(), sender: self.btnAcademies )
            subViewLocationFilter.isHidden = false
            lblScreenTitle.isHidden = true
            academyVC.fieldVC = self
            
            
        }
        
    }
    
    override func CheckInPlaceAndCoordinateSelected(address: String, coordinates: CLLocationCoordinate2D,countryCode:String?) {
        
        if (isOpenFDLTryout){
            self.tryOutVc.placeChanegd(lat: coordinates.latitude, lng: coordinates.longitude, address: self.lblCityName.text, isInFront: (^self.selectedIndex == 0))

        }
        
        if (isOpenFDLAcademies){
            
            self.academyVC.placeChanegd(lat: coordinates.latitude, lng: coordinates.longitude, address: self.lblCityName.text, isInFront: (^self.selectedIndex == 1))

        }
        
        self.lblCityName?.text = address
        
    }
    
}
