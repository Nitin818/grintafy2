//
//  ContactUsViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/11/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import MessageUI
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class ContactUsViewController: BaseViewController, MFMailComposeViewControllerDelegate {

    var contactDetails: ContactDetails?
    let disposeBag = DisposeBag()
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var lblAnyQuery: UILabel!
    @IBOutlet weak var lblConnectWithUs: UILabel!
    @IBOutlet weak var lblCanReach: UILabel!
    @IBOutlet weak var btnHelp: UIButton!

    @IBOutlet weak var btnTwitter: UIButton!
    @IBOutlet weak var btnInsta: UIButton!
    @IBOutlet weak var btnFacebook: UIButton!
    @IBOutlet weak var btnLinkedIn: UIButton!
    @IBOutlet weak var btnYT: UIButton!
    @IBOutlet weak var btnSnapchat: UIButton!

        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
            btnTwitter.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_twitter_c_dark_new") : #imageLiteral(resourceName: "ic_twitter_c_dark_new") , for: .normal)
            btnInsta.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_insta_c_dark") : #imageLiteral(resourceName: "ic_insta_c_dark") , for: .normal)
            btnFacebook.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_fb_c_dark") : #imageLiteral(resourceName: "ic_fb_c") , for: .normal)
            btnLinkedIn.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_in_c_dark") : #imageLiteral(resourceName: "ic_in_c") , for: .normal)
            btnYT.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_yt_c_dark") : #imageLiteral(resourceName: "ic_yt_c") , for: .normal)
            btnSnapchat.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_sc_c_dark") : #imageLiteral(resourceName: "ic_sc_c_dark") , for: .normal)

            btnHelp.setBackgroundColor( AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
            themeService.rx
                .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
                .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblAnyQuery.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblConnectWithUs.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblCanReach.rx.textColor))

                .disposed(by: self.disposeBag)


        }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        getContactDetails()
    }
    
    //MARK: - Mail Composer
    
    func plotMailComposerForContactUs() {
        
        let mailComposeViewController = configuredMailComposeViewController()
        if MFMailComposeViewController.canSendMail() {
            self.present(mailComposeViewController, animated: true, completion: nil)
            
        } else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "alert.deviceDoesnotSupprtEmail".localized, type: .info)
        }
    }
    
    func configuredMailComposeViewController() -> MFMailComposeViewController {
        let mailComposerVC = MFMailComposeViewController()
        mailComposerVC.mailComposeDelegate = self // Extremely important to set the --mailComposeDelegate-- property, NOT the --delegate-- property
        
        mailComposerVC.setToRecipients([^contactDetails?.email])
        return mailComposerVC
    }
    
    
    // MARK: - MFMailComposeViewControllerDelegate Method
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true, completion: nil)
    }
    
    func openUrl(appUrlStr: String?, webUrlString: String?) {
        guard let strApp = appUrlStr, let urlApp = URL(string: strApp) else { return }
        
        if UIApplication.shared.canOpenURL(urlApp) {
           // UIApplication.shared.openURL(urlApp)
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(urlApp, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(urlApp)
            }
        } else {
            guard let strWeb = webUrlString, let urlWeb = URL(string: strWeb) else { return }
            if UIApplication.shared.canOpenURL(urlWeb) {
              //  UIApplication.shared.openURL(urlWeb)
                if #available(iOS 10.0, *) {
                    UIApplication.shared.open(urlWeb, options: [:], completionHandler: nil)
                } else {
                    UIApplication.shared.openURL(urlWeb)
                }
            }
        }
    }
}

extension ContactUsViewController {
    @IBAction func helpBtnAction(_ sender: Any) {
//        let helpVC: HelpViewController = StoryboardScene.OtherVC.helpViewController.instantiate()
//        pushVC(helpVC)
//
        initiateGrintaChat(^contactDetails?.support?._id, ^contactDetails?.support?.fullName, ^contactDetails?.support?.profilePicURL?.original)
    }
    
    @IBAction func openGrintafyWeb(_ sender: Any) {
        openUrl(appUrlStr: contactDetails?.website, webUrlString: contactDetails?.website)
    }
    
    @IBAction func mailAction(_ sender: Any) {
        if contactDetails == nil {
            return
        }
        plotMailComposerForContactUs()
    }
    
    @IBAction func callAction(_ sender: Any) {
        let urlStr = "tel://\(^contactDetails?.phoneNo)"
        openUrl(appUrlStr: urlStr, webUrlString: urlStr)
    }
    
    @IBAction func openTwitter(_ sender: Any) {
        let urlStr = "twitter://user?screen_name=Grintafy"
        openUrl(appUrlStr: urlStr, webUrlString: contactDetails?.twitter)
    }
    
    @IBAction func openInsta(_ sender: Any) {
        let urlStr = "instagram://user?username=grintafy"
        openUrl(appUrlStr: urlStr, webUrlString: contactDetails?.instagram)
    }
    
    @IBAction func openFb(_ sender: Any) {
        let urlStr = "fb://profile/1643397015961114/"
        openUrl(appUrlStr: urlStr, webUrlString: contactDetails?.facebook)
    }
    
    @IBAction func openLinkedIn(_ sender: Any) {
        let urlStr = "linkedin://grintafy-technologies"
        openUrl(appUrlStr: urlStr, webUrlString: contactDetails?.linkdin)
    }
    
    @IBAction func openYouTube(_ sender: Any) {
        let urlStr = "youtube://www.youtube.com/channel/UCCjWGSqGhb1a2Colq19XldQ/videos"
        openUrl(appUrlStr: urlStr, webUrlString: contactDetails?.youtube)
    }
    
    @IBAction func openSnapChat(_ sender: Any) {
        let urlStr = "https://snapchat.com/add/" + /contactDetails?.snapchat
        openUrl(appUrlStr: urlStr, webUrlString: urlStr)
    }
}

extension ContactUsViewController {
    func getContactDetails() {
        APIManager.shared.request(with: HomeEndPoint.getContactDetails, completion: { [weak self] (response) in
            self?.handleContactDetailsResponse(response: response)
        }, loader: true)
    }
    
    func handleContactDetailsResponse(response: Response) {
        
        switch response {
        case .success(let data):
            guard let details = data as? ContactDetails else {
                return
            }
            self.contactDetails = details
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
    
    
    func initiateGrintaChat(_ userId : String ,_  name : String ,_ profilePicURL : String?) {

        guard let vc = R.storyboard.chat.chatViewController() else {return}
        vc.recieverData = (id : userId , name : name, profilePicURL : profilePicURL)
        pushVC(vc)
    }
}
