//
//  PostChallengeCategories.swift
//  Grintafy
//
//  Created by CBL-MacMini on 18/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class PostChallengeCategories: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var tableViewCategories: UITableView!
    @IBOutlet weak var buttonContinue: UIButton!
    
    // MARK: - Properties
    var arrayCategories:[FeedCategories] = []
    var selectedCategoryBlock: (([FeedCategories],String) -> Void?)?
    var selectionCategories: [String] = []

    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCellXib()
        setupSelection()
    }

}

// MARK: - Custom Methods
extension PostChallengeCategories {
    
    func registerCellXib() {
        tableViewCategories.register(UINib(nibName: "CategoryDropDownTVC", bundle: nil), forCellReuseIdentifier: "CategoryDropDownTVC")
        tableViewCategories.estimatedRowHeight = 100
        tableViewCategories.rowHeight = UITableView.automaticDimension
    }
    
    func setupSelection() {
        buttonContinue.setTitle("gallery.continue".localized, for: .normal)
        for _ in 0..<arrayCategories.count {
            selectionCategories.append("0")
        }
    }
}

// MARK: - Action
extension PostChallengeCategories {
    @IBAction func actionDimiss(_ sender: UIButton) {
        dismissVC(completion: nil)
    }
    
    @IBAction func actionContinue(_ sender: UIButton) {
        var selectedCategories = [FeedCategories]()
        var categoriesName = [String]()
        for i in 0..<selectionCategories.count {
            if selectionCategories[i] == "1" {
                let object = arrayCategories[i]
                selectedCategories.append(object)
                categoriesName.append(object.title ?? "")
            }
        }
        if selectedCategories.count == 0 {
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "challenge.youcanaddtwocategory".localized, type: .info)
            return
        }
        
        selectedCategoryBlock?(selectedCategories,categoriesName.joined(separator: ","))
        dismissVC(completion: nil)
    }
}

// MARK: - Tableview Delegate and Datasources
extension PostChallengeCategories:UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayCategories.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryDropDownTVC", for: indexPath) as? CategoryDropDownTVC else {return UITableViewCell()}
        cell.object = arrayCategories[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cell = tableView.cellForRow(at: indexPath) as? CategoryDropDownTVC
        var selectionCount = 0
        for i in 0..<selectionCategories.count {
            if selectionCategories[i] == "1" {
                selectionCount += 1
            }
        }
        
        if selectionCount == 2,selectionCategories[indexPath.row] == "0" {
            Alerts.shared.showOnTop(alert: Alert.oops.getLocalised(), message: "challenge.youcanaddtwocategory".localized, type: .info)
            return
        }
        
        if selectionCategories[indexPath.row] == "0" {
            selectionCategories[indexPath.row] = "1"
            cell?.imageViewCheck.image = UIImage(systemName: "checkmark.square.fill")
        } else {
            selectionCategories[indexPath.row] = "0"
            cell?.imageViewCheck.image = UIImage(systemName: "square")
        }
    }
}
