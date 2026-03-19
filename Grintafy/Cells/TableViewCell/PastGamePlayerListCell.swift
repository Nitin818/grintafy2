//
//  PastGamePlayerListCell.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol PastGameListDelegate: class {
    func toggleCell(indexPath: IndexPath?)
    func addToGroup(players: [GroupMember]?)
}

class PastGamePlayerListCell: UITableViewCell, UITableViewDataSource, UITableViewDelegate, AddToGroupDelegate {
    
    @IBOutlet weak var tableViewPlayers: UITableViewWithReloadCompletion?
    @IBOutlet weak var lblGameName: UILabel!
    @IBOutlet weak var lblDateTime: UILabel!
    @IBOutlet weak var btnAddAll: AnimatableButton!
    @IBOutlet weak var imgViewGame: AnimatableImageView!
    @IBOutlet weak var lblAddAllPlayers: UILabel!
    @IBOutlet weak var lblAddAllPlayersToGroup: UILabel!
    
    weak var delegate: PastGameListDelegate?
    var indexPath: IndexPath?
    var playerList: [GroupMember] = []
    var game: PastGame? {
        didSet {
            configureCell()
        }
    }
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        
        btnAddAll.backgroundColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

//        imgViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAddAllPlayers.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblAddAllPlayersToGroup.rx.textColor))
            .disposed(by: self.disposeBag)


        }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

        tableViewPlayers?.register(UINib.init(nibName: "InviteToGroupCell", bundle: nil), forCellReuseIdentifier: CellIdentifiers.inviteToGroupCell.rawValue)
    }
    
    
    func configureCell() {
        playerList = game?.joinedPeople ?? []
        tableViewPlayers?.reloadData()
        tableViewPlayers?.isScrollEnabled = game?.isOpen ?? false
        lblGameName.text = game?.title
        configureAddAllButton()
        
        let date = game?.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
        
        if L102Language.isRTL {
            
            lblDateTime.text = ^date  +  " · "  + "\u{200E}" + ^game?.time  +  " · " + "\(^game?.totalPlayers) \("Players".localized)"
            
        } else {
            
            lblDateTime.text = ^date  +  " · "   + ^game?.time + " · " +  "\(^game?.totalPlayers) \("Players".localized)"
        }
        
        imgViewGame?.image = UIImage(named: "gameBg")
        if let img = game?.coverPic?.original , let thumb =  game?.coverPic?.thumbnail{
            
            let imgUrl = URL(string : img)
            let thumbUrl = URL(string : thumb)
            
            imgViewGame?.loadImageWithUrl(with: thumbUrl, placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                self?.imgViewGame?.loadImageWithUrl(with: imgUrl, placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
            })
        }
    }
    
    func configureAddAllButton() {
        
        btnAddAll.isEnabled = false
        btnAddAll.alpha = 0.6
        playerList.forEach() { [ weak self] in
            if !$0.isAdded && $0._id != UserSingleton.shared.loggedInUser?.data?._id && !$0.isCurrentMember {
                self?.btnAddAll.isEnabled = true
                self?.btnAddAll.alpha = 1.0
            }
        }
    }
    
    func refreshTable() {
        tableViewPlayers?.reloadData()
        configureAddAllButton()
    }
    
    //MARK:  Tableview datasource and delegate
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return ^game?.joinedPeople?.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.inviteToGroupCell.rawValue) as? InviteToGroupCell
        
        cell?.delegate = self
        cell?.indexPath = indexPath
        cell?.item = playerList[indexPath.row]
        
        return cell!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    @IBAction func addAllAction(_ sender: UIButton) {
        sender.isUserInteractionEnabled = false
        playerList.forEach() { $0.isAdded = true }
        delegate?.addToGroup(players: playerList)
        sender.isUserInteractionEnabled = true
    }
    
    @IBAction func toggleCell(_ sender: UIButton) {
        sender.isUserInteractionEnabled = false
        delegate?.toggleCell(indexPath: indexPath)
        sender.isUserInteractionEnabled = true
    }
    
    //MARK:- AddToGroupDelegate
    func addToGroup(indexPath: IndexPath?) {
        guard let indexPath = indexPath else { return }
        let player = playerList[indexPath.row]
        player.isAdded = true
        delegate?.addToGroup(players: [player])
    }
}
