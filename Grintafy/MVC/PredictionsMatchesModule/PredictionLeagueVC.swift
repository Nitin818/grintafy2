//
//  PredictionLeagueVC.swift
//  Grintafy
//
//  Created by admin on 28/11/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PredictionLeagueVC: UIViewController {
    private var isUpdatingCenter = false
    
    @IBOutlet weak var viewBG: UIView!
    @IBOutlet weak var predictionLeagueCV: UICollectionView!
    @IBOutlet weak var predictionLeagueClubCV: UICollectionView!
    @IBOutlet weak var leagueClubPageControl: UIPageControl!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    
    @IBOutlet weak var lblPredictLeagueClubTitle: UILabel!
    @IBOutlet weak var lblPredictionLeagueTitle: UILabel!
    
    let favClubCellIdentifier = "FavClubPredictionCVCell"
    let preLeagueClubCellIdentifier = "PredictionLeagueClubCVCell"
    
    var teams = [Team1]()
    var leaguesArr = [PredictionLeagueData]()
    var selectedLeagueIndex = 0
    var selectedLeagueClubIndex = 0
    var selectedTeamId = ""
    var selectedStandingTeamId = 0
    var selectedTeamImage = ""
    var clouserUpdateLeagueIds :((String,String)->())?
    var openWith = ""
    var selectedLeagueId = ""
    var selectedLeagueClubId = ""
    var clouserBack:(()->())?
    var displayLink: CADisplayLink?
    private var centerUpdateQueued = false
    private var centeredIndexPath: IndexPath?
    private var lastUpdatedLeagueIndex: Int = -1
    private var didInitialCentering = false
    
   // var selectedLeagueClubIndex = 0

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        displayLink = CADisplayLink(target: self, selector: #selector(updateCenterLabel))
         displayLink?.add(to: .main, forMode: .common)
        
        NotificationCenter.default.addObserver(
              self,
              selector: #selector(centerCellDidChange(_:)),
              name: .centerCellChanged,
              object: nil
          )

        lblHeaderTitle?.font = UIFont(name: "CircularStd-Bold", size: 23)
        lblPredictionLeagueTitle?.font = UIFont(name: "CircularStd-Bold", size: 18)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {[self] in
            viewBG.backgroundColor = UIColor.black.withAlphaComponent(0.85)
        })
        
        let layout = CenterZoomFlowLayout()
        layout.itemSize = CGSize(width: 140, height: 140) // base size of side cards
        layout.minimumLineSpacing = 20
        predictionLeagueCV.collectionViewLayout = layout
        predictionLeagueCV.contentInsetAdjustmentBehavior = .never
        predictionLeagueCV.register(
            UINib(nibName: "FavClubPredictionCVCell", bundle: nil),
            forCellWithReuseIdentifier: favClubCellIdentifier
        )
        
//        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
//            favClubPageControl.numberOfPages = teams.count
//            favClubPageControl.currentPage = 0
//        }
        
        
        predictionLeagueCV.dataSource = self
        predictionLeagueCV.delegate = self
        
        predictionLeagueCV.decelerationRate = .fast
        predictionLeagueCV.showsHorizontalScrollIndicator = false
        predictionLeagueCV.clipsToBounds = false    // allow scaled cell to be visible
        let inset = (predictionLeagueCV.bounds.width - layout.itemSize.width) / 2
        predictionLeagueCV.contentInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        
            viewBG.addTapGesture { tap in
                if self.openWith != "first"{
                    self.dismiss(animated: true)
                }else{
                    self.clouserBack?()
                    self.dismiss(animated: false)
                }
            }
        
//        let bottomLayout = LiftCenterFlowLayout()
//        predictionLeagueClubCV.collectionViewLayout = bottomLayout
        
        
 
        
        
