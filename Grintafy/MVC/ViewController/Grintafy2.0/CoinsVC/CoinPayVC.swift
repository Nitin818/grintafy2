//  pressure_tik_tok
//
//  Created by CBL-MAC-PC16 on 01/07/22.
//


import UIKit
import PullUpController


class CoinPayVC : PullUpController {
    
    // MARK:- IBOutlet
    @IBOutlet private weak var visualEffectView: UIVisualEffectView!
    @IBOutlet private weak var searchSeparatorView: UIView! {
        didSet {
            searchSeparatorView.layer.cornerRadius = searchSeparatorView.frame.height/2
        }
    }
    @IBOutlet weak var tableView: UITableView! {
        didSet {
            tableView.register(UINib(nibName: "SelectPaymentMethodTVC", bundle: nil), forCellReuseIdentifier: "SelectPaymentMethodTVC")
        }
    }
    
   
    // MARK:- Variable
    var tableDataSource : TableViewDataSource?
    var isRemoved: (() -> Void)?
    var initialPointOffset: CGFloat {
        return pullUpControllerPreferredSize.height
    }
   
    // MARK:- Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableVieDataSource()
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
extension CoinPayVC {
    
    //MARK:- Table View Configure Function
    func configureTableVieDataSource() {
       
        tableDataSource = TableViewDataSource.init(items: DummyModel.getArray(), tableView: tableView, cellIdentifier: "SelectPaymentMethodTVC", configureCellBlock: { (cell, item, indexpath) in
            let cell =  (cell as? SelectPaymentMethodTVC)
          //(cell as? SpendCoinTVC)?.voter = item as? Voter
            
            }, aRowSelectedListener: {[weak self] (indexPath, cell) in
               
                
            }, willDisplayCell: { (indexPath,cell,item) in
                
            }, viewforHeaderInSection: { (int) -> UIView? in
                return nil
        })
        
        tableView?.delegate   = tableDataSource
        tableView?.dataSource = tableDataSource
    }

  
    
}


