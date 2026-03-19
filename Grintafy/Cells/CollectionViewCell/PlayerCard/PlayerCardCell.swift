//
//  PlayerCardCell.swift
//  Grintafy
//
//  Created by Apple on 06/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import EasyTipView

protocol LivePlayerCardDelegate{
  
    
    func rateLivePlayer(playerData:RatePlayerData,gameId:String,gameDetailModel:GameDetailModel,starColor:UIColor, playerRated: @escaping ((_ success: Bool) -> Void))
}

class PlayerCardCell: UICollectionViewCell {


    @IBOutlet weak var viewPremiumShields: UIView!
    //    @IBOutlet weak var imageViewUserProfile: UIImageView!
    @IBOutlet weak var viewCardView: UIView!
    @IBOutlet var grintaCardView: GrintafyPlayerCard?
 
    @IBOutlet weak var imageViewBgOfSkills: UIImageView!
    @IBOutlet weak var imageViewShieldFront: UIImageView!
    @IBOutlet weak var imageViewLargeShieldBack: UIImageView!
    @IBOutlet weak var imageViewShieldBack: UIImageView!
    @IBOutlet weak var imageViewCrown: UIImageView!
    @IBOutlet weak var imageViewShieldBottomLeft: UIImageView!
    @IBOutlet weak var imageViewShieldBottomRight: UIImageView!
    @IBOutlet weak var imageProfileLogo: UIImageView!
    @IBOutlet weak var playerCardCenterView: UIView!
    
    @IBOutlet weak var lblAgeGroup: UILabel!
    @IBOutlet weak var lblPositionKeys: UILabel?
    
    
    //MARK: - Properties
    var journeyType: JourneyType = .KeyPlayer
    var profileData : PeopleData?
    var imgVerified = false
    
    var getCurrentColor:UIColor{
//        get{
//            let color = (self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor(hexString: self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor)
//            return color
//        }
        return UIColor.clear
    }
    
    
    
    
    @IBOutlet var stackViewStats: UIStackView!
//    @IBOutlet weak var grintaCard: GrintafyPlayerCard?
    @IBOutlet weak var lblManOfTheMatch: UILabel?
    @IBOutlet weak var lblTteamOfTheWeek: UILabel?
    @IBOutlet weak var lblTeamOfTheMonth: UILabel?
    @IBOutlet weak var viewManOfTheMatch: UIView?
    @IBOutlet weak var viewTteamOfTheWeek: UIView?
    @IBOutlet weak var viewTeamOfTheMonth: UIView?
    @IBOutlet weak var lblGoals: UILabel?
    @IBOutlet weak var lblAsists: UILabel?
    @IBOutlet weak var lblNutmegs: UILabel?
    @IBOutlet weak var btnChat: UIButton?
    
    
    @IBOutlet weak var lblGames: UILabel?
    @IBOutlet weak var lblGameTxt: UILabel!
    
    @IBOutlet weak var lblMOM: UILabel!
    @IBOutlet weak var lblMomTxt: UILabel!
    
    @IBOutlet weak var lblTOTM: UILabel!
    @IBOutlet weak var lblTOTMTxt: UILabel!
    
    @IBOutlet weak var lblGrinta: UILabel!
    @IBOutlet weak var lblGrintaTxt: UILabel!
    
    @IBOutlet weak var statView: UIView?
    @IBOutlet weak var manOfTheMatchStatView: UIView?
    @IBOutlet weak var btnRatePlayer: UIButton?
    
    var isFromLive = false
    var easyTip: EasyTipView?
    var liveDelegate:LivePlayerCardDelegate?
    
