//
//  NewSearchHeaderVC.swift
//  Grintafy
//
//  Created by admin on 09/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

/*class NewSearchHeaderVC: BaseViewController , UISearchBarDelegate {

    //MARK:-Outlets
    @IBOutlet weak var searchBar: UISearchBar?
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnBackk: UIButton!
    
    var searchActive : Bool = false
    var searchedText : String?
    var delegateGetSearchText: DelegateGetSearchText?
    let disposeBag = DisposeBag()

    var timer: Timer?
    
     func setUpTheme() {

        
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
//        searchBar?.barTintColor = AppMode.isDarkMode ? UIColor(hexString: "#292929") : UIColor.white
//        searchBar?.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black//UIColor.clear //AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : .clear
         searchBar?.backgroundColor = UIColor.clear
         searchBar?.searchBarStyle = .prominent
         DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//             self.searchBar?.cornerRadius = 16
         }
        
        
        themeService.rx
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))

            //            .bind({ $0.editProfileButtonTitleColor }, to: (lblAnyQuery.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblConnectWithUs.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblCanReach.rx.textColor))

            .disposed(by: self.disposeBag)


    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        setUpTheme()
        searchBar?.delegate = self
        setupSearchBar()
        if L102Language.isRTL {
            searchBar?.placeholder =  "ابحث هنا"
            btnBackk?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        else{
            searchBar?.placeholder = "Search here"
        }
        
    }
    
    func setupSearchBar () {
        var placeHolder = "Search here"
        if L102Language.isRTL {
            placeHolder = "ابحث هنا"
        }
        
        if let textField = searchBar?.value(forKey: "searchField") as? UITextField {
            textField.font = UIFont(name: "CircularStd-Medium", size: 14)
         //   textField.textColor = .black
            textField.attributedPlaceholder = NSAttributedString(
                string: placeHolder,
                attributes: [.foregroundColor: UIColor.gray,
                             .font: UIFont(name: "CircularStd-Medium", size: 14)!]
            )
        }
        
        
        
        if L102Language.isRTL{
            searchBar?.semanticContentAttribute = .forceRightToLeft
            if #available(iOS 13.0, *) {
                searchBar?.searchTextField.textAlignment = .right
            } else {
                
                // Fallback on earlier versions
            }
        }else{
            searchBar?.semanticContentAttribute = .forceLeftToRight
            if #available(iOS 13.0, *) {
                searchBar?.searchTextField.textAlignment = .left
            } else {
                // Fallback on earlier versions
                
            }
        }
        //searchBar?.setSearchTextcolor(color: UIColor.white)
    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchActive = true
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
        searchActive = false
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchActive = false
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {

        searchBar.resignFirstResponder()
        self.view.endEditing(true)
        
        guard let searchText = searchedText else {return}
        
        delegateGetSearchText?.getSearchText(text: searchText)
        
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        timer?.invalidate()
        if searchText.count >= 3 {
            timer = Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(self.validate(timer:)), userInfo: searchText, repeats: false);
        }
    }
    
    @objc func validate(timer : Timer?) {
        
        print("Validate is called")

        if let searchedText = timer?.userInfo as? String {
            delegateGetSearchText?.getSearchText(text: searchedText.trim())
        }
    }
    
    //MARK: - ActionCancel
    
    @IBAction func actionCancel (_ sender: Any) {
        popVC()
    }
}*/

class NewSearchHeaderVC: BaseViewController, UISearchBarDelegate {

    @IBOutlet weak var searchBar: UISearchBar?
    @IBOutlet weak var vwHeader: UIView!
    @IBOutlet weak var btnBackk: UIButton!

    var delegateGetSearchText: DelegateGetSearchText?

    private var searchWorkItem: DispatchWorkItem?
    private var lastSearchText: String = ""

    let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()

        setUpTheme()
        setupSearchBar()
        searchBar?.delegate = self

        if L102Language.isRTL {
            searchBar?.placeholder = "ابحث هنا"
            btnBackk?.transform = CGAffineTransform(scaleX: -1, y: 1)
        } else {
            searchBar?.placeholder = "Search here"
        }
    }

    // MARK: - SearchBar Delegate

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {

        let text = searchText.trim()

        // ❌ Cancel previous pending search
        searchWorkItem?.cancel()

        // 🔴 TEXT CLEARED OR < 3 CHAR → INFORM PARENT
        guard text.count >= 3 else {
            lastSearchText = ""

            // 🔥 THIS LINE FIXES EVERYTHING
            delegateGetSearchText?.getSearchText(text: "")

            return
        }

        // ❌ Same text → do nothing
        guard text != lastSearchText else { return }

        let workItem = DispatchWorkItem { [weak self] in
            guard let self = self else { return }
            self.lastSearchText = text
            self.delegateGetSearchText?.getSearchText(text: text)
        }

        searchWorkItem = workItem

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4, execute: workItem)
    }


    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }

    // MARK: - Theme / Setup

    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        themeService.rx
            .bind({ $0.backgroundColor }, to: view.rx.backgroundColor)
            .bind({ $0.headerViewBackgroundColor }, to: vwHeader.rx.backgroundColor)
            .disposed(by: disposeBag)
    }

    func setupSearchBar() {
        searchBar?.semanticContentAttribute =
            L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

        if #available(iOS 13.0, *) {
            searchBar?.searchTextField.textAlignment =
                L102Language.isRTL ? .right : .left
        }
    }

    @IBAction func actionCancel(_ sender: Any) {
        popVC()
    }
}

