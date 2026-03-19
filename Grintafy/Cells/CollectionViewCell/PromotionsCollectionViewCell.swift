//
//  PromotionsCollectionViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 18/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

protocol PromotionsDelegate: class {
    func openField(fieldId: String?, indexPath: IndexPath?,promoCode:String?)
}

class PromotionsCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgPromotions: UIImageView!
    //@IBOutlet weak var lblPromotionText: UILabel!
    //@IBOutlet weak var lblPromotionCodeTitle: UILabel!
    @IBOutlet weak var lblPromotionCode: UILabel!
    @IBOutlet weak var lblFieldName: UILabel!
    //@IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var lblStartDate: UILabel!
    @IBOutlet weak var lblEndDate: UILabel!
    @IBOutlet weak var lblDiscount: UILabel!
    @IBOutlet weak var dashedView: DashedBorderView!
    @IBOutlet weak var btnSave: UIButton!

    var dashedLayer: CAShapeLayer?
    weak var delegate: PromotionsDelegate?
    var indexPath: IndexPath?
    var imgURLOriginal: String?
    var imgURLThumbnail: String?
    
    var item : PromoCodeData? {
        
        didSet {
            
            if L102Language.isRTL {
                
                setupAlignment(.right)
                
            } else {
                
                 setupAlignment(.left)
            }
            
            if let img = item?.imageURL?.thumbnail , let imgOriginal = item?.imageURL?.original{
                imgURLOriginal = imgOriginal
                imgURLThumbnail = img
                imgPromotions.loadImageWithUrl(with: URL(string : img), completed: { [weak self] (img, error, cacheType, url) in
                    if ^url?.absoluteString == ^self?.imgURLThumbnail {
                        self?.imgPromotions.loadImageWithUrl(with: URL(string : ^self?.imgURLOriginal), placeholderImage: img, options: .highPriority, completed: nil)
                    }
                })
                
            } else {
                imgPromotions.image = nil
            }
            
            
            lblPromotionCode.text = ^item?.promoCode
            //lblPromotionText.text = /item?.description
            
            lblFieldName.text = item?.fieldData?.name
            
            if item?.promoType == promoType.FIXED.rawValue {
                
                lblDiscount.text = ^item?.discountAmount?.toString +  (L102Language.isRTL ? " التخفيض بالريال" : (" SAR ".localized))

            } else {
                lblDiscount.text = ^item?.discountAmount?.toString + " % "

            }
            
//            lblDiscount.text = /item?.discountAmount?.toString + " % " + "Discount".localized
            
            let startDate = item?.startDate?.miliSecondToDateStringWithLocale(format: (L102Language.isRTL ? "EEEE,dd MMM" : "EEE,dd MMM"), locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            let endDate   = item?.endDate?.miliSecondToDateStringWithLocale(format: (L102Language.isRTL ? "EEEE,dd MMM YYYY" : "EEE,dd MMM YYYY"), locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            
            //lblDuration.text = /startDate + " - " + /endDate
            lblStartDate.text = startDate
            lblEndDate.text = endDate
            
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnSave.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)

        lblPromotionCode?.addTapGesture(action: { (gesture) in
            Alerts.shared.show(alert: Alert.alert.getLocalised(), message: "Promo code copied.".localized, type: .info)
        })
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        dashedLayer?.removeFromSuperlayer()
        dashedLayer = dashedView.addDashedBorder()
    }
    
    func setupAlignment(_ align : NSTextAlignment) {
        
        lblFieldName.textAlignment = align
        lblDiscount.textAlignment  = align
        //lblDuration.textAlignment  = align
        lblStartDate.textAlignment  = align
        lblEndDate.textAlignment  = align

    }
    
    @IBAction func bookFieldBtnAction(_ sender: Any) {
        delegate?.openField(fieldId: item?.fieldData?._id, indexPath: indexPath, promoCode: ^item?.promoCode)
    }
}
