//
//  TeamStatusHeaderViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class TeamStatusHeaderViewController: BaseViewController {

    @IBOutlet weak var vwHeader: UIView!
    let disposeBag = DisposeBag()

    
     func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()
      
    }

    @IBAction func actnBtnBack(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
   
}
