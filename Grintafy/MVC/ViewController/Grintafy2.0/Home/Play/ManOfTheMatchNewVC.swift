//
//  ManOfTheMatchNewVC.swift
//  Grintafy
//
//  Created by admin on 30/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import AVKit
import EZSwiftExtensions

class ManOfTheMatchNewVC: UIViewController {

    @IBOutlet weak var manOfTheMatchCV: UICollectionView!
    @IBOutlet weak var pageControl: UIPageControl!
    
    var collectionDataSource : CollectionViewDataSource?
    var manOfTheMatchResult = [GameDetailData]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        // Do any additional setup after loading the view.
        configureCollectionView()
    }
    
    
    
    //MARK:  configureCollectionView()
    func configureCollectionView () {
        pageControl.numberOfPages = manOfTheMatchResult.count
        var cellWidthSet = 336
        if manOfTheMatchResult.count == 1{
            cellWidthSet = Int(UIScreen.main.bounds.width - 30)
        }
        manOfTheMatchCV.registerNibCollectionCell(nibName: CellIdentifiers.ManOfTheMatchCVCell.rawValue)
        collectionDataSource = CollectionViewDataSourceDiscover(items: manOfTheMatchResult, collectionView: manOfTheMatchCV, cellIdentifier: CellIdentifiers.ManOfTheMatchCVCell.rawValue, headerIdentifier: "", cellHeight: 398, cellWidth: CGFloat(cellWidthSet), configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? ManOfTheMatchCVCell else { return }
            
            self?.manOfTheMatchCV.bringSubviewToFront(cell)
            
            let games = self?.manOfTheMatchResult[indexPath!.item]
            cell.item = games
            
            cell.clouserVote = { valueId in
//                let vc = R.storyboard.play.gameDetailPlayerViewController()!
//                vc.controllerTypee = "NewSearchResultsVC"
//                vc.gameId = valueId
                ez.topMostVC?.dismissVC(completion: {
                   // let vc = R.storyboard.play.gameDetailPlayerViewController()!
                    let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                    vc.controllerTypee = "NewSearchResultsVC"
                    vc.voteScreenRedirection = true
                    vc.gameId = valueId
                    ez.topMostVC?.pushVC(vc)
                })
            }
            
//            if self?.manOfTheMatchResult.count == 1{
//                self?.collectionDataSource?.cellWidth = UIScreen.main.bounds.width - 30
//            }
            
            
        }, aRowSelectedListener: { [self] (indexPath, item) in
                
                let games = manOfTheMatchResult[indexPath.row]
               // let vc = R.storyboard.play.gameDetailPlayerViewController()!
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                vc.controllerTypee = "NewSearchResultsVC"
                vc.voteScreenRedirection = true
                vc.gameId = games._id
                self.pushVC(vc)
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
            if let cell1 = self?.manOfTheMatchCV.cellForItem(at: indexPath) {
                self?.manOfTheMatchCV.bringSubviewToFront(cell1)
            }
            }, scrollViewDelegate: {  (scrollView) in
                
                let pageWidth: CGFloat = scrollView.frame.width
                if pageWidth > 0 {
                    self.pageControl?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
                }
                
        })
        
       // collectionDataSource?.cellWidth = UIScreen.main.bounds.width - 30
        
        
        self.manOfTheMatchCV.dataSource = collectionDataSource
        self.manOfTheMatchCV.delegate   = collectionDataSource
    }
    
    
    
    
    @IBAction func btnCloseClick(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
}
