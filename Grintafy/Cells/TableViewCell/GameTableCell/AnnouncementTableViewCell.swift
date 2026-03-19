//
//  AnnouncementTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 02/02/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol AnnouncementTableViewCellDelegate {
    
    func deleteBroadCasts(indexPath : IndexPath? , model : AnouncementListData?)
}

class AnnouncementTableViewCell: UITableViewCell {

    @IBOutlet weak var lblGameTitle: UILabel!
    @IBOutlet weak var lblDateTime: UILabel!
    @IBOutlet weak var lblMsg: UILabel!
    
    @IBOutlet weak var btnMore: UIButton!
    
    //MARk: - Property
    var selectedIndexPath : IndexPath?
    
    var delegate : AnnouncementTableViewCellDelegate?
    
    var selectedModel : AnouncementListData?
    let disposeBag = DisposeBag()

    func setUpTheme() {

//        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
//        btnMore.setImage(AppMode.isDarkMode ?  #imageLiteral(resourceName: "ic_more"):  #imageLiteral(resourceName: "ic_more1"), for: .normal)
//
//        themeService.rx
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameTitle.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblDateTime.rx.textColor))
//            .bind({ $0.editProfileButtonTitleColor }, to: (lblMsg.rx.textColor))
//
//            .disposed(by: self.disposeBag)
        
        }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    //MARK: - Configure TableView Cellanimated
    func configureCell(model : AnouncementListData , indexPath : IndexPath , isOwner : Bool?) {
        
        lblGameTitle.text = model.title
        lblMsg.text = model.descriptionMsg
        
        selectedIndexPath = indexPath
        selectedModel = model
        
        btnMore.isHidden = isOwner == false
        
        
        if let date = model.date {
            
//            let dateNew = date.stringToFullDateFormat()
            
            let time = self.convertUTCToLocal(timeString: date.stringToFullDateFormat().dateToString(format: "h:mm a"))
            let date1 = !L102Language.isRTL ?  date.stringToFullDateFormat().dateToString(format: "dd MMMM YYYY") : date.stringToFullDateFormat().dateToStringArabic(format: "dd MMMM YYYY")
            
            lblDateTime.text = date1 + " " + (^time).lowercased()
        }
    }

    @IBAction func actionMore(_ sender: Any) {
        self.delegate?.deleteBroadCasts(indexPath: selectedIndexPath, model: selectedModel)
    }
    
    func convertUTCToLocal(timeString: String) -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "h:mm a"
        
        dateFormatter.locale = Locale(identifier: "en_US")
        
        dateFormatter.timeZone = TimeZone.init(abbreviation: "UTC")
        let timeUTC = dateFormatter.date(from: timeString)
        
        if timeUTC != nil {
            dateFormatter.timeZone = NSTimeZone.local
            
            let localTime = dateFormatter.string(from: timeUTC!)
            return localTime
        }
        return nil
    }
}
