//
//  ChallengeVotingViewController.swift
//  Grintafy
//
//  Created by admin on 09/09/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit
import PullToRefreshKit
import EZSwiftExtensions

extension UICollectionReusableView {
    static var reuseIdentifier: String {
        return String(describing: Self.self)
    }
}

protocol ChallengeVotingViewControllerDelegate:class{
    func ChallengeVotingViewController(didVoted:Bool,indexPath:IndexPath?)
}

class ChallengeVotingViewController: BaseViewController,UICollectionViewDelegate {

    enum Section:Hashable{
        case all
    }
    
    @IBOutlet weak var imageViewLogo: UIImageView!
    @IBOutlet weak var collectionView: UICollectionView!
    
    private var dataSource: UICollectionViewDiffableDataSource<Section, VoteFeed>!
    var challenge:Challenge?{
        didSet{
            imageViewLogo?.setImage(AppMode.isDarkMode ? ^challenge?.logo?.lightModeTwo : ^challenge?.logo?.darkModeTwo, placeHolderImage: nil)
        }
    }
    var category:FeedCategories?
    
    private var arrayVideos:[VoteFeed] = []
    var selectedVideo:VoteFeed?
    var pageNo:Int = 1
    var isFirstTime:Bool = true
    var indexPath:IndexPath?
    var delegate:ChallengeVotingViewControllerDelegate?
    var isFromDeepLink:Bool = false
    var presentFrom:UIViewController?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        initialSetup()
    }
    
    func initialSetup(){
        
        imageViewLogo.setImage(AppMode.isDarkMode ? ^challenge?.logo?.lightModeTwo : ^challenge?.logo?.darkModeTwo, placeHolderImage: nil)
        collectionView.collectionViewLayout = createLayout()
        configureDataSource()
        apiGetChallengeVideos(pageNo: pageNo)
        
        footerRefresh()
    }
    
    func footerRefresh() {
        
        let footer = collectionView.setUpFooterRefresh { [weak self] in
            
            self?.pageNo += 1
            self?.apiGetChallengeVideos(pageNo: ^self?.pageNo)
            
        }.SetUp { (footer) in
            
            footer.setText("", mode: .pullToRefresh)
            footer.setText("string.loading".localized, mode: .refreshing)
        }
        footer.refreshMode = .scroll
        footer.textLabel.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        footer.spinner.color = AppMode.isDarkMode ? UIColor.white : UIColor.black
    }
    
    private func createLayout() -> UICollectionViewLayout {
        
        let sectionProvider = {(sectionIndex: Int, layout: NSCollectionLayoutEnvironment) -> NSCollectionLayoutSection? in
            
            //Item
            let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)
            
            //Group
            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(190))
            let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitem: item, count: 3)
            group.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 24, trailing: 16)
            group.interItemSpacing = .fixed(16)
            
            //Section
            let section: NSCollectionLayoutSection
            section = NSCollectionLayoutSection(group: group)
            
            let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(200))
            let headerElement = NSCollectionLayoutBoundarySupplementaryItem(layoutSize: headerSize, elementKind: UICollectionView.elementKindSectionHeader, alignment: .top)
            section.boundarySupplementaryItems = [headerElement]
            
            return section
        }
        
        return UICollectionViewCompositionalLayout(sectionProvider: sectionProvider)
    }
    
    private func configureDataSource() {
        
        collectionView.registerNibCollectionCell(nibName: String(describing: ChallengeVoteCollectionViewCell.self))
        
        dataSource = UICollectionViewDiffableDataSource<Section, VoteFeed>(collectionView: collectionView, cellProvider: { [weak self] (collectionView, indexPath, item) -> UICollectionViewCell? in
            
            let identifier = String(describing: ChallengeVoteCollectionViewCell.self)
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! ChallengeVoteCollectionViewCell
            cell.configureCell(model: item, indexPath: indexPath,selectedVideo: self?.selectedVideo)
            
            return cell
        })
        
        
        dataSource.supplementaryViewProvider = supplementary(collectionView:kind:indexPath:)
        
        collectionView.delegate = self

    }
    
    func supplementary(collectionView: UICollectionView, kind: String, indexPath: IndexPath) -> UICollectionReusableView? {
        
   
        switch kind {
        
        case UICollectionView.elementKindSectionHeader:
                        
            let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: ChallengeVoteCollectionReusableView.reuseIdentifier, for: indexPath) as! ChallengeVoteCollectionReusableView
            
            if let challenge = self.challenge{
                headerView.configure(model: challenge)
            }
            
            return headerView
        default:
            assertionFailure("Handle new kind")
            return nil
        }
    }

    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        guard let item = dataSource.itemIdentifier(for: indexPath) else {return}
        
        let itemsToRelaod = selectedVideo == nil || ^selectedVideo?._id == item._id ? [item] : [selectedVideo!,item]
        
        var newSnapshot = dataSource.snapshot()
        
        newSnapshot.reloadItems(itemsToRelaod)
        
        self.selectedVideo = item
        dataSource.apply(newSnapshot)
        
    }
    
    private func applySnapshot() {
        
        var snapshot = NSDiffableDataSourceSnapshot<Section, VoteFeed>()
        snapshot.appendSections([.all])
        snapshot.appendItems(self.arrayVideos, toSection: .all)
        dataSource.apply(snapshot, animatingDifferences: true, completion: nil)

    }
    

    @IBAction func didTapVoteNow(_ sender: UIButton) {
        
        if (selectedVideo == nil){
            
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please select video for vote".localized, type: .info)

            return
        }
        
        apiVoteForVideo()
        
    }
}


