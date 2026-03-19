//  pressure_tik_tok
//
//  Created by CBL-MAC-PC16 on 01/07/22.
//


import UIKit
import PullUpController


class ChallangeGiftVC : PullUpController {
    
    // MARK:- IBOutlet
    @IBOutlet private weak var visualEffectView: UIVisualEffectView!
    @IBOutlet private weak var searchSeparatorView: UIView! {
        didSet {
            searchSeparatorView.layer.cornerRadius = searchSeparatorView.frame.height/2
        }
    }
 
    @IBOutlet weak var collectionView: UICollectionView!
  
   
    // MARK:- Variable
    private var collectionDataSource:CollectionViewDataSource?
    var isRemoved: (() -> Void)?
    var initialPointOffset: CGFloat {
        return pullUpControllerPreferredSize.height
    }
   
    // MARK:- Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureSpendCollectionView()
    }
    
    override var pullUpControllerPreferredSize: CGSize {
        let bounds = UIScreen.main.bounds
        return CGSize(width: bounds.width, height: bounds.height - 120)
    }
    
    override var pullUpControllerMiddleStickyPoints: [CGFloat] {
        let bounds = UIScreen.main.bounds
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isRemoved?()
        }
        return [bounds.height * 0.1 - 100 ] //* 0.1]
    }
    
    override var pullUpControllerBounceOffset: CGFloat {
        return 0
    }
    
    override func pullUpControllerAnimate(action: PullUpController.Action,
                                          withDuration duration: TimeInterval,
                                          animations: @escaping () -> Void,
                                          completion: ((Bool) -> Void)?) {
        switch action {
        case .move:
            UIView.animate(withDuration: 0.3,
                           delay: 0,
                           usingSpringWithDamping: 0.7,
                           initialSpringVelocity: 0,
                           options: .curveEaseInOut,
                           animations: animations,
                           completion: completion)
        default:
            UIView.animate(withDuration: 0.3,
                           animations: animations,
                           completion: completion)
        }
        if (completion != nil && action == .move){
            
        }
    }
}



// MARK: - Custom Methods
extension ChallangeGiftVC {
    //MARK: -  configureCollectionView()
    func configureSpendCollectionView() {
        collectionView.registerNibCollectionCell(nibName: BuyCoinsCVC.reuseIdentifier)
        collectionDataSource = CollectionViewDataSource.init(items: DummyModel.getArray() ,
                                                             collectionView: collectionView,
                                                             cellIdentifier:"BuyCoinsCVC",
                                                             headerIdentifier: nil,
                                                             cellHeight: 150,
                                                             cellWidth: collectionView.frame.size.width/3, configureCellBlock: { [weak self] (cell, item, indexPath) in
            
            guard let cell = cell as? BuyCoinsCVC else { return }
            cell.vwBuy.isHidden = true
            cell.vwVideo.isHidden = true
            }, aRowSelectedListener: { (indexPath, item) in
               
                
        }, willDisplayCell: { [weak self] (indexPath) in
            
          
        })
        
        self.collectionView.dataSource = collectionDataSource
        self.collectionView.delegate   = collectionDataSource
    }
}

