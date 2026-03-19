//
//  GrintaCardHeaderView.swift
//  Grintafy
//
//  Created by Apple on 06/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class GrintaCardHeaderView: UITableViewHeaderFooterView {

    @IBOutlet weak var collectionView: UICollectionView?
    
    var expectedCellHeight: CGFloat = 0
    var fetchingData:(()->())?
    var hasAppearedOnce = false
    var items: [Any]?
    var gameId: String?
    var gameData: GameDetailModel?
    var isFromLive = false
    var liveDelegate:LivePlayerCardDelegate?
    var tryout:Bool = false
    var isLoading = false
    
    var joindedPlayers: [JoinedPosition]? {
        didSet {
            
            if L102Language.isRTL{
                    items = joindedPlayers?.reversed()
            }else{
                items = joindedPlayers
            }
//            items = joindedPlayers
            expectedCellHeight = 500
            configureCollectionView()
        }
    }
    
    
    var joindedNewPlayers: [PeopleData]? {
        didSet {
            
            if L102Language.isRTL{
                    items = joindedNewPlayers?.reversed()
            }else{
                items = joindedNewPlayers
            }
//            items = joindedPlayers
            expectedCellHeight = 500
            configureCollectionView()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.hasAppearedOnce = true

            }
            
        }
    }
    
    
    var teamMembers: [TeamMember]? {
        didSet {
            expectedCellHeight = 400
            
            if L102Language.isRTL{
                items = teamMembers?.reversed()
            }
            else{
                items = teamMembers
            }
            configureCollectionView()
        }
    }
    
    private func configureCollectionView() {
        
        viewConfigrations()
        collectionView?.delegate = self
        collectionView?.dataSource = self
        collectionView?.reloadData()
        collectionView?.backgroundColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 0)
        collectionView?.showsHorizontalScrollIndicator = false
        
//        collectionView?.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
        
//        if L102Language.isRTL{
//            ez.runThisAfterDelay(seconds: 0.1) {
//                let offse3tX5: CGFloat = (/self.collectionView?.contentSize.width - /self.collectionView?.frame.size.width)
//                //offsetX3 = offsetX3 < 0 ? abs(offsetX3) : offsetX3
//                self.collectionView?.setContentOffset(CGPoint.init(x: offse3tX5 + (self.bounds.size.width - 220)/2, y: 0), animated: true)
//            }
//        }else{
            ez.runThisAfterDelay(seconds: 0.1) {[self] in
//                self.collectionView?.contentOffset = CGPoint(x: -(self.bounds.size.width - 220)/2, y: 0.0)
                
                self.collectionView?.contentOffset = CGPoint(x: -(self.bounds.size.width - 300)/2, y: 0)

                self.updateCellsLayout()
                
                let inset = (bounds.size.width - 256)/2   // 230 is Cell width
                collectionView?.contentInset = UIEdgeInsets.init(top: 50, left: inset, bottom: 0, right: inset)
            }
//        }
        
    }
    
    private func viewConfigrations() {
        
        let nib = UINib(nibName: CellIdentifiers.playerCardCell.rawValue, bundle: nil)
        let inset = (bounds.size.width - 256)/2   // 230 is Cell width
        collectionView?.contentInset = UIEdgeInsets.init(top: 50, left: inset, bottom: 0, right: inset)
        collectionView?.register(nib, forCellWithReuseIdentifier: CellIdentifiers.playerCardCell.rawValue)
        
    }
    
    func updateCellsLayout()  {
        
        let centerX = ^collectionView?.contentOffset.x + (^collectionView?.frame.size.width)/2
        
        for cell in collectionView?.visibleCells ?? [] {
            
            var offsetX = centerX - cell.center.x
            if offsetX < 0 {
                offsetX *= -1
            }
            cell.transform = CGAffineTransform.identity
            let offsetPercentage = offsetX / (bounds.width * 2.7)
            let scaleX = 1-offsetPercentage
            cell.transform = CGAffineTransform(scaleX: scaleX, y: scaleX)
            
        }
    }
    
}

extension GrintaCardHeaderView: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ^items?.count
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: 256, height: expectedCellHeight)
    }
    
}

extension GrintaCardHeaderView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CellIdentifiers.playerCardCell.rawValue, for: indexPath) as? PlayerCardCell else { fatalError() }
        
        cell.indexPath = indexPath
        cell.gameId = gameId
        cell.gameData =  gameData
        cell.item = items?[indexPath.row]
        cell.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        cell.liveDelegate = self.liveDelegate
        cell.isFromLive = self.isFromLive
        cell.stackViewStats?.isHidden = self.tryout
        
        //cell.contentView.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1.0, y: 1.0) : CGAffineTransform(scaleX: 1.0, y: 1.0)
        
        return cell
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        updateCellsLayout()
        appDel?.easyTip?.dismiss()
        
        let offsetX = scrollView.contentOffset.x
        let contentWidth = scrollView.contentSize.width
        let width = scrollView.frame.size.width
        
        // Avoid premature call
        guard hasAppearedOnce else { return }
        
        // Avoid triggering pagination when content is too small
        guard contentWidth > width else { return }

        if !isLoading && offsetX > contentWidth - width * 1.5 {
            isLoading = true
            print("Reached near end. Load more data...")
            loadMoreData()
        }
    }
    
    func loadMoreData() {
        // Simulate API or do your real fetch here
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
            // After data is loaded and appended:
            fetchingData?()
            UIView.performWithoutAnimation {
                //collectionView?.reloadData()
                collectionView?.layoutIfNeeded()
            }
            isLoading = false
        }
    }
    
  /*  func appendNewPlayers(_ newPlayers: [PeopleData]) {
        guard let collectionView = self.collectionView else { return }

        let oldCount = items?.count ?? 0
        items?.append(contentsOf: newPlayers)

        let newCount = items?.count ?? 0
        let newIndexPaths = (oldCount..<newCount).map {
            IndexPath(item: $0, section: 0)
        }

        collectionView.performBatchUpdates {
            collectionView.insertItems(at: newIndexPaths)
        }
    }*/
    
    func appendNewPlayers(_ newPlayers: [PeopleData]) {
        guard let collectionView = self.collectionView else { return }

        if self.items == nil {
            self.items = []
        }

        let oldCount = self.items!.count
        self.items!.append(contentsOf: newPlayers)

        let newIndexPaths = (oldCount..<self.items!.count).map {
            IndexPath(item: $0, section: 0)
        }

        collectionView.performBatchUpdates {
            collectionView.insertItems(at: newIndexPaths)
        }
    }
}

