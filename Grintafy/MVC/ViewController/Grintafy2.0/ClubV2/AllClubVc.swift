//
//  AllClubVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ESPullToRefresh

class AllClubVc: UIViewController {
    // MARK: - Outlets
    @IBOutlet weak var textFieldSearch: UITextField!
    @IBOutlet weak var collectionViewClub: UICollectionView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var searchLoader: UIActivityIndicatorView!
    @IBOutlet weak var btnArroww: UIButton!
    
    // MARK: - Properties
    let clubCellIdentifier = "ClubCVC"
    var arrayClubs: [ClubModel]?
    var pageNo = 1
    var searchTimer: Timer?
    var comeFrom: Comefrom?
    var clouserUpdateCollection:((Int,Bool) -> ())?
    var clouserUpdateDotCollection:((Int,Bool) -> ())?
    
    // MARK: - ViewwLife Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        localizationSetup()
        registerCell()
        setupSearch()
        // Do any additional setup after loading the view.
    }
    
   
}

// MARK: - Custom Methods
extension AllClubVc {
    
    func registerCell() {
        collectionViewClub.register(UINib(nibName: clubCellIdentifier, bundle: nil), forCellWithReuseIdentifier: clubCellIdentifier)
        collectionViewClub.es.addPullToRefresh { [weak self] in
            self?.pageNo = 1
            self?.getAllClub(isLoader: false)
        }
        
        collectionViewClub.es.addInfiniteScrolling { [weak self] in
            self?.pageNo += 1
            self?.getAllClub(isLoader: false)
        }
    }
    
    func localizationSetup() {
        textFieldSearch.textAlignment = L102Language.isRTL ? .right : .left
        textFieldSearch.placeholder = "club_searchclubs".localized
        labelHeaderTitle.text = "club.allclubs".localized
        textFieldSearch.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        searchIndicatorShowOrHide(isShow: false)
        if L102Language.isRTL {
            btnArroww?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    func searchIndicatorShowOrHide(isShow:Bool) {
        searchLoader.isHidden = !isShow
        if isShow {
            searchLoader.startAnimating()
        } else {
            searchLoader.stopAnimating()
        }
    }
    
    func setupSearch() {
        if comeFrom == .clubSearchVc {
            textFieldSearch.becomeFirstResponder()
        } else {
            getAllClub()
        }
    }
}

// MARK: - Action
extension AllClubVc {
    @IBAction func actionmBack(_ sender: UIButton) {
        popVC()
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        textField.text = textField.text?.replacingOccurrences(of: " ", with: "")
        searchTimer?.invalidate()
        searchTimer = Timer.scheduledTimer(withTimeInterval: 0.3, repeats: false, block: { [weak self] (_) in
            guard let weakSelf = self else {return}
            weakSelf.searchIndicatorShowOrHide(isShow: true)
            weakSelf.pageNo = 1
            if weakSelf.comeFrom != .clubSearchVc, weakSelf.textFieldSearch.text == "" {
                weakSelf.getAllClub(isLoader: false)
            } else {
                weakSelf.getAllClub(isLoader: false,searchText:weakSelf.textFieldSearch.text)
            }
        })
    }
}

// MARK: - Collectionview Delegate and Datasources
extension AllClubVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayClubs?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubCellIdentifier, for: indexPath) as? ClubCVC else {return UICollectionViewCell()}
        cell.innerLogoImageWidthConstraint.constant = 60
        cell.innerLogoImageHeightConstraint.constant = 60
        cell.shieldWidthConstraint.constant = 87.5
        cell.shieldHeightConstraint.constant = 120.5
        cell.imageViewRedDotTopConstraint.constant = 5

        cell.object = arrayClubs?[indexPath.row]
        cell.btnPlusIcon.tag = indexPath.row
        let clubsObject = arrayClubs?[indexPath.row]
        if clubsObject?.dot == true {
            cell.imgViewRedDot.isHidden = false
        }else{
            cell.imgViewRedDot.isHidden = true
        }
        
        let clubObject1 = arrayClubs?[indexPath.row]
        if clubObject1?.isFollowing == false{
            cell.imgViewPlusIcon.isHidden = false
            cell.btnPlusIcon.isHidden = false
        }else{
            cell.imgViewPlusIcon.isHidden = true
            cell.btnPlusIcon.isHidden = true
        }
        
        cell.clouserFollowing = {[weak self] value in
            self?.arrayClubs?[value].isFollowing = true
            let indexPath = IndexPath(item: value, section: 0)
            self?.collectionViewClub.reloadItems(at: [indexPath])
            if value < 6{
                self?.clouserUpdateCollection?(value, true)
            }
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth/3, height: 138)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 20, left: 12, bottom: 20, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()
        vc.clubId = arrayClubs?[indexPath.row]._id
        vc.comeFrom = .clubHome
        
        arrayClubs?[indexPath.row].dot = false
        vc.selectedPreviousIndex = indexPath.item
        vc.clouserUpdateDot = {[weak self] value in
            let indexPath = IndexPath(item: value, section: 0)
            self?.collectionViewClub.reloadItems(at: [indexPath])
            
            if value < 6{
                self?.clouserUpdateDotCollection?(value,false)
            }
        }
        vc.clouserUpdateCollection = {[weak self] value,value1 in
        self?.arrayClubs?[value].isFollowing = value1
        let indexPath = IndexPath(item: value, section: 0)
        self?.collectionViewClub.reloadItems(at: [indexPath])
        
        if value < 6{
            self?.clouserUpdateCollection?(value, value1)
            
        }
        
    }
        
        self.pushVC(vc)
    }
}

// MARK: - Service Implementation
extension AllClubVc {
    func getAllClub(isLoader:Bool=true,searchText:String?=nil) {
        APIManager.shared.request(with: ClubEndPoint.allClub(pageNo: pageNo, search: searchText), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
           
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? ClubHomeDataModel {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayClubs = data.data?.clubs
                    } else {
                        data.data?.clubs?.forEach({ detail in
                            weakSelf.arrayClubs?.append(detail)
                        })
                    }
                    weakSelf.collectionViewClub.reloadData()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.collectionViewClub.es.stopPullToRefresh()
            weakSelf.collectionViewClub.es.stopLoadingMore()
            weakSelf.searchIndicatorShowOrHide(isShow: false)
            
        }, loader: isLoader)
        
    }
}