    var recieverData : (id : String?, name : String? , profilePicURL : String?)? // Other users data for sending message, id is customGroupId in case of custom group
    var gameId: String?
    var gameData: GameDetailModel?
    var teamData: TeamMember?
    var indexPath:IndexPath?
    var item: Any? {
        didSet {
            configureCell()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
//        stackViewStats.isHidden = true
        statView?.isHidden = true //as per request of raghad to hide numegs like stats for games and tryouts
        for obj in [lblManOfTheMatch, lblTteamOfTheWeek, lblTeamOfTheMonth] {
            obj?.setCornerRadius(radius: 10)
        }
        // Initialization code
        btnChat?.setImage(#imageLiteral(resourceName: "ic_chat_org"), for: .normal)
        
        btnChat?.setBackgroundColor(UIColor.color_bg_new, forState: .normal)
        //btnChat?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1), forState: .normal)
//        btnRatePlayer?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal) //

        grintaCardView?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    }
    
    func configureCell() {
        
        
        
        manOfTheMatchStatView?.isHidden = true
        btnRatePlayer?.isHidden = true

        
        if let data = item as? PeopleData {
            
            lblGames?.text = "\(^data.playerId?.gamePlayed)"
            lblTOTM?.text = "\(^data.playerId?.totm)"
            lblGrinta?.text = "\(^data.playerId?.attitudePlayer * 20)%"
            lblMOM?.text = "\(^data.playerId?.manOfTheMatch)"
            
            
            btnRatePlayer?.isHidden = true
            updateJoinedPlayerData(data)
        }
        else if let data = item as? TeamMember {
            manOfTheMatchStatView?.isHidden = true
           // statView?.isHidden = true
            //members.append(item as! TeamMember)
            
            updateTeamMemberData(data)
        }
        
      
        
//        if (/gameData?.data?.createdById == /(item as? JoinedPosition)?.userId){
//
//            grintaCardView?.borderLayerColor = UIColor.colorRed
//
//        }else{
//
//            grintaCardView?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//
//        }
        //btnRatePlayer?.tag = IndexPath
    }
    
    func updateJoinedPlayerData(_ data: PeopleData) {
        
        self.profileData = data
        let isItsMe = data.playerId?._id == UserSingleton.shared.loggedInUser?.data?._id
        let isOrganizer = ^data.playerId?._id == gameData?.data?.createdById
        viewPremiumShields.subviews.forEach { view in
            if (view.isKind(of: Big_Shield_Base.self)){
                view.removeFromSuperview()
            }
        }
        guard let frame = data.playerId?.frame else{return}
        let type = (ENUM_SHIELDS_NEW(rawValue: frame)) ?? .al_ittihad
        
        switch type{
            
        case .al_hilal_sfc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Shark.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 1, y: 1)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer
            
            break
        case .zamalek_sc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Archer.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer
            break
        case .al_ahly_sc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Eagle.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
        //    view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
        case .al_ahli_saudi_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Tiger.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)  / 2,y: (viewPremiumShields.frame.size.height) / 2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
        //    view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
        case .al_ittihad:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
        //    view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
        case .liverpool:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_WalkAlone.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
        case .manchester_united_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Devil.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
            
        case .fcb_barcelona:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_FCB.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
        //    view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
            
        case .real_madrid:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Royal.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
           // view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
        case .juventus_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Star.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
        case .paris_saint_germain:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Tower.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
          //  view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

        case .al_shabab_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Grey_Lion.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
     //       view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

        case .ac_milan:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Eagle_Two.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
        case .al_nassr_fc:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Sword.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer

            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
        //    view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
            
        case .fc_bayern_munich:
            viewPremiumShields.isHidden = false
            viewCardView.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
            
            let view = Shield_Spikes.instanceFromNib()
            view.center = CGPoint(x: (viewPremiumShields.frame.size.width)/2,y: (viewPremiumShields.frame.size.height)/2)
            view.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view.updateData12(profileData: profileData)
            viewPremiumShields.addSubview(view)
            btnChat?.isHidden = true
            view.btnChat.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            view.btnChat?.tintColor = type.getIconColor()
            view.btnChat?.borderColor = type.getIconColor()
            view.btnChat.addTarget(self, action: #selector(btnMessageAction), for: .touchUpInside)
         //   view.viewVerificationBadge.isHidden = data.packageEnum != .organizer

            break
            
        default:
            
            btnChat?.isHidden = isItsMe || ^data.playerId?.isDeleted || ^isOrganizer
            self.setNormalShield(data: data)
            break
            
        }
        
        
     //   lblGoals?.text = data.goals?.toString
      //  lblGames?.text = (^data.gamePlayed + ^data.outsideGames).toString
       // lblAsists?.text = data.assists?.toString
       // lblNutmegs?.text = data.nutmegs?.toString
      //  lblManOfTheMatch?.text = data.manOfTheMatch?.toString
      //  lblTteamOfTheWeek?.text = data.totw?.toString
      //  lblTeamOfTheMonth?.text = data.totm?.toString
        
//        viewManOfTheMatch?.isHidden = (^data.manOfTheMatch == 0)
//        viewTteamOfTheWeek?.isHidden = (^data.totw == 0)
//        viewTeamOfTheMonth?.isHidden = (^data.totm == 0)
        
        
        recieverData = (id : data.playerId?._id , name : ^data.playerId?.fullName, profilePicURL : ^data.playerId?.profilePicURL?.original)
        
        btnChat?.tintColor = type.getIconColor()
        btnChat?.borderColor = type.getIconColor()
        
        if (^profileData?.playerId?.isDeleted){ //for deleted user
            
            grintaCardView?.borderLayerColor = UIColor.init(hexString: "#656565")

        }else if (^gameData?.data?.createdById == ^(data).playerId?._id){ //red organizer
            
            grintaCardView?.borderLayerColor = ^data.playerId?.isDeleted ? UIColor.init(hexString: "#656565") : UIColor.colorRed
            btnChat?.borderColor = grintaCardView?.borderLayerColor

        }else{ //for gold, male, female
            
            grintaCardView?.borderLayerColor = type.getIconColor() ?? UIColor.green

        }
           
        
    }
    

    func setNormalShield(data:PeopleData){
        viewCardView.isHidden = false
        viewPremiumShields.isHidden = true
        grintaCardView?.imgPlayer?.addTapGesture(action: { (_) in
            data.openProfile(comeFrom: "grid")
        })
        
        
        self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
        self.grintaCardView?.lblShieldType?.text = ^profileData?.playerId?.isDeleted ? "--" : data.playerId?.journey?.title
        self.grintaCardView?.imgShieldIcon?.loadImageWithUrl(with: URL(string: ^data.playerId?.journey?.logo))
        
        switch data.playerId?.shield {
        case 1:
            self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
            self.journeyType = .Amateur
            
            break
        case 2:
            self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
            self.journeyType = .KeyPlayer
            break
        case 3:
            self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
            self.journeyType = .Pro
            break
        case 4:
            self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
            self.journeyType = .WorldClass
            break
        case 5:
            self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
            self.journeyType = .Legend
            break
        case 6:
            self.grintaCardView?.viewShieldType?.isHidden = data.playerId?.journey == nil || UserSingleton.shared.isShowAchievements == false
            self.journeyType = .GOAT
            break
        default:
            
            self.grintaCardView?.viewShieldType?.isHidden = true
            self.journeyType = .None
            
        }
        
        
        if L102Language.isRTL {
            self.imageViewShieldFront.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewCrown.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewLargeShieldBack.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomLeft.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.imageViewShieldBottomRight.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        self.setUpHeaderViewProperty(profileData: data)
        updateSkills()
        self.updateShield()
        setShieldData()
        self.mutualRatingUpdate(userData: data)
        
        switch (self.journeyType){
            
        case .Amateur,.None:
            
//            if (^gameData?.data?.createdById == ^(item as? JoinedPosition)?.userId){
//
//                grintaCardView?.borderLayerColor = ^data.isDeleted ? UIColor.init(hexString: "#656565") : UIColor.colorRed
//                btnChat?.borderColor = grintaCardView?.borderLayerColor
//
//            }
            break;
            
        default:
            break
            
        }
        
        
//        let objManOfMatch = ManOfMatchDetail(data)
//        grintaCard?.updateManOfTheMatchData(userData: objManOfMatch)
        
//        debugPrint("created",^gameData?.data?.createdById)
//        debugPrint("data id",^data.userId)
        
        if (^gameData?.data?.createdById == ^data.playerId?._id){
            
            grintaCardView?.isFemale = false

        }else{
            
            grintaCardView?.shield = data.playerId?.shield
            grintaCardView?.isFemale = data.playerId?.isFemale ?? false
            
        }
    }
    
    func updateTeamMemberData(_ data: TeamMember) {
        let objManOfMatch = ManOfMatchDetail(data)
        grintaCardView?.updateManOfTheMatchData(userData: objManOfMatch)
        grintaCardView?.shield = data.shield
        grintaCardView?.isFemale = data.isFemale
        lblGoals?.text = data.goals?.toString
        lblGames?.text = data.gamePlayed?.toString
        lblAsists?.text = data.assists?.toString
        lblNutmegs?.text = data.nutmegs?.toString
        lblManOfTheMatch?.text = data.manOfTheMatch?.toString
        lblTteamOfTheWeek?.text = data.totw?.toString
        lblTeamOfTheMonth?.text = data.totm?.toString
        
        viewManOfTheMatch?.isHidden = (^data.manOfTheMatch == 0)
        viewTteamOfTheWeek?.isHidden = (^data.totw == 0)
        viewTeamOfTheMonth?.isHidden = (^data.totm == 0)
        
        let isItsMe = data._id == UserSingleton.shared.loggedInUser?.data?._id
        btnChat?.isHidden = isItsMe
//        btnRatePlayer?.isHidden = isItsMe
//        
//        btnRatePlayer?.backgroundColor = data.isRated ? (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : UIColor.clear
//        btnRatePlayer?.borderWidth = 1
//        btnRatePlayer?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        btnRatePlayer?.setTitle(data.isRated ? "Rated".localized : "Rate".localized, for: .normal)
//        btnRatePlayer?.setTitleColor(data.isRated ? (AppMode.isDarkMode ? UIColor.black : UIColor.white) : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)), for: .normal)
        
//        btnRatePlayer?.isEnabled = !data.isRated
//        btnRatePlayer?.alpha = data.isRated ? 0.5 : 1.0
        
        recieverData = (id : data._id , name : ^data.fullName, profilePicURL : ^data.profilePicURL?.original)
        teamData = data
    }
    
    //MARK: => Action Methods
    @objc @IBAction func btnMessageAction() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = recieverData
        ez.topMostVC?.pushVC(vc)
    }
    
    @IBAction func btnRateAction() {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        let playerRated:((_ success: Bool) -> Void) = { [weak self] success in
            if success {
                self?.teamData?.isRated = true
                self?.getAllPlayers()
            }
         }
        openRatingUI(data: teamData, playerRated: playerRated)
       /* guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = recieverData
        ez.topMostVC?.pushVC(vc)*/
        
        
        
    }
    
    @IBAction func btnOptionsAction(_ sender: UIButton) {
        
        // Hide if already exists
        easyTip?.dismiss()
        
        guard let identifier = sender.restorationIdentifier?.localized else { return }
        var preference = EasyTipView.Preferences()
        preference.drawing.font = UIFont(name: AppFontName.normal.get() , size: 12)!
        preference.drawing.foregroundColor = #colorLiteral(red: 0.3710597754, green: 0.4802293777, blue: 0.27366817, alpha: 0.9095235475)
        preference.drawing.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        
        preference.drawing.borderColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.4256161972)
        preference.drawing.borderWidth = 2.0
        
        preference.positioning.contentVInset = 8.0
        EasyTipView.globalPreferences = preference
        
        easyTip = EasyTipView(text: identifier, preferences: preference, delegate: nil)
        easyTip?.show(forView: sender)
        appDel?.easyTip = easyTip
    }
    
