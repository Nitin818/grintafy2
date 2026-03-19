//
//  SuccessConfirmationPopUpVC.swift
//  Grintafy
//
//  Created by Apple on 12/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxSwift
import RxCocoa
import RxTheme


class SuccessConfirmationPopUpVC: UIViewController {
    
    var btnTitle: String?
    var strDesc: String?
    var strTitle: String?
    
    var popTheView:(() -> ())?
    
    @IBOutlet weak var imageViewCheckBox: UIImageView!
    @IBOutlet weak var requestView: UIView?
    @IBOutlet weak var btnAction: UIButton?
    @IBOutlet weak var lblDescrption: UILabel?
    @IBOutlet weak var lblTitle: UILabel?
    
    var isFromStcPay:Bool = false
    var isPopOnClick = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor.black.withAlphaComponent(0.45)
        
        btnAction?.setTitle(btnTitle, for: .normal)
        lblDescrption?.text = strDesc
        lblTitle?.text = strTitle
        
        btnAction?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        btnAction?.setTitleColor(AppMode.isDarkMode ? UIColor.black : UIColor.white, for: .normal)
        
        btnAction?.isHidden = (btnTitle == nil)
        setUpTheme()
        
        if isFromStcPay{
            
            btnAction?.isHidden = isFromStcPay
            
        }
        // Do any additional setup after loading the view.
    }
    
    let disposeBag = DisposeBag()
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        imageViewCheckBox.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "checkbox_dark") : #imageLiteral(resourceName: "ic_check_booking")
        
        
        themeService.rx
            .bind({ $0.popUpBackgroundColor }, to: (requestView!.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
        if let lblTitle = self.lblTitle,let lblDesc = lblDescrption{
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (lblTitle.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblDesc.rx.textColor))
                .disposed(by: self.disposeBag)
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        if let touch = touches.first?.location(in: view) {
            if !(^requestView?.frame.contains(touch)) {
                btnConfirmAction()
            }
        }
        else {
            btnConfirmAction()
        }
    }
    
    @IBAction func btnConfirmAction() {
        
        self.dismiss(animated: false) { [weak self] in
            self?.popTheView?()
        }
      
    }
    
}
