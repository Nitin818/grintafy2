//
//  ChallengesV2ViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 10/10/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import ObjectMapper
import IBAnimatable
import EZSwiftExtensions

enum ChallengeSection: String,CaseIterable {
    case active = "Active Challenges"
    case inactive = "Expired"
    
}


class ChallengesV2ViewController: BaseViewController {

    @IBOutlet weak var lblTitle: LabelRadioTitle!
    var type:String?
    private let cellReuseIdentifier = "ChallengeActiveInActiveTableViewCell"
    private lazy var dataSource = makeDataSource()
    
    @IBOutlet weak var tableViewChallenge: UITableView!
    var dictData:[ChallengeSection:[Challenge]] = [:]
    var sectionArray:[ChallengeSection] = []
    var challengesData:ChallengeNewPageData?
    override func viewDidLoad() {
        super.viewDidLoad()

        apiChallengeList(type: type)
        tableViewChallenge.contentInset = UIEdgeInsets(top: 16, left: 0, bottom: 0, right: 0)
        tableViewChallenge.dataSource = dataSource
        tableViewChallenge.delegate = self

    }
    
    func apiChallengeList(type:String?){
                
        APIManager.shared.request(with: DiscoverPlayerEndPoint.getChallengeList(type: type), completion: { [self] (response) in
            
            switch response {
            
            case .success(let responseValue):
                
                if let data =  responseValue as? ChallengeNewPageData{
                    
                    self.challengesData = data
                    
                    if ((^data.active?.isEmpty) == false){
                        self.dictData[.active] = data.active ?? []
                        sectionArray.append(.active)
                    }
                    
                    if ((^data.inactive?.isEmpty) == false){
                        self.dictData[.inactive] = data.inactive ?? []
                        sectionArray.append(.inactive)
                    }
                    
                    self.update()
                    
                }
                
                break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
        
    }

    
    func update() {
        
        var snapshot = NSDiffableDataSourceSnapshot<ChallengeSection, Challenge>()
             
        var active = dictData[.active] ?? []
        var inActive = dictData[.inactive] ?? []
        
        if (!active.isEmpty){
            
            snapshot.appendSections([.active])
            
            snapshot.appendItems(active, toSection: .active)
            
        }
        
        if (!inActive.isEmpty){
            
            snapshot.appendSections([.inactive])
            
            snapshot.appendItems(inActive, toSection: .inactive)
            
        }
        
//        dictData.forEach { item in
//
//            snapshot.appendSections([item.key])
//
//            snapshot.appendItems(item.value, toSection: item.key)
//
//        }
       
        dataSource.apply(snapshot, animatingDifferences: false)
    }
    
    func makeDataSource() -> ChallengeTableViewDiffibleDataSource{
        let reuseIdentifier = cellReuseIdentifier
        
        return ChallengeTableViewDiffibleDataSource(
            tableView: tableViewChallenge,
            cellProvider: {  tableView, indexPath, data in
                let cell = tableView.dequeueReusableCell(
                    withIdentifier: reuseIdentifier,
                    for: indexPath
                ) as? ChallengeActiveInActiveTableViewCell
                
                cell?.configureCell(data: data)
             
                return cell
            }
        )
    }
    
}

extension ChallengesV2ViewController:UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        var aspectRatio = (^challengesData?.height)/(^challengesData?.width)
        var imagetopBottomPadding = 16.0
        var newHeight = (aspectRatio * (tableViewChallenge.bounds.width - 64.0)) + imagetopBottomPadding
        
        return newHeight
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        let headerView = UIView()
        headerView.backgroundColor = UIColor.clear // Set your desired background color
        
        let labelContainerView = AnimatableView()
        labelContainerView.backgroundColor = UIColor.black
        labelContainerView.frame = CGRect(x: 16, y: 0, width: tableView.frame.size.width - 32, height: 40)
        
        let label = UILabel()
        label.text =  sectionArray[section].rawValue.localized // Set your header text
        label.textColor = UIColor.white // Set your text color
        label.font = R.font.circularStdBook(size: 16)
        label.textAlignment = L102Language.isRTL ? .right : .left
        
        // Add left padding to the label
        let padding: CGFloat = 16
        label.frame = CGRect(x: L102Language.isRTL ? 0 : padding, y: 0, width: (tableView.frame.size.width - (3 * padding)), height: 40) // Adjust height as needed
        
        labelContainerView.addSubview(label)
        headerView.addSubview(labelContainerView)
        
        labelContainerView.cornerSides = [.topLeft,.topRight]
        labelContainerView.cornerRadiusCustom = 8
        
        return headerView
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        
        let footerView = UIView()
        footerView.backgroundColor = UIColor.clear // Set your desired background color
        
        let labelContainerView = AnimatableView()
        labelContainerView.backgroundColor = UIColor.black
        labelContainerView.frame = CGRect(x: 16, y: 0, width: tableView.frame.size.width - 32, height: 10)
        
        footerView.addSubview(labelContainerView)
        
        labelContainerView.cornerSides = [.bottomLeft,.bottomRight]
        labelContainerView.cornerRadiusCustom = 8
        
        return footerView
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 20
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        var data = dataSource.itemIdentifier(for: indexPath)
        
        switch ^data?.type{
            
        case "saff":
            
            let vc = StoryboardScene.Challenge.challengeLandingViewController.instantiate()
            vc.challenge = data

            ez.topMostVC?.pushVC(vc)
            
            
        case "grintafy":

            let vc = StoryboardScene.Challenge.grintafyChallengeLandingViewController.instantiate()
            vc.challenge = data

            ez.topMostVC?.pushVC(vc)
            
        case "fdl":
            
            EventsManager.logEvent(withNameString: "fdl", infoDictionary: nil)

          /*  let vc = StoryboardScene.Challenge.fdlLandingViewController.instantiate()
            vc.challenge = data

            ez.topMostVC?.pushVC(vc) */
            
        default:
            break
            
        }
        
        
    }
}


class ChallengeTableViewDiffibleDataSource: UITableViewDiffableDataSource<ChallengeSection, Challenge> {

}





