//
//  TopPlayersCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/3/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class TopPlayersCell: UITableViewCell {
    
    @IBOutlet var subViewBg: UIView?
    
    @IBOutlet weak var silverCard: GrintafyPlayerCard?
    @IBOutlet weak var bronzeCard: GrintafyPlayerCard?
    @IBOutlet weak var goldCard: GrintafyPlayerCard?
    @IBOutlet weak var imgGoldCard: UIImageView?
    @IBOutlet weak var imgSilverCard: UIImageView?
    @IBOutlet weak var imgBronzeCard: UIImageView?
    weak var delegate : PlayerListTableViewCellDelegate?
    var gradientLayer: CAGradientLayer?
    var topPlayers: [PlayerData]? {
        didSet {
            configureCell()
        }
    }
    var isFromElite = false
    var selectedAgeGroup = [Int]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imgGoldCard?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imgSilverCard?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imgBronzeCard?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")

        let views = [silverCard, bronzeCard, goldCard]
        for view in views {
            view?.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
        }
        UIView.animate(withDuration: 0.5, delay: 0.0, usingSpringWithDamping: 0.9, initialSpringVelocity: 0.0, options: [], animations: {
            for view in views {
                view?.transform = CGAffineTransform(scaleX: 1, y: 1)
            }
        }, completion: nil)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        var frame = self.subViewBg?.frame ?? .zero
        frame.origin = .zero
        gradientLayer?.frame = frame
    }
    
    private func configureCell() {
        if let goldPlayer = topPlayers?.first {
            let mom = ManOfMatchDetail(goldPlayer)
            goldCard?.updateManOfTheMatchData(userData: mom)
            goldCard?.isHidden = false
            imgGoldCard?.isHidden = false
            if isFromElite{
                if let img = imgGoldCard,let card = goldCard{
                    checkGroup(player: mom!, imgView: img, view: card)
                }
                
            }
        } else {
            goldCard?.isHidden = true
            imgGoldCard?.isHidden = true
        }
        
        
        if ^topPlayers?.count > 1, let silverPlayer = topPlayers?[1] {
            let mom = ManOfMatchDetail(silverPlayer)
            silverCard?.updateManOfTheMatchData(userData: mom)
            silverCard?.isHidden = false
            imgSilverCard?.isHidden = false
            if isFromElite{
                if let img = imgSilverCard,let card = silverCard{
                    checkGroup(player: mom!, imgView: img, view: card)
                }
                
            }
        }
        else {
            silverCard?.isHidden = true
            imgSilverCard?.isHidden = true
        }
        
        if ^topPlayers?.count > 2, let bronzePlayer = topPlayers?.last {
            let mom = ManOfMatchDetail(bronzePlayer)
            bronzeCard?.updateManOfTheMatchData(userData: mom)
            bronzeCard?.isHidden = false
            imgBronzeCard?.isHidden = false
            if isFromElite{
                if let img = imgBronzeCard,let card = bronzeCard{
                    checkGroup(player: mom!, imgView: img, view: card)
                }
                
            }
            
        }
        else {
            bronzeCard?.isHidden = true
            imgBronzeCard?.isHidden = true
        }
    }
    
    func checkGroup(player:ManOfMatchDetail,imgView:UIImageView,view:GrintafyPlayerCard){
        let playerAge = player.dob?.stringToFullDateFormat()
        let years = playerAge?.yearDifference
        let months = playerAge?.monthDifference
        let fraction:Double = (Double(months!)/Double(years!))/12.0
        //print("Present Age",years,months)
        for ageGroup in selectedAgeGroup{
            if ageGroup == 13{
                if years! <= ageGroup {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        view.isHidden = false
                        return
                    }else if years! < ageGroup{
                        imgView.isHidden = false
                        view.isHidden = false
                        return
                    }
                }else{
                    imgView.isHidden = false
                    view.isHidden = false
                }
            }else if ageGroup == 0{
                imgView.isHidden = false
                view.isHidden = false
                return
            }else if ageGroup == 2024{
                if years! <= ageGroup && years! >= 20 {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        view.isHidden = false
                        return
                    }else if years! < ageGroup{
                        imgView.isHidden = false
                        view.isHidden = false
                        return
                    }else{
                        imgView.isHidden = false
                        view.isHidden = false
                    }
                }else{
                    view.isHidden = false
                    imgView.isHidden = false
                }
            }else if ageGroup == 24{
                if years! >= 24{
                    imgView.isHidden = false
                    view.isHidden = false
                    return
                }else{
                    imgView.isHidden = false
                    view.isHidden = false
                    return
                }
            }else{
                if years! <= ageGroup && years! >= ageGroup - 1 {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        view.isHidden = false
                        return
                    }else if years! < ageGroup{
                        imgView.isHidden = false
                        view.isHidden = false
                        return
                    }else{
                        imgView.isHidden = false
                        view.isHidden = false
                    }
                }else{
                    view.isHidden = false
                    imgView.isHidden = false
                }
            }
        }
        
    }
    
    @IBAction func openBronzeProfile(_ sender: Any) {
        if let player = topPlayers?.last {
            delegate?.openOtherUserProfile(model: player, indexPath: nil)
        }
    }
    
    @IBAction func openGoldProfile(_ sender: Any) {
        if let player = topPlayers?.first {
            delegate?.openOtherUserProfile(model: player, indexPath: nil)
        }
    }
    
    @IBAction func openSilverProfile(_ sender: Any) {
        if let player = topPlayers?[1] {
            delegate?.openOtherUserProfile(model: player, indexPath: nil)
        }
    }
}
