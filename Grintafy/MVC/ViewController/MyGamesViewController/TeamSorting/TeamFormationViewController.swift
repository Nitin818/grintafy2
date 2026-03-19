
//
//  TeamFormationViewController.swift
//  Grintafy
//
//  Created by Apple on 14/10/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class TeamFormationViewController: BaseViewController, UIGestureRecognizerDelegate {
    
    //MARK: - Outlets
    
    @IBOutlet weak var lblDoubleTapInfo: UILabel!
    @IBOutlet var arrAllPlayers: [SortPlayerView]!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var viewFieldContainer: UIView!
    @IBOutlet weak var viewFieldRestrictor: UIView!
    @IBOutlet weak var viewSlider: UIView!
    @IBOutlet weak var sliderContainer: UIView!
    @IBOutlet weak var sliderLeading: NSLayoutConstraint!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var btnToggler: UIButton!
    
    @IBOutlet weak var btnTeamASelector: UIButton!
    @IBOutlet weak var btnTeamBSelector: UIButton!
    
    @IBOutlet weak var lblTeamATitle: UILabel!
    @IBOutlet weak var imgTeamATitle: UIImageView!
    @IBOutlet weak var imgLeftLogo: UIImageView!
    @IBOutlet weak var imgRightLogo: UIImageView!

    
    @IBOutlet weak var lblTeamBTitle: UILabel!
    @IBOutlet weak var imgTeamBTitle: UIImageView!
    
    @IBOutlet weak var notificationRequestPopup: UIView!
    @IBOutlet weak var btnSave: UIButton!
    @IBOutlet weak var viewSave: UIView!
    @IBOutlet weak var heightViewSave: NSLayoutConstraint!
    @IBOutlet weak var scrollViewHeight: NSLayoutConstraint!
    @IBOutlet weak var lblNoSubstitutePlayer: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var subtitutionBoxHeight: NSLayoutConstraint!
    
    
    
    //MARK: - Properties
    var lastPosition  = CGPoint.init(x: 0, y: 0 )
    var lastAcceptedPosition :CGPoint?
    
    var selectedPlayerTag = 0
    
    var arrInitialPositionsOfPlayers = [CGPoint?]()
    var arrArrangedPositionsOfPlayersTeamA = [CGPoint?]()
    var arrArrangedPositionsOfPlayersTeamB = [CGPoint?]()
    
    var dictArrangedPlayersIdTeamA = [Int : String]()
    var dictArrangedPlayersIdTeamB = [Int : String]()
    
    var point : CGPoint?
    var isTeamA = true
    
    var teamAPlayers : [JoinedPeople]?
    var teamBPlayers : [JoinedPeople]?
    
    var gameDetails : GameDetailModel?
    
    var arrteamASubstituePlayers   = [JoinedPeople]()
    var arrteamBSubstituePlayers   = [JoinedPeople]()
    
    var isTeamACardListView = false
    var isTeamBCardListView = false
    
    var subtitutesDataSource : CollectionViewDataSource?
    
    var strikerId = ""
    var centerBackId = ""
    
    var savedTeamFormation : FormationData?
    var teamColorA: TeamColor?
    var teamColorB: TeamColor?
    var teamAName : String?
    var teamBName : String?
    
    var isGameOrganiser = false
    
    var alreadySavedTeamA = false
    var alreadySavedTeamB = false
    
    var totalPlayerCount = 0
    
    var isTeamBPlayerAdjustedOnceAccordingToDeviceType = false
    
    var dictPositionTag = ["1":"GK",
                           "2":"RB",
                           "3":"CB",
                           "4":"CB",
                           "5":"LB",
                           "6":"CDM",
                           "7":"RW",
                           "8":"LW",
                           "9":"CAM",
                           "10":"ST",
                           "11":"ST",]
    let singlePositionsArr = ["GK", "RB", "LB", "CDM", "RW", "LW", "CAM"]
    let viewTagsArr = [1, 2, 5, 6, 7, 8, 9]

    var arrOtherPositions = ["CM","PPT","LM","RM"]
    
    var objFormationOne = [String:AnyObject]()
    var objFormationTwo = [String:AnyObject]()
    var centerX = Int()
    var centerY = Int()
    enum savedFormationDevice :String {
        case ios = "IOS"
        case android = "ANDROID"
    }
    
    //LM left midfield, RM right midfiled
    
    //MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.intialSetUp()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        self.saveInitialPlayerPositionsAndAddPanGesture()
