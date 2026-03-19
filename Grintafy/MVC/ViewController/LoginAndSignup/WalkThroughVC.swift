//
//  CarBuffesViewController.swift
//  Knowmoto

//  Created by cbl16 on 02/08/19.
//  Copyright © 2019 Codebbewlabs. All rights reserved.

//Code by Amandeep aman.code-brew@gmai.com

import UIKit
import IBAnimatable
import UIKit
import DropDown

struct WalkThroughScreenModel{
    
    var image:UIImage?
    var title:String?
    var subtitle:String?
    
}

class WalkThroughVC: BaseViewController {
    //MARK:- OUTLETS
    
    @IBOutlet weak var buttonChangeLanguage: UIButton!
    @IBOutlet weak var lblTermsAndConditions: AnimatableLabel!
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet var arrayIndicatorConstraint: [NSLayoutConstraint]!
    @IBOutlet var collectionTable: UICollectionView!
    @IBOutlet var arrrayIndicatorView: [UIView]!
    @IBOutlet weak var gradientView: UIView!
    
    //MARK:-PROPERTIES
    
    var HeadingCollectionViewDataSource:CollectionViewDataSource?
    
    
    var arrayWalkThroughModel = [
        
        WalkThroughScreenModel(image: UIImage(named: L102Language.isRTL ? "walkthrough_create_profile_ar" : "walkthrough_create_profile_en".localized), title:L102Language.isRTL ? "أبني سيرتك الكروية " :  "Create your football CV".localized, subtitle: L102Language.isRTL ? "معلومات وإحصائياتك تقول مين أنت" : "Information and stats that represents you.".localized),
        WalkThroughScreenModel(image: UIImage(named: L102Language.isRTL ? "walkthrough_discover_games_ar" : "walkthrough_discover_games_en".localized), title: L102Language.isRTL ? "تواصل مع مجتمعك الكروي" : "Discover your football community".localized, subtitle: L102Language.isRTL ? "أبحث عن لاعبين من حولك و شارك تمارين و سجل في تجارب أداء مدينتك" : "Find players, games, and tryouts around you.".localized),
        WalkThroughScreenModel(image: UIImage(named: L102Language.isRTL ? "walkthrough_ratings_ar" : "walkthrough_ratings_en".localized), title: L102Language.isRTL ? "قيّم اللاعبين وتقيّم " : "Rate and get rated".localized, subtitle: L102Language.isRTL ? "وثق إحصائياتك بأراء لاعبين لعبت معهم" : "Increase your credibility from other players ratings.".localized),
        WalkThroughScreenModel(image: UIImage(named: L102Language.isRTL ? "walkthrough_connect_upload_2_ar" : "walkthrough_connect_upload_2_en".localized), title: L102Language.isRTL ? "الأفضل" : "The Best".localized, subtitle: L102Language.isRTL ? "تمرن كل يوم  وخليك من الأفضل في التطبيق" : "Stand out by making it to the elite group.".localized),
        WalkThroughScreenModel(image: UIImage(named: L102Language.isRTL ? "walkthrough_connect_upload_ar" : "walkthrough_connect_upload_en".localized), title: L102Language.isRTL ? "شارك موهبتك " : "Share your talent".localized, subtitle: L102Language.isRTL ? "أستعرض موهبتك و أثبتها للمجتمع الكروي من حولك" : "Show and prove your skills to your football community.".localized)
        
    ]
    var currentIndex:Int = 0
    
    deinit {
        debugPrint("Deintialized",String(describing: self))
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle{
        return .lightContent
    }
    //MARK:- LIFE CYCLE METHODS
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        initialSetup()
        
    }
    
    private func initialSetup(){
        
//        self.configureCollectionView()
        self.setIndicator(selectedIndex: 0)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            
//            self?.setIndicator(selectedIndex: 0)
            self?.setGradientColur()
            self?.configureCollectionView()
        }
        
