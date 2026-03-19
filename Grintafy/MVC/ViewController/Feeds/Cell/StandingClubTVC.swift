//
//  StandingClubTVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class StandingClubTVC: UITableViewCell {
    
    // MARK: - Outlets
    
    @IBOutlet weak var labelPCount: UILabel!
    @IBOutlet weak var labelLCount: UILabel!
    @IBOutlet weak var labelDCount: UILabel!
    @IBOutlet weak var labelWCount: UILabel!
    @IBOutlet weak var labelPMCount: UILabel!
    @IBOutlet weak var labelClubName: UILabel!
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var labelCount: UILabel!
    // MARK: - Properties
    var count = 0
    var object: StandingClubModel? {
        didSet {
            labelCount.text = "\(object?.rank ?? 0)"
            imageViewLogo.loadImageWithUrl(with: URL(string: object?.logo ?? ""))
            labelClubName.text = object?.teamName ?? ""
            labelPMCount.text = "\(object?.playedGames ?? 0)"
            labelWCount.text = "\(object?.won ?? 0)"
            labelDCount.text = "\(object?.draw ?? 0)"
            labelLCount.text = "\(object?.lost ?? 0)"
            labelPCount.text = "\(object?.points ?? 0)"
        }
    }
    
    var object1: Team1? {
        didSet {
            labelCount.text = "\(object1?.rank ?? 0)"
            imageViewLogo.loadImageWithUrl(with: URL(string: object1?.image ?? ""))
            labelClubName.text = object1?.name ?? ""
            labelPMCount.text = "\(object1?.stats?.mp ?? 0)"
            labelWCount.text = "\(object1?.stats?.w ?? 0)"
            labelDCount.text = "\(object1?.stats?.d ?? 0)"
            labelLCount.text = "\(object1?.stats?.l ?? 0)"
            labelPCount.text = "\(object1?.stats?.p ?? 0)"
        }
    }

    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
