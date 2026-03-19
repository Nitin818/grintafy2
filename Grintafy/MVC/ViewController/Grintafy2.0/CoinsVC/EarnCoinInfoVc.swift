//
//  EarnCoinInfoVc.swift
//  Grintafy
//
//  Created by CBL-MacMini on 29/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class EarnCoinInfoVc: UIViewController {
    // MARK: - Outlets
    @IBOutlet weak var tableViewDescription: UITableView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var buttonBack: UIButton!
    
    // MARK: - Properties
    var cellIdentifier = "CampDescriptionTVC"
    var arrayDescription: [CampDescriptionData]?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerXib()
        getEarnDescription()
        handleLocalization()
    }
    
}

// MARK: - Custom Methods
extension EarnCoinInfoVc {
    func registerXib() {
        tableViewDescription?.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tableViewDescription?.estimatedRowHeight = 100
        tableViewDescription?.rowHeight = UITableView.automaticDimension
    }
    
    func handleLocalization() {
        labelHeaderTitle.text = "coinInfo.headerTitle".localized
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func reloadData() {
        tableViewDescription?.reloadData()
    }
}

// MARK: - Action
extension EarnCoinInfoVc {
    @IBAction func acionBack(_ sender: UIButton) {
        popVC()
    }
    
}


// MARK: - Tableview Delegates and Datasource
extension EarnCoinInfoVc: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayDescription?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? CampDescriptionTVC else {return UITableViewCell()}
        cell.objectEarnCoin = arrayDescription?[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
    }
    
}

// MARK: - Service Implementation
extension EarnCoinInfoVc {
    
    func getEarnDescription() {
        APIManager.shared.request(with: ClubEndPoint.getCoinsEarnScnerio, completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinEarnDescModel {
                    weakSelf.arrayDescription = data.data
                    weakSelf.tableViewDescription.reloadData()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            
        }, loader: true)
    }
}
