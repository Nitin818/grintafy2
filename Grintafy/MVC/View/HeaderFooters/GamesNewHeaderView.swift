//
//  GamesNewHeaderView.swift
//  Grintafy
//
//  Created by admin on 11/07/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class GamesNewHeaderView: UIView {
    
    // MARK: - Outlets
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var imgFilter: UIImageView!
    @IBOutlet weak var lblFilterText: UILabel!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet var btnAllForYou:[UIButton]!
    
    // MARK: - Properties
    var redirectTofilter: (() -> Void)?
    var fieldScreen = false
    var selectedBtn:((Int) -> Void)?
    var observerPushRush: NSObjectProtocol?
    var observerPushGameTab: NSObjectProtocol?
    
    // MARK: - View Life Cycle
    override func awakeFromNib () {
        let selectedForYouAll = UserDefaults.standard.value(forKey: "SelectedForYouAll") as? Int
        if selectedForYouAll != nil{
            changeAllForYouBtnColor(tag: selectedForYouAll ?? 0)
        }
        btnAllForYou?[2].setTitle("Rush".localized, for: .normal)
        btnAllForYou?[3].setTitle("elite".localized, for: .normal)
        if gamePlayData?.grintaRushEnabled == false{
            btnAllForYou?[2].isHidden = true
        }
        let userData = UserSingleton.shared.loggedInUser?.data
       
        
        if selectedForYouAll == nil{
            if let city = gamePlayData?.citiesForElite{
                if gamePlayData?.eliteEnabled == true && city.contains(userData?.city?._id ?? ""){
                    btnAllForYou?[3].isHidden = false
                    UserDefaults.standard.set(3, forKey: "SelectedForYouAll")
                    UserDefaults.standard.synchronize()
                    changeAllForYouBtnColor(tag: 3)
                }else{
                    btnAllForYou?[3].isHidden = true
                    UserDefaults.standard.set(0, forKey: "SelectedForYouAll")
                    UserDefaults.standard.synchronize()
                    if selectedForYouAll == nil{
                        changeAllForYouBtnColor(tag: 0)
                    }
                }
            }
        }else{
            if gamePlayData?.eliteEnabled == false{
                btnAllForYou?[3].isHidden = true
            }else{
                if let city = gamePlayData?.citiesForElite{
                    if gamePlayData?.eliteEnabled == true{
                        if !city.contains(userData?.city?._id ?? ""){
                            btnAllForYou?[3].isHidden = true
                        }
                    }
                }
            }
        }
        
        if let observer = observerPushRush {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPushRush = NotificationCenter.default.addObserver(forName: .rushNotification, object: nil, queue: .main) { [weak self] notification in
            UserDefaults.standard.set(2, forKey: "SelectedForYouAll")
            UserDefaults.standard.synchronize()
            self?.changeAllForYouBtnColor(tag:2)
            self?.selectedBtn?(2)
        }
        
        if let observer = observerPushGameTab {
            NotificationCenter.default.removeObserver(observer)
          //  observer1234 = nil // Clear the reference
        }
        
        observerPushGameTab = NotificationCenter.default.addObserver(forName: .updateGameTabNotification, object: nil, queue: .main) { [weak self] notification in
            if let city = gamePlayData?.citiesForElite{
                let userData1 = UserSingleton.shared.loggedInUser?.data
                if gamePlayData?.eliteEnabled == true && city.contains(userData1?.city?._id ?? ""){
                    self?.btnAllForYou?[3].isHidden = false
                    UserDefaults.standard.set(3, forKey: "SelectedForYouAll")
                    UserDefaults.standard.synchronize()
                    self?.changeAllForYouBtnColor(tag: 3)
                    self?.selectedBtn?(3)
                }else{
                    self?.btnAllForYou?[3].isHidden = true
                    UserDefaults.standard.set(0, forKey: "SelectedForYouAll")
                    UserDefaults.standard.synchronize()
                    self?.changeAllForYouBtnColor(tag: 0)
                    self?.selectedBtn?(0)
                }
            }
        }
        
    }

    class func instanceFromNib() -> GamesNewHeaderView {
        return UINib(nibName: "GamesNewHeaderView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! GamesNewHeaderView
    }
    
    func changeAllForYouBtnColor(tag:Int){
        btnAllForYou?.forEach { btn in
            if tag == btn.tag{
                btn.backgroundColor = UIColor.colorLightGreen
                btn.borderColor = UIColor.clear
                btn.setTitleColor(UIColor.black, for: .normal)
            }else{
                btn.backgroundColor = UIColor.clear
                btn.borderColor = UIColor.colorLightGreen
                btn.setTitleColor(UIColor.colorLightGreen, for: .normal)
            }
        }
    }
    
    @IBAction func forYouAllClick(_ sender: UIButton) {
        UserDefaults.standard.set(sender.tag, forKey: "SelectedForYouAll")
        UserDefaults.standard.synchronize()
        changeAllForYouBtnColor(tag: sender.tag)
        selectedBtn?(sender.tag)
    }
    
}

// MARK: - Action
extension GamesNewHeaderView {
    @IBAction func actionFilter(_ sender: UIButton) {
        redirectTofilter?()
    }
    
    
}