    func openRatingUI(data: TeamMember?, playerRated: ((_ success: Bool) -> Void)?) {
        let position = Position(primary: data?.primaryPosition,
                                secondary: data?.secondaryPosition)
        
        let ratePlayerData = RatePlayerData(userName: data?.username,
                                            fullName: data?.fullName,
                                            profilePicURL: data?.profilePicURL,
                                            _id: data?._id, position: position)
        
       
        if isFromLive{
            self.liveDelegate?.rateLivePlayer(playerData: ratePlayerData, gameId: gameId ?? "", gameDetailModel: gameData!, starColor: .blue, playerRated: playerRated!)
        }else{
            
            if (UserSingleton.shared.isSummaryRating){
                
                let vc = StoryboardScene.Games.ratingSelectionViewController.instantiate()
                vc.playerData = ratePlayerData
                vc.gameId = gameId
                vc.gameDetailModel = gameData
                vc.starColor = .blue
                vc.playerRated = playerRated
                
                let navigationController = UINavigationController(rootViewController: vc)
                
                navigationController.navigationBar.isTranslucent = false
                navigationController.navigationBar.isHidden = true
                
                UIApplication.shared.topMostViewController()?.presentVC(navigationController)
                
            }else{
                
                let vc = StoryboardScene.MyGames.playerRatingViewController.instantiate()
                vc.playerData = ratePlayerData
                vc.gameId = gameId
                vc.gameDetailModel = gameData
                vc.starColor = .blue
                vc.playerRated = playerRated
                UIApplication.shared.topMostViewController()?.presentVC(vc)
                
            }
        }
    }
    
