//
//  EliteTopPlayerCell.swift
//  Grintafy
//
//  Created by Apple on 07/11/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class EliteTopPlayerCell: UITableViewCell {

    @IBOutlet var subViewBg: UIView?
    
    @IBOutlet weak var silverCard: GrintafyPlayerCard?
    @IBOutlet weak var bronzeCard: GrintafyPlayerCard?
    @IBOutlet weak var goldCard: GrintafyPlayerCard?
    
    @IBOutlet weak var imgGoldCard: UIImageView?
    @IBOutlet weak var imgSilverCard: UIImageView?
    @IBOutlet weak var imgBronzeCard: UIImageView?
    
    @IBOutlet weak var icCrownGold: UIImageView!
    @IBOutlet weak var icCrownBronze: UIImageView!
    @IBOutlet weak var icCrownSilver: UIImageView!
    
    @IBOutlet weak var lblGoldTimes: UILabel!
    @IBOutlet weak var lblBronzetimes: UILabel!
    @IBOutlet weak var lblSilverTimes: UILabel!
    
    @IBOutlet weak var topImagView: UIImageView!
    
    @IBOutlet weak var bronzeCrownAdjust: NSLayoutConstraint!
    
    @IBOutlet weak var goldCrownAdjust: NSLayoutConstraint!
    @IBOutlet weak var silverCrownAdjust: NSLayoutConstraint!
    
    @IBOutlet weak var stackHeightConstraint: NSLayoutConstraint!//50
    
    weak var delegate : PlayerListTableViewCellDelegate?
    var gradientLayer: CAGradientLayer?
    var topPlayers: [PlayerData]? {
        didSet {
            configureCell()
        }
    }
    
    var hasTopNotch: Bool {
        if #available(iOS 11.0, tvOS 11.0, *) {
            // with notch: 44.0 on iPhone X, XS, XS Max, XR.
            // without notch: 24.0 on iPad Pro 12.9" 3rd generation, 20.0 on iPhone 8 on iOS 12+.
            return UIApplication.shared.delegate?.window??.safeAreaInsets.top ?? 0 > 24
        }
        return false
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imgGoldCard?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imgSilverCard?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        imgBronzeCard?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")
        
        topImagView?.image = L102Language.isRTL ? UIImage(named: "topElitePlayerArabicIcon") : UIImage(named: "topElitePlayerEnglishIcon")

//        let views = [silverCard, bronzeCard, goldCard]
//        for view in views {
//            view?.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
//        }
//        UIView.animate(withDuration: 0.5, delay: 0.0, usingSpringWithDamping: 0.9, initialSpringVelocity: 0.0, options: [], animations: {
//            for view in views {
//                view?.transform = CGAffineTransform(scaleX: 1, y: 1)
//            }
//        }, completion: nil)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
//        var frame = self.subViewBg?.frame ?? .zero
//        frame.origin = .zero
      //  gradientLayer?.frame = frame
        subViewBg?.backgroundColor = .clear
        self.backgroundView?.backgroundColor = .clear
        self.contentView.backgroundColor = .clear
        self.backgroundColor = .clear
    }
    
    private func configureCell() {
        
        if UIDevice().type == .iPhone15ProMax || UIDevice().type == .iPhone14ProMax || UIDevice().type == .iPhone16ProMax{
      //      stackHeightConstraint.constant = 70
        }
      //  stackHeightConstraint.constant = 100
        if let goldPlayer = topPlayers?.first {
            let mom = ManOfMatchDetail(goldPlayer)
            goldCard?.updateManOfTheMatchEliteData(userData: mom)
            goldCard?.isHidden = false
            imgGoldCard?.isHidden = false
            
            if ^goldPlayer.value == 1{
                self.lblGoldTimes.text = "\(^goldPlayer.value) " + "time".localized
            }
            else{
                self.lblGoldTimes.text = "\(^goldPlayer.value) " + "times".localized
            }
            
            self.lblGoldTimes.isHidden = false
            
            if let img = icCrownGold{
                img.isHidden = false
                let crown = !L102Language.isRTL ? (R.image.ic_crown1()) : (R.image.ic_crown1_ar())
                img.image = crown
                
                if hasTopNotch{
                    goldCrownAdjust.constant = -2
                }
            }
            
        } else {
            goldCard?.isHidden = true
            imgGoldCard?.isHidden = true
            lblGoldTimes.isHidden = true
            
            if let img = icCrownGold{
                img.isHidden = true
            }
        }
        
        if ^topPlayers?.count > 1, let silverPlayer = topPlayers?[1] {
            let mom = ManOfMatchDetail(silverPlayer)
            silverCard?.updateManOfTheMatchEliteData(userData: mom)
            silverCard?.isHidden = false
            imgSilverCard?.isHidden = false
            
            if ^silverPlayer.value == 1{
                self.lblSilverTimes.text = "\(^silverPlayer.value) " + "time".localized
            }
            else{
                self.lblSilverTimes.text = "\(^silverPlayer.value) " + "times".localized
            }
            self.lblSilverTimes.isHidden = false

            if let img = icCrownSilver{
                img.isHidden = false
                let crown = !L102Language.isRTL ? (R.image.ic_crown3()) : (R.image.ic_crown2_ar())
                img.image = crown
                
                if hasTopNotch{
                    silverCrownAdjust.constant = -2
                }
            }
        }
        else {
            silverCard?.isHidden = true
            imgSilverCard?.isHidden = true
            self.lblSilverTimes.isHidden = true

            if let img = icCrownSilver{
                img.isHidden = true
            }
        }
        
        if ^topPlayers?.count > 2, let bronzePlayer = topPlayers?.last {
            let mom = ManOfMatchDetail(bronzePlayer)
            bronzeCard?.updateManOfTheMatchEliteData(userData: mom)
            bronzeCard?.isHidden = false
            imgBronzeCard?.isHidden = false
            self.lblBronzetimes.isHidden = false
            
            if ^bronzePlayer.value == 1{
                self.lblBronzetimes.text = "\(^bronzePlayer.value) " + "time".localized
            }
            else{
                self.lblBronzetimes.text = "\(^bronzePlayer.value) " + "times".localized
            }

            if let img = icCrownBronze{
                img.isHidden = false
                let crown = !L102Language.isRTL ? (R.image.ic_crown2()) : (R.image.ic_crown3_ar())
                img.image = crown
                
                if hasTopNotch{
                   bronzeCrownAdjust.constant = -2
                }
            }
        }
        else {
            bronzeCard?.isHidden = true
            imgBronzeCard?.isHidden = true
            self.lblBronzetimes.isHidden = true

            if let img = icCrownBronze{
                img.isHidden = true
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
        if ^topPlayers?.count > 0 {
            if let player = topPlayers?[1]  {
                delegate?.openOtherUserProfile(model: player, indexPath: nil)
            }
        }
       
    }
}
