//
//  TableViewCellCollectionImages.swift
//  Grintafy
//
//  Created by Aseem 14 on 21/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

protocol SuggestionCellDelegate {
    
    func removeSuggestionListCell(indexPath : IndexPath)
    func openOtherUserProfile(userId: String?)
}

class TableViewCellCollectionImages: UITableViewCell , FeedsCellFollowUser {
    
    
    //MARK:- Outlet
    @IBOutlet weak var collectioViewImages: UICollectionView!
    
    //MARK:- variables
    var collectioDataSource: CollectionViewDataSource?
    var suggestionListModel = [Suggestionlist]()
    var selectedPath : IndexPath?
    var delegate : SuggestionCellDelegate?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.configureCollectionView()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        collectioViewImages?.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
    
    }
    
    //MARK: - configureCollectionView
    func configureCollectionView () {
        
        collectioDataSource = CollectionViewDataSource(items: suggestionListModel , collectionView: collectioViewImages, cellIdentifier: CellIdentifiers.CollectionCellImages.rawValue, headerIdentifier: "", cellHeight: 136.0, cellWidth: 108.0, configureCellBlock: { (cell, item, indexPath) in
            
            if let model = item  as? Suggestionlist , let indexPath1 = indexPath , let cell1 = cell as? CollectionCellImages {
            
                cell1.configure(model: model, indexPath: indexPath1)
                cell1.delegate = self
                cell1.btnFollow.setTitle("string.follow".localized , for : .normal)
            }
            
        }, aRowSelectedListener: { (indexPath, item) in
            
            if let model = self.collectioDataSource?.items?[indexPath.row] as? Suggestionlist {

                guard let userId = model._id else {return}
                self.delegate?.openOtherUserProfile(userId: userId)
            }
            
        }, willDisplayCell: nil, scrollViewDelegate:{ (scrollView) in
        })
        
        collectioViewImages.delegate   = collectioDataSource
        collectioViewImages.dataSource = collectioDataSource
    }
    
    
    //MARK: - TableViewCellCollectionImages 
     func configureCell (model : Feeds , indexpath : IndexPath )  {
        
        selectedPath = indexpath
        
        if let suggestionList =  model.suggestionlist {
            
            suggestionListModel = suggestionList
            collectioDataSource?.items = suggestionList
            collectioViewImages.reloadData()
            
        } else {
            collectioDataSource?.items = []
            collectioViewImages.reloadData()
        }
    }
    
    
    //MARK:- Api's apiFollow
    func apiFollow (otherUserId : String? , indexPath : IndexPath) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: "1", playerId: otherUserId, notificationId: nil) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                // Post Notification to refresh Slide Screen Data
                NotificationCenter.default.post(name: .refreshSlideScreenData , object: nil , userInfo: nil)

                self?.suggestionListModel.remove(at: indexPath.row)
                
                if ( self?.suggestionListModel.count == 0) {
                    
                    if let indexPath = self?.selectedPath {
                        self?.delegate?.removeSuggestionListCell(indexPath : indexPath)
                    }
                }
                
                self?.collectioDataSource?.items = self?.suggestionListModel
                self?.collectioViewImages.reloadData()
                // self.btnProperty()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                
            }
        }, loader: false)
    }
    
    
    //MARK: - FeedsCellFollowUser & Cancel
    func actionFollow(indexpath : IndexPath? , suggestionListModel : Suggestionlist?) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if let userId = suggestionListModel?._id , let indexPath1 =  indexpath {
            self.apiFollow(otherUserId : userId , indexPath : indexPath1)
        }
    }
    
    func actionRemoveSuggestionUser(indexPath : IndexPath?) {
        
        if let indexPath1 =  indexPath {
    
            self.suggestionListModel.remove(at: indexPath1.row)
            self.collectioDataSource?.items?.remove(at: indexPath1.row)
            self.collectioViewImages.reloadData()
        } else {
            self.collectioViewImages.reloadData()

        }
        
        if ( self.suggestionListModel.count == 0) {
            
            if let indexPath = selectedPath {
                self.delegate?.removeSuggestionListCell(indexPath : indexPath)
            }
        }
    }
    
    //MARK: - btn Action ViewAll
    @IBAction func actionViewAll(_ sender: UIButton) {
    }
}
