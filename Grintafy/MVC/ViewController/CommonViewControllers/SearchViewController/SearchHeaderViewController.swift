//
//  SearchHeaderViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol DelegateGetSearchText {
    func getSearchText(text: String)
    
}
class SearchHeaderViewController: BaseViewController , UISearchBarDelegate {
    
    //MARK:-Outlets
    @IBOutlet weak var searchBar: UISearchBar?
    @IBOutlet weak var vwHeader: UIView!

    var searchActive : Bool = false
    var searchedText : String?
    var delegateGetSearchText: DelegateGetSearchText?
    let disposeBag = DisposeBag()

    var timer: Timer?
    
     func setUpTheme() {

        
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
//        searchBar?.barTintColor = AppMode.isDarkMode ? UIColor(hexString: "#292929") : UIColor.white
//        searchBar?.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black//UIColor.clear //AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : .clear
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
        
        setUpTheme()
        searchBar?.delegate = self
        setupSearchBar()
        
    }
    
    func setupSearchBar () {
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
        searchBar?.setSearchTextcolor(color: UIColor.white)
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
        timer = Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(self.validate(timer:)), userInfo: searchText, repeats: false);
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
}

extension UISearchBar {
    
    public func setSearchTextcolor(color: UIColor) {
        
//        let clrChange = subviews.flatMap { $0.subviews }
//        guard let sc = (clrChange.filter { $0 is UITextField }).first as? UITextField else { return }
//        sc.textColor = color
//        sc.backgroundColor = UIColor.white
        
//        let searchTextField = self.value(forKey: "_searchField") as? UITextField
//        searchTextField?.backgroundColor = UIColor.white
        
        if let textField = self.value(forKey: "searchField") as? UITextField {
//            textField.backgroundColor = myColor
            //textField.font = myFont
            //textField.textColor = myTextColor
            //textField.tintColor = myTintColor
            // And so on...
            self.searchBarStyle = .minimal
            
            self.compatibleSearchTextField.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            self.compatibleSearchTextField.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            
            self.compatibleSearchTextField.textAlignment = L102Language.isRTL ? .right : .left
            let backgroundView = textField.subviews.first
            
//            self.compatibleSearchTextField.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            
            self.compatibleSearchTextField.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#292929") : UIColor.white
//            for subView in self.subviews
//            {
//                for subView1 in subView.subviews
//                {
//
//                    if subView1.isKind(of: UITextField.self)
//                    {
//                        subView1.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#292929") : UIColor.white
//                    }
//                }
//
//            }
            
//          
            backgroundView?.layer.cornerRadius = 4.0
            backgroundView?.layer.masksToBounds = true
            
            
            //Continue changing more properties...
            
            if let placeholderLabel = textField.value(forKey: "placeholderLabel") as? UILabel {
                // Change the placeholder color
                let placeholderText = textField.attributedPlaceholder?.string ?? ""
                let attributedString = NSAttributedString(string: placeholderText, attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
                textField.attributedPlaceholder = attributedString
            }
            
        }
    }
}

extension UISearchBar {

    // Due to searchTextField property who available iOS 13 only, extend this property for iOS 13 previous version compatibility
    var compatibleSearchTextField: UITextField {
        guard #available(iOS 13.0, *) else { return legacySearchField }
        return self.searchTextField
    }

    private var legacySearchField: UITextField {
        if let textField = self.subviews.first?.subviews.last as? UITextField {
            // Xcode 11 previous environment
            return textField
        } else if let textField = self.value(forKey: "searchField") as? UITextField {
            // Xcode 11 run in iOS 13 previous devices
            return textField
        } else {
            // exception condition or error handler in here
            return UITextField()
        }
    }
}