    //MARK: - APIs
    func getAllPlayers() {
        guard let gameId = gameId else { return }
        APIManager.shared.request(with: GLiveEndPoint.gamePlayersList(gameId: gameId), completion: {[weak self] (response) in
    
            }, loader: true)
    }
    
    
    func updateShield() {
        // Update shields
        self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 0.388083262)
        switch self.journeyType {
        case .Amateur:
            self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
            self.grintaCardView?.imageViewShieldBack.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
        case .KeyPlayer:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_key_player_bg")
            self.imageViewShieldFront.image = UIImage (named: "ic_fr_nosheild_key_player")
            self.imageViewShieldBack.image = UIImage (named: "ic_bg_nosheild_key_player")
            self.grintaCardView?.imageViewShieldBack.isHidden = false
            self.imageViewShieldBack.isHidden = false
            self.imageViewShieldFront.isHidden = false
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
        case .Pro:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_pro_bg")
            self.imageViewLargeShieldBack.image = UIImage (named: "ic_bg_nosheild_pro")
//                self.imageViewShieldBack.image = UIImage (named: "ic_bg_nosheild_pro")
            self.grintaCardView?.imageViewShieldBack.isHidden = false
            self.imageViewLargeShieldBack.isHidden = false
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewCrown.isHidden = true
        case .WorldClass:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_world_class_bg")
            self.imageViewShieldFront.image = UIImage (named: "world_class_light")
            self.imageViewLargeShieldBack.image = UIImage (named: "ic_bg_nosheild_world_class")
            self.grintaCardView?.imageViewShieldBack.isHidden = false
            self.imageViewLargeShieldBack.isHidden = false
            self.imageViewShieldFront.isHidden = false
            self.imageViewShieldBottomLeft.isHidden = false
            self.imageViewShieldBottomRight.isHidden = false
            self.imageViewShieldBack.isHidden = true
            self.imageViewCrown.isHidden = true
        case .Legend:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_bg_legendNew")
//                self.imageViewShieldFront.image = UIImage (named: "insideLegendDemoFront")
            self.imageViewLargeShieldBack.image = UIImage (named: "ic_bg_nosheild_legend")
            self.grintaCardView?.imageViewShieldBack.isHidden = false
            self.imageViewLargeShieldBack.isHidden = false
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewCrown.isHidden = true
        case .GOAT:
            self.grintaCardView?.imageViewShieldBack.image = UIImage (named: "ic_goat_inner_background")
            self.imageViewShieldFront.image = UIImage (named: "ic_goat_fr_nosheild")
            self.imageViewShieldBack.image = UIImage (named: "ic_goat_bg_nosheild")
            self.grintaCardView?.imageViewShieldBack.isHidden = false
            self.imageViewShieldFront.isHidden = false
            self.imageViewShieldBack.isHidden = false
            self.imageViewCrown.isHidden = false
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
        default:
            self.grintaCardView?.viewCenterSkills?.backgroundColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
            self.grintaCardView?.imageViewShieldBack.isHidden = true
            self.imageViewShieldFront.isHidden = true
            self.imageViewShieldBack.isHidden = true
            self.imageViewLargeShieldBack.isHidden = true
            self.imageViewShieldBottomLeft.isHidden = true
            self.imageViewShieldBottomRight.isHidden = true
            self.imageViewCrown.isHidden = true
        }
    }
    
    func updateSkills() {
        let obj = profileData?.playerId
        
        grintaCardView?.lblSkillSpeed?.text = [(Double(^obj?.speed2)).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        grintaCardView?.lblSkillShooting?.text = [(Double(^obj?.shooting2)).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        grintaCardView?.lblSkillDribbling?.text = [(Double(^obj?.dribbling2)).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        grintaCardView?.lblSkillPassing?.text = [(Double(^obj?.passing2)).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        grintaCardView?.lblSkillStamina?.text = [(Double(^obj?.stamina2)).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        grintaCardView?.lblSkillGrinta?.text = [(Double(^obj?.attitude2)).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        grintaCardView?.lblSkillDefending?.text = [(Double(^obj?.defence2)).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        grintaCardView?.lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping2)).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^profileData?.playerId?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.playerId?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            grintaCardView?.lblSkillDribbling?.text = grintaCardView?.lblSkillDefending?.text
            grintaCardView?.lblSkillShooting?.text = grintaCardView?.lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            grintaCardView?.lblSkillDribbling?.text = isDefend ? grintaCardView?.lblSkillDefending?.text : grintaCardView?.lblSkillGoalKeeping?.text
        }
        
        grintaCardView?.lblNationality?.text = ^profileData?.playerId?.isDeleted ? "--" : profileData?.playerId?.nationality?.emoji
//        grintaClubCardView?.lblNationality?.text = profileData?.nationality?.emoji
        grintaCardView?.imgVerified?.isHidden = !self.imgVerified
        
    }
    
    func setShieldData() {
        // Sonu:- Set shield data
        grintaCardView?.lblUserName?.textColor = .lightGray // UIColor.black.withAlphaComponent(0.8)
        var color = getCurrentColor
        switch self.journeyType {
        case .Amateur:
            imageViewBgOfSkills?.isHidden = false
            playerCardCenterView?.backgroundColor = UIColor(hexString: "606060")
            break
        case .KeyPlayer:
            color = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164)
//            playerCardCenterView.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
        case .Pro:
            color = #colorLiteral(red: 0.1086622253, green: 0.1188638732, blue: 0.1442638338, alpha: 1)
            playerCardCenterView?.backgroundColor = color // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.8235231164) // #colorLiteral(red: 0.0500151664, green: 0.05110114813, blue: 0.1408207417, alpha: 0.5237050514)
            grintaCardView?.lblUserName?.textColor = .lightGray
            imageViewBgOfSkills?.isHidden = true
        case .WorldClass:
            color = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
            playerCardCenterView?.backgroundColor = color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
        case .Legend:
            color = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 1) // #colorLiteral(red: 0.4911762373, green: 0.3463919638, blue: 0.355595598, alpha: 0.7835509418)
            playerCardCenterView?.backgroundColor = #colorLiteral(red: 0.4431372549, green: 0.2392156863, blue: 0.2235294118, alpha: 0.8235766267) // color
            grintaCardView?.lblUserName?.textColor = .white
            imageViewBgOfSkills?.isHidden = true
        case .GOAT:
            color = #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1)
            grintaCardView?.lblUserName?.textColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 0.7432577055)
            playerCardCenterView?.backgroundColor = color
            imageViewBgOfSkills?.isHidden = true
        default:
            imageViewBgOfSkills?.isHidden = false
            playerCardCenterView?.backgroundColor = UIColor(hexString: "606060")

            break
        }
        

        /*
        btnChat?.tintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        grintaCardView?.borderLayerColor = ^profileData?.isDeleted ? UIColor.init(hexString: "#656565") : (self.journeyType == .Pro) ? #colorLiteral(red: 0.8039574623, green: 0.186830014, blue: 0.1573738456, alpha: 1) : color
        btnChat?.borderColor = grintaCardView?.borderLayerColor
        */

    }
    
    private func mutualRatingUpdate(userData: PeopleData?) {
        if let playerRating = userData?.playerId?.avgRating?.toFloat(),
          // let liveRating = userData?.playerId?.liveRating?.toFloat(),
          //  liveRating != 0,
            GLiveConstants.isGliveEnabled {
            
           
//            let avgRating = ((playerRating + liveRating)/2)
//            grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
//            grintaCardView?.imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            
            if (^Int(userData?.playerId?.avgRating ?? "") != 0 && ^userData?.playerId?.grintafyPlus && (userData?.playerId?.packageEnum == .organizer || userData?.playerId?.packageEnum == .goat)){
                let ratting = ^userData?.playerId?.avgRating?.toDouble()
                let avgRating = (ratting + (userData?.playerId?.avgRating?.toDouble() ?? 0))/2.0
                grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "premium_rating")
                
            }else{
                let avgRating = ^userData?.playerId?.avgRating?.toFloat()
                grintaCardView?.lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                grintaCardView?.imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
            }
            

        }
    }
    
    // Setup Header  Property
    func setUpHeaderViewProperty (profileData : PeopleData?) {
        
      //  if (profileData?.clubLinked == nil){
            grintaCardView?.shieldType = self.journeyType
        grintaCardView?.shield = ^profileData?.playerId?.shield
        grintaCardView?.isFemale = ^profileData?.playerId?.isFemale
        //}

        
        self.profileData = profileData
        grintaCardView?.lblName?.text = profileData?.playerId?.fullName
//        grintaClubCardView?.lblName?.text = profileData?.fullName

        imageProfileLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_profile_logo_dark") : #imageLiteral(resourceName: "ic_g_card_logo")

        
        // Sonu:- Set Shield's bottom Ball Border Colour
        var colorBallBorder = (^self.profileData?.playerId?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)))//(self.profileData?.clubLinked?.clubColor ?? ^self.profileData?.clubColor).isBlank ? (^self.profileData?.isFemale ? UIColor(hexString: "#D04373") : (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))) : getCurrentColor
        switch self.journeyType {
        case .Amateur:
            
            if (^gameData?.data?.createdById == ^(self.profileData)?.playerId?._id){
                
                grintaCardView?.borderLayerColor = UIColor.colorRed
                btnChat?.borderColor = grintaCardView?.borderLayerColor

                colorBallBorder = grintaCardView?.borderLayerColor ?? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) 

                
            }else{
                
            }
            
            break
        case .KeyPlayer:
            colorBallBorder = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        case .Pro:
            colorBallBorder = #colorLiteral(red: 0.904267132, green: 0.02177387976, blue: 0.04790299289, alpha: 1)
        case .WorldClass:
            colorBallBorder = #colorLiteral(red: 0.6697016954, green: 0.6911616921, blue: 0.66092062, alpha: 1)
        case .Legend:
            colorBallBorder = #colorLiteral(red: 0.5000674725, green: 0.2771506906, blue: 0.1834410429, alpha: 0.8912938784)
        case .GOAT:
            colorBallBorder = #colorLiteral(red: 0.7937453985, green: 0.2630487084, blue: 0.275916636, alpha: 1)
        default:
            break
        }
        
        imageProfileLogo.borderColor = ^profileData?.playerId?.isDeleted ? UIColor.init(hexString: "#656565") : colorBallBorder
        
        imageProfileLogo.isHidden = ^profileData?.playerId?.isDeleted

        grintaCardView?.lblNationality?.text = ^profileData?.playerId?.isDeleted ? "--" : profileData?.playerId?.nationality?.emoji