extension ChallengeVotingViewController{
    
    func apiGetChallengeVideos(pageNo: Int) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getFeedForVote(challengeId: challenge?._id, categoryId: category?._id, pageNo: pageNo,forVote: nil), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeFeed else {
                    return
                }
                
                self?.isFirstTime = false
                
                if pageNo == 1{
                    
                    self?.challenge = responses.challenge
                    self?.arrayVideos = responses.challengeFeeds ?? []
                    self?.applySnapshot()
                    
                }else if ^responses.challengeFeeds?.isEmpty == false{
                    
                    self?.arrayVideos = responses.challengeFeeds ?? []
                    
                    var newSnapshot = self?.dataSource.snapshot()
                    
                    if newSnapshot != nil{
                        
                        newSnapshot?.appendItems(responses.challengeFeeds ?? [],toSection: .all)
                        self?.dataSource.apply(newSnapshot!,animatingDifferences: false)
                        
                    }
                    
                }
                
                self?.collectionView.endFooterRefreshing()

            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: isFirstTime)
    }
    
    
    func apiVoteForVideo() {
        let uniqueDeviceId = UIDevice.current.getUUID()
        APIManager.shared.request(with: DiscoverPlayerEndPoint.voteForChallenge(challengeId: challenge?._id, categoryId: category?._id, feedId: selectedVideo?._id, deviceId: Utility.shared.guestLogin() ? uniqueDeviceId : nil), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                self?.category?.isVoted = true
                
                self?.openResultController()
                
//                if let indexPath = self?.indexPath{
//                    self?.delegate?.ChallengeVotingViewController(didVoted: true,indexPath:indexPath)
//                }
               
                
              break

            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    func openResultController(){
        
        let isChallengeEnded = ^self.challenge?.category?.timeLeft <= 0
        
        apiGetChallengeVideos2(pageNo: 1, categoryId: ^self.challenge?.category?.categoryId?._id) { [weak self] (challengeFeed) in
            
            
            let vc = StoryboardScene.Challenge.challengeResultViewController.instantiate()
            vc.challenge = self?.challenge
            vc.category = self?.challenge?.category?.categoryId
            vc.isFromChallengeResult = true
            vc.isResultDeclared = isChallengeEnded
            vc.isFromChallengeResult = true
            vc.data = challengeFeed
            vc.isCameDirectFromVote = true
            
           
            self?.navigationController?.popViewController(animated: false)
            self?.dismiss(animated: false, completion: nil)
            
            ez.runThisAfterDelay(seconds: 0.1) {
                
                
//                let navigationController = UINavigationController.init()
//                navigationController.isNavigationBarHidden = true
//                navigationController.viewControllers = [vc]
//                navigationController.modalPresentationStyle = .fullScreen
//                self?.presentFrom?.present(vc, animated: false, completion: nil)
                
                ez.topMostVC?.navigationController?.pushViewController(vc, animated: false)
                
            }
            
        }
        
    }
    
    func apiGetChallengeVideos2(pageNo: Int,categoryId:String?,completion:@escaping (ChallengeFeed)->()) {
        
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getFeedForVote(challengeId: challenge?._id, categoryId: categoryId, pageNo: pageNo, forVote: nil), completion: { [weak self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                guard let responses = responseValue  as? ChallengeFeed else {
                    return
                }
                
                completion(responses)
                
            case.failure(let str, let _):
                
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
}
