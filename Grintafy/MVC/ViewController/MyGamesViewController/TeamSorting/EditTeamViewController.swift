//
//  EditTeamViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/6/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

protocol EditTeamDelegate: class {
    func didEditTeam(color: TeamColor, name: String, isTeamB: Bool)
}

class EditTeamViewController: BaseViewController {
    @IBOutlet var imgTeamJersey: UIImageView?
    @IBOutlet var tfTeamName: UITextField?
    @IBOutlet var collectionView: UICollectionView?
    @IBOutlet weak var btnSave: UIButton!

    //MARK:- Properties
    var dataSourceColors: CollectionViewDataSource?
    var isTeamB = false
    var currentColor: TeamColor?
    var otherTeamColor: TeamColor?
    var teamName: String?
    
    weak var delegate: EditTeamDelegate?
    
    static func instance(isTeamB: Bool, currentColor: TeamColor?, otherTeamColor: TeamColor?, teamName: String) -> EditTeamViewController {
        let editTeamVC = UIStoryboard(name: "TeamSorting", bundle: nil).instantiateViewController(withIdentifier: "EditTeamViewController") as! EditTeamViewController
        editTeamVC.isTeamB = isTeamB
        editTeamVC.currentColor = currentColor
        editTeamVC.otherTeamColor = otherTeamColor
        editTeamVC.teamName = teamName
        
        return editTeamVC
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tfTeamName?.delegate = self
        tfTeamName?.text = teamName
        if L102Language.isRTL {
            tfTeamName?.textAlignment = .right
            tfTeamName?.semanticContentAttribute = .forceRightToLeft
        }
        btnSave.setBackgroundColor(AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)

        configureCollectionViewColors()
       // self.addBottomView()
    }
    
    //MARK:- Collection View Config and Handling Functions
    func configureCollectionViewColors() {
        var items = [TeamColorData]()
        items.append(TeamColorData(colorCode: TeamColor.yellow))
        items.append(TeamColorData(colorCode: TeamColor.red))
        items.append(TeamColorData(colorCode: TeamColor.blue))
        items.append(TeamColorData(colorCode: TeamColor.green))
        items.append(TeamColorData(colorCode: TeamColor.purple))
        items.append(TeamColorData(colorCode: TeamColor.white))
        if let currentColor = currentColor {
            items.forEach() {$0.isSelected = $0.colorCode == currentColor}
        }
        
        dataSourceColors = CollectionViewDataSource(items: items, collectionView: collectionView, cellIdentifier: CellIdentifiers.TeamColorCell.rawValue, headerIdentifier: "", cellHeight: 75.0, cellWidth: 75.0, configureCellBlock: { [weak self] (cell, item, indexPath) in
            (cell as? TeamColorCell)?.colorData = item as? TeamColorData
            if (item as? TeamColorData)?.isSelected ??  false {
                self?.imgTeamJersey?.image = (item as? TeamColorData)?.colorCode.imageObj()
                self?.tfTeamName?.textColor = (item as? TeamColorData)?.colorCode.colorObj()
            }
            
        }, aRowSelectedListener: {[weak self] (indexPath, item) in
            guard let item: TeamColorData = item as? TeamColorData,let otherColor = self?.otherTeamColor, item.colorCode != otherColor else {return}
            (self?.dataSourceColors?.items as? [TeamColorData])?.forEach() {$0.isSelected = $0.colorCode == item.colorCode}
            self?.collectionView?.reloadData()
            
            }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectionView?.delegate   = dataSourceColors
        collectionView?.dataSource = dataSourceColors
    }
    
    @IBAction func doneBtnAction(_ sender: Any) {
        
        guard let name = tfTeamName?.text?.trimmed(), !name.isEmpty else {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please enter team name.".localized, type: .info)
            return
        }
        guard let selectedColor = ((self.dataSourceColors?.items as? [TeamColorData])?.filter() {$0.isSelected})?.first else {return}
        
        delegate?.didEditTeam(color: selectedColor.colorCode, name: ^tfTeamName?.text?.trimmed(), isTeamB: isTeamB)
        self.popVC()
    }
}

extension EditTeamViewController {
    //MARK: - UItextField Delegate
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        // Prevent crashing undo bug
        if let count = textField.text?.count, range.length + range.location > count {
            return false;
        }
        
        let newLength = (((textField.text?.count) ?? 0) + string.count - range.length);
        
        return (newLength <= Constants.teamNameCharLimit)
    }
}
