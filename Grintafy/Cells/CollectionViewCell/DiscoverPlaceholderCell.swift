//
//  DiscoverPlaceholderCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 2/8/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import EZSwiftExtensions

enum PlaceholderType {
    case players
    case fields
    case games
    case tryout
}

protocol DiscoverPlaceholderDelegate: class {
    func shareApp()
}

class DiscoverPlaceholderCell: UICollectionViewCell {
    
    @IBOutlet var imgIcon: UIImageView!
    @IBOutlet var lblAroundYou: UILabel!
    @IBOutlet var lblOr: UILabel!
    @IBOutlet var vwBg: UIView!
    @IBOutlet var btnUpper: AnimatableButton!
    @IBOutlet var btnLower: UIButton!
    
    weak var delegate: DiscoverPlaceholderDelegate?
    
    var placeHolderType: PlaceholderType = .players {
        didSet {
            configureCell()
        }
    }
    
    var isWorkoutEnabled = false
    
    func configureCell() {
        switch placeHolderType {
        case .games:
            //            imgIcon.image = R.image.ic_soccer_ball_placeholder()
            lblAroundYou.text = "No active games around".localized
            btnUpper.setTitle("Create a game".localized, for: .normal)
            btnLower.setTitle("Explore other cities".localized, for: .normal)
            btnUpper.isHidden = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
            lblOr.isHidden = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
            
        case .tryout:
            
            imgIcon.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_tryout") : #imageLiteral(resourceName: "ic_tryout")
            lblAroundYou.text = "No active tryouts around".localized
            btnUpper.setTitle("Create a Tryout".localized, for: .normal)
            btnLower.setTitle("Explore other cities tryout".localized, for: .normal)
            btnUpper.isHidden = !(^UserSingleton.shared.loggedInUser?.data?.clubAccount)
            lblOr.isHidden = true
            
        case .players:
            //            imgIcon.image = R.image.ic_soccer_jersey_placeholder()
            lblAroundYou.text = "No players found nearby".localized
            btnUpper.setTitle("Invite your friends".localized, for: .normal)
            btnLower.setTitle("Explore other players".localized, for: .normal)
            
        case .fields:
            //            imgIcon.image = R.image.ic_soccer_field_placholder()
            lblAroundYou.text = "No fields found nearby".localized
            btnUpper.setTitle("buttonTitle.bookAField".localized, for: .normal)
            btnLower.setTitle("Explore other fields".localized, for: .normal)
        }
    }
    
    
    @IBAction func upperBtnClicked(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        switch placeHolderType {
        case .games,.tryout:
            createAGame()
            
        case .players:
            inviteYourFriends()
            
        case .fields:
            if Utility.shared.guestLogin() {
                Utility.shared.showGuestLoginPopUp()
                return
            }
            bookAFieldAction()
        }
    }
    
    @IBAction func lowerBtnClicked(_ sender: Any) {
        switch placeHolderType {
        case .games:
            moveToGames()
            
        case .tryout:
            moveToTryout()
            
        case .players:
            moveToPlayers()
            
        case .fields:
            moveToFields()
        }
    }
    
    func createAGame() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }

        if !(^UserSingleton.shared.menuModal?.dataEnter){
            
            // Add your desired action here
            let vc = StoryboardScene.Registration.registrationPositionAndSkillsParentViewController.instantiate()
//            vc.modalPresentationStyle = .fullScreen
            vc.block = { [weak self] in
                self?.openCreateGame()
            }
            self.topMostController()?.present(vc, animated: false)
            
        }else{
            openCreateGame()
        }
        

    }
    
    func openCreateGame(){
        
        let clubAccount = ^UserSingleton.shared.loggedInUser?.data?.clubAccount
        
        if (clubAccount){
//                let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
            let vc = StoryboardScene.Tryout.createTryoutDetailViewController.instantiate()
            vc.isFromTryout = true
            vc.modalPresentationStyle = .fullScreen
            ez.topMostVC?.presentVC(vc)
           // ez.topMostVC?.pushVC(vc)
            
        }else{
            
            let vc = StoryboardScene.Tryout.createGameViewController.instantiate()
            ez.topMostVC?.pushVC(vc)
            
        }
    }
    
    func inviteYourFriends() {
        delegate?.shareApp()
    }
    
    func moveToGames() {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        if isWorkoutEnabled{
            vc.selectedIndex = 1
        }else{
            vc.selectedIndex = 0
        }
        vc.isWorkoutEnabled = isWorkoutEnabled
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToTryout() {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
//        vc.isTryout = true
        vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        vc.isWorkoutEnabled = self.isWorkoutEnabled
        if isWorkoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
            
        }
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToPlayers() {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        
        if isWorkoutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 4
        }else if isWorkoutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else{
            vc.selectedIndex = 2
        }
        //        if isWorkoutEnabled{
        //            vc.selectedIndex = 4
        //        }else{
        //            vc.selectedIndex = 3
        //        }
        vc.isWorkoutEnabled = isWorkoutEnabled
        ez.topMostVC?.pushVC(vc)
    }
    
    
    
    func moveToFields() {
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        
        if isWorkoutEnabled && ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else if isWorkoutEnabled || ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        //          if isWorkoutEnabled{
        //                  vc.selectedIndex = 3
        //              }else{
        //                  vc.selectedIndex = 2
        //              }
        vc.isWorkoutEnabled = isWorkoutEnabled
        ez.topMostVC?.pushVC(vc)
    }
    
    func bookAFieldAction() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.shared.isShowFieldsInDiscover){
            let vc = StoryboardScene.BookAField.initialScene.instantiate()
            vc.isFromDiscoverTab = false
            ez.topMostVC?.pushVC(vc)
        }else{
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Fields in your country are currently unavailable".localized, type: .info)
            
        }
    }
}
