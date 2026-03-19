//
//  DiscoverTopCardsTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 24/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import FirebaseAnalytics
import EZSwiftExtensions
import StoreKit

class DiscoverTopCardsTableViewCell: UITableViewCell {
    
    @IBOutlet weak var viewGrintafyPlusActive: UIView!
    @IBOutlet weak var btnArrowCollapse: UIButton!
    @IBOutlet weak var viewSectionCollapse: UIStackView!
    @IBOutlet weak var viewMarketPlaceCard: ViewDiscoverCards!
    @IBOutlet weak var lblMarketPlaceComingSoon: LabelTitleGreen!
    @IBOutlet weak var lblComingSoonFields: LabelTitleGreen!
    @IBOutlet weak var viewFieldsCard: ViewDiscoverCards!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    
    enum ENUM_DISCOVER_TOP_CARDS:Int {
        case games = 1
        case players
        case academies
        case tryouts
        case fields
        case marketPlace
    }
    
    var sectionData:DiscoverSectionData?{
        didSet{
            viewGrintafyPlusActive.isHidden = UserSingleton.shared.isShowGrintafyPlusActiveLabel == false
            viewFieldsCard.alpha = UserSingleton.shared.isShowFieldsInDiscover ? 1 : 0.5
            lblComingSoonFields.isHidden = UserSingleton.shared.isShowFieldsInDiscover
            
            viewMarketPlaceCard.alpha = UserSingleton.shared.isShowMarketPlaceInDiscover ? 1 : 0.5
            lblMarketPlaceComingSoon.isHidden = UserSingleton.shared.isShowMarketPlaceInDiscover
            lblTitle.text = "What are you looking for?".localized
       //    btnArrowCollapse.setImage(^sectionData?.isToggleOn ? UIImage(named: AppMode.isDarkMode ? "" : "") : UIImage(named: AppMode.isDarkMode ? "ic_arrow_up_dark" : "ic_arrow_up 1"), for: .normal)
        }
    }
 
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
        
    }

    
    @IBAction func didTapCardButton(_ sender: UIButton) {
        
        switch (ENUM_DISCOVER_TOP_CARDS.init(rawValue: sender.tag)) ?? .games{
            
        case .games:

            moveToGames()
            
        case .academies:
            
            moveToAcademy()
            
            break
        case .fields:
            
            if UserSingleton.shared.isShowFieldsInDiscover{
                moveToFields()
            }
            
            break
        case .marketPlace:
            
            if UserSingleton.shared.isShowMarketPlaceInDiscover{
                moveToMarketPlace()
            }
            
            break
        case .players:
            moveToPlayers()
            
            break
        case .tryouts:
            moveToTryout()
            break
            
        }
        
    }
    
    @IBAction func didTapArrowCollapse(_ sender: Any) {
        
        viewSectionCollapse.isHidden = !viewSectionCollapse.isHidden

        ez.runThisAfterDelay(seconds: 1) {
            
            if let tableView = self.superview as? UITableView{

                let indexPath = IndexPath.init(row: 0, section: 0)
    //            tableView.beginUpdates()
                tableView.reloadRows(at: [indexPath], with: .automatic)
    //            tableView.endUpdates()
    //            tableView.reloadData()
    //            tableView.reloadSections(IndexSet(integer: 0), with: .automatic)
            }
            
        }
        

        
    }
    
    
    func moveToMarketPlace(){
        

        EventsManager.logEvent(withNameString: "discover_marketplace", infoDictionary: nil)
        
        let vc = StoryboardScene.MarketPlace.marketPlaceLandingViewController.instantiate()
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToGames() {
        
        EventsManager.logEvent(withNameString: "discover_games", infoDictionary: nil)

        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isHaveAnyGliveGame = (^UserSingleton.shared.discoverhomeData?.gliveGames)
        vc.selectedIndex = 0
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToTryout() {
        
        EventsManager.logEvent(withNameString: "discover_tryout", infoDictionary: nil)

        
        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.isGames = true
        vc.isTryoutEnabled = ^UserSingleton.shared.isTryoutEnabled
        vc.selectedIndex = 1
        ez.topMostVC?.pushVC(vc)
    }
    
    func moveToPlayers() {
        
        EventsManager.logEvent(withNameString: "discover_players", infoDictionary: nil)

        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        if ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 3
        }else{
            vc.selectedIndex = 2
        }
        
        ez.topMostVC?.pushVC(vc)
    }
 
    
    func moveToAcademy() {
        
        EventsManager.logEvent(withNameString: "discover_academies", infoDictionary: nil)

        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        vc.selectedIndex = 5
        
        ez.topMostVC?.pushVC(vc)
        
    }
    
    func moveToFields() {
        
        EventsManager.logEvent(withNameString: "discover_fields", infoDictionary: nil)

        let vc = StoryboardScene.DiscoverGamesFields.discoverFieldsGamesViewController.instantiate()
        if ^UserSingleton.shared.isTryoutEnabled{
            vc.selectedIndex = 2
        }else{
            vc.selectedIndex = 1
        }
        
        ez.topMostVC?.pushVC(vc)
    }
}
 