        lblTermsAndConditions?.addTapGesture { [weak self] (gesture) in
            
            let termVC = StoryboardScene.SideMenu.termsOfServiceViewController.instantiate()
            termVC.isFromLogin = true
            self?.pushVC(termVC)
        }
        
        if(L102Language.isRTL == true) {
            //            viewPhoneNumber.appearance().semanticContentAttribute = .forceRightToLeft
            ///  viewPhoneNumber.transform =  CGAffineTransform(scaleX: -1, y: 1)
            buttonChangeLanguage?.setTitle("عربي ", for: .normal)
            buttonChangeLanguage.semanticContentAttribute = .forceLeftToRight

        }else if L102Language.currentAppleLanguageFull().lowercased().contains("en"){
            
            buttonChangeLanguage?.setTitle("English ", for: .normal)
            buttonChangeLanguage.semanticContentAttribute = .forceRightToLeft

        }else{
            buttonChangeLanguage?.setTitle("Spanish ", for: .normal)
            buttonChangeLanguage.semanticContentAttribute = .forceRightToLeft
        }
        
      
        
    }

    
    //MARK:- Actions
    
    @IBAction func buttonActionlanguageChange(_ sender: Any) {
        
        let dropDown = DropDown()
        if L102Language.isRTL{
            dropDown.semanticContentAttribute = .forceLeftToRight
        }
        dropDown.dataSource = ["English","عربي","Spanish"]
        dropDown.anchorView = buttonChangeLanguage
        dropDown.show()
        dropDown.selectionAction = {
            [unowned self](index:Int,item:String) in
            self.buttonChangeLanguage.setTitle(item, for: .normal)
            self.changeLanguage(index:index)
        }
    }
    
    @IBAction func didTapSignup(_ sender: UIButton) {
        
        let vc = StoryboardScene.LoginAndSignup.phoneNumberViewController.instantiate()
        pushVC(vc)
        
    }
    
    @IBAction func didTapLogin(_ sender: UIButton) {
        
        let vc = StoryboardScene.LoginAndSignup.loginViewController.instantiate()
        pushVC(vc)
        
//        let vc = StoryboardScene.New.searchCountryViewController.instantiate()
//        self.present(vc, animated: true, completion: nil)
//        pushVC(vc)
        
    }
    
    @IBAction func didContinueAsAGuest(_ sender: UIButton) {
        
        apiGuestLogin()
        
    }
    
    func apiGuestLogin() {
        
        APIManager.shared.request(with: LoginEndpoint.guestLogin, completion: {[weak self] (response) in
            switch response {
                
            case .success(_):
                EventsManager.logEvent(withNameString: "GuestLogin", infoDictionary: nil)
                UserDefaults.standard.set(false, forKey: "newUser")
                UserDefaults.standard.set(true, forKey: Keys.isGuestLogin.rawValue) // set false this paramter at 4 places - popup - login , creat Account , logout and app killed
                self?.changeWindowRootViewController()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: false)
    }
    
    //MARK:-Configuring Table View
    func configureCollectionView(){ //Configuring collection View cell

        let identifier = String(describing: WalkthroughCollectionViewCell.self)
        
        HeadingCollectionViewDataSource = CollectionViewDataSource(items: arrayWalkThroughModel, collectionView: collectionTable, cellIdentifier: identifier, headerIdentifier: nil, cellHeight: collectionTable.bounds.height, cellWidth: UIScreen.main.bounds.width, configureCellBlock: { (cell, item, indexPath) in
            
            let _cell = cell as? WalkthroughCollectionViewCell
            _cell?.model = item
            
        }, aRowSelectedListener: nil, willDisplayCell: nil, didDisplay: nil, scrollViewDelegate: { (scrollView) in
            
            guard let indexPath = self.collectionTable.getVisibleIndexOnScroll() else {return}
            
            if self.currentIndex != indexPath.item{
                
                self.setIndicator(selectedIndex: indexPath.item)
                
            }
            
        }, footerIdentifier: nil, headerSize: CGSize.zero, footerSize: CGSize.zero)
        
        collectionTable.dataSource = HeadingCollectionViewDataSource
        collectionTable.delegate = HeadingCollectionViewDataSource
        collectionTable.reloadData()
    }
    
    //MARK:- EXTRA FUNCTIONS
    
    
    func setIndicator(selectedIndex:Int,duration:Float = 0.5){
        
        for (index,_) in self.arrayIndicatorConstraint.enumerated(){
            
            UIView.animate(withDuration: 0.2) { [weak self] in
                
                self?.arrayIndicatorConstraint[index].constant = index == selectedIndex ? 32.0 : 14.0
                self?.arrrayIndicatorView[index].backgroundColor = index == selectedIndex ? UIColor.white : UIColor.lightGray.withAlphaComponent(0.4)
                
            }
            
        }
        
        self.lblSubtitle.alpha = 0.0
        self.lblTitle.alpha = 0.0
        
        
        // *** Set Attributed String to your label ***
        self.lblSubtitle.attributedText = self.arrayWalkThroughModel[selectedIndex].subtitle?.getAttributedText(linSpacing: 4)
        self.lblTitle.text = ^self.arrayWalkThroughModel[selectedIndex].title
    
        
        
        UIView.animate(withDuration: TimeInterval(duration)) { [weak self] in
            
            self?.lblSubtitle.alpha = 1.0
            self?.lblTitle.alpha = 1.0
            
        }
        
        self.currentIndex = selectedIndex
        
        
        lblTitle?.textAlignment = L102Language.isRTL ? .right : .left
        lblSubtitle?.textAlignment = L102Language.isRTL ? .right : .left
        
        self.view.layoutIfNeeded()
        
    }
    
    func setGradientColur() {
        
        let layer = UIView(frame: CGRect(x: 0, y: 0, width: self.gradientView.frame.size.width, height: gradientView.bounds.height))
        let gradient0 = CAGradientLayer()
        gradient0.frame = CGRect(x: 0, y: 0, width: self.gradientView.frame.size.width, height: gradientView.bounds.height)
        gradient0.colors = [    UIColor.clear.cgColor,   UIColor.color_bg_new.cgColor]
        gradient0.locations = [0, 1]
        gradient0.startPoint = CGPoint(x: 0.5, y: 0.62)
        gradient0.endPoint = CGPoint(x: 0.5, y: 0.98)
        layer.layer.addSublayer(gradient0)
        
        let gradient1 = CAGradientLayer()
        gradient1.frame = CGRect(x: 0, y: 0, width: self.gradientView.frame.size.width, height: gradientView.bounds.height)
        gradient1.colors = [UIColor(red:0.07, green:0.07, blue:0.07, alpha:0.5).cgColor,    UIColor.clear.cgColor]
        gradient1.locations = [0, 1]
        gradient1.startPoint = CGPoint(x: 0.5, y: 0)
        gradient1.endPoint = CGPoint(x: 0.5, y: 0.26)
        layer.layer.addSublayer(gradient1)
        self.gradientView.addSubview(layer)
    }
    
}


extension UICollectionView{
    
    func getVisibleIndexOnScroll()-> IndexPath?{
        
        var visibleRect = CGRect()
        visibleRect.origin = self.contentOffset
        visibleRect.size = self.bounds.size
        let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
        let indexPath = self.indexPathForItem(at: visiblePoint)
        return indexPath
    }
}

extension String{
    
    func getAttributedText(linSpacing:CGFloat = 2) ->NSMutableAttributedString{
           
           let attributedString = NSMutableAttributedString(string: self)
           
           // *** Create instance of `NSMutableParagraphStyle`
           let paragraphStyle = NSMutableParagraphStyle()
           
           // *** set LineSpacing property in points ***
           paragraphStyle.lineSpacing = linSpacing // Whatever line spacing you want in points
           
           // *** Apply attribute to string ***
           attributedString.addAttribute(NSAttributedString.Key.paragraphStyle, value:paragraphStyle, range:NSMakeRange(0, attributedString.length))
           
           return attributedString
           
       }
}
