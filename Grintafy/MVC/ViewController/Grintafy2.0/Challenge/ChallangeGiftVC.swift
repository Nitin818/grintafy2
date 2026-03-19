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
 
    @IBOutlet weak var labelCoins: LabelRadioTitle!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var buttonSend: UIButton!
    @IBOutlet weak var labelSendGift: UILabel!
    @IBOutlet weak var btnSendBottomConstraint: NSLayoutConstraint!
    
    // MARK:- Variable
    var isChallenger:Bool?
    var feed: Feeds?
    var arrayGift: [CoinsModel]?
    var selectedGiftObject: CoinsModel?
    var playerId: String?
    private var collectionDataSource:CollectionViewDataSource?
    var isRemoved: (() -> Void)?
    var initialPointOffset: CGFloat {
        return pullUpControllerPreferredSize.height
    }
    var updateVote: ((CoinsModel?)->Void)?
    var updateCoins:((String)-> Void)?
    var openFromFeeds = false
 
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        localizationSetup()
        configureSpendCollectionView()
        getGiftsDetail()
    }
    
    override var pullUpControllerPreferredSize: CGSize {
        let bounds = UIScreen.main.bounds
        return CGSize(width: bounds.width, height: bounds.height * 0.7)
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

// MARK: - Action
extension ChallangeGiftVC {
    @IBAction func actionSend(_ sender: UIButton) {
        let coinsValue = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")".toInt() ?? 0
        if coinsValue <= 0 {
            Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: self)
            return
        }
        let coinSelectedValue = "\((selectedGiftObject?.coinsValue as? CVarArg ?? "0"))".toInt() ?? 0
        if coinsValue < coinSelectedValue {
            Alerts.shared.showAlert(alert: Alert.alert.getLocalised(), message: "challengeDetail.insufficientBalance".localized, buttonTitles: ["buttonTitle.ok".localized], viewController: self)
            return
        }
        
        sendGift()
    }
    
    @IBAction func actionCoinStore(_ sender: UIButton) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        let vc = StoryboardScene.Coins.CoinDetailVc.instantiate()
        vc.paymentCallBack = { [weak self] in
            self?.labelCoins.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")"
            let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
            let numberValue = formatPoints(num: coinsValue ?? 0)
          //  let coinsValue1 = coinsValue?.roundedWithAbbreviations
           // self?.labelCoins.text = numberValue
        }
        self.pushVC(vc)
    }
}

