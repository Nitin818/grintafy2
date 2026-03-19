//
//  VotingListContainerViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 8/24/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit

class VotingListContainerViewController: BaseViewController {
    //MARK: - Outlets
    @IBOutlet weak var viewSlider: UIView?
    @IBOutlet weak var containerViewDiscover: UIView?
    @IBOutlet weak var btnVoted: UIButton!
    @IBOutlet weak var btnLeft: UIButton!
    @IBOutlet weak var lcConstraintsHeaderTop: NSLayoutConstraint!
    
    //MARK: - Properties
    var votedVC = UIStoryboard(name: "MyGames", bundle: nil).instantiateViewController(withIdentifier: "VotingListViewController") as? VotingListViewController
    var leftVC = UIStoryboard(name: "MyGames", bundle: nil).instantiateViewController(withIdentifier: "VotingListViewController") as? VotingListViewController
    var point : CGPoint?
    var selectedIndex = 0
    var prevoiusSelectedButton : UIButton?
    var gameId: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initialSetUp()
        self.automaticallyAdjustsScrollViewInsets = false
        getGameVotes()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        switch selectedIndex {
            
        case 0:
            prevoiusSelectedButton = btnVoted
            
        case 1:
            prevoiusSelectedButton = btnLeft
            setSliderPosition(button: self.btnLeft)
            
        default: break
            
        }
    }
    
    //MARK: - CUSTOM METHODS
    
    func initialSetUp() {
        lcConstraintsHeaderTop.constant = UIScreen.main.bounds.height >= 812 ? 24 : 0
        guard let votedVC = self.votedVC else {
            return
        }
        setupPagination(childVC : votedVC, button : self.btnLeft, sender: self.btnVoted)
    }
    
    //MARK: - set position Of Slider Function
    func setSliderPosition(button : UIButton?) {
        UIView.animate(withDuration: 0.25) { [weak self] in
            button?.setTitleColor(UIColor.white, for: .normal)
            self?.point = self?.viewSlider?.center
            self?.point?.x = (button?.center.x)!
            self?.viewSlider?.center = (self?.point)!
        }
        
        self.viewSlider?.layoutIfNeeded()
    }
    
    //MARK: - Container Function
    func add(asChildViewController viewController: UIViewController) {
        addChild(viewController)
        containerViewDiscover?.addSubview(viewController.view)
        viewController.view.frame = (containerViewDiscover?.bounds)!
        
        viewController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        viewController.didMove(toParent: self)
    }
    
    func removeChildView() {
        for view in (self.containerViewDiscover?.subviews)! {
            view.removeFromSuperview()
        }
    }
    
    func setupPagination(childVC : UIViewController , button : UIButton , sender : UIButton) {
        setSliderPosition(button : sender)
        button.setTitleColor(#colorLiteral(red: 0.9999960065, green: 1, blue: 1, alpha: 0.44), for: .normal)
        self.removeChildView()
        self.add(asChildViewController: childVC)
    }
}

extension VotingListContainerViewController {
    @IBAction func btnVotedAction(_ sender: UIButton) {
        guard let votedVC = self.votedVC else {
            return
        }
        setupPagination(childVC : votedVC , button : prevoiusSelectedButton!, sender: sender )
        prevoiusSelectedButton = sender
        selectedIndex = 0
    }
    
    @IBAction func btnLeftAction(_ sender: UIButton) {
        guard let leftVC = self.leftVC else {
            return
        }
        self.leftVC?.isForLeft = true
        self.setupPagination(childVC : leftVC , button : prevoiusSelectedButton!, sender: sender )
        prevoiusSelectedButton = sender
        selectedIndex = 1
    }
}

extension VotingListContainerViewController {
    func getGameVotes() {
        guard let gameId = gameId else {
            return
        }
        APIManager.shared.request(with: GameEndPoint.gameVotes(gameId: gameId), completion: { [weak self] (response) in
            self?.handleVotersDataResponse(response: response)
        }, loader: true)
    }
    
    func handleVotersDataResponse(response: Response) {
        
        switch response {
        case .success(let data):
            guard let votersData = data as? VotersData else {
                return
            }
            btnVoted.setTitle("Voted \(votersData.votes)", for: .normal)
            btnLeft.setTitle("Left \(votersData.leftVotes)", for: .normal)
            self.votedVC?.reload(voters: votersData.voters)
            self.leftVC?.reload(voters: votersData.leftVoters)
            
        case .failure(let errorMsg, _):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^errorMsg, type: .info)
        }
    }
}
