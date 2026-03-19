//
//  GrintafyPlayerCard.swift
//  CardView
//
//  Created by Apple on 28/06/19.
//  Copyright © 2019 Apple. All rights reserved.
//

//********* Frame is design keeping ratio of 2/3 in mind => 240 * 360 **********//

import Foundation
import UIKit
import SDWebImage
import EZSwiftExtensions
//["male","female","gold","lion","tiger","eagle","archer","shark"]

enum ENUM_SHIELDS_NEW:String{
    case owner = "owner"
    case male = "male"
    case join_player = "join_player"
    case female = "female"
    case gold = "gold"
    case al_ittihad = "al_ittihad"
    case al_ahli_saudi_fc = "al_ahli_saudi_fc"
    case al_ahly_sc = "al_ahly_sc"
    case zamalek_sc = "zamalek_sc"
    case al_hilal_sfc = "al_hilal_sfc"
    case liverpool = "liverpool"
    case manchester_united_fc = "manchester_united_fc"
    case fcb_barcelona = "fcb"
    case real_madrid = "real_madrid"
    case juventus_fc = "juventus_fc"
    case paris_saint_germain = "paris_saint_germain"
    case al_shabab_fc = "al_shabab_fc"
    case ac_milan = "ac_milan"
    case fc_bayern_munich = "fc_bayern_munich"
    case al_nassr_fc = "al_nassr_fc"
    
    func getBackgroundImage()-> UIImage?{
        
        switch (self){
            
        case .zamalek_sc:
            
            return UIImage(named: "Zamalek SC")
        case .al_ahly_sc:
            
            return UIImage(named: "Al Ahly SC")
        case .al_ittihad:
            
            return UIImage(named: "Al-Ittihad Club")
        case .al_ahli_saudi_fc:
            
            return UIImage(named: "Al-Ahli Saudi FC")
        case .al_hilal_sfc:
            
            return UIImage(named: "Al Hilal SFC")
        case .liverpool:
            
            return UIImage(named: "Liverpool")
        case .manchester_united_fc:
            
            return UIImage(named: "Manchester United F.C.")
        case .fcb_barcelona:
            
            return UIImage(named: "FC Barcelona")
        case .real_madrid:
            
            return UIImage(named: "Real Madrid")
        case .juventus_fc:
            
            return UIImage(named: "Juventus F.C.")
        case .paris_saint_germain:
            
            return UIImage(named: "Paris Saint-Germain")
            
        case .al_shabab_fc:
            
            return UIImage(named: "Al-Shabab FC")
            
        case .ac_milan:
            
            return UIImage(named: "A.C. Milan")
            
        case .al_nassr_fc:
            
            return UIImage(named: "Al-Nassr FC")
            
        case .fc_bayern_munich:
            
            return UIImage(named: "FC_Bayern_Munich")
            
        default:
            
            return UIImage(named: "")
        }
        
    }
    
    func getProfileBackgroundImage()-> UIImage?{
        
        switch (self){
            
        case .zamalek_sc:
            
            return UIImage(named: "zamalek_sc_bg")
        case .al_ahly_sc:
            
            return UIImage(named: "al_ahly_sc_bg")
        case .al_ittihad:
            
            return UIImage(named: "al_ittihad_club_bg")
        case .al_ahli_saudi_fc:
            
            return UIImage(named: "al_ahli_saudi_fc_bg")
        case .al_hilal_sfc:
            
            return UIImage(named: "al_hilal_sfc_bg")
        case .liverpool:
            
            return UIImage(named: "liverpool_bg")
        case .manchester_united_fc:
            
            return UIImage(named: "manchester_united_fc_bg")
        case .fcb_barcelona:
            
            return UIImage(named: "fc_barcelona_bg")
        case .real_madrid:
            
            return UIImage(named: "real_madrid_bg")
        case .juventus_fc:
            
            return UIImage(named: "juventus_fc_bg")
        case .paris_saint_germain:
            
            return UIImage(named: "paris_saint_germain_bg")
            
        case .al_shabab_fc:
            
            return UIImage(named: "al_shabab_fc_bg")
            
        case .ac_milan:
            
            return UIImage(named: "ac_milan_bg")
            
        case .al_nassr_fc:
            
            return UIImage(named: "al_nassr_pc_bg")
            
        case .fc_bayern_munich:
            
            return UIImage(named: "fc_bayern_munich_bg")
            
        default:
            
            return UIImage(named: "")
        }
        
    }
    
    func getLogoImage()-> UIImage?{
        
        switch (self){
            
        case .zamalek_sc:
            
            return UIImage(named: "logo_archer")
        case .al_ahly_sc:
            
            return UIImage(named: "logo_eagle_1")
        case .al_ittihad:
            
            return UIImage(named: "logo_lion")
        case .al_ahli_saudi_fc:
            
            return UIImage(named: "logo_green_tiger")
        case .al_hilal_sfc:
            
            return UIImage(named: "logo_shark")
        case .liverpool:
            
            return UIImage(named: "logo_walk_alone")
        case .manchester_united_fc:
            
            return UIImage(named: "logo_devil")
        case .fcb_barcelona:
            
            return UIImage(named: "logo_FCB")
        case .real_madrid:
            
            return UIImage(named: "logo_royal")
        case .juventus_fc:
            
            return UIImage(named: "logo_star")
        case .paris_saint_germain:
            
            return UIImage(named: "logo_tower")
            
        case .al_shabab_fc:
            
            return UIImage(named: "logo_grey_lion")
            
        case .ac_milan:
            
            return UIImage(named: "logo_eagle_2")
            
        case .al_nassr_fc:
            
            return UIImage(named: "logo_sword")
            
        case .fc_bayern_munich:
            
            return UIImage(named: "logo_spikes")
            
        default:
            
            return UIImage(named: "")
        }
        
    }
    
    func getColoredLogoImage()-> UIImage?{
        
        switch (self){
            
        case .zamalek_sc:
            
            return UIImage(named: "ic_zamalek_sc_club_tab_selected")
        case .al_ahly_sc:
            
            return UIImage(named: "ic_alahly_sc_club_tab_selected")
        case .al_ittihad:
            
            return UIImage(named: "ic_ittihad_club_tab_selected")
        case .al_ahli_saudi_fc:
            
            return UIImage(named: "ic_al_ahli_saudi_fc_club_tab_selected")
        case .al_hilal_sfc:
            
            return UIImage(named: "ic_al_hilal_sfc_club_tab_selected")
        case .liverpool:
            
            return UIImage(named: "ic_liverpool_club_tab_selected")
        case .manchester_united_fc:
            
            return UIImage(named: "ic_manchester_club_tab_selected")
        case .fcb_barcelona:
            
            return UIImage(named: "ic_barcelona_club_tab_selected")
        case .real_madrid:
            
            return UIImage(named: "ic_real_madrid_club_tab_selected")
        case .juventus_fc:
            
            return UIImage(named: "ic_juventus_fc_tab_selected")
        case .paris_saint_germain:
            
            return UIImage(named: "ic_paris_saint_germain_club_tab_selected")
            
        case .al_shabab_fc:
            
            return UIImage(named: "ic_al_shabab_fc_club_tab_selected")
            
        case .ac_milan:
            
            return UIImage(named: "ic_ac_milan_club_tab_selected")
            
        case .al_nassr_fc:
            
            return UIImage(named: "ic_al_nassr_fc_club_tab_selected")
            
        case .fc_bayern_munich:
            
            return UIImage(named: "ic_fc_bayern_munich_club_tab_selected")
            
        default:
            
            return UIImage(named: "")
        }
        
    }
    
    func getClubName()-> String?{
        
        switch (self){
            
        case .zamalek_sc:
            
            return "Zamalek SC".localized
        case .al_ahly_sc:
            
            return "Al Ahly SC".localized
        case .al_ittihad:
            
            return "Al-Ittihad Club".localized
        case .al_ahli_saudi_fc:
            
            return "Al-Ahli Saudi FC".localized
        case .al_hilal_sfc:
            
            return "Al Hilal SFC".localized
        case .liverpool:
            
            return "Liverpool".localized
        case .manchester_united_fc:
            
            return "Manchester United F.C.".localized
        case .fcb_barcelona:
            
            return "FC Barcelona".localized
        case .real_madrid:
            
            return "Real Madrid".localized
        case .juventus_fc:
            
            return "Juventus F.C.".localized
        case .paris_saint_germain:
            
            return "Paris Saint-Germain".localized
            
        case .al_shabab_fc:
            
            return "Al-Shabab FC".localized
            
        case .ac_milan:
            
            return "A.C. Milan".localized
            
        case .al_nassr_fc:
            
            return "Al-Nassr FC".localized
            
        case .fc_bayern_munich:
            
            return "FC Bayern Munich".localized
            
        default:
            
            return ""
        }
        
    }
    
    func getIconColor()-> UIColor{
        
        switch (self){
            
            
        case .owner:
            
            return UIColor.red
            
        case .female:
            
            return UIColor(hexString: "#D04373")
            
        case .male:
            
            return AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
        case .join_player:
            
            return UIColor.white
            
        case .gold:
            
            return UIColor.colorGrintafyPlusYellow
            
        case .zamalek_sc:
            
            return UIColor(hexString: "#871d10")
            
        case .al_ahly_sc:
            
            return UIColor(hexString: "#cd3b3c")
            
        case .al_ittihad:
            
            return UIColor(hexString: "#fce900")
            
        case .al_ahli_saudi_fc:
            
            return UIColor(hexString: "#207355")
            
        case .al_hilal_sfc:
            
            return UIColor(hexString: "#5398d9")
            
        case .liverpool:
            
            return UIColor(hexString: "#ffffff")
        case .manchester_united_fc:
            
            return UIColor(hexString: "#fff200")
        case .fcb_barcelona:
            
            return UIColor(hexString: "#a2224c")
        case .real_madrid:
            
            return UIColor(hexString: "#fcc000")
        case .juventus_fc:
            
            return UIColor(hexString: "#f9d45f")
        case .paris_saint_germain:
            
            return UIColor(hexString: "#e22f22")
            
        case .al_shabab_fc:
            
            return UIColor(hexString: "#f3761c")
            
        case .ac_milan:
            
            return UIColor(hexString: "#e22f22")
            
        case .al_nassr_fc:
            
            return UIColor(hexString: "#f6eb2a")
            
        case .fc_bayern_munich:
            
            return UIColor(hexString: "#e22f22")
            
        default:
            
            return UIColor(hexString: "#5398d9")
        }
        
    }
}

class GrintafyPlayerCard: UIView {
    
    @IBOutlet weak var horizontalCWorlClass: NSLayoutConstraint!
    @IBOutlet weak var horizontalCPro: NSLayoutConstraint!
    @IBOutlet weak var horizontalCKeyPlayer: NSLayoutConstraint!
    @IBOutlet weak var horizontalCGoat: NSLayoutConstraint!
    @IBOutlet weak var horizontalCLegend: NSLayoutConstraint!
    
