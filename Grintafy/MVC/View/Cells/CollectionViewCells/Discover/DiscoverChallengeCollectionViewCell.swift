//
//  DiscoverChallengeCollectionViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 05/07/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverChallengeCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var heightConstraintView: NSLayoutConstraint!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var viewBorder: UIView!
    @IBOutlet weak var imageViewBackground: UIImageViewCustom!
    @IBOutlet weak var viewJoin: UIView!
    @IBOutlet weak var lblJoinButton: UILabel!
    @IBOutlet weak var imageViewChallengeLogo: UIImageView!
    @IBOutlet weak var lblChallengeTitle: UILabel!
    @IBOutlet weak var lblChallengeSubtitle: UILabel!
    
    /*
    var sectionData:Challenge?{
        didSet{
            setForChallege()
        }
    }
    */
    
    var sectionThreeCardData:Challenge?{
        didSet{
            setForThreeCardChallenge()
        }
    }
    
    var isSmallCard = false
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.imageViewBackground.image = nil
        self.imageViewChallengeLogo.image = nil
        self.imageViewBackground.backgroundColor = .clear

//        viewJoin?.superview?.backgroundColor = (AppMode.isDarkMode ? UIColor(hexString: "#6ab764") : UIColor(hexString: "#9dac90"))
//        lblJoinButton.textColor = AppMode.isDarkMode ?  UIColor.white : UIColor.colorOldGreen
        // Initialization code
    }

    override func prepareForReuse() {
        self.imageViewBackground.image = nil
        self.imageViewChallengeLogo.image = nil
        self.imageViewBackground.backgroundColor = .clear
    }
    
    /*
    func setForChallege(){
        
        let challenge = self.sectionData
        
        lblJoinButton.text = isSmallCard ? "Join".localized : "JOIN NOW".localized
        
        
        lblChallengeTitle.text = ^challenge?.title
        lblChallengeSubtitle.text = ^challenge?.description
//        viewJoin.backgroundColor = AppMode.isDarkMode ? UIColor.init(hexString: "#132E20") : UIColor.white
        
        switch ^challenge?.type{
            
        case "saff":

            imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkMode : ^challenge?.logo?.lightMode,placeHolderImage: nil)

            imageViewBackground.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)//.image = AppMode.isDarkMode ?  UIImage(named: "ic_background_discover") : UIImage(named: "ic_background_discover_white")

            UserSingleton.shared.challenge = ^challenge?.submissions ? challenge : UserSingleton.shared.challenge //grintafy challenge saving here for to post in create post directly
            viewJoin.backgroundColor = AppMode.isDarkMode ? UIColor.init(hexString: "#132E20") : UIColor.white
            viewJoin?.superview?.backgroundColor = (AppMode.isDarkMode ? UIColor(hexString: "#6ab764") : UIColor(hexString: "#9dac90"))

            lblJoinButton.textColor = AppMode.isDarkMode ?  UIColor.white : UIColor.colorOldGreen

            viewJoin.superview?.isHidden = false
            break
            
            
        case "grintafy"://,"saff","fdl":
            
            imageViewChallengeLogo.image = nil
//            imageViewChallengeLogo.setImage(AppMode.isDarkMode ? /challenge?.logo?.darkMode : /challenge?.logo?.lightMode,placeHolderImage: nil)

//            imageViewBackground.image = AppMode.isDarkMode ?  UIImage(named: "ic_grintador_discover_bg_small") : UIImage(named: "ic_grintador_discover_bg_small")
            
            if let url = URL.init(string: challenge?.backgroundImage ?? "https://grintafybucket.s3-us-west-2.amazonaws.com/challenges/banner/611deaa352690a4938d136e7_banner_5_EN_3x.png"){
                imageViewBackground.loadImageWithUrl(with: url)
            }
            //todo
//            imageViewBackground.image = UIImage(named: "GRINTA-D'OR_BUTTON_UI_02 (2)")
            imageViewBackground.backgroundColor = .clear
//            imageViewBackground.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#9F8F45") : UIColor.white//AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//.image = AppMode.isDarkMode ?  UIImage(named: "bg_discover") : UIImage(named: "bg_discover_light")
            
            UserSingleton.shared.challenge = ^challenge?.submissions ? challenge : UserSingleton.shared.challenge //grintafy challenge saving here for to post in create post directly
            
            viewJoin.superview?.isHidden = true
            
            /*
            viewJoin.backgroundColor = UIColor(hexString: "#BBA741")//AppMode.isDarkMode ? UIColor(hexString: "#BBA741") : UIColor.white //AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

            viewJoin?.superview?.backgroundColor = UIColor(hexString: "#282929")//AppMode.isDarkMode ? UIColor(hexString: "#282929") : UIColor.colorOldGreen//(AppMode.isDarkMode ? UIColor(hexString: "#6ab764") : UIColor(hexString: "#9dac90"))

            lblJoinButton.textColor = UIColor(hexString: "#282929")//AppMode.isDarkMode ? UIColor(hexString: "#282929") : UIColor.colorOldGreen//AppMode.isDarkMode ?  UIColor.white : UIColor.colorOldGreen
            */
            
            break
                        
            
            
        default: //yelo legue
            
            imageViewChallengeLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.darkMode : ^challenge?.logo?.lightMode,placeHolderImage: nil)