//        grintaClubCardView?.lblNationality?.text = profileData?.nationality?.emoji

        
        //Change
        let dob = profileData?.playerId?.dob?.stringToFullDateFormat()
        let myAge = ^dob?.yearDifference
//        let age = ["\(myAge)", "profileYrs".localized].joined(separator: " ")
        
        grintaCardView?.lblPosition?.text = ^profileData?.playerId?.isDeleted ? "--" : L102Language.isRTL ? profileData?.playerId?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^profileData?.playerId?._id) : profileData?.playerId?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^profileData?.playerId?._id)
//        if (grintaCardView?.lblPosition?.text == Utility.shared.getNotSet(playerId: ^profileData?._id)){
//            grintaCardView?.lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
//        let peopleCount =  /profileData?.liveRatedBy?.toString
//        let playerRatedCount = /profileData?.ratedBy?.toString
//        let liveRating = /profileData?.liveRating?.toFloat()
//        let rating = /profileData?.rating?.toFloat()
    
        let ageGroup = checkAgeGroup(age:myAge)
        lblAgeGroup.isHidden = false
        lblAgeGroup.text = ^profileData?.playerId?.isDeleted ? "--" : ageGroup

        
        let cityStr = (L102Language.isRTL ? profileData?.playerId?.city?.ar : profileData?.playerId?.city?.en) ?? ""

        //Hide the Glive rating if it is zero or Glive Disabled
        mutualRatingUpdate(userData: profileData)
        
