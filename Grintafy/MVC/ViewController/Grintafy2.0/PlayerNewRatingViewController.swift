
import UIKit
import ObjectMapper

class RateRequestPlayer: Mappable {
    var playerId: String? = ""
    var speed: Double? = 0
    var shooting: Double? = 0
    var dribbling: Double? = 0
    var goalKeeping: Double? = 0
    var defense: Double? = 0
    var passing: Double? = 0
    var stamina: Double? = 0
    var attitude: Double? = 0
    var average: Double? = 0.0

    required init?(map: Map) {}
    
    init(){
        
    }

    func mapping(map: Map) {
        playerId <- map["playerId"]
        speed <- map["speed"]
        shooting <- map["shooting"]
        dribbling <- map["dribbling"]
        goalKeeping <- map["goalKeeping"]
        defense <- map["defense"]
        passing <- map["passing"]
        stamina <- map["stamina"]
        attitude <- map["attitude"]
        average <- map["average"]
    }
}

class PlayerNewRatingViewController: BaseViewController {

    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var btnPrevious: UIButton!
    @IBOutlet weak var lblRatePlayersText: UILabel!
 //   @IBOutlet weak var lblRateDetailsText: UILabel!
    @IBOutlet weak var btnFinishRate: UIButton!
    
    
    @IBOutlet weak var pagerView: FSPagerView!{
        didSet{
            
            let width:CGFloat = UIScreen.main.bounds.width - 72//92
            let height:CGFloat = 550//400
            
            
            pagerView?.itemSize = CGSize(width: width, height: height)
            pagerView?.interitemSpacing = 0
            pagerView?.transformer = FSPagerViewTransformer(type: .linear)

            
            let nib = UINib(nibName: RatePlayersFSPagerViewCell.className, bundle: nil)
            
            self.pagerView?.register(nib, forCellWithReuseIdentifier: RatePlayersFSPagerViewCell.className)

        }
    }
    
    var playerRated: ((_ success: Bool) -> Void)?
    private var gameId:String?{
        get{
            return gameDetailModel?.data?._id
        }
    }
    var gameDetailModel:GameDetailModel?
    var arrayPlayers:[RateListData]? = nil{
        didSet{
            pagerView.reloadData()
        }
    }
    var updateRateClouser:((Bool)->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        if L102Language.isRTL {
            btnNext.transform = CGAffineTransform(scaleX: -1, y: 1)
            btnPrevious.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        lblRatePlayersText?.text = "Rate PlayersNew".localized
     //   lblRateDetailsText?.text = "Rate with details".localized
        btnFinishRate?.setTitle("Finish Rating".localized, for: .normal)
        pagerView.isScrollEnabled = false
        pagerView.delegate = self
        pagerView.dataSource = self

        apiGetPlayerListing()
    }
    
    
    @IBAction func didTapNext(_ sender: Any) {
        
        if self.pagerView.currentIndex < (^self.arrayPlayers?.count - 1){
            
            self.pagerView.scrollToItem(at: self.pagerView.currentIndex + 1, animated: true)

        }
        
    }
    
    @IBAction func didTapPrevious(_ sender: Any) {
        
        if (self.pagerView.currentIndex > 0) {
            
            self.pagerView.scrollToItem(at: self.pagerView.currentIndex - 1, animated: true)

        }
    }
    
    @IBAction func didTapFinishRating(_ sender: Any) {
        
        
        apiPostRating()
        
    }
    
}

extension PlayerNewRatingViewController:FSPagerViewDelegate,FSPagerViewDataSource{
    
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return ^self.arrayPlayers?.count
    }
    
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: RatePlayersFSPagerViewCell.className, at: index) as! RatePlayersFSPagerViewCell
        cell.setData(data: self.arrayPlayers?[index].playerId)
//        cell.configureCell(data: gameDetailModel?.data?.createdBy)
        return cell
    }
    

    func pagerViewDidScroll(_ pagerView: FSPagerView) {
        let index = pagerView.centermostIndexPath.row
        debugPrint(index)
      
    }
  
    
    
}

extension PlayerNewRatingViewController{
    