    @IBOutlet weak var imageViewWorlClass: UIImageView!
    @IBOutlet weak var imageViewPro: UIImageView!
    @IBOutlet weak var imageViewKeyPlayer: UIImageView!
    @IBOutlet weak var imageViewGoat: UIImageView!
    @IBOutlet weak var imageViewLegend: UIImageView!
    
    @IBOutlet weak var imageViewCardBG: UIImageView!
    @IBOutlet weak var imageViewShieldBG: UIImageView!
    
    @IBInspectable var borderLayerColor: UIColor = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) {
        didSet {
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                
                self.setOutline()
                
            }
            
        }
    }
    @IBInspectable var delay: CGFloat = 0.05
    
    @IBOutlet weak var imageViewShieldBack: UIImageView!
    
    @IBOutlet weak var imgPlayer: UIImageView?
    @IBOutlet var imgNationality: UIImageView?
    @IBOutlet var imgOverAllRating: UIImageView?
    @IBOutlet weak var lblAgeGroup: UILabel?
    
    @IBOutlet weak var lblName: UILabel?
    @IBOutlet weak var lblUserName: UILabel?
    @IBOutlet weak var lblNationality: UILabel?
    @IBOutlet weak var lblOverallRating: UILabel?
    @IBOutlet weak var lblPosition: UILabel?
    
    @IBOutlet weak var lblSkillSpeed: UILabel?
    @IBOutlet weak var lblSkillShooting: UILabel?
    @IBOutlet weak var lblSkillDribbling: UILabel?
    @IBOutlet weak var lblSkillPassing: UILabel?
    @IBOutlet weak var lblSkillStamina: UILabel?
    @IBOutlet weak var lblSkillGrinta: UILabel?
    @IBOutlet weak var lblSkillDefending: UILabel?
    @IBOutlet weak var lblSkillGoalKeeping: UILabel?
    @IBOutlet weak var imgVerified: UIImageView?
    
    @IBOutlet weak var lblShieldType: UILabel?
    @IBOutlet weak var imgShieldIcon: UIImageView?
    @IBOutlet weak var viewShieldType: UIView?
    
    @IBOutlet weak var viewCenterSkills: UIView?
    var imageData:ImageSDData? // This was huge complicated scene when need to change placeholder in all where app
    var shieldType: JourneyType?
    var shield:Int?
    var playerData:ProfileData?{
        didSet{
            
            switch ^playerData?.shield {
            case 1:
                self.shieldType = .Amateur
                break
            case 2:
                self.shieldType = .KeyPlayer
                break
            case 3:
                self.shieldType = .Pro
                break
            case 4:
                self.shieldType = .WorldClass
                break
            case 5:
                self.shieldType = .Legend
                break
            case 6:
                self.shieldType = .GOAT
                break
            default:
                self.shieldType = .None
            }
            
            if imageData != nil{
                
                let placeHolderImage = ^playerData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                
                imgPlayer?.sd_setImage(with: imageData?.url, placeholderImage: placeHolderImage, options: imageData?.options ?? .highPriority, completed: imageData?.completed)
            }
            
            updateBorderColor()
        }
    }
    var isFemale:Bool = false{
        didSet{
            
            if imageData != nil{
                
                let placeHolderImage = isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                
                imgPlayer?.sd_setImage(with: imageData?.url, placeholderImage: placeHolderImage, options: imageData?.options ?? .highPriority, completed: imageData?.completed)
            }
            
            updateBorderColor()
        }
    }
    let border = CAShapeLayer()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(delay)) {
            self.setUp()
        }
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(delay)) {
            self.setUp()
        }
        
    }
    
    func setUp() {
        // Create a CAShapeLayer
        let shapeLayer = CAShapeLayer()
        let path = createBezierPath()
        shapeLayer.path = path.cgPath
        
        // apply other properties related to the path
        shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        shapeLayer.fillColor = UIColor.white.cgColor
        layer.mask = shapeLayer
        
//        let ciContext = CIContext(options: nil)
//
//        // Convert the view's layer into a CGImage
//        if let cgImage = layer.toImage() {
//
//            // Create a CIImage from the CGImage
//            let ciImage = CIImage(cgImage: cgImage)
//
//            // Apply a Gaussian blur filter
//            if let blurFilter = CIFilter(name: "CIGaussianBlur") {
//                blurFilter.setValue(ciImage, forKey: kCIInputImageKey)
//                blurFilter.setValue(20.0, forKey: kCIInputRadiusKey) // Adjust the radius for the desired blur intensity
//
//                if let blurredCIImage = blurFilter.outputImage,
//                   let blurredUIImage = ciContext.createCGImage(blurredCIImage, from: ciImage.extent) {
//
//                    // Crop the blurred image to show only the bottom half
//                    let bottomHalfRect = CGRect(x: 0, y: CGFloat(blurredUIImage.height / 2), width: CGFloat(blurredUIImage.width), height: CGFloat(blurredUIImage.height) / 2)
//                    if let croppedBlurredCGImage = blurredUIImage.cropping(to: bottomHalfRect) {
//                        let croppedBlurredUIImage = UIImage(cgImage: croppedBlurredCGImage)
//                        let blurredImageView = UIImageView(image: croppedBlurredUIImage)
//                        blurredImageView.frame = bounds
//                        addSubview(blurredImageView)
//                    }
//                }
//            }
//        }
        
    }
    
//    func addNotSetView()-> UIButton{
        
      
        
//        self.applyGaussianBlurToLayer()
        
//        // Create a blur effect view
//        let blurView = UIView()
//        blurView.tag = 124
//        // Calculate the size and position of the blur view
//        let blurViewFrame = CGRect(x: 0, y: frame.height / 1.5, width: frame.width, height: frame.height / 2.5)
//        blurView.backgroundColor = UIColor.white
//        blurView.frame = blurViewFrame
//        blurView.alpha = 0.9
//
//        // Create a UILabel
//        // Create a UILabel
//        let label = UILabel()
//        label.font = R.font.circularStdBold(size: 16)!
//        label.text = "NOT SET"
//        label.textColor = .white
//        label.textAlignment = .center
//
//        // Add the label to the blur view's contentView and center it
//        blurView.addSubview(label)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            label.centerXAnchor.constraint(equalTo: blurView.centerXAnchor),
//            label.centerYAnchor.constraint(equalTo: blurView.centerYAnchor,constant: -20)
//        ])
//
//        // Add the blur view as a subview
//        addSubview(blurView)
        
        
//        let button = UIButton(type: .system)
        
//        // Set the button's frame to match the blurView's bounds
//        button.frame = blurView.bounds
//
//        // Add the button to the blur view's contentView
//        blurView.addSubview(button)
        