//        let followingCount = /profileData?.following
//        let followersCount = /profileData?.followers
//        let postCount = /profileData?.postCount
//
        let username = profileData?.playerId?.userName?.usernameFormat ?? ""
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        
        grintaCardView?.lblUserName?.text = combinedString
//        grintaClubCardView?.lblUserName?.text = combinedString
                

        if let imageUrl = profileData?.playerId?.profilePicURL?.original {
            
            self.grintaCardView?.imgPlayer?.loadImageWithUrl(with: URL.init(string: imageUrl), placeholderImage: ^profileData?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), completed: nil)
            
        } else {
            
            self.grintaCardView?.imgPlayer?.image = ^profileData?.playerId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")

        }
        
    }
    
    func checkAgeGroup(age:Int) -> String{
        if age >= 13 && age < 14{
            return "U14"
        }else if age >= 14 && age < 15{
            return "U15"
        }else if age >= 15 && age < 16{
            return "U16"
        }else if age >= 16 && age < 17{
            return "U17"
        }else if age >= 17 && age < 18{
            return "U18"
        }else if age >= 18 && age < 19{
            return "U19"
        }else if age >= 19 && age < 20{
            return "U20"
        }else if age >= 20 && age < 24{
            return "20+"
        }else if age >= 24{
            return "24+"
        }
        return "U13"
    }
}
