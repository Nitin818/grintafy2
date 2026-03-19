//
//  CreateScoreCardViewController.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable


typealias ScoreCardDetail = (myTeam :String? , opponent : String? , goals : String? , assists : String? , nutmegs : String? )


class CreateScoreCardViewController: BaseViewController {
    
    @IBOutlet weak var textFieldGoals: UITextField!
    @IBOutlet weak var textFieldAssists: UITextField!
    @IBOutlet weak var textFieldNutmegs: UITextField!
    
    @IBOutlet weak var lblMyTeamScore: UILabel!
    @IBOutlet weak var lblOpponentScore: UILabel!
    
    @IBOutlet var btnIncreAndDecrCollection: [UIButton]!
    @IBOutlet weak var vwHeader: AnimatableView!
    @IBOutlet weak var btnSave: UIButton!

    //MARK: - Properties
    var pickerView = UIPickerView()
    var arrScoreCardValue = Array(0...50)
    
    var arrStringScoreCardValue : [String] = [String]()
    var pickerViewDataSource : PickerViewCustomDataSource?
    
    var myTeamScore = 0
    var opponentScore = 0
    
    var isFromGameDetail = false
    var gameId : String?
    let disposeBag = DisposeBag()
    var achievementData:AchievementsData?
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnSave.rx.backgroundColor))

            .disposed(by: self.disposeBag)

    }

    override func viewDidLoad() {
        
        super.viewDidLoad()
        setUpTheme()

        intialSetup()
        
        if L102Language.isRTL {
        
            for btn in btnIncreAndDecrCollection {
                btn.transform = CGAffineTransform(rotationAngle: -CGFloat.pi)
            }
        }
        
        self.addBottomView()
    }
    
    //MARK : - Custom Method's

    
    func intialSetup () {
    
      arrStringScoreCardValue = arrScoreCardValue.map({ (value) -> String in
        String(value)
      })
    
    }
    

    
    //MARK : - Configure PickerView
    
    func configurePickerViews(array : [String] , textField : UITextField?){
        
        textField?.inputView = self.pickerView
        textField?.becomeFirstResponder()
        
        textField?.text = array[0]
        self.pickerView.selectRow(0, inComponent: 0, animated: false)
        
        pickerView.addKeyboardToolBar()
        pickerViewDataSource = PickerViewCustomDataSource(picker: pickerView, items: array , columns: 1, aSelectedStringBlock: { (index , item) in
            textField?.text = array[index]
        })
    }
    
    //MARK : - BUTTON ACTION

    @IBAction func actnSetScoreCardData(_ sender: UIButton) {
        
        switch sender.tag {
        case 1:
            configurePickerViews(array : arrStringScoreCardValue , textField : textFieldGoals)
            
        case 2:
            configurePickerViews(array : arrStringScoreCardValue , textField : textFieldAssists)
            
        case 3:
            configurePickerViews(array : arrStringScoreCardValue , textField : textFieldNutmegs)
            
        default:
            break
        }
    }
    
    
    @IBAction func actionDecrementMyTeamOrOppScore(_ sender: UIButton) {
        
       
        if sender.tag == 1 {
            
                if myTeamScore > 0 {
                    
                    myTeamScore -= 1
                    lblMyTeamScore.text = String(format: "%i", myTeamScore)
                }
        
        } else {
        
                if opponentScore > 0 {
                    
                    opponentScore -= 1
                    lblOpponentScore.text = String(format: "%i", opponentScore)
            }
        }
    }
    
    @IBAction func actionIncrementMyTeamOrOppScore(_ sender: UIButton) {
        
        
        
        if sender.tag == 1 {
            
            if myTeamScore < 100 {
            
                myTeamScore += 1
                lblMyTeamScore.text = String(format: "%i", myTeamScore)
            }
            
        } else {
            
            if opponentScore < 100 {
                
                opponentScore += 1
                lblOpponentScore.text = String(format: "%i", opponentScore)
            }
            
        }

    }

    @IBAction func actionSubmitScore(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        let goals   = textFieldGoals.text ?? "0"
//        let Assists = textFieldAssists.text ?? "0"
//        let Nutmegs   = textFieldNutmegs.text ?? "0"
//
        
//        if myTeamScore == 0 && opponentScore == 0  && goals == "0" && Assists == "0" && Nutmegs == "0" {
//        
//           Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "ScoreCardCanNotBeEmpty".localized, type: .info)
//            
//        } else {
        
            guard let goal = goals.toInt() else {
                return
            }
            
            if goal <= myTeamScore {
            
                let vc = StoryboardScene.Feed.uploadScoreCardViewController.instantiate()
                vc.scoreCardData = (myTeam : lblMyTeamScore.text , opponent : lblOpponentScore.text , goals : textFieldGoals.text , assists : textFieldAssists.text , nutmegs : textFieldNutmegs.text )
                vc.achievementData = self.achievementData
                vc.isFromGameDetail = isFromGameDetail
                vc.gameId = gameId
                
                pushVC(vc)
                
            } else {
            
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: "GoalsShouldNotBeGreaterThanMyTeamGoals".localized, type: .info)

            }
        }
  //  }
}