//        let bottomLayout = LiftCenterFlowLayout()
//        bottomLayout.itemSize = CGSize(width: 76, height: 76)      // tune to your cell size
//        bottomLayout.minimumLineSpacing = 16
//        bottomLayout.centerScale = 1.14
//        bottomLayout.sideScale = 0.96
//        bottomLayout.liftOffset = 18
//        
//        predictionLeagueClubCV.setCollectionViewLayout(bottomLayout, animated: false)
//        predictionLeagueClubCV.clipsToBounds = false
//        predictionLeagueClubCV.showsHorizontalScrollIndicator = false
        
        let layout1 = BottomCenterZoomFlowLayout()
        predictionLeagueClubCV.collectionViewLayout = layout1
        predictionLeagueClubCV.decelerationRate = .fast
        predictionLeagueClubCV.contentInsetAdjustmentBehavior = .never
        let inset1 = (predictionLeagueClubCV.bounds.width - 50) / 2
        predictionLeagueClubCV.contentInset = .init(top: 0, left: inset1, bottom: 0, right: inset1)

        // content inset so first/last can center
   
        
        predictionLeagueClubCV.register(
            UINib(nibName: preLeagueClubCellIdentifier, bundle: nil),
            forCellWithReuseIdentifier: preLeagueClubCellIdentifier
        )
        predictionLeagueClubCV.dataSource = self
        predictionLeagueClubCV.delegate = self
        
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            leagueClubPageControl.numberOfPages = leaguesArr[selectedLeagueIndex].teams?.count ?? 0//leaguesArr.count
            leagueClubPageControl.currentPage = 0
        }
        
        selectedLeagueId = leaguesArr[0].id ?? ""
        selectedLeagueClubId = self.leaguesArr[0].teams?[0].id ?? ""
        lblPredictionLeagueTitle.text = leaguesArr[0].name
        lblPredictLeagueClubTitle.text = leaguesArr[0].teams?.first?.name
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        UIView.performWithoutAnimation {
            predictionLeagueCV.collectionViewLayout.invalidateLayout()
            predictionLeagueCV.layoutIfNeeded()
        }
        DispatchQueue.main.async { [weak self] in
        //    self?.updateCenteredIndexIfNeeded()
        }
        
        guard !didInitialCentering else { return }
        didInitialCentering = true
        
        if L102Language.isRTL{
            predictionLeagueCV.semanticContentAttribute = .forceRightToLeft
        //    predictionLeagueCV.transform = CGAffineTransform(scaleX: -1, y: 1)
            
            predictionLeagueClubCV.semanticContentAttribute = .forceRightToLeft
            leagueClubPageControl.semanticContentAttribute = .forceRightToLeft
          //  predictionLeagueClubCV.transform = CGAffineTransform(scaleX: -1, y: 1)
         //   leagueClubPageControl.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        

        centerInitialItem()
        
    }
    
    func centerInitialItem() {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            
            let indexPath = IndexPath(item: 0, section: 0)
            self.predictionLeagueClubCV.scrollToItem(
                at: indexPath,
                at: .centeredHorizontally,
                animated: false
            )
        }
        
        let indexPath = IndexPath(item: 0, section: 0)

//        predictionLeagueClubCV.scrollToItem(
//            at: indexPath,
//            at: .centeredHorizontally,
//            animated: false
//        )
        
        predictionLeagueCV.scrollToItem(
            at: indexPath,
            at: .centeredHorizontally,
            animated: false
        )

        // Update dim / center state
        updateCenteredIndexIfNeeded()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        displayLink?.invalidate()
        displayLink = nil
    }
    
    @objc func updateCenterLabel() {
        guard let layout = predictionLeagueClubCV.collectionViewLayout as? BottomCenterZoomFlowLayout,
              let centerIndex = layout.currentCenteredIndexPath else { return }

        for cell in predictionLeagueClubCV.visibleCells {
            if let indexPath = predictionLeagueClubCV.indexPath(for: cell),
               let myCell = cell as? PredictionLeagueClubCVCell {

                let shouldShow = indexPath == centerIndex
                if myCell.leagueClubTitleLbl.isHidden != !shouldShow {
                    myCell.leagueClubTitleLbl.isHidden = !shouldShow
                }
            }
        }
    }
    
    func currentCenterIndexPath() -> IndexPath? {
        if let cv = predictionLeagueClubCV {
            
            // Real center point of collectionView
            let centerPoint = CGPoint(
                x: cv.bounds.midX + cv.contentOffset.x,
                y: cv.bounds.midY + cv.contentOffset.y
            )
            
            return cv.indexPathForItem(at: centerPoint)
        }
        return nil
    }
    
    
    func updateCenteredIndexIfNeeded() {
        guard let index = currentCenterIndexPath() else { return }

        centeredIndexPath = index

        refreshDimState()
    }
    

    
    func refreshDimState() {
        guard let cv = predictionLeagueClubCV else { return }

        for cell in cv.visibleCells {
            cell.contentView.alpha = 0.3  // dim all
        }

        if let centerIP = centeredIndexPath,
           let centerCell = cv.cellForItem(at: centerIP) {
            centerCell.contentView.alpha = 1.0 // highlight center item
        }
    }
    


    @IBAction func chooseClicked(_ sender: UIButton) {
        viewBG.backgroundColor = UIColor.clear
        
        clouserUpdateLeagueIds?(selectedLeagueId, selectedLeagueClubId)
        
        self.dismiss(animated: true)
    }
    
    @objc func centerCellDidChange(_ notification: Notification) {
//        guard let centerIndexPath = notification.object as? IndexPath else { return }
//
//           for cell in predictionLeagueClubCV.visibleCells {
//               guard let myCell = cell as? PredictionLeagueClubCVCell,
//                     let indexPath = predictionLeagueClubCV.indexPath(for: cell) else { continue }
//               myCell.leagueClubTitleLbl.isHidden = indexPath != centerIndexPath
//           }
    }
    
}