// MARK: - Custom Methods
extension ChallangeGiftVC {
    func localizationSetup() {
        labelSendGift.text = "challenge.sendGift".localized
        buttonSend.setTitle("challenge.send".localized, for: .normal)
        handleSubmitButton(isEnable: false)
        
        let coinsValue = Int("\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")")
        let numberValue = formatPoints(num: coinsValue ?? 0)
   //     let coinsValue1 = coinsValue?.roundedWithAbbreviations
     //   labelCoins.text = numberValue
        
        let sepearteValue = coinsValue?.delimiter
        self.labelCoins?.text = "\(sepearteValue ?? "0")" //numberValue
        
        //labelCoins.text = "\(UserSingleton.shared.loggedInUser?.data?.coins as? CVarArg ?? "0")"
        
        if openFromFeeds == true {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.btnSendBottomConstraint?.constant = 20
            }
        }
    }
    
    func handleSubmitButton(isEnable:Bool) {
        buttonSend.backgroundColor = isEnable ? UIColor.colorLightGreen : UIColor.appColorB3B3B3
        buttonSend.isEnabled = isEnable
        
    }
    
    //MARK: -  configureCollectionView()
    func configureSpendCollectionView() {
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        collectionView.registerNibCollectionCell(nibName: BuyCoinsCVC.reuseIdentifier)
        collectionDataSource = CollectionViewDataSource.init(items: arrayGift ,
                                                             collectionView: collectionView,
                                                             cellIdentifier:"BuyCoinsCVC",
                                                             headerIdentifier: nil,
                                                             cellHeight: 130,
                                                             cellWidth: collectionView.frame.size.width/3.6, configureCellBlock: { [weak self] (cell, item, indexPath) in
            guard let _ = self else {return}
            guard let cell = cell as? BuyCoinsCVC else { return }
            cell.vwBuy.isHidden = true
            cell.vwVideo.isHidden = true
            cell.viewBackground.backgroundColor = UIColor.appColor1A1A1A
            cell.comeFromRedeem = false
            cell.objectGift = item as? CoinsModel
            cell.btnGiftCoinn.isHidden = false
            cell.btnGiftCoinn.tag = indexPath?.item ?? 0
            cell.buyGiftCoins = { [weak self] value in
                guard let weakSelf = self else {return}
                if let object = item as? CoinsModel {
                    
                    for i in 0..<(weakSelf.arrayGift?.count ?? 0) {
                        if let restobject = weakSelf.arrayGift?[i] {
                            if value == i {
                                restobject.selectGift = object.selectGift == 1 ? 0 : 1
                                weakSelf.handleSubmitButton(isEnable: restobject.selectGift == 1)
                                weakSelf.selectedGiftObject = restobject.selectGift == 1 ? object : nil
                            } else {
                                restobject.selectGift = 0
                            }
                            weakSelf.arrayGift?[i] = restobject
                        }
                    }
                   
                    weakSelf.collectionDataSource?.items = weakSelf.arrayGift
                    weakSelf.collectionView.reloadData()
                    
                }
            }
            
        }, aRowSelectedListener: { [weak self] (indexPath, item)  in
            guard let weakSelf = self else {return}
            if let object = item as? CoinsModel {
                
                for i in 0..<(weakSelf.arrayGift?.count ?? 0) {
                    if let restobject = weakSelf.arrayGift?[i] {
                        if indexPath.row == i {
                            restobject.selectGift = object.selectGift == 1 ? 0 : 1
                            weakSelf.handleSubmitButton(isEnable: restobject.selectGift == 1)
                            weakSelf.selectedGiftObject = restobject.selectGift == 1 ? object : nil
                        } else {
                            restobject.selectGift = 0
                        }
                        weakSelf.arrayGift?[i] = restobject
                    }
                }
               
                weakSelf.collectionDataSource?.items = weakSelf.arrayGift
                weakSelf.collectionView.reloadData()
                
            }
            
        }, willDisplayCell: { [weak self] (indexPath) in
            guard let _ = self else {return}
            
        })
        
        self.collectionView.dataSource = collectionDataSource
        self.collectionView.delegate   = collectionDataSource
    }
}

// MARK: - Service Implementation
extension ChallangeGiftVC {
    func getGiftsDetail(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.getGiftsDetails, completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsDataModel {
                    weakSelf.arrayGift = data.data
                    weakSelf.collectionDataSource?.items = weakSelf.arrayGift
                    
                    weakSelf.collectionView.reloadData()
                }
                
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
          
            
        }, loader: isLoader)
    }
    
    func sendGift(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.sendGifts(giftType: selectedGiftObject?.type, playerId: playerId,feedId: feed?._id ?? "",challengerVote: isChallenger), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? CoinsHistoryDataModel {
                    //weakSelf.labelCoins.text = "\(data.data?.userCoins as? CVarArg ?? "0")"
                    if "\(data.data?.userCoins as? CVarArg ?? "0")".contains("-"){
                        weakSelf.labelCoins.text  = "0"
                        weakSelf.updateCoins?("0")
                    }else{
                        let coinsValue = Int("\(data.data?.userCoins as? CVarArg ?? "0")")
                        let numberValue = formatPoints(num: coinsValue ?? 0)
                        //     let coinsValue1 = coinsValue?.roundedWithAbbreviations
                        
                        let sepearteValue = coinsValue?.delimiter
                        weakSelf.labelCoins?.text = "\(sepearteValue ?? "0")" //numberValue
                        weakSelf.updateCoins?("\(sepearteValue ?? "0")")
                        
                       // weakSelf.labelCoins.text  = "\(data.data?.userCoins as? CVarArg ?? "0")"//numberValue
//                        weakSelf.updateCoins?("\(data.data?.userCoins as? CVarArg ?? "0")")
                    }
                    if let user = UserSingleton.shared.loggedInUser {
                        user.data?.coins = data.data?.userCoins
                    //    UserSingleton.shared.loggedInUser = user
                        weakSelf.removePullUpController(weakSelf, animated: true)
                        weakSelf.updateVote?(weakSelf.selectedGiftObject)
                    }
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
          
            
        }, loader: isLoader)
    }
}