//        return button
//    }
    
    func addNotSetView()-> UIButton{

        // Create a blur effect view
        let blurEffect = UIBlurEffect(style: .light)
        let blurView = UIVisualEffectView(effect: blurEffect)
        blurView.tag = 124
        // Calculate the size and position of the blur view
        let blurViewFrame = CGRect(x: 0, y: frame.height / 1.5, width: frame.width, height: frame.height / 2.5)
        blurView.frame = blurViewFrame
        blurView.alpha = 0.97

        // Create a UILabel
        // Create a UILabel
        let label = UILabel()
        label.font = R.font.circularStdBold(size: 16)!
        label.text = "NOT SET".localized
        label.textColor = .white
        label.textAlignment = .center

        // Add the label to the blur view's contentView and center it
        blurView.contentView.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: blurView.contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: blurView.contentView.centerYAnchor,constant: -20)
        ])

        // Add the blur view as a subview
        addSubview(blurView)


        let button = UIButton(type: .system)

        // Set the button's frame to match the blurView's bounds
        button.frame = blurView.bounds

        // Add the button to the blur view's contentView
        blurView.contentView.addSubview(button)

        return button
    }

    
    private func setOutline() {
        
        border.path = createBezierPath().cgPath
        border.lineWidth     = 4.0
        border.strokeColor   = borderLayerColor.cgColor//^playerData?.grintafyPlus ? UIColor(hexString: "#F9C924").cgColor : isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        border.fillColor     = UIColor.clear.cgColor
        
        
        switch shieldType {
            
        case .Amateur:
            
            border.strokeColor = borderLayerColor.cgColor//^playerData?.grintafyPlus ? UIColor(hexString: "#F9C924").cgColor : isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
            
        case .KeyPlayer, .WorldClass, .Pro, .GOAT, .Legend:
            border.strokeColor = borderLayerColor.cgColor
            
        default:
            
            border.strokeColor = borderLayerColor.cgColor//^playerData?.grintafyPlus ? UIColor(hexString: "#F9C924").cgColor : isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
            
        }
        
        
        layer.addSublayer(border)
        
        dropShadow()
        
    }
    
    func updateBorderColor() {
        
        border.strokeColor = borderLayerColor.cgColor//^playerData?.grintafyPlus ? UIColor(hexString: "#F9C924").cgColor : isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        
        switch shieldType {
        case .Amateur:
            border.strokeColor = borderLayerColor.cgColor//^playerData?.grintafyPlus ? UIColor(hexString: "#F9C924").cgColor : isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        case .KeyPlayer, .WorldClass, .Pro, .GOAT, .Legend:
            border.strokeColor = borderLayerColor.cgColor
        default:
            border.strokeColor = borderLayerColor.cgColor//isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        }
        
    }
    
    private func  dropShadow() {
        let shadowLayer = layer;
        shadowLayer.shadowOffset = CGSize(width: 8, height: 8)
        shadowLayer.shadowColor = UIColor.black.cgColor
        //        shadowLayer.cornerRadius = 8.0;
        shadowLayer.shadowRadius = 3.0;
        shadowLayer.shadowOpacity = 1.0;
        shadowLayer.shadowPath = UIBezierPath(rect: layer.bounds).cgPath
    }
    
    private func createBezierPath() -> UIBezierPath {
        
        let width = frame.size.width
        let height = frame.size.height
        
        let widthCenter = width/2
        let bottomEdgeY = height * 5/6
        let bootomCurvePoint = height * 11/12 // comparing with respect to height 360 -> 330
        let curveEdgeX = width / 60
        let topEdgeY = height * 1/6
        let curveEdgeY = height / 60
        
        let path = UIBezierPath()
        path.move(to: CGPoint(x: widthCenter, y: height))
        path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
                      controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
        path.addLine(to: CGPoint(x: 0, y: topEdgeY))
        path.addCurve(to: CGPoint(x: width, y: topEdgeY),
                      controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
                      controlPoint2: CGPoint(x: widthCenter, y: 0))
        path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
        path.addCurve(to: CGPoint(x: widthCenter, y: height),
                      controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
        return path
    }
    
    func hideAllShieldImage(){
        
        imageViewPro.isHidden = true
        imageViewWorlClass.isHidden = true
        imageViewKeyPlayer.isHidden = true
        imageViewGoat.isHidden = true
        imageViewLegend.isHidden = true
    }
}


class GrintafyPentagonCard: UIView {
    
    let border = CAShapeLayer()
    var shieldType: JourneyType? = .None
    var imageData:ImageSDData? // This was huge complicated scene when need to change placeholder in all where app
    
    var shield:Int?
    var isFemale:Bool = false{
        didSet{
            
            
            border.strokeColor = isFemale ? UIColor(hexString: "#D04373").cgColor : (AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1).cgColor: #colorLiteral(red: 0.5322111845, green: 0.6724835038, blue: 0.4028657079, alpha: 1).cgColor)
            
            
            switch shieldType {
            case .Amateur:
                border.strokeColor = isFemale ? UIColor(hexString: "#D04373").cgColor : (AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1).cgColor: #colorLiteral(red: 0.5322111845, green: 0.6724835038, blue: 0.4028657079, alpha: 1).cgColor)
            case .KeyPlayer:
                border.strokeColor = UIColor.clear.cgColor // #colorLiteral(red: 0.09019608051, green: 0, blue: 0.3019607961, alpha: 1)
            case .Pro:
                border.strokeColor = UIColor.clear.cgColor // #colorLiteral(red: 0.8078431487, green: 0.02745098062, blue: 0.3333333433, alpha: 1)
            case .WorldClass:
                border.strokeColor = UIColor.clear.cgColor // #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
            case .Legend:
                border.strokeColor = UIColor.clear.cgColor // #colorLiteral(red: 0.3176470697, green: 0.07450980693, blue: 0.02745098062, alpha: 1)
            case .GOAT:
                border.strokeColor = UIColor.clear.cgColor // #colorLiteral(red: 0.8078431487, green: 0.02745098062, blue: 0.3333333433, alpha: 1)
            default:
                border.strokeColor = isFemale ? UIColor(hexString: "#D04373").cgColor : (AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1).cgColor: #colorLiteral(red: 0.5322111845, green: 0.6724835038, blue: 0.4028657079, alpha: 1).cgColor)
            }
            
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setUp()
    }
    
    func setUp() {
        // Create a CAShapeLayer
        let shapeLayer = CAShapeLayer()
        let path = createBezierPath()
        shapeLayer.path = path.cgPath
        
        // apply other properties related to the path
        shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        shapeLayer.fillColor = UIColor.white.cgColor
        layer.mask = shapeLayer
        
        border.path          = path.cgPath
        border.lineWidth     = 5.0
        //        border.strokeColor = isFemale ? UIColor(hexString: "#D04373").cgColor : (AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1).cgColor: #colorLiteral(red: 0.5322111845, green: 0.6724835038, blue: 0.4028657079, alpha: 1).cgColor)
        border.fillColor     = UIColor.clear.cgColor
        layer.addSublayer(border)
    }
    
    private func createBezierPath() -> UIBezierPath {
        
        let width = frame.size.width
        let height = frame.size.height
        
        let widthCenter = width/2
        let bottomEdgeY = height * 0.80
        let bootomCurvePoint = height // comparing with respect to height 360 -> 377
        let curveEdgeX = width / 80
        let topEdgeY = height * 0.25
        let curveEdgeY = height / 60
        
        let path = UIBezierPath()
        path.move(to: CGPoint(x: widthCenter, y: height))
        path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
                      controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
        path.addLine(to: CGPoint(x: 0, y: topEdgeY))
        path.addCurve(to: CGPoint(x: width, y: topEdgeY),
                      controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
                      controlPoint2: CGPoint(x: widthCenter, y: 0))
        path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
        path.addCurve(to: CGPoint(x: widthCenter, y: height),
                      controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
        return path
    }
}

struct ImageSDData {
    var url:URL?
    var placeHolderImage:UIImage?
    var options:SDWebImageOptions = .highPriority
    var completed:SDExternalCompletionBlock?
    
    init(url:URL?,placeHolderImage:UIImage?,options:SDWebImageOptions = .highPriority,completed:SDExternalCompletionBlock?) {
        self.url = url
        self.placeHolderImage = placeHolderImage
        self.options = options
        self.completed = completed
    }
}


class GrintafyPlayerCardImageView: UIImageView {
    
    var shieldType: JourneyType? = .Amateur
    var shieldWidth:CGFloat = 0
    var shieldHeight:CGFloat = 0
    var shieldFrameWidth:CGFloat = 28
    var shieldFrameHeight:CGFloat = 40
    var yPosition:CGFloat = 0
    var xPostion:CGFloat = 0
    
    @IBInspectable var borderLayerColor: UIColor =  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    @IBInspectable var isHiddenDefault:Bool = false
    @IBInspectable var width: CGFloat = 37
    @IBInspectable var height: CGFloat = 63
    var playerData:PlayerData?
    
    lazy var imageViewShield:UIImageView = {
        
        var imageView = UIImageView(frame: CGRect.zero)
        imageView.contentMode = .scaleAspectFit
        imageView.isHidden = true
        self.superview?.insertSubview(imageView, aboveSubview: self)
        
        return imageView
        
    }()
    
    override var isHidden: Bool{
        didSet{
            //            if (isHidden){
            //                imageViewShield.isHidden = isHidden
            //            }
        }
    }
    
    let border = CAShapeLayer()
    var imageData:ImageSDData? // This was huge complicated scene when need to change placeholder in all where app
    {
        didSet{
            self.SetShield()
        }
    }
    var shield:Int? = 1 {
        didSet{
            switch shield {
            case 1:
                self.shieldType = .Amateur
                break
            case 2:
                self.shieldType = .KeyPlayer
                break
            case 3:
                self.shieldType = .Pro
                break
            case 4:
                self.shieldType = .WorldClass
                break
            case 5:
                self.shieldType = .Legend
                break
            case 6:
                self.shieldType = .GOAT
                break
            default:
                self.shieldType = .None
            }
            
            //            shieldType = .WorldClass
        }
    }
    var isPremium:Bool = false
    var isFemale:Bool = false{
        didSet{
            
            //            if imageData != nil{
            //
            //                let placeHolderImage = isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            //
            //                self.sd_setImage(with: imageData?.url, placeholderImage: placeHolderImage, options: imageData?.options ?? .highPriority, completed: imageData?.completed)
            //            }
            
            //            DispatchQueue.main.asyncAfter(deadline: .now()) {
            //                self.SetShield()
            //            }
            
        }
    }
    var isChallengeAccept = false
    var openCardProfile = false
    var data:Any? = nil{
        didSet{
            
            self.SetShield()
            
        }
    }
    var isRedShield:Bool = false
    
    var shieldFrame:String? {
        
        
        if let data = data as? TeamMember {
            
            return data.frame
            
        }else if let data = data as? SenderData{
            
            return data.frame
            
            
        }else if let data = data as? CommentList{
            
            return data.userIdObject?.frame ?? data.frame
            
            
        }else if let data = data as? LiveComment{
            
            return data.frame
            
            
        }else if let data = data as? ChatMessage{
            
            return data.senderId?.frame
            
            
        }else if let data = data as? UserDetails{
            
            return data.frame
            
            
        }else if let data = data as? RatePlayerData{
            
            return data.frame
            
            
        }else if let data = data as? SearchToInviteData{
            
            return data.frame
            
            
        }else if let data = data as? UserList{
            
            return data.frame
            
            
        }else if let data = data as? Feeds{
            
            if isChallengeAccept, data.feedType == "Challenge" {
                if data.challengeType == "allPlayer" {
                    return data.frame
                }
                return data.isChallengerFemale ? "female" : "male"
            }

            return isChallengeAccept ? data.challengerGender : data.gender
            
            
        }else if let data = data as? FollowerFollowingData {
            
            return data.frame
            
            
        }else if let data = data as? PlayerIdData{
            
            return data.frame
            
        }
        else if let data = data as? RatedBy{
            
            return data.frame
            
            
        }else if let data = data as? Ratedby{
            
            return data.frame
            
            
        }
        else if let data = data as? JoinedPeopleProfilePicURL{
            
            return data.frame
            
            
        }else if let data = data as? BlockedUserListData{
            
            return data.frame
            
            
        }else if let data = data as? PlayerData{
            
            return data.frame
            
            
        }else if let data = data as? Voter{
            
            return data.frame
            
            
        }else if let data = data as? JoinedPosition {
            
            return data.frame
            
            
        }else if let data = data as? GroupMember{
            
            return data.frame
            
            
        }else if let data = data as? VoteFeed{
            
            return data.frame
            
            
        }else if let data = data as? ManOfMatchListingData{
            
            return data.frame
            
            
        }else if let data = data as? String{
            
            return "male"
            
        }else if let data = data as? ProfileViewerData{
            
            return data.frame
            
            
        }else if let data = data as? PlayerLoginData{
            
            return data.frame
            
            
        }else if let data = data as? RatedTo{
            
            return data.frame
            
            
        }else if let data = data as? GameDetailData{
            
            return data.frame
            
            
        }else if let data = data as? LiveGameData{
            
            return data.frame
            
        }else if let data = data as? NotificationListModel{
            
            return ^data.senderId?.frame
            
        }else if let data = data as? ManualImageData{
            
            return ^data.frame
            
        }else if let data = data as? JoinedPeopleProfilePicURL{
            
            return ^data.frame
            
        }else if let data = data as? ChatMessages{
            
            return ^data.senderId?.frame
            
        }else if let data = data as? ChatLogData{
            
            return ^data.frame

        }else if let data = data as? CreatedBy{
            
            return ^data.frame
            
        }else if let data = data as? ManOfMatchDetail{
         
            return ^data.frame

        }else if let data = data as? ChallengeDetailCommentsModel {
            
            return ^data.frame
            
        }else{
            
            return "male"
        }
        
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.isHidden = true
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.setUp()
        }
    }
    override init(image: UIImage?) {
        super.init(image: image)
        self.image = image
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        
        self.isHidden = true
        
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.setUp()
        }
    }
    
    func SetShield(){
        
        self.superview?.subviews.forEach({ view in
            if (view.isKind(of: Shield_Base.self)){
                view.removeFromSuperview()
            }
        })
        self.isHidden = true
        self.alpha = 0
        self.superview?.backgroundColor = .clear
        
        ez.runThisAfterDelay(seconds: 0.01) { [weak self] in
            self?.SetShieldFrame()
        }
        
    }
    
    
    func SetShieldFrame(){
        
        let shield = ENUM_SHIELDS_NEW(rawValue: shieldFrame ?? "male") ?? .male

        
        switch (shield){
            
        case .female,.gold,.male,.owner,.join_player:
            
            let view = Normal_Shield_Small.instanceFromNib()
            view.normalShieldColor(type: isRedShield ? ENUM_SHIELDS_NEW.owner : shield)
            view.loadImage(data: data,isChallengeAccepted: isChallengeAccept,openCardProfile: openCardProfile)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (211.0/167.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
            break
            
        case .al_ahly_sc:
            
            let view = Shield_Eagle_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0) + 6
            let ratio = (76.0/64.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
            break
        case .zamalek_sc:
            
            let view = Shield_Archer_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (538.0/352.0)
            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            let scalingFactor = newHeightByRatio / view.bounds.size.height

            // Apply the scaling transformation
            view.transform = CGAffineTransform(scaleX: scalingFactor, y: scalingFactor)
            
            self.superview?.insertSubview(view, belowSubview: self)
            
            break
        case .al_ahli_saudi_fc:
            
            let view = Shield_Green_Tiger_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
            break
        case .al_ittihad:
            
            let view = Shield_Lion_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            
            let scalingFactor = shieldContainerWidth / view.bounds.size.width

            // Apply the scaling transformation
            view.transform = CGAffineTransform(scaleX: scalingFactor, y: scalingFactor)
            
            self.superview?.insertSubview(view, belowSubview: self)
            
            break
        case .al_hilal_sfc:
            
            let view = Shield_Shark_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (342.0/282.0)
            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            let scalingFactor = newHeightByRatio / view.bounds.size.height

            // Apply the scaling transformation
            view.transform = CGAffineTransform(scaleX: scalingFactor, y: scalingFactor)
            
            self.superview?.insertSubview(view, belowSubview: self)
            break
            
        case .liverpool:
            
            let view = Shield_WalkAlone_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (569.0/387.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .manchester_united_fc:
            
            let view = Shield_Devil_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .fcb_barcelona:
            
            let view = Shield_FCB_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .real_madrid:
            
            let view = Shield_Royal_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            let scalingFactor = newHeightByRatio / view.bounds.size.height

            // Apply the scaling transformation
            view.transform = CGAffineTransform(scaleX: scalingFactor, y: scalingFactor)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .juventus_fc:
            
            let view = Shield_Star_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .paris_saint_germain:
            
            let view = Shield_Tower_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .al_shabab_fc:
            
            let view = Shield_Grey_Lion_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .ac_milan:
            
            let view = Shield_Eagle_Two_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .al_nassr_fc:
            
            let view = Shield_Sword_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            let scalingFactor = shieldContainerWidth / view.bounds.size.width

            // Apply the scaling transformation
            view.transform = CGAffineTransform(scaleX: scalingFactor, y: scalingFactor)
            self.superview?.insertSubview(view, belowSubview: self)
            
        case .fc_bayern_munich:
            
            let view = Shield_Spikes_Small.instanceFromNib()
            view.loadImage(data: data)
            let shieldContainerWidth = (self.superview?.frame.size.width ?? 0.0)
            let ratio = (63.0/37.0)
            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
            let scalingFactor = shieldContainerWidth / view.bounds.size.width

            // Apply the scaling transformation
            view.transform = CGAffineTransform(scaleX: scalingFactor, y: scalingFactor)
            self.superview?.insertSubview(view, belowSubview: self)
//            let newHeightByRatio = ratio * shieldContainerWidth
//            view.frame = CGRect(x: 0, y: -8, w: shieldContainerWidth, h: newHeightByRatio)
//            view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
//            self.superview?.insertSubview(view, belowSubview: self)
            
            
            
        default:
            break
        }
    }
    
    func setUp(){
        
    }
    
    /*
     override func updateConstraints() {
     
     handleShieldsLayout()
     
     super.updateConstraints()
     
     
     self.layoutIfNeeded()
     self.layoutSubviews()
     
     }
     
     override func layoutSubviews() {
     
     super.layoutSubviews()
     
     if (frame.size.width == 30 && frame.size.height == 39){
     
     var frame = self.frame
     frame = CGRect(x: frame.x, y: frame.y, width: 28, height: 40)
     self.frame = frame
     
     }
     
     self.imageViewShield.isHidden = /self.isHidden || self.alpha == 0
     debugPrint(self.alpha)
     }
     
     
     func handleShieldsLayout(){
     
     self.layoutIfNeeded()
     
     let heightConstraint1 = self.constraints.filter {
     $0.firstAttribute == NSLayoutConstraint.Attribute.height /// or other from `NSLayoutAttribute`
     }
     
     let widthConstraint1 = self.constraints.filter {
     $0.firstAttribute == NSLayoutConstraint.Attribute.width /// or other from `NSLayoutAttribute`
     }
     // do something with the constraints array, e.g.
     let heightC = heightConstraint1.count > 1 ? heightConstraint1.first(where: {$0.constant < 120}) : heightConstraint1.first
     let widthC = widthConstraint1.count > 1 ? widthConstraint1.first(where: {$0.constant < 120}) :widthConstraint1.first
     
     
     let height = frame.size.height//heightC?.constant ?? frame.size.height
     let width =  frame.size.width ///widthC?.constant
     
     if (width <= 0){
     return
     }
     
     let validWidths:[CGFloat] = [16.8,28,35,47.6,67.2,107.8]
     let validHeights:[CGFloat] = [24,40,50,68,96,154]
     
     if (validWidths.contains(width) && validHeights.contains(height)){
     return
     }
     
     switch (width){
     
     case 0...19: //elite small comment
     
     self.shieldWidth = 16.8
     self.shieldHeight = 24
     
     break
     
     case 20...34: //discover top check
     
     self.shieldWidth = 28
     self.shieldHeight = 40
     
     break
     
     case 35...40: //feed page
     
     self.shieldWidth = 35
     self.shieldHeight = 50
     
     break
     
     case 41...59: // to test check rating section
     
     self.shieldWidth = 47.6
     self.shieldHeight = 68
     
     
     case 65...80: //edit profile
     
     
     self.shieldWidth = 67.2
     self.shieldHeight = 96
     
     
     case 100...120: //Check players list
     
     
     self.shieldWidth = 107.8
     self.shieldHeight = 154
     
     break
     
     default:
     break
     
     }
     
     
     heightC?.isActive = false
     widthC?.isActive = false
     
     self.translatesAutoresizingMaskIntoConstraints = false
     
     let widthConstraint = NSLayoutConstraint(item: self, attribute: .width, relatedBy: .equal,
     toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: CGFloat(shieldWidth))
     
     let heightConstraint = NSLayoutConstraint(item: self, attribute: .height, relatedBy: .equal,
     toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: CGFloat(shieldHeight))
     
     
     NSLayoutConstraint.activate([widthConstraint, heightConstraint])
     
     self.setNeedsUpdateConstraints()
     
     self.layoutIfNeeded()
     
     }
     */
    
    func setBorderColor(color:UIColor){
        border.strokeColor = color.cgColor
    }
    
    /*
     func setUp() {
     
     // Create a CAShapeLayer
     self.isHidden = true
     let shapeLayer = CAShapeLayer()
     let path = createBezierPath()
     shapeLayer.path = path.cgPath
     
     // apply other properties related to the path
     shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
     shapeLayer.fillColor = UIColor.white.cgColor
     layer.mask = shapeLayer
     
     border.path          = path.cgPath
     border.lineWidth     = 2.0
     border.strokeColor   = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
     border.fillColor     = UIColor.clear.cgColor
     
     
     let shadowPath = UIBezierPath(rect: bounds)
     layer.masksToBounds = false
     layer.shadowColor = UIColor.black.cgColor
     layer.shadowOffset = CGSize(width: 0.0, height: 5.0)
     layer.shadowOpacity = 0.5
     layer.shadowPath = shadowPath.cgPath
     
     //        ez.runThisAfterDelay(seconds: 0.5) {
     
     //            self.imageViewShield.isHidden = self.isHidden
     
     //        }
     
     //        handleShieldsLayout()
     
     
     switch shieldType {
     case .Amateur:
     
     
     
     border.strokeColor = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
     case .KeyPlayer, .WorldClass, .Pro, .GOAT, .Legend:
     //            border.strokeColor = borderLayerColor.cgColor
     break
     default:
     border.strokeColor = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
     }
     
     self.isHidden = self.isHiddenDefault
     
     
     SetShield()
     
     layer.addSublayer(border)
     
     }
     
     private func SetShield(){
     
     self.imageViewShield.isHidden = /self.isHidden || self.alpha == 0
     
     if (self.shieldType != .Amateur && self.shieldType != .None){
     
     setShieldFrame()
     
     }else{
     
     self.imageViewShield.image = nil
     border.strokeColor = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
     
     }
     }
     
     private func setShieldFrame(){
     
     let width = frame.size.width
     
     switch (width){
     
     case 0...20: //elite small comment
     
     switch shieldType{
     
     case .GOAT:
     self.yPosition = -1.1 //goat
     shieldFrameWidth = 16.8 + 4
     shieldFrameHeight = 24 + 4
     case .KeyPlayer:
     self.yPosition = 0
     shieldFrameWidth = 16.8 + 5.5
     shieldFrameHeight = 24 + 5.5
     case .Legend:
     self.yPosition = 0
     shieldFrameWidth = 16.8 + 5.5
     shieldFrameHeight = 24 + 5.5
     case .Pro:
     self.yPosition = -1.1 //pro
     shieldFrameWidth = 16.8 + 7
     shieldFrameHeight = 24 + 7
     
     case .WorldClass:
     self.yPosition = 5.4//world class
     shieldFrameWidth = 16.8 + 5.5
     shieldFrameHeight = 24 + 5.5
     
     case .Amateur:
     break
     
     
     default:
     break
     }
     
     break
     
     case 20...34: //discover top check
     
     switch shieldType{
     
     case .GOAT:
     self.yPosition = -1.5 //goat
     shieldFrameWidth = 28 + 8
     shieldFrameHeight = 40 + 8
     case .KeyPlayer:
     self.yPosition = 0
     shieldFrameWidth = 37
     shieldFrameHeight = 49
     case .Legend:
     self.yPosition = 2 // legend
     shieldFrameWidth = 37
     shieldFrameHeight = 49
     case .Pro:
     self.yPosition = -1 //pro
     self.xPostion = -0.5 //pro
     shieldFrameWidth = 28 + 12.5
     shieldFrameHeight = 40 + 12.5
     
     case .WorldClass:
     self.yPosition = 7//world class
     shieldFrameWidth = 37
     shieldFrameHeight = 49
     
     case .Amateur:
     break
     
     
     default:
     break
     }
     
     
     break
     
     case 35...40: //feed page
     
     switch shieldType{
     
     case .GOAT:
     self.yPosition = -2 //goat
     shieldFrameWidth = 35 + 9
     shieldFrameHeight = 50 + 9
     case .KeyPlayer:
     self.yPosition = 0
     shieldFrameWidth = 35 + 11
     shieldFrameHeight = 50 + 11
     case .Legend:
     self.yPosition = 0
     shieldFrameWidth = 35 + 11
     shieldFrameHeight = 50 + 11
     case .Pro:
     self.yPosition = -1 //pro
     self.xPostion = -0.4 //pro
     shieldFrameWidth = 35 + 16
     shieldFrameHeight = 50 + 16
     
     case .WorldClass:
     self.yPosition = 9//world class
     shieldFrameWidth = 35 + 11
     shieldFrameHeight = 50 + 11
     
     case .Amateur:
     break
     
     
     default:
     break
     }
     
     break
     
     case 41...59: // to test check rating section
     
     switch shieldType{
     
     case .GOAT:
     self.yPosition = -3.5 // goat
     shieldFrameWidth = 47.6 + 11
     shieldFrameHeight = 68 + 11
     case .KeyPlayer:
     self.yPosition = 0
     shieldFrameWidth = 47.6 + 15
     shieldFrameHeight = 68 + 15
     case .Legend:
     yPosition = 3 //legend
     shieldFrameWidth = 47.6 + 15
     shieldFrameHeight = 68 + 15
     case .Pro:
     self.yPosition = -1.5 //pro
     self.xPostion = -0.5 //pro
     shieldFrameWidth = 47.6 + 22
     shieldFrameHeight = 68 + 22
     
     case .WorldClass:
     yPosition = 12//world class
     shieldFrameWidth = 47.6 + 15
     shieldFrameHeight = 68 + 15
     
     case .Amateur:
     break
     
     
     default:
     break
     }
     
     
     case 65...80: //edit profile
     
     switch shieldType{
     
     case .GOAT:
     self.yPosition = -5 //goat
     shieldFrameWidth = 67.2 + 16
     shieldFrameHeight = 96 + 16
     case .KeyPlayer:
     self.yPosition = 0
     shieldFrameWidth = 67.2 + 21
     shieldFrameHeight = 96 + 21
     case .Legend:
     yPosition = 4 // legend
     shieldFrameWidth = 67.2 + 21
     shieldFrameHeight = 96 + 21
     case .Pro:
     self.yPosition = -2 //pro
     self.xPostion = -0.7 //pro
     shieldFrameWidth = 67.2 + 29
     shieldFrameHeight = 96 + 29
     
     case .WorldClass:
     yPosition = 18//world class
     shieldFrameWidth = 67.2 + 21
     shieldFrameHeight = 96 + 21
     
     case .Amateur:
     break
     
     
     default:
     break
     }
     
     
     
     case 100...120: //Check players list
     
     switch shieldType{
     
     case .GOAT:
     self.yPosition = -8 //goat
     self.xPostion = -0.5 //goat
     shieldFrameWidth = 107.8 + 28
     shieldFrameHeight = 154 + 28
     case .KeyPlayer:
     self.yPosition = 0
     shieldFrameWidth = 107.8 + 34
     shieldFrameHeight = 154 + 34
     case .Legend:
     self.yPosition = 6 // legend
     
     shieldFrameWidth = 107.8 + 34
     shieldFrameHeight = 154 + 34
     case .Pro:
     self.yPosition = -3 //pro
     self.xPostion = -1 //pro
     shieldFrameWidth = 107.8 + 50
     shieldFrameHeight = 154 + 50
     
     case .WorldClass:
     yPosition = 28 //world class
     shieldFrameWidth = 107.8 + 34
     shieldFrameHeight = 154 + 34
     
     case .Amateur:
     break
     
     
     default:
     break
     }
     
     break
     
     default:
     break
     
     }
     
     if self.shieldType?.getBorderColor() != nil{
     self.border.strokeColor = self.shieldType?.getBorderColor()?.cgColor
     }
     
     ez.runThisAfterDelay(seconds: 0) { [weak self] in
     
     DispatchQueue.main.async {
     
     self?.imageViewShield.image = UIImage(named: ^self?.shieldType?.getFullImage())//"shield_world_class_full")
     
     self?.imageViewShield.isHidden = ^self?.isHidden || ^self?.alpha == 0
     
     self?.imageViewShield.frame = CGRect(x: 0, y: 0, width: ^self?.shieldFrameWidth, height: ^self?.shieldFrameHeight)
     self?.imageViewShield.center = self?.center ?? .zero
     self?.imageViewShield.centerY += ^self?.yPosition
     self?.imageViewShield.centerX = ^self?.centerX
     self?.imageViewShield.centerX += ^self?.xPostion
     
     self?.imageViewShield.layoutIfNeeded()
     self?.superview?.layoutSubviews()
     
     }
     
     }
     
     }
     */
    /*
     private func createBezierPath() -> UIBezierPath {
     
     let width = frame.size.width
     let height = frame.size.height
     
     let widthCenter = width/2
     let bottomEdgeY = height * 0.8
     let bootomCurvePoint = height * 0.9
     let curveEdgeX = width / 60
     let topEdgeY = height * 0.2
     let curveEdgeY = height / 60
     
     let path = UIBezierPath()
     path.move(to: CGPoint(x: widthCenter, y: height))
     path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
     controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
     controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
     path.addLine(to: CGPoint(x: 0, y: topEdgeY))
     path.addCurve(to: CGPoint(x: width, y: topEdgeY),
     controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
     controlPoint2: CGPoint(x: widthCenter, y: 0))
     path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
     path.addCurve(to: CGPoint(x: widthCenter, y: height),
     controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
     controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
     return path
     }
     */
}


//class GrintafyPlayerCardImageView: UIImageView {
//
//    var shieldType: JourneyType? = .Amateur
//    var shieldWidth:CGFloat = 0
//    var shieldHeight:CGFloat = 0
//    var shieldFrameWidth:CGFloat = 28
//    var shieldFrameHeight:CGFloat = 40
//    var yPosition:CGFloat = 0
//    var xPostion:CGFloat = 0
//
//    @IBInspectable var borderLayerColor: UIColor =  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
//    @IBInspectable var isHiddenDefault:Bool = false
//    @IBInspectable var width: CGFloat = 37
//    @IBInspectable var height: CGFloat = 63
//    var playerData:PlayerData?
//
//    lazy var imageViewShield:UIImageView = {
//
//        var imageView = UIImageView(frame: CGRect.zero)
//        imageView.contentMode = .scaleAspectFit
//        imageView.isHidden = true
//        self.superview?.insertSubview(imageView, aboveSubview: self)
//
//        return imageView
//
//    }()
//
//    override var isHidden: Bool{
//        didSet{
////            if (isHidden){
////                imageViewShield.isHidden = isHidden
////            }
//        }
//    }
//
//    let border = CAShapeLayer()
//    var imageData:ImageSDData? // This was huge complicated scene when need to change placeholder in all where app
//    var shield:Int? = 1{
//        didSet{
//            switch shield {
//            case 1:
//                self.shieldType = .Amateur
//                break
//            case 2:
//                self.shieldType = .KeyPlayer
//                break
//            case 3:
//                self.shieldType = .Pro
//                break
//            case 4:
//                self.shieldType = .WorldClass
//                break
//            case 5:
//                self.shieldType = .Legend
//                break
//            case 6:
//                self.shieldType = .GOAT
//                break
//            default:
//                self.shieldType = .None
//            }
//
////            shieldType = .WorldClass
//        }
//    }
//    var isPremium:Bool = false
//    var isFemale:Bool = false{
//        didSet{
//
//            if imageData != nil{
//
//                let placeHolderImage = isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
//
//                self.sd_setImage(with: imageData?.url, placeholderImage: placeHolderImage, options: imageData?.options ?? .highPriority, completed: imageData?.completed)
//            }
//
//            DispatchQueue.main.asyncAfter(deadline: .now() ) {
//                self.SetShield()
//            }
//
//        }
//    }
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//
//        self.isHidden = true
//        DispatchQueue.main.asyncAfter(deadline: .now()) {
//            self.setUp()
//        }
//    }
//    override init(image: UIImage?) {
//        super.init(image: image)
//        self.image = image
//    }
//
//    required init?(coder aDecoder: NSCoder) {
//        super.init(coder: aDecoder)
//
//        self.isHidden = true
//
//        DispatchQueue.main.asyncAfter(deadline: .now()) {
//            self.setUp()
//        }
//    }
//
////    func SetShield(){
////
////        let view = Shield_Green_Tiger_Small.instanceFromNib()
////        view.frame = CGRect(x: 0, y: -8, w: width, h: height)
//////        view.center = self.convert(self.center, from: view)
////        view.center = CGPoint(x: (self.superview?.frame.size.width ?? 0.0)  / 2,y: (self.superview?.frame.size.height ?? 0.0) / 2)
////        self.superview?.insertSubview(view, aboveSubview: self)
////
////    }
////
////    func setUp(){
////
////    }
//
//
//    override func updateConstraints() {
//
//        handleShieldsLayout()
//
//        super.updateConstraints()
//
//
//        self.layoutIfNeeded()
//        self.layoutSubviews()
//
//    }
//
//    override func layoutSubviews() {
//
//        super.layoutSubviews()
//
//        if (frame.size.width == 30 && frame.size.height == 39){
//
//            var frame = self.frame
//            frame = CGRect(x: frame.x, y: frame.y, width: 28, height: 40)
//            self.frame = frame
//
//        }
//
//        self.imageViewShield.isHidden = /self.isHidden || self.alpha == 0
//        debugPrint(self.alpha)
//    }
//
//
//    func handleShieldsLayout(){
//
//        self.layoutIfNeeded()
//
//        let heightConstraint1 = self.constraints.filter {
//            $0.firstAttribute == NSLayoutConstraint.Attribute.height /// or other from `NSLayoutAttribute`
//        }
//
//        let widthConstraint1 = self.constraints.filter {
//            $0.firstAttribute == NSLayoutConstraint.Attribute.width /// or other from `NSLayoutAttribute`
//        }
//        // do something with the constraints array, e.g.
//        let heightC = heightConstraint1.count > 1 ? heightConstraint1.first(where: {$0.constant < 120}) : heightConstraint1.first
//        let widthC = widthConstraint1.count > 1 ? widthConstraint1.first(where: {$0.constant < 120}) :widthConstraint1.first
//
//
//        let height = frame.size.height//heightC?.constant ?? frame.size.height
//        let width =  frame.size.width ///widthC?.constant
//
//        if (width <= 0){
//            return
//        }
//
//        let validWidths:[CGFloat] = [16.8,28,35,47.6,67.2,107.8]
//        let validHeights:[CGFloat] = [24,40,50,68,96,154]
//
//        if (validWidths.contains(width) && validHeights.contains(height)){
//            return
//        }
//
//        switch (width){
//
//        case 0...19: //elite small comment
//
//            self.shieldWidth = 16.8
//            self.shieldHeight = 24
//
//            break
//
//        case 20...34: //discover top check
//
//            self.shieldWidth = 28
//            self.shieldHeight = 40
//
//            break
//
//        case 35...40: //feed page
//
//            self.shieldWidth = 35
//            self.shieldHeight = 50
//
//            break
//
//        case 41...59: // to test check rating section
//
//            self.shieldWidth = 47.6
//            self.shieldHeight = 68
//
//
//        case 65...80: //edit profile
//
//
//            self.shieldWidth = 67.2
//            self.shieldHeight = 96
//
//
//        case 100...120: //Check players list
//
//
//            self.shieldWidth = 107.8
//            self.shieldHeight = 154
//
//            break
//
//        default:
//            break
//
//        }
//
//
//        heightC?.isActive = false
//        widthC?.isActive = false
//
//        self.translatesAutoresizingMaskIntoConstraints = false
//
//        let widthConstraint = NSLayoutConstraint(item: self, attribute: .width, relatedBy: .equal,
//                                                 toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: CGFloat(shieldWidth))
//
//        let heightConstraint = NSLayoutConstraint(item: self, attribute: .height, relatedBy: .equal,
//                                                  toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: CGFloat(shieldHeight))
//
//
//        NSLayoutConstraint.activate([widthConstraint, heightConstraint])
//
//        self.setNeedsUpdateConstraints()
//
//        self.layoutIfNeeded()
//
//    }
//
//
//    func setBorderColor(color:UIColor){
//        border.strokeColor = color.cgColor
//    }
//
//
//    func setUp() {
//
//        // Create a CAShapeLayer
//        self.isHidden = true
//        let shapeLayer = CAShapeLayer()
//        let path = createBezierPath()
//        shapeLayer.path = path.cgPath
//
//        // apply other properties related to the path
//        shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
//        shapeLayer.fillColor = UIColor.white.cgColor
//        layer.mask = shapeLayer
//
//        border.path          = path.cgPath
//        border.lineWidth     = 2.0
//        border.strokeColor   = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
//        border.fillColor     = UIColor.clear.cgColor
//
//
//        let shadowPath = UIBezierPath(rect: bounds)
//        layer.masksToBounds = false
//        layer.shadowColor = UIColor.black.cgColor
//        layer.shadowOffset = CGSize(width: 0.0, height: 5.0)
//        layer.shadowOpacity = 0.5
//        layer.shadowPath = shadowPath.cgPath
//
////        ez.runThisAfterDelay(seconds: 0.5) {
//
////            self.imageViewShield.isHidden = self.isHidden
//
////        }
//
////        handleShieldsLayout()
//
//
//        switch shieldType {
//        case .Amateur:
//
//
//
//            border.strokeColor = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
//        case .KeyPlayer, .WorldClass, .Pro, .GOAT, .Legend:
////            border.strokeColor = borderLayerColor.cgColor
//            break
//        default:
//            border.strokeColor = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
//        }
//
//        self.isHidden = self.isHiddenDefault
//
//
//        SetShield()
//
//        layer.addSublayer(border)
//
//    }
//
//    private func SetShield(){
//
//        self.imageViewShield.isHidden = /self.isHidden || self.alpha == 0
//
//        if (self.shieldType != .Amateur && self.shieldType != .None){
//
//            setShieldFrame()
//
//        }else{
//
//            self.imageViewShield.image = nil
//            border.strokeColor = isPremium ? UIColor(hexString: "#F9C924").cgColor : playerData?.isFemale ?? isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
//
//        }
//    }
//
//    private func setShieldFrame(){
//
//        let width = frame.size.width
//
//        switch (width){
//
//        case 0...20: //elite small comment
//
//            switch shieldType{
//
//            case .GOAT:
//                self.yPosition = -1.1 //goat
//                shieldFrameWidth = 16.8 + 4
//                shieldFrameHeight = 24 + 4
//            case .KeyPlayer:
//                self.yPosition = 0
//                shieldFrameWidth = 16.8 + 5.5
//                shieldFrameHeight = 24 + 5.5
//            case .Legend:
//                self.yPosition = 0
//                shieldFrameWidth = 16.8 + 5.5
//                shieldFrameHeight = 24 + 5.5
//            case .Pro:
//                self.yPosition = -1.1 //pro
//                shieldFrameWidth = 16.8 + 7
//                shieldFrameHeight = 24 + 7
//
//            case .WorldClass:
//                self.yPosition = 5.4//world class
//                shieldFrameWidth = 16.8 + 5.5
//                shieldFrameHeight = 24 + 5.5
//
//            case .Amateur:
//                break
//
//
//            default:
//                break
//            }
//
//            break
//
//        case 20...34: //discover top check
//
//            switch shieldType{
//
//            case .GOAT:
//                self.yPosition = -1.5 //goat
//                shieldFrameWidth = 28 + 8
//                shieldFrameHeight = 40 + 8
//            case .KeyPlayer:
//                self.yPosition = 0
//                shieldFrameWidth = 37
//                shieldFrameHeight = 49
//            case .Legend:
//                self.yPosition = 2 // legend
//                shieldFrameWidth = 37
//                shieldFrameHeight = 49
//            case .Pro:
//                self.yPosition = -1 //pro
//                self.xPostion = -0.5 //pro
//                shieldFrameWidth = 28 + 12.5
//                shieldFrameHeight = 40 + 12.5
//
//            case .WorldClass:
//                self.yPosition = 7//world class
//                shieldFrameWidth = 37
//                shieldFrameHeight = 49
//
//            case .Amateur:
//                break
//
//
//            default:
//                break
//            }
//
//
//            break
//
//        case 35...40: //feed page
//
//            switch shieldType{
//
//            case .GOAT:
//                self.yPosition = -2 //goat
//                shieldFrameWidth = 35 + 9
//                shieldFrameHeight = 50 + 9
//            case .KeyPlayer:
//                self.yPosition = 0
//                shieldFrameWidth = 35 + 11
//                shieldFrameHeight = 50 + 11
//            case .Legend:
//                self.yPosition = 0
//                shieldFrameWidth = 35 + 11
//                shieldFrameHeight = 50 + 11
//            case .Pro:
//                self.yPosition = -1 //pro
//                self.xPostion = -0.4 //pro
//                shieldFrameWidth = 35 + 16
//                shieldFrameHeight = 50 + 16
//
//            case .WorldClass:
//                self.yPosition = 9//world class
//                shieldFrameWidth = 35 + 11
//                shieldFrameHeight = 50 + 11
//
//            case .Amateur:
//                break
//
//
//            default:
//                break
//            }
//
//            break
//
//        case 41...59: // to test check rating section
//
//            switch shieldType{
//
//            case .GOAT:
//                self.yPosition = -3.5 // goat
//                shieldFrameWidth = 47.6 + 11
//                shieldFrameHeight = 68 + 11
//            case .KeyPlayer:
//                self.yPosition = 0
//                shieldFrameWidth = 47.6 + 15
//                shieldFrameHeight = 68 + 15
//            case .Legend:
//                yPosition = 3 //legend
//                shieldFrameWidth = 47.6 + 15
//                shieldFrameHeight = 68 + 15
//            case .Pro:
//                self.yPosition = -1.5 //pro
//                self.xPostion = -0.5 //pro
//                shieldFrameWidth = 47.6 + 22
//                shieldFrameHeight = 68 + 22
//
//            case .WorldClass:
//                yPosition = 12//world class
//                shieldFrameWidth = 47.6 + 15
//                shieldFrameHeight = 68 + 15
//
//            case .Amateur:
//                break
//
//
//            default:
//                break
//            }
//
//
//        case 65...80: //edit profile
//
//            switch shieldType{
//
//            case .GOAT:
//                self.yPosition = -5 //goat
//                shieldFrameWidth = 67.2 + 16
//                shieldFrameHeight = 96 + 16
//            case .KeyPlayer:
//                self.yPosition = 0
//                shieldFrameWidth = 67.2 + 21
//                shieldFrameHeight = 96 + 21
//            case .Legend:
//                yPosition = 4 // legend
//                shieldFrameWidth = 67.2 + 21
//                shieldFrameHeight = 96 + 21
//            case .Pro:
//                self.yPosition = -2 //pro
//                self.xPostion = -0.7 //pro
//                shieldFrameWidth = 67.2 + 29
//                shieldFrameHeight = 96 + 29
//
//            case .WorldClass:
//                yPosition = 18//world class
//                shieldFrameWidth = 67.2 + 21
//                shieldFrameHeight = 96 + 21
//
//            case .Amateur:
//                break
//
//
//            default:
//                break
//            }
//
//
//
//        case 100...120: //Check players list
//
//            switch shieldType{
//
//            case .GOAT:
//                self.yPosition = -8 //goat
//                self.xPostion = -0.5 //goat
//                shieldFrameWidth = 107.8 + 28
//                shieldFrameHeight = 154 + 28
//            case .KeyPlayer:
//                self.yPosition = 0
//                shieldFrameWidth = 107.8 + 34
//                shieldFrameHeight = 154 + 34
//            case .Legend:
//                self.yPosition = 6 // legend
//
//                shieldFrameWidth = 107.8 + 34
//                shieldFrameHeight = 154 + 34
//            case .Pro:
//                self.yPosition = -3 //pro
//                self.xPostion = -1 //pro
//                shieldFrameWidth = 107.8 + 50
//                shieldFrameHeight = 154 + 50
//
//            case .WorldClass:
//                yPosition = 28 //world class
//                shieldFrameWidth = 107.8 + 34
//                shieldFrameHeight = 154 + 34
//
//            case .Amateur:
//                break
//
//
//            default:
//                break
//            }
//
//            break
//
//        default:
//            break
//
//        }
//
//        if self.shieldType?.getBorderColor() != nil{
//            self.border.strokeColor = self.shieldType?.getBorderColor()?.cgColor
//        }
//
//        ez.runThisAfterDelay(seconds: 0) { [weak self] in
//
//            DispatchQueue.main.async {
//
//                self?.imageViewShield.image = UIImage(named: ^self?.shieldType?.getFullImage())//"shield_world_class_full")
//
//                self?.imageViewShield.isHidden = ^self?.isHidden || ^self?.alpha == 0
//
//                self?.imageViewShield.frame = CGRect(x: 0, y: 0, width: ^self?.shieldFrameWidth, height: ^self?.shieldFrameHeight)
//                self?.imageViewShield.center = self?.center ?? .zero
//                self?.imageViewShield.centerY += ^self?.yPosition
//                self?.imageViewShield.centerX = ^self?.centerX
//                self?.imageViewShield.centerX += ^self?.xPostion
//
//                self?.imageViewShield.layoutIfNeeded()
//                self?.superview?.layoutSubviews()
//
//            }
//
//        }
//
//    }
//
//
//    private func createBezierPath() -> UIBezierPath {
//
//        let width = frame.size.width
//        let height = frame.size.height
//
//        let widthCenter = width/2
//        let bottomEdgeY = height * 0.8
//        let bootomCurvePoint = height * 0.9
//        let curveEdgeX = width / 60
//        let topEdgeY = height * 0.2
//        let curveEdgeY = height / 60
//
//        let path = UIBezierPath()
//        path.move(to: CGPoint(x: widthCenter, y: height))
//        path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
//                      controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
//                      controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
//        path.addLine(to: CGPoint(x: 0, y: topEdgeY))
//        path.addCurve(to: CGPoint(x: width, y: topEdgeY),
//                      controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
//                      controlPoint2: CGPoint(x: widthCenter, y: 0))
//        path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
//        path.addCurve(to: CGPoint(x: widthCenter, y: height),
//                      controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
//                      controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
//        return path
//    }
//
//}

extension GrintafyPlayerCard {
    
    func setCardData(userData: PlayerLoginData?,isCheckFemale:Bool = true) {
        
        lblName?.text = userData?.fullName
        
        if let playerRating = userData?.avgRating?.toFloat(),
           let liveRating = userData?.liveRating?.toFloat(),
           liveRating != 0,
           GLiveConstants.isGliveEnabled {
            
            
            let avgRating = ((playerRating + liveRating)/2)
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let avgRating = ^userData?.avgRating?.toFloat()
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        let countryObj = userData?.nationalityObj//CountryPicker.shared.getCountryObj(userData?.nationality)
        lblNationality?.text = ^userData?.isDeleted ? "--" : countryObj?.emoji
        let position = L102Language.isRTL ? userData?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
        lblPosition?.text = ^userData?.isDeleted ? "--" : position
//        if (lblPosition?.text == "-".localized){
//            lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
        //        imgNationality?.image = userData?.nationality?.flag
        imgPlayer?.loadImageWithUrl(with: userData?.profilePicURL?.thumbnail?.url,
                                    placeholderImage: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                                    options: .highPriority,
                                    completed: nil)
        
        if (isCheckFemale){
            
            self.shield = ^userData?.shield
            self.isFemale = ^userData?.isFemale
            
        }
        
        if (^userData?.isDeleted){
            borderLayerColor = UIColor.init(hexString: "#656565")
        }
        
        //        imgPlayer?.addTapGesture(action: { (_) in
        //            userData?.openProfile()
        //        })
        let username = userData?.userName?.usernameFormat ?? ""
        let cityStr = (L102Language.isRTL ? userData?.city?.ar : userData?.city?.en) ?? ""
        
        let dob = userData?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        let age = "\(myDOB.age) " + "yrs".localized
        //        let combinedString = [age, cityStr].reduce(username) { (resultString, str) -> String in
        //            if str != "" {
        //                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
        //            }
        //            return resultString
        //        }
        
        
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString,age,str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        
        lblUserName?.text = combinedString
        updateSkills(profileData: userData)
    }
    
    
    func setCardData(userData: ProfileData?,isCheckFemale:Bool = true) {
        
        lblName?.text = userData?.fullName
        
        if let playerRating = userData?.avgRating?.toFloat(),
           let liveRating = userData?.liveRating?.toFloat(),
           liveRating != 0,
           GLiveConstants.isGliveEnabled {
            
            
            let avgRating = ((playerRating + liveRating)/2)
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let avgRating = ^userData?.avgRating?.toFloat()
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        let countryObj = userData?.nationality//CountryPicker.shared.getCountryObj(userData?.nationality)
        lblNationality?.text = ^userData?.isDeleted ? "--" : countryObj?.emoji
        let position = L102Language.isRTL ? userData?.positions?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.positions?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
        lblPosition?.text = ^userData?.isDeleted ? "--" : position
//        if (lblPosition?.text == "Not Set".localized){
//            lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
        //        imgNationality?.image = userData?.nationality?.flag
        imgPlayer?.loadImageWithUrl(with: userData?.profilePic?.thumbnail?.url,
                                    placeholderImage: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                                    options: .highPriority,
                                    completed: nil)
        
        if (isCheckFemale){
            
            self.shield = ^userData?.shield
            self.isFemale = ^userData?.isFemale
            
        }
        
        if (^userData?.isDeleted){
            borderLayerColor = UIColor.init(hexString: "#656565")
        }
        
        //        imgPlayer?.addTapGesture(action: { (_) in
        //            userData?.openProfile()
        //        })
        let username = userData?.userName?.usernameFormat ?? ""
        let cityStr = (L102Language.isRTL ? userData?.city?.ar : userData?.city?.en) ?? ""
        
        let dob = userData?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        let age = "\(myDOB.age) " + "yrs".localized
        //        let combinedString = [age, cityStr].reduce(username) { (resultString, str) -> String in
        //            if str != "" {
        //                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
        //            }
        //            return resultString
        //        }
        
        
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString,age,str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        
        lblUserName?.text = combinedString
        updateSkills(profileData: userData)
    }
    
    
    func updateManOfTheMatchData(userData: ManOfMatchDetail?,isCheckFemale:Bool = true) {
        
        
        lblName?.text = userData?.fullName
        
        if let playerRating = userData?.avgRating?.toFloat(),
           let liveRating = userData?.liveRating?.toFloat(),
           liveRating != 0,
           GLiveConstants.isGliveEnabled {
            
            
            let avgRating = ((playerRating + liveRating)/2)
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let avgRating = ^userData?.avgRating?.toFloat()
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        let countryObj = CountryPicker.shared.getCountryObj(userData?.nationality)
        lblNationality?.text = ^userData?.isDeleted ? "--" : countryObj?.emoji
        let position = L102Language.isRTL ? userData?.positions?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.positions?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
        lblPosition?.text = ^userData?.isDeleted ? "--" : position
//        if (lblPosition?.text == "Not Set".localized){
//            lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
        //        imgNationality?.image = userData?.nationality?.flag
        imgPlayer?.loadImageWithUrl(with: userData?.profilePic?.thumbnail?.url,
                                    placeholderImage: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                                    options: .highPriority,
                                    completed: nil)
        
        if (isCheckFemale){
            
            self.shield = ^userData?.shield
            self.isFemale = ^userData?.isFemale
            
        }
        
        if (^userData?.isDeleted){
            borderLayerColor = UIColor.init(hexString: "#656565")
            
        }
        
        imgPlayer?.addTapGesture(action: { (_) in
            userData?.openProfile()
        })
        let username = userData?.userName?.usernameFormat ?? ""
        let cityStr = (L102Language.isRTL ? userData?.city?.ar : userData?.city?.en) ?? ""
        
        let dob = userData?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        let age = "\(myDOB.age) " + "yrs".localized
        //        let combinedString = [age, cityStr].reduce(username) { (resultString, str) -> String in
        //            if str != "" {
        //                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
        //            }
        //            return resultString
        //        }
        
        
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString,age,str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        
        lblUserName?.text = combinedString
        updateSkills(obj: userData)
    }
    
    
    func updateManOfTheMatchEliteData(userData: ManOfMatchDetail?,isCheckFemale:Bool = true) {
        
        
        lblName?.text = userData?.fullName
        
        if let playerRating = userData?.avgRating?.toFloat(),
           let liveRating = userData?.liveRating?.toFloat(),
           liveRating != 0,
           GLiveConstants.isGliveEnabled {
            
            
            let avgRating = ((playerRating + liveRating)/2)
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let avgRating = ^userData?.avgRating?.toFloat()
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        
        let countryObj = CountryPicker.shared.getCountryObj(userData?.nationality)
        lblNationality?.text = ^userData?.isDeleted ? "--" : countryObj?.emoji
        let position = L102Language.isRTL ? userData?.positions?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.positions?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
        lblPosition?.text = ^userData?.isDeleted ? "--" : position
//        if (lblPosition?.text == "Not Set".localized){
//            lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
        //        imgNationality?.image = userData?.nationality?.flag
        imgPlayer?.loadImageWithUrl(with: userData?.profilePic?.thumbnail?.url,
                                    placeholderImage: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                                    options: .highPriority,
                                    completed: nil)
        
        if (isCheckFemale){
            
            self.shield = ^userData?.shield
            self.isFemale = ^userData?.isFemale
            
        }
        
        if (^userData?.isDeleted){
            borderLayerColor = UIColor.init(hexString: "#656565")
            
        }
        
        imgPlayer?.addTapGesture(action: { (_) in
            userData?.openProfile()
        })
        let username = userData?.userName?.usernameFormat ?? ""
        let cityStr = (L102Language.isRTL ? userData?.city?.ar : userData?.city?.en) ?? ""
        
        let dob = userData?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        let age = "\(myDOB.age) " + "yrs".localized
        //        let combinedString = [age, cityStr].reduce(username) { (resultString, str) -> String in
        //            if str != "" {
        //                return [resultString, str.avoidArabicIssue].joined(separator: " · ")
        //            }
        //            return resultString
        //        }
        
        
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString,age,str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        
        lblUserName?.text = combinedString
        updateEliteSkills(obj: userData)
    }
    
    func updateManOfTheMatchData(userData: VoteFeed?,isCheckFemale:Bool = true) {
        
        lblName?.text = userData?.createdByUserName
        
        if let playerRating = userData?.avgRating?.toFloat(),
           let liveRating = userData?.liveRating?.toFloat(),
           liveRating != 0,
           GLiveConstants.isGliveEnabled {
            
            
            let avgRating = ((playerRating + liveRating)/2)
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
        }
        else {
            let avgRating = ^userData?.avgRating?.toFloat()
            lblOverallRating?.text = String(format: "%.0f", (^(avgRating) * 20))
            imgOverAllRating?.image = #imageLiteral(resourceName: "ic_star_small_12px")
        }
        let countryObj = CountryPicker.shared.getCountryObj(userData?.nationality)
        lblNationality?.text = ^userData?.isDeleted ? "--" : countryObj?.emoji
        let position = L102Language.isRTL ? userData?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userData?._id) : userData?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userData?._id)
        lblPosition?.text = ^userData?.isDeleted ? "--" : position
//        if (lblPosition?.text == "Not Set".localized){
//            lblPosition?.font = R.font.circularStdBook(size: 14)
//        }
        //        imgNationality?.image = userData?.nationality?.flag
        imgPlayer?.loadImageWithUrl(with: userData?.createdByimage?.thumbnail?.url,
                                    placeholderImage: ^userData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"),
                                    options: .highPriority,
                                    completed: nil)
        
        if (isCheckFemale){
            
            self.shield = ^userData?.shield
            self.isFemale = ^userData?.isFemale
            
        }
        
        imgPlayer?.addTapGesture(action: { (_) in
            userData?.openProfile()
        })
        
        let username = userData?.userName?.usernameFormat ?? ""
        let cityStr = (L102Language.isRTL ? userData?.city?.ar : userData?.city?.en) ?? ""
        
        let dob = userData?.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        let age = "\(myDOB.age) " + "yrs".localized
        
        let ageGroup = checkAgeGroup(age:myDOB.age)
        lblAgeGroup?.text = ^userData?.isDeleted ? "--" : ageGroup
        
        let combinedString = [cityStr].reduce(username) { (resultString, str) -> String in
            if str != "" {
                return [resultString,str.avoidArabicIssue].joined(separator: " · ")
                //                return [resultString,age,str.avoidArabicIssue].joined(separator: " · ")
            }
            return resultString
        }
        
        lblUserName?.text = combinedString
        updateSkills(obj: userData)
    }
    
    func updateSkills(profileData:PlayerLoginData?) {
        let obj = profileData
        
        lblSkillSpeed?.text = [(Double(^obj?.speed) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillShooting?.text = [(Double(^obj?.shooting) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDribbling?.text = [(Double(^obj?.dribbling) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPassing?.text = [(Double(^obj?.passing) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillStamina?.text = [(Double(^obj?.stamina) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGrinta?.text = [(Double(^obj?.attitude) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblSkillDefending?.text = [(Double(^obj?.defence) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            lblSkillDribbling?.text = ^lblSkillDefending?.text
            lblSkillShooting?.text = ^lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDribbling?.text = isDefend ? ^lblSkillDefending?.text : ^lblSkillGoalKeeping?.text
        }
    }
    
    func updateSkills(profileData:ProfileData?) {
        let obj = profileData?.stats
        
        lblSkillSpeed?.text = [(Double(^obj?.speed) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillShooting?.text = [(Double(^obj?.shooting) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDribbling?.text = [(Double(^obj?.dribbling) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPassing?.text = [(Double(^obj?.passing) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillStamina?.text = [(Double(^obj?.stamina) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGrinta?.text = [(Double(^obj?.attitude) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblSkillDefending?.text = [(Double(^obj?.defence) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^profileData?.position?.primary?.codeEn
        let secondaryPositionCode = ^profileData?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            lblSkillDribbling?.text = ^lblSkillDefending?.text
            lblSkillShooting?.text = ^lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDribbling?.text = isDefend ? ^lblSkillDefending?.text : ^lblSkillGoalKeeping?.text
        }
    }
    
    func updateEliteSkills(obj: ManOfMatchDetail?) {
        lblSkillSpeed?.text = [(Double(^obj?.speed1) ?? 0.0).ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillShooting?.text = [(Double(^obj?.shooting1) ?? 0.0).ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDribbling?.text = [(Double(^obj?.dribbling1) ?? 0.0).ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPassing?.text = [(Double(^obj?.passing1) ?? 0.0).ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillStamina?.text = [(Double(^obj?.stamina1) ?? 0.0).ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGrinta?.text = [(Double(^obj?.attitude1) ?? 0.0).ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblSkillDefending?.text = [(Double(^obj?.defense1) ?? 0.0).ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblSkillGoalKeeping?.text = [(Double(^obj?.goalKeeping1) ?? 0.0).ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.positions?.primary?.codeEn
        let secondaryPositionCode = ^obj?.positions?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            lblSkillDribbling?.text = lblSkillDefending?.text
            lblSkillShooting?.text = lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDribbling?.text = isDefend ? lblSkillDefending?.text : lblSkillGoalKeeping?.text
        }
    }
    
    private func updateSkills(obj: ManOfMatchDetail?) {
        lblSkillSpeed?.text = [^obj?.speed?.ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillShooting?.text = [^obj?.shooting?.ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDribbling?.text = [^obj?.dribbling?.ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPassing?.text = [^obj?.passing?.ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillStamina?.text = [^obj?.stamina?.ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGrinta?.text = [^obj?.attitude?.ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblSkillDefending?.text = [^obj?.defense?.ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblSkillGoalKeeping?.text = [^obj?.goalKeeping?.ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.positions?.primary?.codeEn
        let secondaryPositionCode = ^obj?.positions?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            lblSkillDribbling?.text = lblSkillDefending?.text
            lblSkillShooting?.text = lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDribbling?.text = isDefend ? lblSkillDefending?.text : lblSkillGoalKeeping?.text
        }
    }
    
    private func updateSkills(obj: VoteFeed?) {
        lblSkillSpeed?.text = [^obj?.speed?.ratingMultiplyTwenty, "PAC"].joined(separator: " ")
        lblSkillShooting?.text = [^obj?.shooting?.ratingMultiplyTwenty, "SHO"].joined(separator: " ")
        lblSkillDribbling?.text = [^obj?.dribbling?.ratingMultiplyTwenty, "DRI"].joined(separator: " ")
        lblSkillPassing?.text = [^obj?.passing?.ratingMultiplyTwenty, "PAS"].joined(separator: " ")
        lblSkillStamina?.text = [^obj?.stamina?.ratingMultiplyTwenty, "STM"].joined(separator: " ")
        lblSkillGrinta?.text = [^obj?.attitude?.ratingMultiplyTwenty, "GRT"].joined(separator: " ")
        lblSkillDefending?.text = [^obj?.defense?.ratingMultiplyTwenty, "DEF"].joined(separator: " ")
        lblSkillGoalKeeping?.text = [^obj?.goalKeeping?.ratingMultiplyTwenty, "GKR"].joined(separator: " ")
        
        let primaryPositionCode = ^obj?.position?.primary?.codeEn
        let secondaryPositionCode = ^obj?.position?.secondary?.codeEn
        
        let isDefend = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        let isGoalKeeping = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
        
        if isDefend && isGoalKeeping {
            lblSkillDribbling?.text = lblSkillDefending?.text
            lblSkillShooting?.text = lblSkillGoalKeeping?.text
        }
        else if isDefend || isGoalKeeping {
            lblSkillDribbling?.text = isDefend ? lblSkillDefending?.text : lblSkillGoalKeeping?.text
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



class GrintafyPlayerCardImageView2: UIImageView {
    
    var shieldType: JourneyType?
    
    @IBInspectable var borderLayerColor: UIColor =  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    @IBInspectable var isHiddenDefault:Bool = false
    
    let border = CAShapeLayer()
    var imageData:ImageSDData? // This was huge complicated scene when need to change placeholder in all where app
    var isFemale:Bool = false{
        didSet{
            
            if imageData != nil{
                
                let placeHolderImage = isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                
                self.sd_setImage(with: imageData?.url, placeholderImage: placeHolderImage, options: imageData?.options ?? .highPriority, completed: imageData?.completed)
            }
            
            
            border.strokeColor =  isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
            
        }
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.setUp()
        }
    }
    override init(image: UIImage?) {
        super.init(image: image)
        self.image = image
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        
        DispatchQueue.main.asyncAfter(deadline: .now() ) {
            self.setUp()
        }
    }
    
    func setBorderColor(color:UIColor){
        border.strokeColor = color.cgColor
    }
    
    func setUp() {
        // Create a CAShapeLayer
        self.isHidden = true
        let shapeLayer = CAShapeLayer()
        let path = createBezierPath()
        shapeLayer.path = path.cgPath
        
        // apply other properties related to the path
        shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        shapeLayer.fillColor = UIColor.white.cgColor
        layer.mask = shapeLayer
        
        border.path          = path.cgPath
        border.lineWidth     = 3.0
        border.strokeColor   = isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        border.fillColor     = UIColor.clear.cgColor
        layer.addSublayer(border)
        
        let shadowPath = UIBezierPath(rect: bounds)
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0.0, height: 5.0)
        layer.shadowOpacity = 0.5
        layer.shadowPath = shadowPath.cgPath
        self.isHidden = isHiddenDefault
        
        switch shieldType {
        case .Amateur:
            border.strokeColor = isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        case .KeyPlayer, .WorldClass, .Pro, .GOAT, .Legend:
            border.strokeColor = borderLayerColor.cgColor
        default:
            border.strokeColor = isFemale ? UIColor(hexString: "#D04373").cgColor : borderLayerColor.cgColor
        }
    }
    
    private func createBezierPath() -> UIBezierPath {
        
        let width = frame.size.width
        let height = frame.size.height
        
        let widthCenter = width/2
        let bottomEdgeY = height * 0.8
        let bootomCurvePoint = height * 0.9
        let curveEdgeX = width / 60
        let topEdgeY = height * 0.2
        let curveEdgeY = height / 60
        
        let path = UIBezierPath()
        path.move(to: CGPoint(x: widthCenter, y: height))
        path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
                      controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
        path.addLine(to: CGPoint(x: 0, y: topEdgeY))
        path.addCurve(to: CGPoint(x: width, y: topEdgeY),
                      controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
                      controlPoint2: CGPoint(x: widthCenter, y: 0))
        path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
        path.addCurve(to: CGPoint(x: widthCenter, y: height),
                      controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
        
        return path
    }
    
    
    
}

class GrintafyBlurCardView: UIVisualEffectView {
    
    let border = CAShapeLayer()
    var shieldType: JourneyType? = .None
    
    //    override init(frame: CGRect) {
    ////        super.init(frame: frame)
    //        setUp()
    //    }
    
    override init(effect: UIVisualEffect?) {
        super.init(effect: effect)
        
        setUp()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setUp()
    }
    
    func setUp() {
        // Create a CAShapeLayer
        let shapeLayer = CAShapeLayer()
        let path = createBezierPath()
        shapeLayer.path = path.cgPath
        
        // apply other properties related to the path
        shapeLayer.strokeColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        shapeLayer.fillColor = UIColor.white.cgColor
        layer.mask = shapeLayer
        
        border.path          = path.cgPath
        border.lineWidth     = 5.0
        border.fillColor     = UIColor.clear.cgColor
        layer.addSublayer(border)
    }
    
    private func createBezierPath() -> UIBezierPath {
        
        let width = frame.size.width
        let height = frame.size.height
        
        let widthCenter = width/2
        let bottomEdgeY = height * 0.8
        let bootomCurvePoint = height * 0.9
        let curveEdgeX = width / 60
        let topEdgeY = height * 0.2
        let curveEdgeY = height / 60
        
        let path = UIBezierPath()
        path.move(to: CGPoint(x: widthCenter, y: height))
        path.addCurve(to: CGPoint(x: 0, y: bottomEdgeY),
                      controlPoint1: CGPoint(x: curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: 0, y: bootomCurvePoint))
        path.addLine(to: CGPoint(x: 0, y: topEdgeY))
        path.addCurve(to: CGPoint(x: width, y: topEdgeY),
                      controlPoint1: CGPoint(x: widthCenter, y: curveEdgeY),
                      controlPoint2: CGPoint(x: widthCenter, y: 0))
        path.addLine(to: CGPoint(x: width, y: bottomEdgeY))
        path.addCurve(to: CGPoint(x: widthCenter, y: height),
                      controlPoint1: CGPoint(x: width - curveEdgeX, y: bootomCurvePoint),
                      controlPoint2: CGPoint(x: width, y: bootomCurvePoint))
        return path
    }
}

extension UIImage {
    
    func blur(_ radius: Double) -> UIImage? {
        if let img = CIImage(image: self) {
            return UIImage(ciImage: img.applyingGaussianBlur(sigma: radius))
        }
        return nil
    }
}


class CustomBlurView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    private func commonInit() {
        // Create a CALayer for the Gaussian blur effect
        let blurLayer = CALayer()
        blurLayer.frame = bounds
        
        // Apply the Gaussian blur effect to the layer
        let blurFilter = CIFilter(name: "CIGaussianBlur")
        blurFilter?.setValue(20.0, forKey: kCIInputRadiusKey) // Adjust the radius as needed
        blurLayer.backgroundFilters = [blurFilter].compactMap { $0 }
        
        // Add the blur layer as a sublayer
        layer.addSublayer(blurLayer)
    }
}

extension UIView {
     func applyGaussianBlurToLayer() {
            // Create a CIImage from the layer's content
            UIGraphicsBeginImageContextWithOptions(bounds.size, false, UIScreen.main.scale)
            layer.render(in: UIGraphicsGetCurrentContext()!)
            let image = UIGraphicsGetImageFromCurrentImageContext()
            UIGraphicsEndImageContext()
            let ciImage = CIImage(image: image!)
            
            // Apply Gaussian blur filter to the CIImage
            let blurFilter = CIFilter(name: "CIGaussianBlur")
            blurFilter?.setValue(ciImage, forKey: kCIInputImageKey)
            blurFilter?.setValue(10.0, forKey: kCIInputRadiusKey) // Adjust the blur radius as needed
            
            let context = CIContext(options: nil)
            if let outputImage = blurFilter?.outputImage,
                let blurredCGImage = context.createCGImage(outputImage, from: ciImage!.extent) {
                layer.contents = blurredCGImage
            }
        }
}
extension CALayer {
    func toImage() -> CGImage? {
        let scale = UIScreen.main.scale
        UIGraphicsBeginImageContextWithOptions(self.bounds.size, false, scale)
        defer { UIGraphicsEndImageContext() }

        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        render(in: context)
        return context.makeImage()
    }
}
