//
//  RegistrationSelectPositionsViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

protocol RegistrationSelectPositionsViewControllerDelegate{
    func didMoveToPage(currentPage:ENUM_POSITION_SKILLS_STEPS)
    func didCompleteSkills()
    func didUpdatePosition(Position : Position?)
    func didUpdateRating(rating : Float)
}

enum ENUM_REGISTRATION_POSITIONS:Int{
    case ST = 0,RW,LW,CM,RM,LM,CAM,CDM,GK,LB,RB,CB
}

class RegistrationSelectPositionsViewController: UIViewController {

    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet var btnPositions: [UIButton]!
    @IBOutlet var lblPositions: [UILabel]!
    @IBOutlet weak var viewPosition: UIView!
    
    var currentPage:ENUM_POSITION_SKILLS_STEPS = .primaryPosition
    var selectedPositionTag:Int? = nil
    var premimaryPositionSelectedTag:Int? = nil
    var delegate:RegistrationSelectPositionsViewControllerDelegate?
    var position: Position?
    var stats: Stats?
    var comeFrom = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

//        lblPositions.forEach { lbl in
//            if (!UserSingleton.shared.isLanguageChangedInAppSession){
//                lbl.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
//            }
//        }
        handleLocalization()
        
        if L102Language.isRTL{
            viewPosition.semanticContentAttribute = .forceRightToLeft
        }
        
        enableNextButton(isEnable: false)
        btnNext.addTarget(self, action: #selector(self.didClickNext(sender:)), for: .touchUpInside)
        
        switch (currentPage){
            
        case .primaryPosition: 
            break
            
            
        case .secondaryPosition:
            
            selectByTag(tag: ^premimaryPositionSelectedTag)
            btnPositions.forEach { btn in
                if (btn.tag == ^premimaryPositionSelectedTag){
                    btn.isUserInteractionEnabled = false
//                    btn.superview?.alpha = 0.5
                }
            }
            
        default:
            break
        }
        
        
    }
    
    @IBAction func didTapPositions(_ sender: UIButton) {
        
        selectedPositionTag = sender.tag
        selectByTag(tag: sender.tag,donotChangeTag: premimaryPositionSelectedTag)
        enableNextButton(isEnable: true)
    }
    
    func selectByTag(tag:Int,donotChangeTag:Int? = nil){
        
        btnPositions.forEach { btn in
            if (donotChangeTag == nil || donotChangeTag != btn.tag){
                btn.isSelected = btn.tag == tag
            }
            
        }
        
        lblPositions.forEach { lbl in
            if (donotChangeTag == nil || donotChangeTag != lbl.tag){
//                lbl.textColor = tag == lbl.tag ? UIColor.white : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            }
        }
    }
    
    @objc func didClickNext(sender:UIButton){
        
        switch (currentPage){
            
        case .primaryPosition:
            
            delegate?.didMoveToPage(currentPage: .secondaryPosition)
            let vc = StoryboardScene.Registration.registrationSelectPositionsViewController.instantiate()
            vc.currentPage = .secondaryPosition
            vc.comeFrom = comeFrom
            vc.position = position
            vc.stats = stats
            vc.delegate = delegate
            vc.premimaryPositionSelectedTag = selectedPositionTag
            
            self.pushVC(vc)
            
            break
        case .secondaryPosition:
            delegate?.didMoveToPage(currentPage: .skills)
            let vc = StoryboardScene.Registration.registrationAddSkillsViewController.instantiate()
            vc.position = position
            vc.comeFrom = comeFrom
            vc.stats = stats
            vc.primaryPositionCode = ^lblPositions.first(where: {$0.tag == ^premimaryPositionSelectedTag})?.text
            vc.secondaryPositionCode = ^lblPositions.first(where: {$0.tag == ^selectedPositionTag})?.text
            vc.primaryPositionId = Constants.dictPositionsId[^vc.primaryPositionCode]
            vc.secondaryPositionId = Constants.dictPositionsId[^vc.secondaryPositionCode]
            vc.delegate2 = self.delegate
            self.pushVC(vc)
            
            break
            
        default:
            break
            
        }
        
    }
    
    func enableNextButton(isEnable:Bool){
        btnNext.backgroundColor = isEnable ? UIColor.colorLightGreen : UIColor.appColorB3B3B3
        btnNext.isEnabled = isEnable
//        btnNext.superview?.alpha = isEnable ? 1 : 0.5
//        btnNext.isUserInteractionEnabled = isEnable

    }
}

// MARK: - Custom Methods
extension RegistrationSelectPositionsViewController {
    
    func handleLocalization() {
        btnNext.setTitle("gallery.continue".localized, for: .normal)
    }
}
