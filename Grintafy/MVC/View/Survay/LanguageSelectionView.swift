//
//  LanguageSelectionView.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 13/02/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import Foundation
import IBAnimatable
import UIKit

typealias SelectionActionLanguageSelectionView = ((_ index: Int, _ ln: String) -> ())


class LanguageSelectionView: UIView {
    
    @IBOutlet weak var imageViewSecondLanguage: UIImageView!
    @IBOutlet weak var imageViewFirstCountry: UIImageView!
    @IBOutlet weak var lblSecondLanguage: UILabel!
    @IBOutlet weak var lblFirstLanguage: UILabel!
    
    var selectionAction:SelectionActionLanguageSelectionView?
    var selectedLanguage:String?
    
    override func awakeFromNib () {
        
    }
    
    class func instanceFromNib() -> LanguageSelectionView {
        return UINib(nibName: "LanguageSelectionView", bundle: nil).instantiate(withOwner: self, options: nil)[0] as! UIView as! LanguageSelectionView
    }
    
    
    func setLanguages(){
        
        if (L102Language.isEnglish){
            
            imageViewFirstCountry.image = UIImage(named: "arabic")
            lblFirstLanguage.text = "Arabic"
            
            imageViewSecondLanguage.image = UIImage(named: "spanish")
            lblSecondLanguage.text = "Spanish"
        }
        
        if (L102Language.isSpanish){
            
            imageViewFirstCountry.image = UIImage(named: "english")
            lblFirstLanguage.text = "English"
            
            imageViewSecondLanguage.image = UIImage(named: "arabic")
            lblSecondLanguage.text = "Arabic"
        }
        
        if (L102Language.isRTL){
            
            imageViewFirstCountry.image = UIImage(named: "english")
            lblFirstLanguage.text = "English"
            
            imageViewSecondLanguage.image = UIImage(named: "spanish")
            lblSecondLanguage.text = "Spanish"
        }
        
        
    }
    
    @IBAction func didTapFirstLanguageButton(_ sender: Any) {
        
        selectionAction?(getLanguageIndex(ln: ^lblFirstLanguage.text), ^lblFirstLanguage.text)
        
    }
    
    @IBAction func didTapSecondLanguageButton(_ sender: Any) {
        
        selectionAction?(getLanguageIndex(ln: ^lblSecondLanguage.text), ^lblSecondLanguage.text)

    }
    
    func getLanguageIndex(ln:String)->Int{
        
        switch (ln){
            
        case "English": return 0
        case "Arabic": return 1
        case "Spanish": return 2
        default:
            return 0
        }
    }
}
