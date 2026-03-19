//
//  ClubAndBrandViewController.swift
//  Grintafy
//
//  Created by Apple on 10/09/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxSwift
import RxCocoa
import RxTheme

protocol ClubAndBrandViewControllerDelegate {
    func selectedvalue(clubSelected:Clubs?,brandSelected:Brands?)
}

class ClubAndBrandViewController: UIViewController {
    
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var brandCV: UICollectionView!
    @IBOutlet weak var btnBackfav: UIButton!
    @IBOutlet weak var btnSaveFav: UIButton!
    
    var tableViewDataSource: TableViewDataSource? {
        didSet {
            tableView?.delegate = tableViewDataSource
            tableView?.dataSource = tableViewDataSource
        }
    }
    
    var collectionDataSourcePlayerList : CollectionViewDataSource?
    
    var arrBrands:[Brands]?
    var arrClubs:[Clubs]?
    var isClubs = false
    var titleText:String?
    var delegate:ClubAndBrandViewControllerDelegate?
    
    var timer: Timer?
    var searchedText : String?
    var searchActive : Bool = false
    let disposeBag = DisposeBag()
    var selectedIndexx = 73672358

    override func viewDidLoad() {
        super.viewDidLoad()
        
        //setUpTheme()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        searchBar?.delegate = self
        self.setupSearchBar()
        
       // tableDataSourceConfiguration()
        configureCollectionView()
        if isClubs{
            self.collectionDataSourcePlayerList?.items = arrClubs
            lblTitle.text = "Select Favourite Club".localized
        }
        else{
            self.collectionDataSourcePlayerList?.items = arrBrands
            lblTitle.text = "Select Favourite Brand".localized
        }
        
        if L102Language.isRTL{
            btnBackfav?.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        
        btnSaveFav?.setTitle("Save".localized, for: .normal)
        
        print(self.tableViewDataSource?.items?.count)
        collectionDataSourcePlayerList?.collectionView?.reloadData()
        
        
      //  self.lblTitle?.text = ^titleText
        // Do any additional setup after loading the view.
    }
    
    func configureCollectionView() {


        // status == true   ManOfMatchCollectionViewCell2 is coming with percent bar

        brandCV.contentInset = .init(top: 4, left: 0, bottom: 16, right: 0)

        brandCV.registerNibCollectionCell(nibName: FavBrandCVCell.className)

        collectionDataSourcePlayerList = CollectionViewDataSource(items: [],
                                                                  collectionView: brandCV ,
                                                                  cellIdentifier:  FavBrandCVCell.className ,
                                                                  headerIdentifier: "",
                                                                  cellHeight: CGFloat(156),
                                                                  cellWidth: ((Screen.WIDTH - 48) / 2),
                                                                  configureCellBlock: {(cell, item, indexPath) in
            
        
            
            
            if self.isClubs{
               // (cell as? FavBrandCVCell)?.clubObject = (item as? Clubs)
                
                let cell = cell as? FavBrandCVCell
                cell?.clubObject = item as? Clubs
                if self.selectedIndexx == indexPath?.row{
                    cell?.imgPayRadio.image = UIImage(named: "radio_button_select")
                }else{
                    cell?.imgPayRadio.image = UIImage(named: "pay_radio")
                }
                
            }
            else{
               // (cell as? FavBrandCVCell)?.brandObject = (item as? Brands)
                let cell = cell as? FavBrandCVCell
                cell?.brandObject = item as? Brands
                
                if self.selectedIndexx == indexPath?.row{
                    cell?.imgPayRadio.image = UIImage(named: "radio_button_select")
                }else{
                    cell?.imgPayRadio.image = UIImage(named: "pay_radio")
                }
            }
            
            if let cell = cell as? FavBrandCVCell , let item = item as?  PlayerIdData , let indexPath = indexPath {

              // cell.configureCellSelectCaptain(model: item, indexPath: indexPath,count:self?.dataSelectedIndex.count)
           //     cell.imageViewProfile.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                

            }
            
        }, aRowSelectedListener: {(indexPath, item) in
            
            self.selectedIndexx = indexPath.row
//            if self.isClubs{
//                var hhh = (item as? Clubs)
//                hhh?.selectedCell = true
//                self.brandCV.reloadItems(at: [indexPath])
//            }else{
//                var hhh = (item as? Brands)
//                hhh?.selectedCell = true
//                self.brandCV.reloadItems(at: [indexPath])
//            }
            UIView.performWithoutAnimation {
                self.brandCV.reloadData()
            }
            
            

        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in

        })

        brandCV.delegate   = collectionDataSourcePlayerList
        brandCV.dataSource = collectionDataSourcePlayerList

        brandCV.reloadData()
    }
    
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        
        themeService.rx
            .bind({ $0.headerViewBackgroundColor }, to: (headerView.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
            .bind({ $0.backgroundColor }, to: (tableView.rx.backgroundColor))
            .disposed(by: self.disposeBag)
        
    }
    
    func setupSearchBar () {
        //searchBar?.setSearchTextcolor(color: UIColor.darkGray)
       // searchBar?.becomeFirstResponder()
        
        
        if let textfield = searchBar.value(forKey: "searchField") as? UITextField {

            textfield.backgroundColor = UIColor.clear
            textfield.attributedPlaceholder = NSAttributedString(string: textfield.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor : UIColor(hexString: "808080")])

            textfield.textColor = UIColor.white

            if let leftView = textfield.leftView as? UIImageView {
                leftView.image = leftView.image?.withRenderingMode(.alwaysTemplate)
                leftView.tintColor = UIColor(hexString: "808080")
            }
        }
        
        if L102Language.isRTL {
            searchBar.placeholder =  "ابحث هنا"
        }
        else{
            if isClubs{
                searchBar.placeholder = "Search Clubs".localized
            }else{
                searchBar.placeholder = "Search Brands".localized
            }
        }
    }
    
    private func tableDataSourceConfiguration() {
        
        tableView.contentInset = UIEdgeInsets(top: 24, left: 0, bottom: 24, right: 0)
        
        tableViewDataSource = TableViewDataSource(items: [],
                                                  tableView: tableView,
                                                  cellIdentifier: CellIdentifiers.ClubAndBrandTableViewCell.rawValue,
                                                  configureCellBlock: { (cell, item, indexPath) in
                                                    if self.isClubs{
                                                        (cell as? ClubAndBrandTableViewCell)?.clubObject = (item as? Clubs)
                                                    }
                                                    else{
                                                        (cell as? ClubAndBrandTableViewCell)?.brandObject = (item as? Brands)
                                                    }
                                                    
        },  aRowSelectedListener: {[weak self] (indexPath, item) in
            self?.selectedIndexx = indexPath.row
          /*  if ^self?.isClubs{
                self?.delegate?.selectedvalue(clubSelected: self?.tableViewDataSource?.items?[indexPath.row] as? Clubs, brandSelected: nil)
            }
            else{
                self?.delegate?.selectedvalue(clubSelected: nil, brandSelected: self?.tableViewDataSource?.items?[indexPath.row] as? Brands)
            }
            ez.topMostVC?.popVC()*/
            }, willDisplayCell: nil, viewforHeaderInSection: nil)
    }
    
    @IBAction func actionBack(_ sender: Any) {
        ez.topMostVC?.popVC()
    }
    
    @IBAction func btnSaveClick(_ sender: UIButton) {
        if selectedIndexx != 73672358{
            if ^self.isClubs{
                self.delegate?.selectedvalue(clubSelected: self.collectionDataSourcePlayerList?.items?[selectedIndexx] as? Clubs, brandSelected: nil)
            }
            else{
                self.delegate?.selectedvalue(clubSelected: nil, brandSelected: self.collectionDataSourcePlayerList?.items?[selectedIndexx] as? Brands)
            }
            ez.topMostVC?.popVC()
        }
    }
    
}


//MARK:- Search Bar delegate
extension ClubAndBrandViewController : UISearchBarDelegate{
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchActive = true
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
        searchActive = false
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchActive = false
        //        tableDatasource?.items = []
        //        tableDatasource?.tableView?.reloadData()
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        
        searchBar.resignFirstResponder()
        self.view.endEditing(true)
        
