//
//  SearchTableViewCell.swift
//  Grintafy
//
//  Created by Sierra 4 on 05/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class SearchTableViewCell: UITableViewCell {

    @IBOutlet weak var grintafyPlusIcon: UIImageView!
    @IBOutlet weak var imageviewCard: UIImageView!
    @IBOutlet weak var imgSearchResult: GrintafyPlayerCardImageView!
    @IBOutlet weak var mediaImage: UIImageView?
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblInformation: UILabel!
    
    var item: Any?
   
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imgSearchResult.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        if let _ = item as? Field{
            imageviewCard.image = #imageLiteral(resourceName: "ic_location_s")

        }else if let _ = item as? UserDetails{
            imgSearchResult.image = #imageLiteral(resourceName: "ic_place_holder")

        }else if let _ = item as? GamesListModel{
            imageviewCard.image = #imageLiteral(resourceName: "ic_games_s")
        }
        
        imgSearchResult?.imageData = nil
    }
    
    func configureForCamp(){
        
        
    }
}
