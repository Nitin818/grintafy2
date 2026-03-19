//
//  ChallengeNewCollectionReusableView.swift
//  Grintafy
//
//  Created by admin on 12/11/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ChallengeNewCollectionReusableView: UICollectionReusableView {
    
    // MARK: - Outlets
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet var btnAllForYou:[UIButton]!
    
    // MARK: - Properties
    var redirectTofilter: (() -> Void)?
    var fieldScreen = false
    var selectedBtn:((Int) -> Void)?
    
    // MARK: - View Life Cycle
    override func awakeFromNib () {
        let selectedUpcoming = UserDefaults.standard.value(forKey: "selectedChallengeUpcoming") as? Int
        if selectedUpcoming != nil{
            changeAllForYouBtnColor(tag: selectedUpcoming ?? 0)
        }
    }

    class func instanceFromNib() -> TryoutNewHeaderView {
        return UINib(nibName: "TryoutNewHeaderView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! TryoutNewHeaderView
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
        UserDefaults.standard.set(sender.tag, forKey: "selectedChallengeUpcoming")
        UserDefaults.standard.synchronize()
        changeAllForYouBtnColor(tag: sender.tag)
        selectedBtn?(sender.tag)
    }
    
}
