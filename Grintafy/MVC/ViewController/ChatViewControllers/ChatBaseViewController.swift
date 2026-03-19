//
//  ChatBaseViewController.swift
//  ArabLife
//
//  Created by OSX on 15/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift
//import GrowingTextView
import EZSwiftExtensions
//import RangeSeekSlider
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class ChatBaseViewController: BaseViewController {
    
    //MARK:- Outlets
    @IBOutlet weak var lblSenderName: UILabel!
    @IBOutlet weak var imgSender: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgGroup: UIImageView?
    @IBOutlet weak var btnSendMsg: UIButton?
    @IBOutlet weak var sendMsgViewBottomConstraint: NSLayoutConstraint?
    @IBOutlet weak var btnMore: UIButton?
    @IBOutlet weak var progressBar: UIProgressView?
    let disposeBag = DisposeBag()

    //MARK: - Properties
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
//        imgSender.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//        themeService.rx
//            .bind({ $0.headerViewTitleColor }, to: (lblSenderName.rx.textColor))
//            .disposed(by: self.disposeBag)

    }

    //MARK: - Life Cycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

    }
}

//MARK: - TextView Delegate and  Touches Began Delegate
extension ChatBaseViewController : UITextViewDelegate {

    func textViewDidChange(_ textView: UITextView) {
        textView.checkPlaceholder()
    }
}

