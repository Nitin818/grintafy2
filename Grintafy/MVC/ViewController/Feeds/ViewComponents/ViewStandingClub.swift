//
//  ViewStandingClub.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/06/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ViewStandingClub: UIView {

    // MARK: - Outlets
    @IBOutlet var viewContent: UIView!
    @IBOutlet weak var tableViewStandingClub: UITableView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    
    // MARK: - Properties
    var feed: Feeds?
    let cellIdentifier = "StandingClubTVC"
    let headerIdentifier = "StandingClubHeader"
    var arrayTeams: [StandingClubModel]?
  
    // MARK: - View Life Cycle
    override func awakeFromNib () {
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commitInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commitInit()
    }
}

// MARK: - Custom Methods
extension ViewStandingClub {
    
    func commitInit() {
        Bundle.main.loadNibNamed("ViewStandingClub", owner: self, options: nil)
        addSubview(viewContent)
        viewContent.frame = self.bounds
        viewContent.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        configureXib()
    }
    
    func configureXib() {
        tableViewStandingClub.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tableViewStandingClub.register(UINib(nibName: headerIdentifier, bundle: nil), forHeaderFooterViewReuseIdentifier: headerIdentifier)
        tableViewStandingClub.estimatedRowHeight = 100
        tableViewStandingClub.rowHeight = UITableView.automaticDimension
    }
    
    func reloadData() {
        labelHeaderTitle.text = feed?.league ?? ""
        arrayTeams = feed?.teams
        tableViewStandingClub.reloadData()
    }

}

// MARK: - Tableview Delegate and Datasource
extension ViewStandingClub:UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayTeams?.count ?? 0 
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell =  tableView.dequeueReusableCell(withIdentifier: cellIdentifier) as? StandingClubTVC else {return UITableViewCell()}
        cell.count = indexPath.row + 1
        cell.object = arrayTeams?[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: headerIdentifier) as? StandingClubHeader
        return header
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40
    }
    
}
