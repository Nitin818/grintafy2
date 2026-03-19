//
//  ChooseACardCollectionViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 23/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ChooseACardCollectionViewCell: FSPagerViewCell {

    var isLastItem = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
    //    self.layer.cornerRadius = 15
    }
    
    override func layoutSubviews() {
       //self.layer.cornerRadius = 15
    }
    
    func getShieldView(centerPoint:CGPoint,shield:Big_Shield_Base,shieldScale:CGAffineTransform,backgroundImage:UIImage)-> UIView{
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 262, height: 279))
        containerView.tag = 201
        containerView.center = CGPoint(x: isLastItem ? centerPoint.x - 24 : centerPoint.x, y: centerPoint.y)
        
        let imageView = UIImageView(frame: containerView.bounds)
        imageView.contentMode = .scaleAspectFill
        imageView.image = backgroundImage

        containerView.addSubview(imageView)
        
        let nib = shield
        nib.frame = containerView.bounds
        nib.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        nib.transform = CGAffineTransform(scaleX: shieldScale.a/1.2, y: shieldScale.d/1.2)
        nib.updateData(profileData: UserSingleton.shared.myProfileData)
     //   nib.viewVerificationBadge.isHidden = UserSingleton.shared.myProfileData?.packageEnum == .dreamer


        containerView.addSubview(nib)
        
        return containerView
    }
    
    func loadShield(type:ENUM_SHIELDS_NEW){
        
        self.subviews.forEach { view in
            if view.tag == 201//(view.isKind(of: Big_Shield_Base.self))
            {
                view.removeSubviews()
            }
        }
        
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            
            guard let self = self else {return}
            
            switch type{
                
            case .al_ittihad:
                
                let nib = Shield_Lion.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.15)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.75 : 0.75, y: 0.75)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage:type.getBackgroundImage()!))

                
                break
            case .al_ahli_saudi_fc:
                
                let nib = Shield_Tiger.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.72 : 0.72, y: 0.72)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
                break
            case .al_ahly_sc:
                
                let nib = Shield_Eagle.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.1)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.77 : 0.77, y: 0.77)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
                
                break
            case .zamalek_sc:
                
                let nib = Shield_Archer.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.7 : 0.7, y: 0.7)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
                
                break
            case .al_hilal_sfc:
                
                let nib = Shield_Shark.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.1)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.96 : 0.96, y: 0.96)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
                
                break
              
            case .liverpool:
                
                
                let nib = Shield_WalkAlone.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.73 : 0.73, y: 0.73)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
                
            case .manchester_united_fc:
                
                
                let nib = Shield_Devil.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.1)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.79 : 0.79, y: 0.79)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
                
            case .fcb_barcelona:
                
                let nib = Shield_FCB.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.7 : 0.7, y: 0.7)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .real_madrid:
                
                let nib = Shield_Royal.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.68 : 0.68, y: 0.68)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .juventus_fc:
                
            
                let nib = Shield_Star.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.78 : 0.78, y: 0.78)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .paris_saint_germain:
                
                let nib = Shield_Tower.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.7 : 0.7, y: 0.7)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .al_shabab_fc:
                
                let nib = Shield_Grey_Lion.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.72 : 0.72, y: 0.72)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .ac_milan:
                

                let nib = Shield_Eagle_Two.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.82 : 0.82, y: 0.82)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .fc_bayern_munich:
                
                let nib = Shield_Spikes.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.85 : 0.85, y: 0.85)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            case .al_nassr_fc:
                
                let nib = Shield_Sword.instanceFromNib()
                let centerPoint = CGPoint(x: (self.frame.size.width)  / 2,y: (self.frame.size.height) / 2.05)
                let tranform = CGAffineTransform(scaleX: L102Language.isRTL ? -0.68 : 0.68, y: 0.68)
        
                self.addSubview(self.getShieldView(centerPoint: centerPoint, shield: nib, shieldScale: tranform, backgroundImage: type.getBackgroundImage()!))
                
            default:
                break
            }
            
        }
        

        
    }

}
