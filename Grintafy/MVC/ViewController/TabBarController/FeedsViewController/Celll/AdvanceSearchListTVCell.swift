//
//  AdvanceSearchListTVCell.swift
//  Grintafy
//
//  Created by admin on 01/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import IBAnimatable

class AdvanceSearchListTVCell: UITableViewCell {
    
    @IBOutlet var btnMaleFemale:[UIButton]!
    @IBOutlet weak var viewMale: UIView!
    @IBOutlet weak var viewFemale: UIView!
    
    @IBOutlet weak var viewLeftFoot: UIView!
    @IBOutlet weak var viewRightFoot: UIView!
    
    @IBOutlet weak var textFieldNationality: AnimatableTextField!
    @IBOutlet weak var textFieldCountry: AnimatableTextField!
    @IBOutlet weak var textFieldCity: AnimatableTextField!
    
    @IBOutlet weak var textFieldNationalityLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var textFieldCountryLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var textFieldCityLeadingConstraint: NSLayoutConstraint!
    
    var nationalityClouser:(()->())?
    var countryClouser:(()->())?
    var cityClouser:(()->())?
    var tempSelectedFootTag:Int?
    var tempSelectedFootClouser:((Int)->())?
    var tempSelectedGenderTag:Int?
    var tempSelectedGenderClouser:((Int)->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        textFieldNationality?.textAlignment = L102Language.isRTL ? .right : .left
        textFieldCountry?.textAlignment = L102Language.isRTL ? .right : .left
        textFieldCity?.textAlignment = L102Language.isRTL ? .right : .left
        textFieldNationalityLeadingConstraint?.constant = L102Language.isRTL ? 10 : 16
        textFieldCountryLeadingConstraint?.constant = L102Language.isRTL ? 10 : 16
        textFieldCityLeadingConstraint?.constant = L102Language.isRTL ? 10 : 16
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setFootRightLeftUI(tag:Int){
        if tag == 0 {
            selectedFeedFoot = "left"
            viewLeftFoot?.backgroundColor = UIColor(hexString: "42C55A")
            viewRightFoot?.backgroundColor = UIColor.appColor333333
        }else{
            selectedFeedFoot = "right"
            viewLeftFoot?.backgroundColor = UIColor.appColor333333
            viewRightFoot?.backgroundColor = UIColor(hexString: "42C55A")
        }
    }
    
    func setDefaultFootRightLeftUI(){
        viewRightFoot?.backgroundColor = UIColor.appColor333333
        viewLeftFoot?.backgroundColor = UIColor.appColor333333
    }
    
    func setDefaultMaleFemaleUI(){
        viewFemale?.backgroundColor = UIColor.appColor333333
        viewMale?.backgroundColor = UIColor.appColor333333
    }
    
    func setMaleFemaleUI(tag:Int){
       if tag == 0 {
           selectedFeedGender = "male"
           viewMale?.backgroundColor = UIColor(hexString: "42C55A")
           viewFemale?.backgroundColor = UIColor.appColor333333
       }else{
           selectedFeedGender = "female"
           viewMale?.backgroundColor = UIColor.appColor333333
           viewFemale?.backgroundColor = UIColor(hexString: "42C55A")
       }
   }
    
    @IBAction func selectMaleFemaleClick(_ sender: UIButton) {
        tempSelectedGenderTag = sender.tag
        setMaleFemaleUI(tag: sender.tag)
        tempSelectedGenderClouser?(tempSelectedGenderTag ?? 0)
    }
    
    @IBAction func selectFootRightLeftlick(_ sender: UIButton) {
        tempSelectedFootTag = sender.tag
        setFootRightLeftUI(tag: sender.tag)
        tempSelectedFootClouser?(tempSelectedFootTag ?? 0)
    }
    
    @IBAction func nationalityClicked(_ sender: UIButton) {
        nationalityClouser?()
    }
    
    @IBAction func countryClicked(_ sender: UIButton) {
        countryClouser?()
    }
    
    @IBAction func cityClicked(_ sender: UIButton) {
        cityClouser?()
    }
}
