//  pressure_tik_tok
//
//  Created by CBL-MAC-PC16 on 01/07/22.
//


import UIKit
import PullUpController


class CoinPayDetailsVC : PullUpController {
    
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
      
    }
    
   
    
    override var pullUpControllerPreferredSize: CGSize {
        let bounds = UIScreen.main.bounds
        return CGSize(width: bounds.width, height: bounds.height/2)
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





