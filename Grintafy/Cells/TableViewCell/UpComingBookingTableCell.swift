//
//  UpComingBookingTableCell.swift
//  Grintafy
//
//  Created by NAVEEN on 11/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class UpComingBookingTableCell: UITableViewCell {

    @IBOutlet weak var imageViewOption: UIImageView!
    
    @IBOutlet weak var lblTitle: UILabel!
    
    @IBOutlet weak var btnMore: UIButton!
    
    let disposeBag = DisposeBag()

         func setUpTheme() {

            AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

            themeService.rx

                    .bind({ $0.editProfileTextColor }, to: (lblTitle.rx.textColor))
    //            .bind({ $0.editProfileButtonTitleColor }, to: (lblConnectWithUs.rx.textColor))
    //            .bind({ $0.editProfileButtonTitleColor }, to: (lblCanReach.rx.textColor))

                .disposed(by: self.disposeBag)


        }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        setUpTheme()

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    //MARK: - ConfigureCell
    
    func configureUpComingBookingCell (indexPath : IndexPath? , item : String?) {
    
        lblTitle.text = item?.localized
        
        imageViewOption.image = UIImage.init(named: Arrays.upComingTableCellImageName.get()[indexPath?.row ?? 0])
        
    }

}
