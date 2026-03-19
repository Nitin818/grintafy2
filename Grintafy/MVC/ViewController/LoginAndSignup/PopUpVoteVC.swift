
//
//  PopUpVoteVC.swift
//  Grintafy
//
//  Created by Apple on 31/07/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol PopUpVoteVCDelegate {
    func didCloseVoteVC()
}

class PopUpVoteVC: SuccessConfirmationPopUpVC {
    
    @IBOutlet weak var collectionView: UICollectionView?
    @IBOutlet weak var pageControl: UIPageControl?
    @IBOutlet weak var viewContainer: UIView!
    @IBOutlet weak var btnVoteNow: UIButton!
    @IBOutlet weak var btnSkip: UIButton!

    var customDataSource: CollectionViewDataSource? {
        didSet {
            collectionView?.dataSource = customDataSource
            collectionView?.delegate = customDataSource
        }
    }
    var popViewWithGameData:((_ gameData: GameForVoters) -> ())?
    var games: [GameForVoters]!
    var currentIndex: Int = 0
    var delegate:PopUpVoteVCDelegate?
    
    
    override func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        imageViewCheckBox?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "checkbox_dark") : #imageLiteral(resourceName: "ic_check_booking")

        
        themeService.rx
            .bind({ $0.popUpBackgroundColor }, to: (viewContainer.rx.backgroundColor))
            .bind({ $0.discoverWhereTopBgColor }, to: (viewContainer.rx.backgroundColor))

            .disposed(by: self.disposeBag)

        if let lblTitle = self.lblTitle,let lblDesc = lblDescrption{
            themeService.rx
                .bind({ $0.editProfileButtonTitleColor }, to: (lblTitle.rx.textColor))
                .bind({ $0.editProfileButtonTitleColor }, to: (lblDesc.rx.textColor))
                .disposed(by: self.disposeBag)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        btnVoteNow.setBackgroundImage(AppMode.isDarkMode ? UIImage.image(with: UIColor.clear) : #imageLiteral(resourceName: "button_1") , for: .normal)
        btnSkip.setBackgroundImage(AppMode.isDarkMode ? UIImage.image(with: #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)) : #imageLiteral(resourceName: "button_2") , for: .normal)
        
        collectionView?.registerNibs(nibNames: [.GameVoters])
        
//        ez.runThisAfterDelay(seconds: 0.1) {
            self.configureCollectionView()
//        }
        
        // Do any additional setup after loading the view.
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?){}
    
    //MARK: => Custom Methods
    func configureCollectionView() {
        
        print(ez.screenWidth)
        
        var width:CGFloat = 0.0
        if ez.screenWidth < 380.0{
            width = ^collectionView?.frame.size.width - 45.0
        }
        else{
            width = ^collectionView?.frame.size.width
        }
        
//        let width = ^collectionView?.frame.size.width
        let height = ^collectionView?.frame.size.height
        pageControl?.numberOfPages = games.count
        customDataSource = CollectionViewDataSource(items: games, collectionView: collectionView, cellIdentifier: "GameVoters", cellHeight: height, cellWidth: width, configureCellBlock: { (cell, item, indexPath) in
            (cell as? GameVoters)?.playersData = item as? GameForVoters
            (cell as? GameVoters)?.widthCollection =  (cell as? GameVoters)?.contentView.frame.size.width ?? 0.0
            
        })
        
        customDataSource?.scrollViewListener = {(_ scrollView: UIScrollView) in
            guard let collectionView = self.collectionView else { return }
            let visibleRect = CGRect(origin: collectionView.contentOffset, size: collectionView.bounds.size)
            let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
            if let visibleIndexPath = collectionView.indexPathForItem(at: visiblePoint) {
                self.pageControl?.currentPage = visibleIndexPath.row
            }
        }
    }
    
    func callOnSuccess(_ game: GameForVoters) {
        guard let index = games.firstIndex(where: {$0._id == game._id}) else {
//            dismiss(animated: false, completion: nil)
            dismiss(animated: false) { [weak self] in
                self?.delegate?.didCloseVoteVC()
            }
            
            return
        }
        games.remove(at: index)
        collectionView?.reloadData()
       // if games.count == 0 {
//            dismiss(animated: false, completion: nil)
        dismiss(animated: false) { [weak self] in
            self?.delegate?.didCloseVoteVC()
        }
       // }
    }
    
    //MARK: => API Methods
    func apiVotePlayer() {
        let game = games[currentIndex]
        let player = game.players?.first(where: {$0.playerId?.isSelect == true})
        player?.playerId?.apiToVotePlayer(gameId: game._id, isOwner: ^game.createdById?.isMe, success: { [weak self] (status) in
            if status {
                self?.callOnSuccess(game)
            }
        })
    }
    
    //MARK: => Action Methods
    @IBAction func btnOkAction(sender:UIButton) {
        
        sender.ownExclusiveTouch()
        
        apiVotePlayer()
    }
    
    @IBAction func btnCancelAction() {
//        dismiss(animated: false, completion: nil)
        dismiss(animated: false) { [weak self] in
            self?.delegate?.didCloseVoteVC()
        }
    }
}
