//
//  SuccessStoreVC.swift
//  Grintafy
//
//  Created by admin on 29/05/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class SuccessStoreVC: UIViewController {

    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var successStoreCV: UICollectionView!
    @IBOutlet weak var btnbCK: UIButton!
    
    var successStoriesCellIdentifier = "SuccessStoriesCVCell"
    var pageNo:Int = 1
    var successListArr = [Feeds]()
    var pagination = false
    var countGame:Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let nav = self.navigationController {
            let interaction = CustomSwipeBackTransition(controller: nav)
            navDelegate.interactionController = interaction
            nav.delegate = navDelegate
        }
        registerCell()
        getSuccessStory(isLoader: true)
    }
    
    func registerCell(){
        successStoreCV.register(UINib(nibName: successStoriesCellIdentifier, bundle: nil), forCellWithReuseIdentifier: successStoriesCellIdentifier)
        successStoreCV.delegate = self
        successStoreCV.dataSource = self
        
        successStoreCV.es.addPullToRefresh { [weak self] in
            self?.countGame = 0
            self?.pageNo = 1
            self?.getSuccessStory()
        }
        lblHeaderTitle?.text = "Success Stories".localized
        if L102Language.isRTL {
            btnbCK?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }

    @IBAction func backClicked(_ sender: UIButton) {
        self.popVC()
    }
}

extension SuccessStoreVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return successListArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: successStoriesCellIdentifier, for: indexPath) as? SuccessStoriesCVCell else {return UICollectionViewCell()}
        if successListArr.count > 0 {
            cell.data = successListArr[indexPath.item]
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: (collectionView.frame.width/2)-70, height: 150)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 30, left: 30, bottom: 0, right: 30)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        

        let vc = StoryboardScene.Feed2.itemsViewController.instantiate()
        vc.isComingFromVC = IsComingFrom.clubVideoFeed
      //  vc.arrDataSource = dataSource
        vc.selectedIndex = indexPath.row
        vc.selectednewIndex = indexPath.row
        vc.comeFrom = .successPage
        vc.pageNo = 1//self.pageNo
      //  vc.userId = dataSource[indexPath.row]._id //self.comeFrom == .profileSection ? self.userId : self.clubId
        vc.profileScreen = true
        ez.topMostVC?.pushVC(vc)
        ez.runThisAfterDelay(seconds: 1) {
            vc.itemsPageVC?.controllers.forEach({ vc in
               // (vc as? NewDashboardTabVC)?.delegate = self
            })
            
        }
        
        
    }
}

extension SuccessStoreVC{
    func getSuccessStory(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getSuccessStory(pageNo: pageNo), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                self?.successStoreCV.es.stopPullToRefresh()
                guard let successData = responseValue as? SuccessStoryListModel, let list = successData.data?.successStory else {
                    if self?.pageNo ?? 0 > 1 {
                        self?.pageNo -= 1
                    }
                    return
                }
                print(list.count)
                self?.countGame = list.count +  (self?.countGame ?? 0)
                self?.pagination = false
              
                if self?.pageNo == 1{
                    self?.successListArr.removeAll()
                    self?.successListArr = list
                 
                }else{
                    if let listArr = self?.successListArr{
                        self?.successListArr = listArr + list
                    }
                }

                self?.successStoreCV.reloadData()
                
                if list.isEmpty{
                    self?.successStoreCV.switchRefreshFooter(to: .noMoreData)
                }else{
                    self?.successStoreCV.switchRefreshFooter(to: .normal)
                }
                
                if !list.isEmpty{
                    let footerRefreshView = Utility.GetRefreshFooterView()
                    if let cv = self?.successStoreCV{
                        self?.successStoreCV.configRefreshFooter(with: footerRefreshView, container: weakSelf) { [weak self] in
                            if self?.countGame == successData.data?.count{
                                self?.successStoreCV.es.stopPullToRefresh()
                                self?.successStoreCV.switchRefreshFooter(to: .noMoreData)
                                return
                            }
                            self?.pageNo += 1
                            self?.pagination = true
                            self?.getSuccessStory()
                        }
                    }
                }
                
                break
            case.failure(let str, _):
                self?.successStoreCV.es.stopPullToRefresh()
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
         //   weakSelf.postCV.es.stopPullToRefresh()
          //  weakSelf.postCV.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
}