//        self.isTeamACardListView = true
        self.isTeamBCardListView = true
        self.actionListCardViewAction(self.btnToggler)
        
    }
    
    deinit {
        print("Deinit ",self.className)
    }
    
    //MARK: - View Setup
    private func intialSetUp () {
        
        if isGameOrganiser{
            viewSave.isHidden = false
            heightViewSave.constant = 60.0
        }
        lblDoubleTapInfo.isHidden = isGameOrganiser == false
        
        scrollView.setContentOffset(CGPoint.init(x: 0, y: 0), animated: true)
        self.scrollView.isScrollEnabled = true
        self.point = viewSlider.center
        self.configureCollectionViewSubtitutes()
        self.lblTeamATitle.text = self.teamAName
        self.lblTeamBTitle.text = self.teamBName
        
        imgTeamATitle?.image = teamColorA?.imageObj()
        imgTeamBTitle?.image = teamColorB?.imageObj()
        
        self.lblTitle.text = "Team Sorting".localized +  " \(^totalPlayerCount) "  + "Players".localized
        
        btnSave.setBackgroundColor(AppMode.isDarkMode ?  #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), forState: .normal)
        imgLeftLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_logo"):  #imageLiteral(resourceName: "ic_logo_banner")
        imgRightLogo.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_logo"):  #imageLiteral(resourceName: "ic_logo_banner")

        
    }
    
    
    //MARK:  - Setup Subtitues Array of Both Teams
    
    /** Checking if formation already exist or not, If formation exist then add subtitutes from getFormation Api Otherwise add subtitutes manually (adding random positions which is not part of formation eg- PPT,CM,RM. Later we are also adding duplicate player to subtitues) **/
    
    private func setUpSubtituesArrayOfBothTeamsInitially(){
        
        if ^self.gameDetails?.data?.formationOne && !(^savedTeamFormation?.formationOne?.players?.isEmpty) {
            self.addSavedSubtitutesForTeamOne()
            //            alreadySavedTeamA = true
        }
        else{
            self.arrteamASubstituePlayers = self.addDefaultSubtitutes(teamA: true)
            //            alreadySavedTeamA = false
        }
        
        if ^self.gameDetails?.data?.formationTwo &&  !(^savedTeamFormation?.formationTwo?.players?.isEmpty) {
            self.addSavedSubtitutesForTeamTwo()
            //            alreadySavedTeamB = true
            
        }
        else{
            self.arrteamBSubstituePlayers = self.addDefaultSubtitutes(teamA: false)
            //            alreadySavedTeamB = false
        }
    }
    
    private func addSavedSubtitutesForTeamOne(){
        
        self.savedTeamFormation?.formationOne?.substitutes?.forEach({ (player) in
            player.isHidden = true
            self.arrteamASubstituePlayers.append(player)
        })
    }
    private func addSavedSubtitutesForTeamTwo(){
        
        self.savedTeamFormation?.formationTwo?.substitutes?.forEach({ (player) in
            player.isHidden = true
            self.arrteamBSubstituePlayers.append(player)
        })
    }
//
//    private func addDefaultSubtitutesForTeamOne(){
//        self.teamAPlayers?.forEachEnumerated { (indx, player) in
//            // later team A players with same position code are also added in this array while looping  all players.
//            if self.arrOtherPositions.contains("\(/player.position?.primary?.codeEn)"){
//
//                player.isHidden = true
//                self.arrteamASubstituePlayers.append(player)
//            }
//        }
//    }
    
    private func addDefaultSubtitutes(teamA: Bool) -> [JoinedPeople] {
        
        /*
        self.teamBPlayers?.forEachEnumerated { (indx, player) in
            // later team B players with same position code are also added in this array while looping  all players.
            if self.arrOtherPositions.contains("\(/player.position?.primary?.codeEn)"){
                player.isHidden = true
                player.isPlayerInSubtitue = true
                self.arrteamBSubstituePlayers.append(player)
            }
            else {
                player.isHidden = false
                player.isPlayerInSubtitue = false
            }
        }
 */
        let players = teamA ? (teamAPlayers ?? []) : (teamBPlayers ?? [])
        var substitutePlayers = players
        for pos in singlePositionsArr {
            if let index = substitutePlayers.firstIndex(where: {$0.position?.primary?.codeEn == pos}) {
                substitutePlayers.remove(at: index)
            }
        }
        substitutePlayers = substitutePlayers.filter({$0.position?.primary?.codeEn != "ST" && $0.position?.primary?.codeEn != "CB"})
        var stPlayers = players.filter({$0.position?.primary?.codeEn == "ST"})
        if stPlayers.count > 2 {
            stPlayers.removeFirst()
            stPlayers.removeFirst()
            substitutePlayers.append(contentsOf: stPlayers)
        }
        var cbPlayers = players.filter({$0.position?.primary?.codeEn == "CB"})
        if cbPlayers.count > 2 {
            cbPlayers.removeFirst()
            cbPlayers.removeFirst()
            substitutePlayers.append(contentsOf: cbPlayers)
        }
        players.forEach { (player) in
            if substitutePlayers.firstIndex(where: {$0._id == player._id}) == nil {
                player.isHidden = false
                player.isPlayerInSubtitue = false
            }
            else {
                player.isHidden = true
                player.isPlayerInSubtitue = true
            }
        }
        substitutePlayers.forEach { (player) in
            player.isHidden = true
            player.isPlayerInSubtitue = true
        }
        
        return substitutePlayers
    }
    
    private func checkIfPersonWithHasAlreadyBeenPlacedForPositionsWithSamePositionCode(player:JoinedPeople, shouldSaveCenter : Bool) ->  Bool{
        
        // to avoid same person as centerback at two position
        if self.centerBackId == ^player._id {
            
            // Add  initial Coordinates  too initial array   as well as default Arranged arrays
            if shouldSaveCenter{
                //                self.arrInitialPositionsOfPlayers.append(view.center)
                //                self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
                //                self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                print(self.arrArrangedPositionsOfPlayersTeamA.count)
            }
            
            return true
        }
        
        if player.position?.primary?.codeEn == "CB"{
            self.centerBackId = ^player._id
        }
        
        // to avoid same person as striker at two position
        if self.strikerId == ^player._id {
            
            // Add  initial Coordinates  too initial array   as well as default Arranged arrays
            if shouldSaveCenter{
                //                self.arrInitialPositionsOfPlayers.append(view.center)
                //                self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
                //                self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                print(self.arrArrangedPositionsOfPlayersTeamA.count)
            }
            
            return true
        }
        if player.position?.primary?.codeEn == "ST"{
            self.strikerId = ^player._id
        }
        
        return false
    }
    
    
    private func adjustPlayerViewPositionIfArrangementSetFromIOS(player:JoinedPeople , view :SortPlayerView){
        
        if let xCoordinate = player.x, let yCoordinate = player.y{
            
            var adjustableXValue = 0
            var isWidthToBeAdded = false
            
            if let savedWidth = isTeamA ? (self.savedTeamFormation?.formationOne?.width) : (self.savedTeamFormation?.formationTwo?.width){
                
                if savedWidth > Int(ez.screenWidth){
                    adjustableXValue = Int((Float(savedWidth) - Float(ez.screenWidth))/2.0)
                    isWidthToBeAdded = false
                }
                else if savedWidth < Int(ez.screenWidth) {
                    adjustableXValue = Int((Float(ez.screenWidth) - Float(savedWidth))/2.0)
                    isWidthToBeAdded = true
                }
                
                print("isToBeAdded\(isWidthToBeAdded)")
                print("adjustable value\(adjustableXValue)")
            }
            
            if adjustableXValue == 0{
                print("player unchanged center \(view.center)")
                super.viewDidLayoutSubviews()
                view.center = CGPoint.init(x: xCoordinate, y: yCoordinate)
                print("player changed center \(view.center)")
                view.setNeedsLayout()
                view.layoutSubviews()
            }
                
            else{
                
                if isWidthToBeAdded{
                    let adjustedXCoordinateAccToWidth = xCoordinate + adjustableXValue
                    print("player unchanged center \(view.center)")
                    view.center = CGPoint.init(x: adjustedXCoordinateAccToWidth, y: yCoordinate)
                    print("player changed center \(view.center)")
                    view.setNeedsLayout()
                    view.layoutSubviews()

                }
                else{
                    let adjustedXCoordinateAccToWidth = xCoordinate - adjustableXValue
                    print("player unchanged center \(view.center)")
                    view.center = CGPoint.init(x: adjustedXCoordinateAccToWidth, y: yCoordinate)
                    print("player changed center \(view.center)")
                    view.setNeedsLayout()
                    view.layoutSubviews()

                }
            }
        }
    }
    
    private func adjustPlayerViewPositionIfArrangementSetFromAndroid(player:JoinedPeople , view :SortPlayerView){
        
        let androidDeviceWidth = CGFloat((isTeamA ? (self.savedTeamFormation?.formationOne?.width) : (self.savedTeamFormation?.formationTwo?.width)) ?? 0)
        let androidDeviceHeight = CGFloat((isTeamA ? (self.savedTeamFormation?.formationOne?.height) : (self.savedTeamFormation?.formationTwo?.height)) ?? 0)
        let scaleFactor = (ez.screenWidth)/(androidDeviceWidth)
        let scaleFactorY = (ez.screenWidth)/(androidDeviceWidth)
        if let xCoordinate = player.centerX, let yCoordinate = player.centerY{
            
            let actualXpointAccToThisDevice = CGFloat(xCoordinate) * scaleFactor
            
            let actualYpointAccToThisDevice = CGFloat(yCoordinate) *  scaleFactorY
            print("point from android \(xCoordinate)")
            print("actual point acc to this device \(actualXpointAccToThisDevice)")
            
            
            let adjustedCenterX = actualXpointAccToThisDevice //+ CGFloat(view.frame.width/2.0)
            let adjustedCenterY = actualYpointAccToThisDevice //+ CGFloat(view.frame.width/2.0)
            
            print("adjusted with half width \(adjustedCenterX)")
            print(UIScreen.main.bounds.height)
            let adjustedY =  UIScreen.main.bounds.height >= 812 ? adjustedCenterY - 30 : adjustedCenterY + 10//: adjustedCenterY + 30
            view.center = CGPoint.init(x: adjustedCenterX, y: adjustedY )
            view.setNeedsLayout()
            view.layoutSubviews()
        }
    }
    
    private func setDataInEachView(player:JoinedPeople , view :SortPlayerView , isPlayerShieldView: Bool){
        
        if player.isHidden{
            print("HiddenPlayer \(player.position?.primary?.codeEn ?? "")")
            view.isHidden = true
        }
        else{
            print("ShownPlayer \(player.position?.primary?.codeEn ?? "")")
            view.isHidden = false
            player.isPlayerShown = true
        }
        
        view.lblName.text = player.fullName
    
       // let avgRating = /player.avgRating?.toFloat()
        //view.lblRating.text  = "\(String(format: "%.0f", (/(avgRating) * 20)))"
        
        
        if let playerRating = player.avgRating?.toDouble(), let gliveRating = player.liveRating?.toDouble(), GLiveConstants.isGliveEnabled  {
            if gliveRating == 0 {
                view.imgStar?.image =  #imageLiteral(resourceName: "ic_star_small")
                let average = ^player.avgRating?.toFloat()
                view.lblRating.text = String(format: "%.0f", (/(average) * 20))
            } else {
                view.imgStar?.image = AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_star_green") : #imageLiteral(resourceName: "ic_star_darkgreen")
                let average = ((playerRating + gliveRating) / 2)
                view.lblRating.text = String(format: "%.0f", (/(average) * 20))
            }
            
        }
        else {
            view.imgStar?.image = #imageLiteral(resourceName: "ic_star_small")
            let average = ^player.avgRating?.toFloat()
            view.lblRating.text = String(format: "%.0f", (/(average) * 20))
        }
        
        
        let posName = L102Language.isRTL ? player.position?.primary?.codeAr : player.position?.primary?.codeEn
        view.lblPos.text = ^posName
        view.imgView.isHidden = false
        view.imgGrintaImage.isHidden = true
        let img = isTeamA ?  self.teamColorA?.imageObjTeamFormation() :  self.teamColorB?.imageObjTeamFormation()
        
        view.imgView.image = img
        
        if isPlayerShieldView{
           
            if isTeamA{
                view.imgGrintaImage.borderLayerColor = teamColors.teamA.colorObj()
            }
            else{
                view.imgGrintaImage.borderLayerColor = teamColors.teamB.colorObj()
            }
            
            view.imgGrintaImage.setUp()
            view.imgView.isHidden = true
            view.imgGrintaImage.isHidden = false
            view.imgGrintaImage.sd_setImage(with: URL.init(string: ^player.profilePicURL?.thumbnail), placeholderImage: player.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), options: .highPriority, completed: nil)
//            view.imgGrintaImage.contentMode = .scaleAspectFill
//            view.imgGrintaImage.shield = /player.shield
//            view.imgGrintaImage.isFemale = /player.isFemale
            
        }
        else{
            view.imgView.isHidden = false
            view.imgGrintaImage.isHidden = true
        }
    }
    
    private func addPanAndLongGestureOnPlayerView(view:SortPlayerView){
        let panRecognizer = UIPanGestureRecognizer(target:self, action:#selector(self.detectPan))
        panRecognizer.delegate = self
        view.addGestureRecognizer(panRecognizer)
        
        
        let doubleTapGesture = UITapGestureRecognizer(target:self, action:#selector(self.detectLongPress))
        
        doubleTapGesture.numberOfTapsRequired = 2
        doubleTapGesture.delaysTouchesBegan = true
        doubleTapGesture.delegate = self
        view.addGestureRecognizer(doubleTapGesture)
        
        
        //        let longPressGesture = UILongPressGestureRecognizer(target:self, action:#selector(self.detectLongPress))
        //        longPressGesture.minimumPressDuration = 1
        //        longPressGesture.delaysTouchesBegan = true
        //        longPressGesture.delegate = self
        //        view.addGestureRecognizer(longPressGesture)
    }
    
    private func saveInitialPlayerPositionsAndAddPanGesture(){
        
        defer {
            let arrVisibleTeamAPlayers = teamAPlayers?.filter({$0.isHidden == false})
            teamAPlayers = []
            self.teamAPlayers = arrVisibleTeamAPlayers
            if arrVisibleTeamAPlayers?.count == 0, var player = arrteamASubstituePlayers.first {
                let hiddenViews = self.arrAllPlayers.filter({$0.isHidden == true})
                if let view =  hiddenViews.first {
                    view.isHidden = false
                    player.isHidden = false
                    player.isPlayerInSubtitue = false
                    player.tag = view.tag
                    view.playerIdA = ^player._id
                    self.setDataInEachView(player: player, view: view, isPlayerShieldView: isTeamACardListView)
                    view.center = self.viewFieldRestrictor.center
                    arrArrangedPositionsOfPlayersTeamA[view.tag - 1] = view.center
                    self.teamAPlayers?.append(player)
                    arrteamASubstituePlayers.removeFirst()
                    self.subtitutesDataSource?.items = self.arrteamASubstituePlayers
                    collectionView.reloadData()
                }
            }
        }
        
        // Add extra positions code  to substitute list according to teams (these positions are not on field)
        self.setUpSubtituesArrayOfBothTeamsInitially()
        
        if ^self.gameDetails?.data?.formationOne && !(^savedTeamFormation?.formationOne?.players?.isEmpty) {
            print("Plot saved positions for Team One")
            for (indx,view) in arrAllPlayers.enumerated(){
                view.isHidden = true
                
                self.arrInitialPositionsOfPlayers.append(view.center)

                
                /** Add gesture to view **/
                if isGameOrganiser{
                    self.addPanAndLongGestureOnPlayerView(view: view)
                }
                
                if indx <= ^self.teamAPlayers?.count - 1{
                    if let player  = self.teamAPlayers?[indx]{
                        
                        player.tag = (indx + 1)
                        view.playerIdA = ^player._id
                        
                        self.setDataInEachView(player: player, view: view, isPlayerShieldView: false)
                        
                        if self.savedTeamFormation?.formationOne?.formationBy == savedFormationDevice.ios.rawValue{
                            self.adjustPlayerViewPositionIfArrangementSetFromIOS(player: player, view: view)
                        }
                            
                        else if self.savedTeamFormation?.formationOne?.formationBy == savedFormationDevice.android.rawValue {
                            self.adjustPlayerViewPositionIfArrangementSetFromAndroid(player: player, view: view)
                        }
                        
                    }
                }
                
                self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
                self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                
            }
        }
        else{
            print("Plot default positions for Team One")
            arrAllPlayers.forEachEnumerated { (indx, view) in
                
                /** Add gesture to view **/
                if self.isGameOrganiser{
                    self.addPanAndLongGestureOnPlayerView(view: view)
                }
                
                /** filter players whose position matches the indexed view position ....and set the values of that player to indexed view **/
                
                var playerA = self.teamAPlayers?.filter({$0.position?.primary?.codeEn == self.dictPositionTag["\(indx + 1)"] })
                view.isHidden = true
                var isDoublePosCodePlayers = false // to differentiate position which has same  posi
                
                if let playerFirst =  playerA?.first{
                    var player = playerFirst
                    
                    /** ********************************************************************************************** **/
                    
                    if (self.dictPositionTag["\(indx + 1)"]  == "ST") || (self.dictPositionTag["\(indx + 1)"]  == "CB") {
                        
                        isDoublePosCodePlayers = true
                        
                        for playerItem in playerA ?? []{
                            
                            let shouldSkipGoingAhead =  self.checkIfPersonWithHasAlreadyBeenPlacedForPositionsWithSamePositionCode(player: playerItem, shouldSaveCenter: true) // eg center back(cb) and striker(st)
                            
                            /**  if (shouldSkipGoingAhead == false) :- Add the first player at first position while saving the player id. **/
                            if !shouldSkipGoingAhead {
                                player = playerItem
                                player.isHidden = false
                                player.isPlayerInSubtitue = false
                                self.arrteamASubstituePlayers = self.arrteamASubstituePlayers.filter{ $0._id != playerItem._id}
                                break
                            }
                                
                            else{
                                /** if (shouldSkipGoingAhead == true) :- This player has already been added earlier at first place.
                                 Case 1 : -  If it is the only player of this position.The we move to the next index of arrAllPlayers.
                                 Case 2 :- If there are more than 1 players then move to the next player of playerA(Array) untill we find the player that has not been added prevoiusly in field.
                                 **/
                                
                                if playerA?.count == 1{
                                    self.arrInitialPositionsOfPlayers.append(view.center)
                                    self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
                                    self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                                    return
                                }
                                else{
                                    continue
                                }
                            }
                        }
                    }
                    
                    /** ********************************************************************************************** **/
                    
                    if self.savedTeamFormation?.formationOne?.formationBy == savedFormationDevice.ios.rawValue{
                        self.adjustPlayerViewPositionIfArrangementSetFromIOS(player: player, view: view)
                    }
                        
                    else if self.savedTeamFormation?.formationOne?.formationBy == savedFormationDevice.android.rawValue {
                        self.adjustPlayerViewPositionIfArrangementSetFromAndroid(player: player, view: view)
                    }
                    
                    //save player id according to index
                    self.dictArrangedPlayersIdTeamA[indx] = player._id
                    player.tag = (indx + 1)
                    view.playerIdA = ^player._id
                    //player.isHidden = false
                
                    self.setDataInEachView(player: player, view: view, isPlayerShieldView: false)
                    
                }
                
                /** ********************************************************************************* **/
                
                // Add player to subtitute if more than one player are of same category except one
                
                if !self.alreadySavedTeamA{
                    if playerA?.count ?? 0 > 1 && !isDoublePosCodePlayers{
                        playerA?.remove(at: 0)
                        for item in playerA ?? [] {
                            
                            let isAlreadyExisting =  self.arrteamASubstituePlayers.contains(where: { $0._id == item._id})
                            if !isAlreadyExisting{
                                self.arrteamASubstituePlayers.append(item)
                                item.isHidden = true
                            }
                        }}
                    
                    if playerA?.count ?? 0 > 2 &&  isDoublePosCodePlayers{
                        for item in playerA ?? [] {
                            if item.isPlayerInSubtitue{
                                let isAlreadyExisting =  self.arrteamASubstituePlayers.contains(where: { $0._id == item._id})
                                if !isAlreadyExisting{
                                    self.arrteamASubstituePlayers.append(item)
                                    item.isHidden = true
                                }
                            }
                        }}
                }
                
                // Add  initial Coordinates  too initial array   as well as default Arranged arrays
                
                //            self.arrInitialPositionsOfPlayers.append(view.center)
                //            self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
                //            self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                
                self.arrInitialPositionsOfPlayers.append(view.center)
                self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
                self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                
                print(self.arrArrangedPositionsOfPlayersTeamA.count)
                
                /** ***************************************************************************** **/
                
            }
        }
        
        // Reload Subtitute Collection View
        self.subtitutesDataSource?.items = self.arrteamASubstituePlayers
        self.collectionView.reloadData()
        
    }
    
    //MARK: - Custom Methods
    
    func scrollTeamSelector(val:Double){
        self.sliderLeading.constant = CGFloat(val)
        UIView.animate(withDuration: 0.25) {
            self.view.layoutIfNeeded()
        }
    }
    
    func setPlayersTeamB(isPlayerShieldView:Bool,setFromSubtitues:Bool){
        
        defer {
            
            if !isTeamBPlayerAdjustedOnceAccordingToDeviceType{
                let arrVisibleTeamBPlayers = teamBPlayers?.filter({$0.isHidden == false})
                teamBPlayers = []
                self.teamBPlayers = arrVisibleTeamBPlayers
                if arrVisibleTeamBPlayers?.count == 0, var player = arrteamBSubstituePlayers.first {
                    let hiddenViews = self.arrAllPlayers.filter({$0.isHidden == true})
                    if let view =  hiddenViews.first {
                        view.isHidden = false
                        player.isHidden = false
                        player.isPlayerInSubtitue = false
                        player.tag = view.tag
                        view.playerIdB = ^player._id
                        self.setDataInEachView(player: player, view: view, isPlayerShieldView: isTeamACardListView)
                        view.center = self.viewFieldRestrictor.center
                        arrArrangedPositionsOfPlayersTeamB[view.tag - 1] = view.center
                        self.teamBPlayers?.append(player)
                        arrteamBSubstituePlayers.removeFirst()
                        self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
                        collectionView.reloadData()
                    }
                }
            }
            
            isTeamBPlayerAdjustedOnceAccordingToDeviceType = true
        }
        
        if !setFromSubtitues{
            self.arrArrangedPositionsOfPlayersTeamA = []
        }
        
        if ^self.gameDetails?.data?.formationTwo && !(^savedTeamFormation?.formationTwo?.players?.isEmpty) {
            print("Plot saved positions for Team Two")
            for (indx,view) in arrAllPlayers.enumerated(){
                view.isHidden = true
                
                if !setFromSubtitues{
                    // Re-store the TeamA arranged positions
                    self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                }
                
                if indx <= ^self.teamBPlayers?.count - 1{
                    if let player  = self.teamBPlayers?[indx]{
                        
                        player.tag = (indx + 1)
                        view.playerIdB = ^player._id
                        
                        self.setDataInEachView(player: player, view: view, isPlayerShieldView: false)
                        
                        if self.savedTeamFormation?.formationTwo?.formationBy == savedFormationDevice.ios.rawValue{
                            self.adjustPlayerViewPositionIfArrangementSetFromIOS(player: player, view: view)
                        }
                            
                        else if self.savedTeamFormation?.formationTwo?.formationBy == savedFormationDevice.android.rawValue {
                            self.adjustPlayerViewPositionIfArrangementSetFromAndroid(player: player, view: view)
                        }
                    }
                }
                
                self.arrArrangedPositionsOfPlayersTeamB[indx] = view.center
                
                
            }
        }
        else
        {
            print("Plot default positions for Team Two")
            print("Team B players)")
            for i in self.teamBPlayers ?? []  {
                print("\(i._id ?? "") \(i.position?.primary?.codeEn) (\(i.isPlayerInSubtitue))")
            }

            arrAllPlayers.forEachEnumerated { (indx, view) in
                
                if !setFromSubtitues{
                    // Re-store the TeamA arranged positions
                    self.arrArrangedPositionsOfPlayersTeamA.append(view.center)
                }
                var playerB = self.teamBPlayers?.filter({$0.position?.primary?.codeEn == self.dictPositionTag["\(indx + 1)"] })
                
                view.isHidden = true
                if let center = self.arrInitialPositionsOfPlayers[indx] {
                    view.center = center
                }
                var isDoublePosCodePlayers = false // to differentiate position which has same  pos
                
                if let playerFirst = playerB?.first{
                    
                    var player = playerFirst
                    
                    /** ********************************************************************************************** **/
                    
                    if (self.dictPositionTag["\(indx + 1)"]  == "ST") || (self.dictPositionTag["\(indx + 1)"]  == "CB") {
                        
                        isDoublePosCodePlayers = true
                        
                        for playerItem in playerB ?? []{
                            
                            let shouldSkipGoingAhead =  self.checkIfPersonWithHasAlreadyBeenPlacedForPositionsWithSamePositionCode(player: playerItem, shouldSaveCenter: true) // eg center back(cb) and striker(st)
                            
                            /**  if (shouldSkipGoingAhead == false) :- Add the first player at first position while saving the player id. **/
                            if !shouldSkipGoingAhead {
                                player = playerItem
                                player.isHidden = false
                                player.isPlayerInSubtitue = false
                                self.arrteamBSubstituePlayers = self.arrteamBSubstituePlayers.filter{ $0._id != playerItem._id}
                                break
                            }
                            else{
                                /** if (shouldSkipGoingAhead == true) :- This player has already been added earlier at first place.
                                 Case 1 : -  If it is the only player of this position.The we move to the next index of arrAllPlayers.
                                 Case 2 :- If there are more than 1 players then move to the next player of playerA(Array) untill we find the player that has not been added prevoiusly in field.
                                 **/
                                
                                if playerB?.count == 1{
                                    return
                                }
                                else{
                                    continue
                                }
                            }
                        }
                    }
                    
                    /** ********************************************************************************************** **/
                    
                    
                    if !self.isTeamBPlayerAdjustedOnceAccordingToDeviceType{
                        
                        if self.savedTeamFormation?.formationTwo?.formationBy == savedFormationDevice.ios.rawValue{
                            self.adjustPlayerViewPositionIfArrangementSetFromIOS(player: player, view: view)
                        }
                            
                        else if self.savedTeamFormation?.formationTwo?.formationBy == savedFormationDevice.android.rawValue {
                            self.adjustPlayerViewPositionIfArrangementSetFromAndroid(player: player, view: view)
                        }
                    }
                    
                    //save player id according to index
                    self.dictArrangedPlayersIdTeamB[indx] = player._id
                    player.tag = (indx + 1)
                    view.playerIdB = ^player._id
                    self.setDataInEachView(player: player, view: view, isPlayerShieldView: isPlayerShieldView)
                }
                
                /** First Time Subtitute players are appended in array where two players have same position code  **/
                
                // Add player to subtitute if more than one player are of same category except one
                print("Team B players step 2 index \(indx),)")
                for i in self.teamBPlayers ?? []  {
                    print("\(i._id ?? "") \(i.position?.primary?.codeEn) (\(i.isPlayerInSubtitue))")
                }

                if !self.alreadySavedTeamB{
                    if playerB?.count ?? 0 > 1 && !isDoublePosCodePlayers{
                        playerB?.remove(at: 0)
                        for item in playerB ?? [] {
                            
                            let isAlreadyExisting =  self.arrteamBSubstituePlayers.contains(where: { $0._id == item._id})
                            if !isAlreadyExisting{
                                self.arrteamBSubstituePlayers.append(item)
                                //                            self.teamBPlayers?.removeAll(where: {$0._id == item._id})
                                item.isHidden = true
                            }
                        }}
                    
                    if playerB?.count ?? 0 > 2 &&  isDoublePosCodePlayers{
                        for item in playerB ?? [] {
                            if item.isPlayerInSubtitue{
                                let isAlreadyExisting =  self.arrteamBSubstituePlayers.contains(where: { $0._id == item._id})
                                if !isAlreadyExisting{
                                    self.arrteamBSubstituePlayers.append(item)
                                    //                                self.teamBPlayers?.removeAll(where: {$0._id == item._id})
                                    item.isHidden = true
                                }
                            }
                        }}
                }
                
                self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
                self.collectionView.reloadData()
                
                if self.isTeamBPlayerAdjustedOnceAccordingToDeviceType{
                    // Reset the last store arranged position back of team B
                    if let centerPos =  self.arrArrangedPositionsOfPlayersTeamB[indx]{
                        view.center = centerPos
                    }
                }
            }
        }
        
    }
    
//    func setDefaultValueOfPlayers(teamA: Bool, isPlayerShieldView: Bool, setFromSubtitues: Bool) {
//        print("Plot default positions for Team Two")
//        print("Team B players)")
//
//        let teamPlayers = teamA ? teamAPlayers : teamBPlayers
//        let arrVisiblePlayers = teamPlayers?.filter({$0.isHidden == false}) ?? []
//        for i in arrVisiblePlayers ?? []  {
//            print("\(i._id ?? "") \(i.position?.primary?.codeEn) (\(i.isPlayerInSubtitue))")
//        }
//
//        for player in arrVisiblePlayers {
//            let code = player.position?.primary?.codeEn ?? ""
//            var playerView: SortPlayerView!
//
//            if code == "ST" || code == "CB" {
//                  let shouldSkipGoingAhead =  self.checkIfPersonWithHasAlreadyBeenPlacedForPositionsWithSamePositionCode(player: player, shouldSaveCenter: true)
//                if shouldSkipGoingAhead {
//                    playerView = code == "ST" ? arrAllPlayers[10] : arrAllPlayers[3]
//                }
//                else {
//                    playerView = code == "ST" ? arrAllPlayers[9] : arrAllPlayers[2]
//                }
//            }
//            else {
//                guard let indexInSinglePosArr = singlePositionsArr.firstIndex(of: code) else { return }
//                playerView = arrAllPlayers[viewTagsArr[indexInSinglePosArr]]
//            }
//            if playerView == nil { return }
//
//            //save player id according to index
//            player.tag = playerView.tag
//            if teamA {
//                playerView.playerIdA = /player._id
//            }
//            else {
//                playerView.playerIdB = /player._id
//            }
//            self.setDataInEachView(player: player, view: playerView, isPlayerShieldView: isPlayerShieldView)
//
//
//            if self.isTeamBPlayerAdjustedOnceAccordingToDeviceType{
//                // Reset the last store arranged position back of team B
//                if let centerPos =  self.arrArrangedPositionsOfPlayersTeamB[playerView.tag - 1]{
//                    playerView.center = centerPos
//                }
//            }
//        }
//
//        if teamA {
//            teamAPlayers = teamPlayers
//        }
//        else {
//            teamBPlayers = teamPlayers
//        }
//
//        self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
//        self.collectionView.reloadData()
//
//    }
    
    //MARK: - Collection View Setup
    
    func configureCollectionViewSubtitutes() {
        let items:[Any] = []
        subtitutesDataSource = CollectionViewDataSource.init(items: items, collectionView: collectionView, cellIdentifier: "TeamSortingCollectionViewCell", cellHeight: 80.0, cellWidth: 80.0, configureCellBlock:{ (cell, item, indexPath) in
            guard let cell = cell as? TeamSortingCollectionViewCell else {return}
            
            if let val  = item as? JoinedPeople{
                
                cell.isTeamA = self.isTeamA
                cell.playerData = val
                
//                let islistView = self.isTeamA ? ( self.isTeamACardListView ) : ( self.isTeamBCardListView )
                //                  cell.isShieldView = islistView

                
                let teamColor  = self.isTeamA ? ( self.teamColorA ) : ( self.teamColorB)
                
                if let color = teamColor{
                    cell.setImageColor = color
                }
                
                if self.isTeamA{
                     cell.isShieldView = self.isTeamACardListView
                }
                else{
                     cell.isShieldView = self.isTeamBCardListView
                }
                
                
                let doubleTapGesture = UITapGestureRecognizer(target:self, action:#selector(self.detectDoubleTapOnSubtitute))
                
                doubleTapGesture.numberOfTapsRequired = 2
                doubleTapGesture.delaysTouchesBegan = true
                doubleTapGesture.delegate = self
                cell.gestureView.addGestureRecognizer(doubleTapGesture)
                cell.gestureView.tag = ^indexPath?.row
                
            }
        }, aRowSelectedListener: {[weak self] (indexPath, cell) in
            
            
//            if  /self?.isGameOrganiser{
//                self?.didSelectedSubtitutionPlayer(indx: indexPath.row)
//            }
        })
        
        collectionView?.delegate   = subtitutesDataSource
        collectionView?.dataSource = subtitutesDataSource
    }
    
    func didSelectedSubtitutionPlayer(indx:Int){
        
        if isTeamA{
            
            if teamAPlayers?.count ?? 0 >= 11{
                
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message:  "error_11_players".localized, type: .info)
                return
            }
            
            let player = self.arrteamASubstituePlayers[indx]
            player.isHidden = false
            player.isPlayerInSubtitue = false
            
            let hiddenViews = self.arrAllPlayers.filter({$0.isHidden == true})
            
            if let view =  hiddenViews.first{
                view.isHidden = false
                self.setDataInEachView(player: player, view: view, isPlayerShieldView: isTeamACardListView)
                player.isHidden = false
                player.tag = view.tag
                view.playerIdA = ^player._id
                
                if arrOtherPositions.contains(^player.position?.primary?.codeEn) {
                    view.center = self.viewFieldRestrictor.center
                }
                else{
                    let dictItem = dictPositionTag.filter {$0.value == player.position?.primary?.codeEn}
                    let posKey = dictItem.keys.first
                    
                    let posKeyIndx = posKey?.toInt()
                    if let indx = posKeyIndx{
                        if let defaultCenter =  self.arrInitialPositionsOfPlayers[indx - 1]{
                        view.center = defaultCenter
                        }
                    }
                }
                arrArrangedPositionsOfPlayersTeamA[view.tag - 1] = view.center
            }
            print(arrArrangedPositionsOfPlayersTeamA)
            self.teamAPlayers?.append(player)
            
            self.arrteamASubstituePlayers.remove(at: indx)
            self.subtitutesDataSource?.items = self.arrteamASubstituePlayers
            self.collectionView.reloadData()
            
        }
        else{
            
            if teamBPlayers?.count ?? 0 >= 11{
                
                Alerts.shared.show(alert: Alert.alert.getLocalised(), message:  "error_11_players".localized, type: .info)
                return
            }
            
            let player = self.arrteamBSubstituePlayers[indx]
            player.isHidden = false
            player.isPlayerInSubtitue = false
            
            let hiddenViews = self.arrAllPlayers.filter({$0.isHidden == true})
            
            if let view =  hiddenViews.first{
                view.isHidden = false
                self.setDataInEachView(player: player, view: view, isPlayerShieldView: isTeamBCardListView)
                player.isHidden = false
                
                player.tag = view.tag
                view.playerIdB = ^player._id
                
                
                if arrOtherPositions.contains(^player.position?.primary?.codeEn){
                    view.center = self.viewFieldRestrictor.center
                }
                else{
                   
                    let dictItem = dictPositionTag.filter {$0.value == player.position?.primary?.codeEn}
                    let posKey = dictItem.keys.first
                    
                    let posKeyIndx = posKey?.toInt()
                    if let indx = posKeyIndx{
                        
                        if let defaultCenter =  self.arrInitialPositionsOfPlayers[indx - 1]{
                            view.center = defaultCenter
                            
                        }
                    }
                }
                arrArrangedPositionsOfPlayersTeamB[view.tag - 1] = view.center
            }
            
            self.teamBPlayers?.append(player)
            self.arrteamBSubstituePlayers.remove(at: indx)
            self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
            self.collectionView.reloadData()
        }
        
        if ^subtitutesDataSource?.items?.isEmpty{
            subtitutionBoxHeight.constant = 100.0
        }
        else{
            subtitutionBoxHeight.constant = 170.0
        }
        
    }
    
    func setTeamBFromsubtitute(){
        
        
        var listDuplicatePlayers = [JoinedPeople]()
        
        self.arrAllPlayers.forEachEnumerated { (indx, view) in
            
            var playerB = self.teamBPlayers?.filter({$0.position?.primary?.codeEn == self.dictPositionTag["\(indx + 1)"] })
            
            if playerB?.count ?? 0 > 1{
                
                playerB?.removeFirst()
                
                playerB?.forEach({ (player) in
                    
                    let isAlreadyExisting = listDuplicatePlayers.contains(where: { $0._id == player._id})
                    if !isAlreadyExisting{
                        listDuplicatePlayers.append(player)
                    }
                })
            }
            
            
            if !(^playerB?.isEmpty){
                view.isHidden = false
            }
            else{
                view.isHidden = true
            }
            
            
            if let centerPos =  self.arrArrangedPositionsOfPlayersTeamB[indx]{
                view.center = centerPos
            }
        }
        
        //        for item in teamBPlayers ?? []{
        //            if arrOtherPositions.contains(/item.position?.primary?.codeEn){
        //
        //                for (indx,view) in self.arrAllPlayers.enumerated(){
        //
        //                    if view.isHidden{
        //                        view.isHidden = false
        //                        view.lblName.text = "others"
        //                            view.center = CGPoint.init(x: self.viewFieldContainer.centerX, y: self.viewFieldContainer.centerY)
        //                        break
        //                    }
        //                }
        //            }
        //        }
        
        print(listDuplicatePlayers.count)
        
        //                self.arrAllPlayers.forEachEnumerated { (indx, view) in
        //
        //                    if view.isHidden{
        //
        //                        if !listDuplicatePlayers.isEmpty{
        //                            if let centerPos =  self.arrArrangedPositionsOfPlayersTeamB[indx]{
        //                                view.center = centerPos
        //                            }
        //                            view.lblName.text = /listDuplicatePlayers.first?.fullName
        //                           listDuplicatePlayers.removeFirst()
        //                            view.isHidden = false
        //                        }
        //                    }
        //                }
        
        print(listDuplicatePlayers.count)
        
    }
    
    //MARK: - Gesture Recogniser Delegate Method and Drag Observer And Dragging Custom Function
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        
        if let touchView = touch.view{
            debugPrint(touchView.tag)
            self.view.bringSubviewToFront(touchView)
            lastPosition = touchView.center
            self.selectedPlayerTag = touchView.tag
        }
        
        return true
    }
    
    @objc func detectPan(_ recognizer:UIPanGestureRecognizer) {
        
        // made scrolling enabled only if gesture is ended
        self.scrollView.isScrollEnabled = (recognizer.state == .ended)
        
        let translation  = recognizer.translation(in: arrAllPlayers[selectedPlayerTag - 1])
        let movedPoint = CGPoint(x: lastPosition.x + translation.x, y: lastPosition.y + translation.y)
        
        // viewFieldRestrictor is view in storyboard taken as refernce of ground image to contain the player inside of that view
        let fieldFrame = viewFieldRestrictor.frame
        
        if fieldFrame.contains( movedPoint){
            playerDraggedInsideTheRestrictedView(movedPoint: movedPoint)
        }
        else{
            playerDraggedOutsideTheRestrictedView()
        }
    }
    
    @objc func detectLongPress(_ recognizer:UILongPressGestureRecognizer) {
        
        // if remaining one player in field return otherwise show alert
        let viewItemsNotHidden:[SortPlayerView] = arrAllPlayers.filter({$0.isHidden == false})
        if viewItemsNotHidden.count == 1{
            return
        }
        
        UtilityFunctions.showAlertWithYesNo(alert: "alertTitle.alert".localized, message: "formation.askMoving".localized, buttonText: "Yes".localized) {
            self.movePlayerToSubtituteFromDoubleTap()
        }
        
    }
    
    @objc func detectDoubleTapOnSubtitute(_ recognizer:UILongPressGestureRecognizer) {
        if  self.isGameOrganiser{
            self.didSelectedSubtitutionPlayer(indx: ^recognizer.view?.tag)
        }
    }
    
    private func movePlayerToSubtituteFromDoubleTap(){
        
        arrAllPlayers[selectedPlayerTag - 1].isHidden = true
        
        if isTeamA{
            
            let view: SortPlayerView = ^arrAllPlayers.filter({$0.tag == selectedPlayerTag}).first
            
//            for item in self.teamAPlayers ?? []{
//                print(item.position?.primary?.codeEn ?? <#default value#>)
//            }
//
//            let playerA = self.teamAPlayers?.filter({$0.position?.primary?.codeEn == view.lblPos.text })
            
            let playerA = self.teamAPlayers?.filter({$0.tag == view.tag })

            
            playerA?.forEach({ (item) in
                let player  =  arrteamASubstituePlayers.filter({$0._id == item._id})
                if player.isEmpty{
                    print("teamAcountBeforeappending\(arrteamASubstituePlayers.count)")
                    self.arrteamASubstituePlayers.insert(item, at: 0)
                    item.isHidden = true
                    print("teamAcountAfterappending\(arrteamASubstituePlayers.count)")
                    
                  self.teamAPlayers?.removeAll(where: {$0._id == item._id})
                    
                    DispatchQueue.main.async {
                        self.subtitutesDataSource?.items = self.arrteamASubstituePlayers
                        self.isTeamA = true
                        self.collectionView.reloadData()
                    }
                }
            })
        }
        else{
            
            let view: SortPlayerView = ^arrAllPlayers.filter({$0.tag == selectedPlayerTag}).first
            let playerB = self.teamBPlayers?.filter({$0.tag == view.tag })

//            let playerB = self.teamBPlayers?.filter({$0.position?.primary?.codeEn == view.lblPos.text })
            
            playerB?.forEach({ (item) in
                let player  =  arrteamBSubstituePlayers.filter({$0._id == item._id})
                if player.isEmpty{
                    print("teamAcountBeforeappending\(arrteamBSubstituePlayers.count)")
                    self.arrteamBSubstituePlayers.insert(item, at: 0)
                    item.isHidden = true
                    print("teamAcountAfterappending\(arrteamBSubstituePlayers.count)")
                    
                    self.teamBPlayers?.removeAll(where: {$0._id == item._id})
                    self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
                    self.collectionView.reloadData()
                }
            })
        }
        
        if !(^subtitutesDataSource?.items?.isEmpty){
            subtitutionBoxHeight.constant = 100.0
        }
        else{
            subtitutionBoxHeight.constant = 170.0

        }
    }
    
    private func playerDraggedInsideTheRestrictedView(movedPoint:CGPoint){
        arrAllPlayers[selectedPlayerTag - 1].center = movedPoint
        lastAcceptedPosition = movedPoint
        
        // update frame of dragged view in Array of arranged players
        if isTeamA{
            arrArrangedPositionsOfPlayersTeamA[selectedPlayerTag - 1] = lastAcceptedPosition
        }
        else{
            arrArrangedPositionsOfPlayersTeamB[selectedPlayerTag - 1] = lastAcceptedPosition
        }
    }
    
    private func playerDraggedOutsideTheRestrictedView(){
        
        // if dragged outside reset the view center to last accepted position
        if let lastAcceptedPosition = self.lastAcceptedPosition{
            arrAllPlayers[selectedPlayerTag - 1].center = CGPoint(x: lastAcceptedPosition.x , y: lastAcceptedPosition.y)
        }
    }
    
    //MARK: - IBActions
    
    @IBAction func actionBack(_ sender: Any) {
        ez.topMostVC?.popVC()
    }
    
    @IBAction func actionTeamBSelection(_ sender: UIButton) {
        if !isTeamA {
            return
        }
        isTeamA = false
        
        self.teamBSetupOnSliderAction(sender)
        
    }
    
    func teamBSetupOnSliderAction(_ sender: UIButton){
        scrollTeamSelector(val: Double(sender.frame.width))
        
        var playersA = [PlayerSave]()
        
        arrAllPlayers.forEachEnumerated { (indx, view) in
            if !view.isHidden{
                
                let point = self.arrArrangedPositionsOfPlayersTeamA[indx]
                print("point ========= \(point)")
                let playerId = view.playerIdA
                playersA.append(PlayerSave.init(playerId: playerId , x: Int(point?.x ?? 0.0), y: Int(point?.y ?? 0.0)))
            }
        }
        
        let subtitueIdsA = self.arrteamASubstituePlayers.map({/$0._id})
        
        self.objFormationOne = ["players" : playersA.toJSON(),"substitutes" : subtitueIdsA, "formationBy" : "IOS", "height" : ez.screenHeight, "width" : ez.screenWidth] as [String : AnyObject]
        
        if !isTeamBPlayerAdjustedOnceAccordingToDeviceType{
            self.setPlayersTeamB(isPlayerShieldView: isTeamBCardListView, setFromSubtitues: false)
            
        }
        else{
            
            arrAllPlayers.forEach { (view) in
                view.isHidden = true
            }
            
            for (indx,view) in arrAllPlayers.enumerated(){
                view.isHidden = true
                
                let player = self.teamBPlayers?.filter({$0.tag == view.tag})
                
                if !(^player?.isEmpty){
                    
                    if let play = player?.first{
                        self.setDataInEachView(player: play, view: view, isPlayerShieldView: isTeamBCardListView)
                        view.center = arrArrangedPositionsOfPlayersTeamB[indx] ?? self.viewFieldRestrictor.center
                        view.setNeedsLayout()
                        view.layoutSubviews()
                    }
                }
            }
        }
        
        self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
        
        if ^self.subtitutesDataSource?.items?.isEmpty{
            subtitutionBoxHeight.constant = 100.0
        }
        else{
            subtitutionBoxHeight.constant = 170.0
        }
        self.collectionView.reloadData()
        btnToggler.isSelected = isTeamBCardListView
    }
    
    
    @IBAction func actionTeamASelection(_ sender: UIButton) {
        if isTeamA {
            return
        }
        isTeamA = true
        self.teamASetupOnSliderAction(sender, saveTeamBCoordinate: true)
        
        DispatchQueue.main.async {
            self.isTeamA = true
            self.teamASetupOnSliderAction(sender, saveTeamBCoordinate: false)
        }
    }
    
    func teamASetupOnSliderAction(_ sender: UIButton, saveTeamBCoordinate : Bool){
        scrollTeamSelector(val:0)

        var playersB = [PlayerSave]()
        
        arrAllPlayers.forEachEnumerated { (indx, view) in
            if !view.isHidden{
                let point = self.arrArrangedPositionsOfPlayersTeamB[indx]
                let playerId = view.playerIdB
                playersB.append(PlayerSave.init(playerId: playerId , x: Int(point?.x ?? 0.0), y: Int(point?.y ?? 0.0)))
            }
        }
        let subtitueIdsB = self.arrteamBSubstituePlayers.map({/$0._id})
        
        objFormationTwo = ["players" : playersB.toJSON(),"substitutes" : subtitueIdsB ,  "formationBy" : "IOS", "height" : ez.screenHeight, "width" : ez.screenWidth] as [String : AnyObject]
        
        
        
        arrAllPlayers.forEach { (view) in
            view.isHidden = true
        }
        
        if saveTeamBCoordinate{
        self.arrArrangedPositionsOfPlayersTeamB = []
        }
        
        
        for (indx,view) in arrAllPlayers.enumerated(){
            view.isHidden = true
            
            if saveTeamBCoordinate{
                print(view.center)
                self.arrArrangedPositionsOfPlayersTeamB.append(view.center)
            }
           
            
            let player = self.teamAPlayers?.filter({$0.tag == view.tag})
            
            if !(^player?.isEmpty){
                
                if let play = player?.first{
                    self.setDataInEachView(player: play, view: view, isPlayerShieldView: isTeamACardListView)
                    view.center = arrArrangedPositionsOfPlayersTeamA[indx] ?? self.viewFieldRestrictor.center
                }
            }
        }
        
        self.subtitutesDataSource?.items = self.arrteamASubstituePlayers
        
        if ^self.subtitutesDataSource?.items?.isEmpty{
            subtitutionBoxHeight.constant = 100.0
        }
        else{
            subtitutionBoxHeight.constant = 170.0
        }
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//            self.collectionView.reloadData()
//        }
        DispatchQueue.main.async {
            self.collectionView.reloadData()

        }

        btnToggler.isSelected = isTeamACardListView
        
        
    }
    
    @IBAction func actionListCardViewAction(_ sender: UIButton) {
        
        if isTeamA {
            sender.isSelected = !sender.isSelected
            isTeamACardListView = sender.isSelected
            isTeamA = false
            self.teamBSetupOnSliderAction(sender)
            self.actionTeamASelection(btnTeamASelector)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.subtitutesDataSource?.items = self.arrteamASubstituePlayers
                self.collectionView.reloadData()
            }
            
        }
        else{
            sender.isSelected = !sender.isSelected
            isTeamBCardListView = sender.isSelected
            
            self.teamASetupOnSliderAction(sender, saveTeamBCoordinate: false)
            isTeamA = true
            self.actionTeamBSelection(btnTeamBSelector)
            self.isTeamA = false
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
               
                self.subtitutesDataSource?.items = self.arrteamBSubstituePlayers
                self.collectionView.reloadData()
            }
        }
    }
    
    @IBAction func actionSaveTeamFormation(_ sender: Any) {
        
        if isTeamA{
            
            var playersA = [PlayerSave]()
           
            
            arrAllPlayers.forEachEnumerated { (indx, view) in
                if !view.isHidden{
//                    print("actual center \(view.center)")
//                    print(" arrangedCenter \(self.arrArrangedPositionsOfPlayersTeamA[indx])")
//                    let point = self.arrArrangedPositionsOfPlayersTeamA[indx]
                    let point = view.center
                    let playerId = view.playerIdA
                    playersA.append(PlayerSave.init(playerId: playerId , x: Int(point.x), y: Int(point.y)))
                    
                    self.centerX =  Int(point.x)
                    self.centerY = Int(point.y)
                }
            }
            
            let subtitueIdsA = self.arrteamASubstituePlayers.map({/$0._id})
            
            objFormationOne = ["players" : playersA.toJSON(),"substitutes" : subtitueIdsA, "formationBy" : "IOS", "height" : ez.screenHeight, "width" : ez.screenWidth] as [String : AnyObject]
            
            if alreadySavedTeamA && alreadySavedTeamB{
                self.view.bringSubviewToFront(notificationRequestPopup)
                notificationRequestPopup.isHidden = false
            }
                
            else if alreadySavedTeamB{
                self.view.bringSubviewToFront(notificationRequestPopup)
                notificationRequestPopup.isHidden = false
            }
            else{
                self.saveTeamFormationA(formationOne: objFormationOne, isPush: false, centerX: centerX, centerY: centerY)
            }
        }
        else{
            var playersB = [PlayerSave]()
          
            arrAllPlayers.forEachEnumerated { (indx, view) in
                if !view.isHidden{
//                    let point = self.arrArrangedPositionsOfPlayersTeamB[indx]
                    let point = view.center

                    let playerId = view.playerIdB
                    playersB.append(PlayerSave.init(playerId: playerId , x: Int(point.x), y: Int(point.y)))
                    
                    self.centerX =  Int(point.x)
                    self.centerY = Int(point.y)
                }
            }
            let subtitueIdsB = self.arrteamBSubstituePlayers.map({/$0._id})
            
            objFormationTwo = ["players" : playersB.toJSON(),"substitutes" : subtitueIdsB ,  "formationBy" : "IOS", "height" : ez.screenHeight, "width" : ez.screenWidth] as [String : AnyObject]
            
            if alreadySavedTeamA && alreadySavedTeamB{
                self.view.bringSubviewToFront(notificationRequestPopup)
                notificationRequestPopup.isHidden = false
            }
            else if alreadySavedTeamA{
                self.view.bringSubviewToFront(notificationRequestPopup)
                notificationRequestPopup.isHidden = false
            }
            else{
                self.saveTeamFormationB( formationTwo: objFormationTwo, isPush: false,centerX: centerX, centerY: centerY)
            }
            
        }
        
        
        //        self.saveTeamFormationA(formationOne: objFormationOne, isPush: false)
        //        self.saveTeamFormationB( formationTwo: objFormationTwo, isPush: false )
        //
        //
        //        if alreadySavedTeamA && alreadySavedTeamB{
        //            self.view.bringSubviewToFront(notificationRequestPopup)
        //            notificationRequestPopup.isHidden = false
        //        }
        
    }
    
    @IBAction func actionNotificationYes(_ sender: Any) {
        
        notificationRequestPopup.isHidden = true
        
        let _ = isTeamA ? ( self.saveTeamFormationA(formationOne: objFormationOne, isPush: true, centerX: centerX, centerY: centerY)) : ( self.saveTeamFormationB( formationTwo: objFormationTwo, isPush: true, centerX: centerX, centerY: centerY ))
    }
    
    @IBAction func actionNotificationNo(_ sender: Any) {
        notificationRequestPopup.isHidden = true
        
        let _ = isTeamA ? ( self.saveTeamFormationA(formationOne: objFormationOne, isPush: false, centerX: centerX, centerY: centerY)) : ( self.saveTeamFormationB( formationTwo: objFormationTwo, isPush: false,centerX: centerX, centerY: centerY))
    }
    
    
    //MARK: - Navigation
    
    //MARK: - Network Manager Calls
    
    func saveTeamFormationA(formationOne:[String : AnyObject]?, isPush :Bool, centerX: Int, centerY: Int){
        
        APIManager.shared.request(with: GameEndPoint.sendTeamFormation(gameId: ^gameDetails?.data?._id, formationOne: getTeamJson(jsonObj: formationOne as AnyObject) as AnyObject  , formationTwo: nil, isPush: (isPush ? "True" : "false"), centerX: centerX, centerY: centerY), completion: { (resp) in
            print(resp)
            self.gameDetails?.data?.formationOne = true
            self.alreadySavedTeamA = true
            DispatchQueue.main.async {
                self.actionTeamBSelection(self.btnTeamBSelector)
            }
        }, loader: true)
        
    }
    
    func saveTeamFormationB(formationTwo:[String : AnyObject]?, isPush : Bool, centerX: Int, centerY: Int){
        
        APIManager.shared.request(with: GameEndPoint.sendTeamFormation(gameId: ^gameDetails?.data?._id, formationOne: nil  , formationTwo: getTeamJson(jsonObj: formationTwo as AnyObject) as AnyObject, isPush: (isPush ? "True" : "false"), centerX: centerX, centerY: centerY), completion: { (resp) in
            print(resp)
            self.gameDetails?.data?.formationTwo = true
            self.alreadySavedTeamB = true
            self.popBack(toControllerType: GameDetailPlayerNewVC.self)
        }, loader: true)
    }
    
    func getTeamJson(jsonObj: AnyObject) -> String {
        guard let data = try? JSONSerialization.data(withJSONObject: jsonObj, options: []) else {
            return ""
        }
        return /String(data: data, encoding: String.Encoding.utf8)
    }
}

//MARK: - Navigation Pop VC
extension TeamFormationViewController{
    
    
    func popBack<T: UIViewController>(toControllerType: T.Type) {
        if var viewControllers: [UIViewController] = self.navigationController?.viewControllers {
            viewControllers = viewControllers.reversed()
            for currentViewController in viewControllers {
                if currentViewController .isKind(of: toControllerType) {
                    self.navigationController?.popToViewController(currentViewController, animated: true)
                    break
                }
            }
        }
    }

}


//extension UIScrollView {
//
//    override open func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
//        self.next?.touchesBegan(touches, with: event)
//        print("touchesBegan")
//    }
//
//    override open func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
//        self.next?.touchesMoved(touches, with: event)
//        print("touchesMoved")
//    }
//
//    override open func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
//        self.next?.touchesEnded(touches, with: event)
//        print("touchesEnded")
//    }
//
//}
