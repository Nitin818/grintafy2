//
//  AcademyMapCollectionViewCell.swift
//  Grintafy
//
//  Created by Interns on 11/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable

class AcademyMapCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var lblClassName: UILabel!
    @IBOutlet weak var viewAcademyAgeGroup: UIView!
    @IBOutlet weak var ageGroupCollectionView: UICollectionView!
    @IBOutlet weak var imgFieldList: UIImageView!
    
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblNameField: UILabel!
    
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var viewSelectedField: UIView!

    @IBOutlet weak var lblStartFrom: UILabel!
    @IBOutlet var vwCellBg: UIView?
    @IBOutlet var vwCurrencyBg: AnimatableView?

    var ageGroupCollectionDataSource : CollectionViewDataSource?

    var delegate : MapCellDelegate?
    let disposeBag = DisposeBag()


    var selectedIndexPath : IndexPath?
    var isFromFDL = false
    func setUpTheme() {
        
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        if !AppMode.isDarkMode{
            vwCellBg?.borderWidth = 0.0
        }
        
        vwCellBg?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (lblNameField.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblDistance.rx.textColor))
            .bind({ $0.discoverFieldLblPriceColor }, to: (lblPrice.rx.textColor))
            .bind({ $0.discoverFieldLblCurrencyColor }, to: (lblStartFrom.rx.textColor))
//            .bind({ $0.chatSliderColor }, to: (vwCurrencyBg!.rx.backgroundColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerAssists.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerGoals.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblNutmegs.rx.textColor))

              .disposed(by: self.disposeBag)

        vwCurrencyBg?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white

        }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

        if L102Language.isRTL {
            lblStartFrom.textAlignment = .right
            
        } else {
            lblStartFrom.textAlignment = .left
        }
//        contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
    }

    
    var modelData : Academy? {
        
        didSet {
      
            if let img = modelData?.mainImage?.original {
                imgFieldList.loadImageWithUrl(with: URL(string : img))
            }
            
            
            vwCurrencyBg?.backgroundColor = AppMode.isDarkMode ? (isFromFDL ? UIColor(hexString: "#E9D62E") : #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)) : UIColor.white

            lblAddress.text = ^modelData?.address

            lblClassName.text = ^modelData?.className
            
            lblNameField.text = modelData?.name
            
            if ^modelData?.ageGroup?.isEmpty{
                
                viewAcademyAgeGroup.isHidden = true
                
            }else{
                
                viewAcademyAgeGroup.isHidden = false
                configureCollectionViewAmenities (arr:modelData?.ageGroup ?? [])
            }
            let currency = L102Language.isRTL ? ^modelData?.currencyId?.nameAr : ^modelData?.currencyId?.nameEn

            lblPrice.text = currency + " " + "\(^modelData?.price)"
            if let distance = modelData?.distance {
                
                let disStr = String(format:"%.1f",distance/1000)
                lblDistance.text = disStr + " " + "string.km".localized
            }
       
        }
    }
    
    @IBAction func actionLikeAndShareField(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }

        delegate?.actionLikeAndShare(indexpath : selectedIndexPath , tag : sender.tag)

    }
    
    //MARK: - CONFIGURE AMENTIES COLECTIONVIEW
    func configureCollectionViewAmenities (arr:[String]) {
        
        ageGroupCollectionView?.registerNibs(nibNames: [.AcademyAgeGroupCollectionViewCell])
        
        ageGroupCollectionDataSource = CollectionViewDataSource.init(items: arr, collectionView: ageGroupCollectionView, cellIdentifier: "AcademyAgeGroupCollectionViewCell", headerIdentifier: nil, cellHeight: 36, cellWidth: 28, configureCellBlock: { (cell, item, indexPath) in
            
            guard let cell = cell as? AcademyAgeGroupCollectionViewCell else { return }
            cell.configureCell(ageGroup: item as? String)
        
        }, aRowSelectedListener: { (indexPath, item) in
            
            
        }, willDisplayCell: { (indexPath) in
        }, scrollViewDelegate: {  (scrollView) in
        })
        
        self.ageGroupCollectionView.dataSource = ageGroupCollectionDataSource
        self.ageGroupCollectionView.delegate   = ageGroupCollectionDataSource
        self.ageGroupCollectionView.reloadData()
    }
    
    
}

    

