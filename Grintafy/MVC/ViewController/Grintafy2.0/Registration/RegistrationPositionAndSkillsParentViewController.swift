//
//  RegistrationPositionAndSkillsParentViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

enum ENUM_POSITION_SKILLS_STEPS:Int{
   case primaryPosition = 0,secondaryPosition,skills
}

protocol RegistrationPositionAndSkillsParentViewControllerDelegate{
    func didCompleteDataSet()
}

class RegistrationPositionAndSkillsParentViewController: UIViewController {

    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var btnBack: UIButton!
    @IBOutlet weak var containerView: UIView!
    
    var block:(()->())? = nil
    var updateRating:((Float)->())?

    var delegate:RegistrationPositionAndSkillsParentViewControllerDelegate?
    let navigationControllerInContainer = UINavigationController.init()
    var comeFrom = ""
    var stats: Stats?
    var clouserUpdatePosition :((Position?)->())?
    var position: Position?
    var currentPage:ENUM_POSITION_SKILLS_STEPS = .primaryPosition{
        didSet{
            
            switch (currentPage){
            case .primaryPosition:
                
                labelHeaderTitle?.text = "Select Primary Position".localized
                break
            case .secondaryPosition:
                labelHeaderTitle?.text = "Select Secondary Position".localized

                break
            case .skills:
                if comeFrom == "Profile" {
                    labelHeaderTitle?.text = "Edit Skills".localized
                }else{
                    labelHeaderTitle?.text = "position.addPlayerAtributes".localized
                }
                break
            }
            
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        if L102Language.isRTL{
            btnBack?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        if comeFrom == "Profile"{
            currentPage = .skills
        }else{
            currentPage = .primaryPosition
        }
        embedNavigationController()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func didTapBack(_ sender: Any) {
        
        popVC()
        currentPage = ENUM_POSITION_SKILLS_STEPS(rawValue: currentPage.rawValue - 1) ?? .primaryPosition
   
    }
    
    func embedNavigationController(){
        
        // Create a navigation controller and set the root view controller
        
        if comeFrom == "Profile"{
            let vc = StoryboardScene.Registration.registrationAddSkillsViewController.instantiate()
            navigationControllerInContainer.isNavigationBarHidden = true
            navigationControllerInContainer.viewControllers = [vc]
            vc.comeFrom = comeFrom
            vc.stats = stats
            vc.position = position
            vc.delegate2 = self
            // Add the navigation controller's view as a child view to the container view
            addChild(navigationControllerInContainer)
            navigationControllerInContainer.view.frame = containerView.bounds
            containerView?.addSubview(navigationControllerInContainer.view)
            navigationControllerInContainer.didMove(toParent: self)
        }else{
            
            
            let vc = StoryboardScene.Registration.registrationSelectPositionsViewController.instantiate()
            vc.currentPage = currentPage
            vc.delegate = self
            vc.comeFrom = comeFrom
            vc.stats = stats
            vc.position = position
            navigationControllerInContainer.isNavigationBarHidden = true
            navigationControllerInContainer.viewControllers = [vc]
            
            // Add the navigation controller's view as a child view to the container view
            addChild(navigationControllerInContainer)
            navigationControllerInContainer.view.frame = containerView.bounds
            containerView?.addSubview(navigationControllerInContainer.view)
            navigationControllerInContainer.didMove(toParent: self)
        }
    }
   

}
extension RegistrationPositionAndSkillsParentViewController:RegistrationSelectPositionsViewControllerDelegate{
    
    func didMoveToPage(currentPage: ENUM_POSITION_SKILLS_STEPS) {
        
        self.currentPage = currentPage
        btnBack.isHidden = false

    }
    
    func didCompleteSkills() {
        
        delegate?.didCompleteDataSet()
        self.dismiss(animated: false) { [weak self] in
            self?.block?()
        }
        
    }
    
    func didUpdateRating(rating: Float) {
        updateRating?(rating)
    }
    
    
    func didUpdatePosition(Position: Position?) {
        self.clouserUpdatePosition?(Position)
    }
}
