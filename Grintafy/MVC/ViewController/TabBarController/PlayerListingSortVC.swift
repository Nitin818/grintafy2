//
//  PlayerListingSortVC.swift
//  Grintafy
//
//  Created by admin on 01/06/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PlayerListingSortVC: UIViewController {
    
    @IBOutlet var buttonRadio: [UIButton]!
    @IBOutlet weak var radioImg1: UIImageView!
    @IBOutlet weak var radioImg2: UIImageView!
    
    @IBOutlet weak var lblNearest: UILabel!
    @IBOutlet weak var lblHigher: UILabel!
    
    @IBOutlet weak var lblSortTxt: UILabel!
    @IBOutlet weak var btnConfirm: UIButton!
    @IBOutlet weak var btnCancel: UIButton!
    
    var updateDataClouser:((String,Int)->())?
    var selectedBtn = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblSortTxt?.text = "Sort".localized
        lblNearest?.text = "Location: Nearest First".localized
        lblHigher?.text = "Rating: Higher First".localized
        btnConfirm?.setTitle("Confirm".localized, for: .normal)
        btnCancel?.setTitle("cancel".localized, for: .normal)

        if selectedBtn == 0{
            radioImg1.image = UIImage(named: "radio_button_select")
            radioImg2.image = UIImage(named: "radio_not_selected")
        }else{
            radioImg1.image = UIImage(named: "radio_not_selected")
            radioImg2.image = UIImage(named: "radio_button_select")
        }
    }
    
    
    //MARK: IBAction
    @IBAction func backClicked(_ sender: UIButton) {
        self.dismissVC(completion: nil)
    }
    
    @IBAction func confirmAndCancelClicked(_ sender: UIButton) {
        switch sender.tag {
        case 0: //Confirm Click
            if selectedBtn == 0{
                updateDataClouser?(lblNearest.text ?? "",selectedBtn)
            }else{
                updateDataClouser?(lblHigher.text ?? "",selectedBtn)
            }
            self.dismissVC(completion: nil)
        case 1: //Cancel Click
            self.dismissVC(completion: nil)
        default:
            break
        }
    }
    
    @IBAction func radioClick(_ sender: UIButton) {
        switch sender.tag {
        case 0: //radio first Click
            selectedBtn = 0
            radioImg1.image = UIImage(named: "radio_button_select")
            radioImg2.image = UIImage(named: "radio_not_selected")
        case 1: //radio second Click
            selectedBtn = 1
            radioImg1.image = UIImage(named: "radio_not_selected")
            radioImg2.image = UIImage(named: "radio_button_select")
        default:
            break
        }
    }
}