//            imageViewBackground.image = AppMode.isDarkMode ?  UIImage(named: "ic_grintador_discover_bg_small") : UIImage(named: "ic_grintador_discover_bg_small")
            
            imageViewBackground.backgroundColor = UIColor(hexString: "#fdc75c")//AppMode.isDarkMode ? UIColor(hexString: "#fdc75c") : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ?  UIImage(named: "bg_discover") : UIImage(named: "bg_discover_light")
            
            UserSingleton.shared.challenge = ^challenge?.submissions ? challenge : UserSingleton.shared.challenge
            
            viewJoin.backgroundColor = UIColor(hexString: "#fdc75c")//AppMode.isDarkMode ? UIColor(hexString: "#fdc75c") : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

            viewJoin?.superview?.backgroundColor = UIColor(hexString: "#ffffff")//(AppMode.isDarkMode ? UIColor(hexString: "#6ab764") : UIColor(hexString: "#9dac90"))
            lblJoinButton.textColor = UIColor(hexString: "#ffffff")

            viewJoin.superview?.isHidden = false
            break
            
        }
        
    }
    */
    
    
    func setForThreeCardChallenge(){
        
        let challenge = self.sectionThreeCardData

        switch ^challenge?.type{
           
        default:
            
            imageViewChallengeLogo.image = nil

            if let url = URL.init(string: challenge?.backgroundImage ?? "https://grintafybucket.s3-us-west-2.amazonaws.com/challenges/banner/611deaa352690a4938d136e7_banner_5_EN_3x.png"){
                imageViewBackground.loadImageWithUrl(with: url)
            }
            //todo
            imageViewBackground.backgroundColor = .clear

            UserSingleton.shared.challenge = ^challenge?.submissions ? challenge : UserSingleton.shared.challenge //grintafy challenge saving here for to post in create post directly
            
            viewJoin.superview?.isHidden = true
            break
            
        }
        
    }
    
    @IBAction func didTapChallenge(_ sender: Any) {
        
        /*
        switch ^self.sectionData?.type{
            
        case "saff":
            
            
            EventsManager.logEvent(withNameString: "saff", infoDictionary: nil)

            let vc = StoryboardScene.Challenge.challengeLandingViewController.instantiate()
            vc.challenge = self.sectionData

            ez.topMostVC?.pushVC(vc)
            
            
        case "grintafy":
            
            EventsManager.logEvent(withNameString: self.sectionData?.name ?? "grinta_dor", infoDictionary: nil)

            let vc = StoryboardScene.Challenge.grintafyChallengeLandingViewController.instantiate()
            vc.challenge = self.sectionData

            ez.topMostVC?.pushVC(vc)
            
        case "fdl":
            
            EventsManager.logEvent(withNameString: "fdl", infoDictionary: nil)

            let vc = StoryboardScene.Challenge.fdlLandingViewController.instantiate()
            vc.challenge = self.sectionData

            ez.topMostVC?.pushVC(vc)
            
        default:
            break
            
        }
        */
        
        switch ^self.sectionThreeCardData?.type{
            
            
        case "challenge":
            
            EventsManager.logEvent(withNameString: self.sectionThreeCardData?.name ?? "grinta_dor", infoDictionary: nil)

            let vc = StoryboardScene.Challenge.grintafyChallengeLandingViewController.instantiate()
            vc.challenge = self.sectionThreeCardData

            ez.topMostVC?.pushVC(vc)
            
        case "grintafy","grintafyPlus":
            
            EventsManager.logEvent(withNameString: self.sectionThreeCardData?.name ?? "grinta_dor", infoDictionary: nil)

            let vc = StoryboardScene.Challenge.challengesV2ViewController.instantiate()
            vc.type = ^self.sectionThreeCardData?.type
            ez.topMostVC?.pushVC(vc)
            
        case "fdl":
            
            EventsManager.logEvent(withNameString: "fdl", infoDictionary: nil)

            let vc = StoryboardScene.Challenge.fdlLandingViewController.instantiate()
            vc.challenge = self.sectionThreeCardData

            ez.topMostVC?.pushVC(vc)
         
        default:
            break
            
        }
    
    }

}