        guard let searchText = searchedText else {return}
        //        filterContentForSearchText(searchText: searchText)
        //        skip = 0.0
        //        apiSearchByKeyAndroidV2(txtSearch: searchText)
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(self.validate(timer:)), userInfo: searchText, repeats: false);
    }
    
    
    @objc func validate(timer : Timer?) {
        
        print("Validate is called")
        
        if let searchedText = timer?.userInfo as? String {
            if searchedText != ""{
                
                if isClubs{
                    
                    let filtered =  L102Language.isRTL == true ? arrClubs?.filter{(($0.nameAr?.contains(searchedText, compareOption: .caseInsensitive))!)}  : arrClubs?.filter{(($0.nameEn?.contains(searchedText, compareOption: .caseInsensitive))!)}
                    self.collectionDataSourcePlayerList?.items  = filtered
                }
                else{
                    
                    let filtered =  L102Language.isRTL == true ? arrBrands?.filter{(($0.nameAr?.contains(searchedText, compareOption: .caseInsensitive))!)}  : arrBrands?.filter{(($0.nameEn?.contains(searchedText, compareOption: .caseInsensitive))!)}
                    //                    let filtered = arrBrands?.filter{(($0.nameEn?.contains(searchedText, compareOption: .caseInsensitive))!)}
                    self.collectionDataSourcePlayerList?.items  = filtered
                }
                
                collectionDataSourcePlayerList?.collectionView?.reloadData()
                
            }
            else{
                if isClubs{
                    self.collectionDataSourcePlayerList?.items  = arrClubs
                }else{
                    self.collectionDataSourcePlayerList?.items  = arrBrands
                }
                collectionDataSourcePlayerList?.collectionView?.reloadData()
                
            }
        }
    }
    
}
