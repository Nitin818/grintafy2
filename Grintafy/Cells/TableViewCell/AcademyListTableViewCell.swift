//
//  AcademyListTableViewCell.swift
//  Grintafy
//
//  Created by Interns on 04/11/20.
//  Copyright © 2020 com.example. All rights reserved.
//


import UIKit
import SDWebImage
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa
import IBAnimatable


class AcademyListTableViewCell: UITableViewCell {
    

    @IBOutlet weak var viewAcademyAgeGroup: UIView!
    @IBOutlet weak var ageGroupCollectionView: UICollectionView!
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblClassname: UILabel!
    @IBOutlet weak var btnPlayVideo: UIButton!
    @IBOutlet weak var imgFieldList: UIImageView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblNameField: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblStartFrom: UILabel!
    @IBOutlet var vwCellBg: UIView?
    @IBOutlet var vwCurrencyBg: AnimatableView?

    // Property
    
    var ageGroupCollectionDataSource : CollectionViewDataSource?
    var selectedIndexPath : IndexPath?
    var delegate : FieldCellDelegate?
    var modelFeeds: Academy?
    var isFromFDL = false
    let disposeBag = DisposeBag()

    
        func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
             
            
            vwCellBg?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (lblLocation.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblNameField.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblDistance.rx.textColor))
                .bind({ $0.discoverFieldLblPriceColor }, to: (lblPrice.rx.textColor))
//                .bind({ $0.discoverFieldLblCurrencyColor }, to: (lblStartFrom.rx.textColor))
//                .bind({ $0.chatSliderColor }, to: (vwCurrencyBg!.rx.backgroundColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerAssists.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerGoals.rx.textColor))
//                .bind({ $0.editProfileButtonTitleColor }, to: (lblNutmegs.rx.textColor))

                  .disposed(by: self.disposeBag)
            
            vwCurrencyBg?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : UIColor.white

            lblStartFrom.textColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red: 1.0, green: 0.2941176471, blue: 0.3843137255, alpha: 1)
            }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()
        
        if L102Language.isRTL {
            
            lblStartFrom.textAlignment = .right
        } else {
            lblStartFrom.textAlignment = .left
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewLogo.image = nil
        imgFieldList.image = nil
        
    }
    
    func configureCell (model : Academy? , indexPath : IndexPath) {

        if (isFromFDL){
            
            vwCurrencyBg?.backgroundColor = UIColor.white
            lblStartFrom.textColor = #colorLiteral(red: 1.0, green: 0.2941176471, blue: 0.3843137255, alpha: 1)
        }
        
        selectedIndexPath = indexPath
        if let img = model?.logoImage?.original {
            
            let imgUrl = URL(string : img)
            imgFieldList.loadImageWithUrl(with: imgUrl)
        }
        
        lblLocation.text = ^model?.address
        lblClassname.text = model?.className
        
        lblNameField.text = model?.name
        let currency = L102Language.isRTL ? ^model?.currencyId?.nameAr : ^model?.currencyId?.nameEn
        
        lblPrice.text = model?.enumPaymentType == .online ? currency + " \(^model?.pricing?.first?.totalPrice?.removeZerosFromEnd())" : currency + " \(^model?.price)"
        
        if ^model?.ageGroup?.isEmpty{
            
            viewAcademyAgeGroup.isHidden = true
            
        }else{
            
            viewAcademyAgeGroup.isHidden = false
            configureCollectionViewAmenities (arr:model?.ageGroup ?? [])
        }
        
        if let img = model?.mainImage?.original {
            
            let imgUrl = URL(string : img)
            imgFieldList.loadImageWithUrl(with: imgUrl)
        }
        
        if let img = model?.logoImage?.original {
            
            let imgUrl = URL(string : img)
            imageViewLogo.loadImageWithUrl(with: imgUrl)
        }
        
 
        if let distance = model?.distance {
            let disStr = String(format:"%.1f",distance/1000)
            lblDistance.text = disStr + " " + "string.km".localized
        }
    }
    
    @IBAction func actionLikeAndShareField(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        delegate?.actionLikeAndShare(indexpath :  selectedIndexPath , tag : sender.tag)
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
    
    func likeCountUpdate(selected: Bool) {
//        let count = /modelFeeds?.likes
//        if count < 2 {
//            lblLikeCount?.text = "\(count)" + " " + "LabelTitle.like".localized
//
//        } else {
//            lblLikeCount?.text = "\(count)" + " " + "LabelTitle.likes".localized
//        }
    }
}
