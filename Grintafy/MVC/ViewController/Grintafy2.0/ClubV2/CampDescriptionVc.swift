//
//  CampDescriptionVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class CampDescriptionVc: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var tableViewDescription: UITableView!
    
    // MARK: - Properties
    var cellIdentifier = "CampDescriptionTVC"
    var campDetailData: CampDetailData?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerXib()
       
    }

}
// MARK: - Custom Methods
extension CampDescriptionVc {
    func registerXib() {
        tableViewDescription?.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tableViewDescription?.estimatedRowHeight = 100
        tableViewDescription?.rowHeight = UITableView.automaticDimension
    }
    
    func reloadData() {
        tableViewDescription?.reloadData()
    }
}

// MARK: - Action
extension CampDescriptionVc {
    
    
}


// MARK: - Tableview Delegates and Datasource
extension CampDescriptionVc: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.campDetailData?.description?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? CampDescriptionTVC else {return UITableViewCell()}
        cell.object = campDetailData?.description?[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
    }
    
}