    func apiGetPlayerListing() {
        
        APIManager.shared.request(with: GameEndPoint.getRateList(gameId: gameId), completion: {[weak self] (response) in
            
            switch response {
                
            case .success(let responseValue) :
                guard let response = responseValue as? RatePlayerList else { return }
                guard let list = response.data else {return}

                self?.arrayPlayers = list
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        }, loader: true)
    }
    
    func apiPostRating() {
        
        var listPlayersForRating:[RateRequestPlayer]? = []
       
        
        self.arrayPlayers?.forEach({ ratePlayer in
            
            setData(ratePlayer: ratePlayer)
            
        })
        
        func setData(ratePlayer:RateListData){
            
            if ((ratePlayer.playerId?.quickRatingStar != 0) || (ratePlayer.playerId?.speed != 0) || (ratePlayer.playerId?.shooting != 0) || (ratePlayer.playerId?.dribbling != 0) || (ratePlayer.playerId?.passing != 0) || (ratePlayer.playerId?.stamina != 0) || (ratePlayer.playerId?.attitude != 0) || (ratePlayer.playerId?.defence != 0) || (ratePlayer.playerId?.goalKeeping != 0)) {
                
                var primaryPositionCode = ^ratePlayer.playerId?.position?.primary?.codeEn
                var secondaryPositionCode = ^ratePlayer.playerId?.position?.secondary?.codeEn
                
                var isDefenceShow = (primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
                var isGoalKeepingShow = (primaryPositionCode == "GK" || secondaryPositionCode == "GK")
                
                var data = RateRequestPlayer()
                data.playerId = ratePlayer.playerId?._id
                data.speed = ^ratePlayer.playerId?.isSeeMoreDetailOn ? ratePlayer.playerId?.speed.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                data.shooting = ^ratePlayer.playerId?.isSeeMoreDetailOn ? ratePlayer.playerId?.shooting.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                data.dribbling = ^ratePlayer.playerId?.isSeeMoreDetailOn ? ratePlayer.playerId?.dribbling.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                data.passing =  ^ratePlayer.playerId?.isSeeMoreDetailOn ? ratePlayer.playerId?.passing.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                data.stamina = ^ratePlayer.playerId?.isSeeMoreDetailOn ? ratePlayer.playerId?.stamina.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                data.attitude = ^ratePlayer.playerId?.isSeeMoreDetailOn ? ratePlayer.playerId?.attitude.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                data.defense = ^ratePlayer.playerId?.isSeeMoreDetailOn ? (isDefenceShow ? ratePlayer.playerId?.defence.getTwoDecimalValue() : nil) : isDefenceShow ? ratePlayer.playerId?.quickRatingStar : nil
                data.goalKeeping = ^ratePlayer.playerId?.isSeeMoreDetailOn ? (isGoalKeepingShow ? ratePlayer.playerId?.goalKeeping.getTwoDecimalValue() : nil) : isDefenceShow ? ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue() : nil
                
                var total = ^data.speed + ^data.shooting + ^data.dribbling + ^data.passing + ^data.stamina + ^data.attitude + ^data.defense + ^data.goalKeeping
                
                var totalSkillsCount:Double = 8
                
                if (data.defense == nil){
                    totalSkillsCount -= 1
                }
                
                if (data.goalKeeping == nil){
                    totalSkillsCount -= 1
                }
                
                let avgRating = total/totalSkillsCount

                
                data.average = ^ratePlayer.playerId?.isSeeMoreDetailOn ? avgRating.getTwoDecimalValue() : ratePlayer.playerId?.quickRatingStar.getTwoDecimalValue()
                
                listPlayersForRating?.append(data)
            }
            
        }
        
        
        if (^listPlayersForRating?.isEmpty){
            
            Alerts.shared.show(alert: "Alert", message: "Rating cannot be zero", type: .info)
            return
        }
        
        do {
            // Convert array of RateRequestPlayer objects to JSON object list
            if let jsonList = try listPlayersForRating?.toJSON() {
                // Now you have the JSON object list
                print("JSON Object List: \(jsonList)")
                
                do {
                    let jsonData = try JSONSerialization.data(withJSONObject: jsonList, options: .prettyPrinted)
                    
                    if let jsonString = String(data: jsonData, encoding: .utf8) {
                        print("JSON String: \(jsonString)")
                        
                        
                        APIManager.shared.request(with: GameEndPoint.ratePlayersV2(players: jsonString, gameId: gameId), completion: {[weak self] (response) in

                            switch response {
                            case .success(let responseValue) :
                                var dataValue = responseValue as? [String:Any]
                                var data = dataValue?["data"] as? [String:Any]
                                let playersRated = data?["playersRated"] as? Bool
                                print("playersRated",playersRated)
                                self?.updateRateClouser?(playersRated ?? false)
                                self?.popVC()
                                break
                                
                            case.failure(let str, let msg):
                                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
                            }
                        }, loader: true)
                        
                        // Now you have the JSON string representation of your array of dictionaries
                    }
                } catch {
                    print("Error converting to JSON string: \(error)")
                }
                
                
                
                
            }
        } catch {
            print("Error converting to JSON: \(error)")
        }
        
        

    }
    
}