extension PredictionLeagueVC: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        if collectionView == predictionLeagueCV{
           return leaguesArr.count
        }
        return leaguesArr[selectedLeagueIndex].teams?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == predictionLeagueCV{
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: favClubCellIdentifier,
                for: indexPath
            ) as? FavClubPredictionCVCell else {
                fatalError("Could not dequeue FavClubPredictionCVCell")
            }
            cell.leagues = leaguesArr[indexPath.item]
            // cell.selectionStyle = .none
            
            if L102Language.isRTL{
            //    cell.contentView.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
            
            return cell
        }
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: preLeagueClubCellIdentifier,
            for: indexPath
        ) as? PredictionLeagueClubCVCell else {
            fatalError("Could not dequeue FavClubPredictionCVCell")
        }

        cell.teams = leaguesArr[selectedLeagueIndex].teams?[indexPath.item]
        
        if selectedLeagueClubIndex == indexPath.item{
            cell.contentView.alpha = 1
        }else{
            cell.contentView.alpha = 0.3
        }
        
        if L102Language.isRTL{
          //  cell.contentView.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // center tapped item
       /* if collectionView == predictionLeagueCV{
            collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
            selectedLeagueClubIndex = indexPath.item
            predictionLeagueClubCV.reloadData()
            self.predictionLeagueClubCV.scrollToItem(
                  at: IndexPath(item: 0, section: 0),
                  at: .right,
                  animated: true
              )
        }else{
            collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
            predictionLeagueClubCV.reloadData()
        }*/
        
        if collectionView == predictionLeagueClubCV{
            predictionLeagueClubCV.scrollToCenter(at: indexPath) { [weak self] in
               // self?.updateCenteredIndexIfNeeded()
                self?.selectedLeagueClubIndex = indexPath.item
                self?.selectedLeagueClubId = self?.leaguesArr[^self?.selectedLeagueIndex].teams?[indexPath.item].id ?? ""
                self?.leagueClubPageControl.currentPage =  indexPath.item
                UIView.performWithoutAnimation {
                    self?.predictionLeagueClubCV.reloadData()
                    self?.predictionLeagueClubCV.layoutIfNeeded()
                }
             }
            lblPredictLeagueClubTitle.text =  leaguesArr[selectedLeagueIndex].teams?[indexPath.item].name
            
        }else{
          /*  collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
            leagueClubPageControl.currentPage = indexPath.item
            selectedLeagueIndex = indexPath.item
            selectedLeagueClubIndex = 0
            selectedLeagueId = leaguesArr[indexPath.item].id ?? ""
                self.predictionLeagueClubCV.scrollToItem(
                      at: IndexPath(item: 0, section: 0),
                      at: .right,
                      animated: true
                  )
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [self] in
                predictionLeagueClubCV.reloadData()
            }
            
            lblPredictLeagueClubTitle.text =  leaguesArr[selectedLeagueIndex].teams?[0].name*/
          //  self.updateCenteredIndexIfNeeded()
            
            updateForLeagueIndex(indexPath.item)
            
            // Optionally scroll to center the selected item
            predictionLeagueCV.scrollToItem(
                at: indexPath,
                at: .centeredHorizontally,
                animated: true
            )
            
        }
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView == predictionLeagueClubCV {
            updateLeagueClubCurrentPage()
        }else{
            //  updateCurrentPage()
            let centerX = scrollView.bounds.width / 2 + scrollView.contentOffset.x
            if let idx = leagueIndexForCenterX(centerX) {
                updateForLeagueIndex(idx)
            }
        }
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        
        if !decelerate {
            if scrollView != predictionLeagueClubCV {
                // updateCurrentPage()
                let centerX = scrollView.bounds.width / 2 + scrollView.contentOffset.x
                if let idx = leagueIndexForCenterX(centerX) {
                    updateForLeagueIndex(idx)
                }
            }else{
                updateLeagueClubCurrentPage()
            }
            
        }
    }
    
    func scrollViewWillEndDragging(_ scrollView: UIScrollView,
                                   withVelocity velocity: CGPoint,
                                   targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        if scrollView == predictionLeagueCV {
            let targetX = targetContentOffset.pointee.x + scrollView.bounds.width / 2
            if let idx = leagueIndexForCenterX(targetX) {
                updateForLeagueIndex(idx)
            }
        }
    }
    
    

  /*  private func updateCurrentPage() {
        let center = predictionLeagueCV.bounds.size.width / 2 + predictionLeagueCV.contentOffset.x
        if let indexPath = predictionLeagueCV.indexPathForItem(at: CGPoint(x: center,
                                                                       y: predictionLeagueCV.bounds.midY)) {
            if leaguesArr.count > 0 {
                leagueClubPageControl.currentPage = indexPath.item
                selectedLeagueIndex = indexPath.item
                selectedLeagueClubIndex = 0
                selectedLeagueId = leaguesArr[indexPath.item].id ?? ""
                //  DispatchQueue.main.asyncAfter(wallDeadline: .now()) {
                //  self.predictionLeagueClubCV.reloadData()
                self.predictionLeagueClubCV.scrollToItem(
                    at: IndexPath(item: 0, section: 0),
                    at: .right,
                    animated: true
                )
                // }
                
                DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
                    predictionLeagueClubCV.reloadData()
                }
                
                self.lblPredictLeagueClubTitle.text =  self.leaguesArr[self.selectedLeagueIndex].teams?[0].name
            }
        }
    }*/
    
    private func updateForLeagueIndex(_ index: Int) {
        guard index >= 0, index < leaguesArr.count else { return }
        if lastUpdatedLeagueIndex == index { return }      // no-op if same
        lastUpdatedLeagueIndex = index

        selectedLeagueIndex = index
        selectedLeagueClubIndex = 0
        selectedLeagueId = leaguesArr[index].id ?? ""
        lblPredictionLeagueTitle.text = leaguesArr[index].name
      //  leagueClubPageControl.currentPage = index
        lblPredictLeagueClubTitle.text = leaguesArr[index].teams?.first?.name
        leagueClubPageControl.numberOfPages = leaguesArr[index].teams?.count ?? 0
        leagueClubPageControl.currentPage = 0

        // Reload bottom collection and then scroll to item 0 safely
        predictionLeagueClubCV.reloadData()
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let count = self.predictionLeagueClubCV.numberOfItems(inSection: 0)
            if count > 0 {
                self.predictionLeagueClubCV.scrollToItem(
                    at: IndexPath(item: 0, section: 0),
                    at: .centeredHorizontally,
                    animated: false
                )
            }
        }
    }

    // Helper — find index at a given center x (safer fallback than indexPathForItem)
    private func leagueIndexForCenterX(_ centerX: CGFloat) -> Int? {
        // Try simple indexPathForItem first (fast)
        let point = CGPoint(x: centerX, y: predictionLeagueCV.bounds.midY)
        if let ip = predictionLeagueCV.indexPathForItem(at: point) {
            return ip.item
        }

        // Fallback: ask layout attributes for visible rect near that target
        let targetRect = CGRect(x: centerX - predictionLeagueCV.bounds.width/2,
                                y: 0,
                                width: predictionLeagueCV.bounds.width,
                                height: predictionLeagueCV.bounds.height)
        guard let attrs = predictionLeagueCV.collectionViewLayout.layoutAttributesForElements(in: targetRect),
              attrs.count > 0 else { return nil }

        // Pick attribute whose center is nearest to centerX
        var nearest: UICollectionViewLayoutAttributes? = nil
        var minDelta = CGFloat.greatestFiniteMagnitude
        for a in attrs {
            let delta = abs(a.center.x - centerX)
            if delta < minDelta {
                minDelta = delta
                nearest = a
            }
        }
        return nearest?.indexPath.item
    }
    
    
    private func updateLeagueClubCurrentPage() {
        let center = predictionLeagueClubCV.bounds.size.width / 2 + predictionLeagueClubCV.contentOffset.x
        if let indexPath = predictionLeagueClubCV.indexPathForItem(at: CGPoint(x: center,
                                                                       y: predictionLeagueClubCV.bounds.midY)) {
            
            lblPredictLeagueClubTitle.text =  leaguesArr[selectedLeagueIndex].teams?[indexPath.item].name
            selectedLeagueClubIndex = indexPath.item
            selectedLeagueClubId = leaguesArr[selectedLeagueIndex].teams?[indexPath.item].id ?? ""
            
            leagueClubPageControl.currentPage =  indexPath.item

            DispatchQueue.main.asyncAfter(deadline: .now() ) {
                self.predictionLeagueClubCV.reloadData()
            }
            
        }
    }
}

extension UICollectionView {
    func scrollToCenter(at indexPath: IndexPath, completion: @escaping () -> Void) {
        self.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)

        // Animation duration depends on distance; use next runloop + small delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            completion()
        }
    }
}
