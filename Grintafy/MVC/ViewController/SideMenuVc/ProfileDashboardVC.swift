
//
//  ProfileDashboardVC.swift
//  Grintafy
//
//  Created by Apple on 23/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import Charts
import EZSwiftExtensions
import DropDown
import SideMenu

class ProfileDashboardVC: UIViewController,ChartViewDelegate {
    
    @IBOutlet weak var scrollViewSubscription: UIScrollView!
    @IBOutlet weak var scrollViewDash: UIScrollView!
    @IBOutlet weak var btnSubscribe: UIButton!
    @IBOutlet weak var viewGrintafyPlus: UIView!
    @IBOutlet weak var lblGrintafyPlusActive: UILabel!
    @IBOutlet weak var viewSubscribe: UIView!
    @IBOutlet weak var lblPositionRank: UILabel!
    @IBOutlet weak var stackViewRanking2: UIStackView!
    @IBOutlet weak var stackViewRanking1: UIStackView!
    @IBOutlet weak var imageViewFlagLocation: UIImageView!
    @IBOutlet weak var imageViewFlagNationality: UIImageView!
    @IBOutlet var lblMsgRanking: [UILabel]!
    @IBOutlet weak var lblNoRating: UILabel!
    @IBOutlet weak var lblNoYOB: UILabel!
    @IBOutlet weak var lblNoPosition: UILabel!
    @IBOutlet weak var lblNoLocation: UILabel!
    @IBOutlet weak var lblNoNationality: UILabel!
    @IBOutlet weak var lblNoWorldWide: UILabel!
    //MARK:- OUTLETS
    @IBOutlet weak var lineGraphView1: LineChartView!
    @IBOutlet weak var lineGraphView2: LineChartView!
    @IBOutlet weak var lineGraphView3: LineChartView!
    @IBOutlet weak var pieChartView: PieChartView!
    
    @IBOutlet weak var lblAvgGamesMonthly: UILabel!
    @IBOutlet weak var lblAvgRatingPergame: UILabel!
    @IBOutlet weak var lblFavoriteDay: UILabel!
    @IBOutlet weak var lblFavTime: UILabel!
    
    @IBOutlet weak var lblAvgGameMonthlyText: UILabel!
    @IBOutlet weak var lblRatingPerGameTxt: UILabel!
    @IBOutlet weak var lblFavDayTxt: UILabel!
    @IBOutlet weak var lblFavTimeTxt: UILabel!
    
    @IBOutlet weak var imgCheckNumberOfGame: UIImageView!
    @IBOutlet weak var imgMyRatingAverage: UIImageView!
    @IBOutlet weak var imgOthersRatingAverage: UIImageView!
    @IBOutlet weak var imgCheckGamesPerTime: UIImageView!
    @IBOutlet weak var btnCompareNoOfGames: UIButton!
    @IBOutlet weak var btnCompareGamePerTime: UIButton!
    @IBOutlet var infoView: UIView!
    
    @IBOutlet weak var viewRanking: UIView!
    @IBOutlet weak var emptyView1: UIView!
    @IBOutlet weak var emptyView2: UIView!
    @IBOutlet weak var emptyView3: UIView!
    @IBOutlet weak var emptyView4: UIView!
    
    @IBOutlet weak var lblAvgText1: UILabel!
    @IBOutlet weak var lblAvgText2: UILabel!
    @IBOutlet weak var lblAnchor1: UILabel!
    @IBOutlet weak var lblAnchor3: UILabel!
    @IBOutlet weak var lblAnchor4: UILabel!
    
    @IBOutlet weak var lblAnchor2: UILabel!
    @IBOutlet weak var btnNoOfGamesDropDownButton: UIButton!
    
    @IBOutlet weak var lblRankingText: UILabel!
    @IBOutlet weak var lblWorldWideTxt: UILabel!
    @IBOutlet weak var lblNationTxtt: UILabel!
    @IBOutlet weak var lblCountryTxtt: UILabel!
    @IBOutlet weak var lblPostinTxttt: UILabel!
    @IBOutlet weak var lblRatingtxxxtt: UILabel!
    @IBOutlet weak var lblYearTxtt: UILabel!
    @IBOutlet weak var lblYearUperTxt: UILabel!
    @IBOutlet weak var lblRatingUperTxt: UILabel!
    @IBOutlet weak var lblNoOfGameCompare: UILabel!
    @IBOutlet weak var lblGamePerTimeCompare: UILabel!
    
    //MARK:- PROPERTIES
    
    let dropDown = DropDown()
    let arrGameNoGraphSelectionValues = ["lastWeek","lastMonth","lastYear"]
    let arrOtherGraphSelectionValues = ["10","20","all"]
    let arrXAxisLabelsGamesPerTime = ["12-4AM","4-8AM","8-12PM","12-4PM","4-8PM","8-12AM"]
    var isComparingNoOfGames = false
    var isComparingGamePerTime = false
    var isWeekDaysNumberOfGames = true
    var isDataExistNoOfGamesMonth = true
    var isDataExistNoOfGamesYear = true
    var clouserScroll:(()->())?
    
    struct dropDownPositions {
        static var noOfgames = 0
        static var gamePerTime = 0
    }
    
    var profileModel : Profilemodel?{
        didSet{
            setRankData()
        }
    }
    var dashBoarddata : DataDashBoard?{
        didSet{
            self.setDataInView()
        }
    }
    deinit {
        debugPrint("Deinit ", self.className)
        NotificationCenter.default.removeObserver(self)
    }
    //MARK:- VIEW LIFE CYCLE
    
    override func viewDidLoad() {
        super.viewDidLoad()
        (SideMenuManager.default.rightMenuNavigationController) = nil
        (SideMenuManager.default.leftMenuNavigationController) = nil
        self.ViewSetup()
       // clouserScroll?()
        scrollViewDash.delegate = self
        scrollViewSubscription.delegate = self
       // btnSubscribe?.setGrintafyPlusColor()
        btnSubscribe?.setTitle("Subscribe to Grintafy+".localized, for: .normal)
        lblRankingText?.text = "Ranking".localized
        lblWorldWideTxt?.text = "Worldwide".localized
        lblNationTxtt?.text = "Nation".localized
        lblCountryTxtt?.text = "Country".localized
        lblPostinTxttt?.text = "Position".localized
        lblRatingtxxxtt?.text = "Rating".localized
        lblYearTxtt?.text = "Year of Birth".localized
        
        
        
        if L102Language.isRTL{         
            lblAvgGamesMonthly.textAlignment = .right
            lblAvgRatingPergame.textAlignment = .right
            lblFavoriteDay.textAlignment = .right
            lblFavTime.textAlignment = .right
            
            lblAvgGameMonthlyText.textAlignment = .right
            lblRatingPerGameTxt.textAlignment = .right
            lblFavDayTxt.textAlignment = .right
            lblFavTimeTxt.textAlignment = .right
        }
        
        lblAvgGameMonthlyText.text = "Avr. Games\nMonthly".localized
        lblRatingPerGameTxt.text = "Avr. Rating\nPer Game".localized
        lblFavDayTxt.text = "Favourite\nDay".localized
        lblFavTimeTxt.text = "Favourite\nTime".localized
        
        
        
        viewGrintafyPlus.isHidden = UserSingleton.shared.isShowGrintafyPlusActiveLabel == false
        lblGrintafyPlusActive.setGrintafyPlusGradient()
        viewSubscribe.isHidden = ^UserSingleton.shared.menuModal?.gplus?.grintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false
        scrollViewSubscription.isHidden = ^UserSingleton.shared.menuModal?.gplus?.grintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false
        setRankData()
        
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        scrollViewSubscription.isHidden = ^UserSingleton.shared.menuModal?.gplus?.grintafyPlus || UserSingleton.shared.isGrintafyPlusAvail == false
    }
    
    public func setRankData(){
        
        let isNeedToShowRanking = ^profileModel?.data?.stats?.gameStats?.gamePlayed > 0 && profileModel?.data?.worldRank != nil
        
        stackViewRanking1?.isHidden = !isNeedToShowRanking
        stackViewRanking2?.isHidden = !isNeedToShowRanking
        viewRanking?.isHidden = !isNeedToShowRanking
        
        lblNoWorldWide?.text = "#" + ^profileModel?.data?.worldRank?.roundedWithAbbreviations
        lblNoRating?.text = "#" + ^profileModel?.data?.ratingRank?.roundedWithAbbreviations
        let dataRatingAverage = (Float(^profileModel?.data?.rating) ?? 0.0) * 20
        lblRatingUperTxt?.text = String(dataRatingAverage.double.clean)
        lblNoYOB?.text = "#" + ^profileModel?.data?.birthRank?.roundedWithAbbreviations
        lblYearUperTxt?.text = String(^profileModel?.data?.birthYear)
        lblNoPosition?.text = "#" + ^profileModel?.data?.positionRank?.roundedWithAbbreviations
        lblNoLocation?.text = "#" + ^profileModel?.data?.countryRank?.roundedWithAbbreviations
        lblNoNationality?.text = "#" + ^profileModel?.data?.nationalityRank?.roundedWithAbbreviations
        
        
        let national = L102Language.isRTL ? ^profileModel?.data?.nationality?.nameArabic : ^profileModel?.data?.nationality?.name
        
//        lblMsgRanking?[0].text = ^profileModel?.data?.worldLabel
//        lblMsgRanking?[1].text = ^profileModel?.data?.nationalityLabel + " " + ^national
//        lblMsgRanking?[2].text = ^profileModel?.data?.countryLabel
//        lblMsgRanking?[3].text = ^profileModel?.data?.positionLabel
//        lblMsgRanking?[4].text = ^profileModel?.data?.birthLabel
//        lblMsgRanking?[5].text = ^profileModel?.data?.ratingLabel
        
        lblPositionRank?.text = L102Language.isRTL ? ^profileModel?.data?.position?.primary?.codeAr : ^profileModel?.data?.position?.primary?.codeEn
        imageViewFlagLocation?.cornerRadius = (imageViewFlagLocation?.frame.size.width ?? 0) / 2
        imageViewFlagLocation?.image = profileModel?.data?.country?.flag
        imageViewFlagNationality?.image = profileModel?.data?.nationality2?.flag
        imageViewFlagNationality?.cornerRadius = (imageViewFlagNationality?.frame.size.width ?? 0) / 2
        
    }
    
    //MARK: => Custom Methods
    
    private func ViewSetup(){
        self.setupGraphs()
        self.dropDownSetup()
    }
    
    private func dropDownSetup(){
        dropDown.backgroundColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        dropDown.textColor =  #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        dropDown.bottomOffset = CGPoint(x: 0.0, y: 30.0)
        dropDown.cellHeight = 30.0
        dropDown.textFont = R.font.circularStdMedium(size: 12.0)!
    }
    
    private func setupGraphs(){
        
        ez.runThisAfterDelay(seconds: 1) {
            
            self.viewSetupForLineGraph(view: self.lineGraphView1, name: lineChartType.numberOfGames)
            self.viewSetupForLineGraph(view: self.lineGraphView2, name: lineChartType.averageOfGames)
            self.viewSetupForLineGraph(view: self.lineGraphView3, name: lineChartType.gamesPerTime)
            self.setUpPieChart()
            
        }
        
     
    }
    
    private  func createDataEntriesForLineChart(view:LineChartView, chartType:lineChartType){
        
        switch chartType{
            
        case .numberOfGames:
            
            var allEntries = [[ChartDataEntry]]()
            
            let arrNoOfGames = self.dashBoarddata?.gamesGraph?.compactMap({$0.games})
            var  valuesNoOfGames = (0..<(^arrNoOfGames?.count)).map { (i) -> ChartDataEntry in
                return ChartDataEntry(x: Double(i), y: Double(^arrNoOfGames?[i]) , icon: nil)
            }
            if ^arrNoOfGames?.count > 0 {
                valuesNoOfGames.insert(ChartDataEntry(x: 0.0, y: Double(^arrNoOfGames?[0]) , icon: nil), at: 0)
                allEntries.append(valuesNoOfGames)
            }
            
            
            if isComparingNoOfGames{
                let arrNoOfGamesOther = self.dashBoarddata?.myGamesGraph?.compactMap({$0.games})
                var  valuesNoOfGamesOther = (0..<(^arrNoOfGamesOther?.count)).map { (i) -> ChartDataEntry in
                    return ChartDataEntry(x: Double(i), y: Double(^arrNoOfGamesOther?[i]) , icon: nil)
                }
                valuesNoOfGamesOther.insert(ChartDataEntry(x: 0.0, y: Double(^arrNoOfGames?[0]) , icon: nil), at: 0)
                
                allEntries.append(valuesNoOfGamesOther)
            }
            
            let xAxis = view.xAxis
            
            let arrAxisLabels = self.dashBoarddata?.gamesGraph?.compactMap({ value -> String in
                
                if isWeekDaysNumberOfGames{
                    if let day =  value.day?.day,let month = value.day?.month,let year = value.day?.year{
                        let str = "\(day)-\(month)-\(year)"
                        let date = str.stringToDateWithFormat(format: "dd-MM-yyyy")
                        let dateFormatter = DateFormatter()
                        dateFormatter.locale = Locale(identifier:  L102Language.currentAppleLanguage())
                        dateFormatter.dateFormat = "EEEE"
                        let dayInWeek = dateFormatter.string(from: date)
                        return dayInWeek//[0..<3]
                    }
                }
                
                if let _ = value.day?.day{
                    
                    if L102Language.isRTL {
                        let indx = ^value.day?.month
                        let arr =  Arrays.monthArabic.get()
                        return  "\(^value.day?.day) \(arr[indx - 1])"
                    }
                    return  "\(^value.day?.day) \(^DashBoardMonth.init(rawValue: ^value.day?.month)?.getMonth())"
                }
                
                if let indx = value.day?.month{
                    if L102Language.isRTL {
                        let arr =  Arrays.monthArabic.get()
                        return  arr[indx - 1]
                    }
                    return  "\(^DashBoardMonth.init(rawValue: ^value.day?.month)?.getMonth())"
                }
                
                if let indx = value.day?.year{
                    
                    if L102Language.isRTL {
                        let arr =  Arrays.monthArabic.get()
                        return  arr[indx - 1]
                    }
                    return  "\(^DashBoardMonth.init(rawValue: ^value.day?.year)?.getMonth())"
                }
                return ""
            })
            
            xAxis.valueFormatter = IndexAxisValueFormatter(values:arrAxisLabels ?? [])
            xAxis.setLabelCount(^arrAxisLabels?.count, force: false)
            view.dragEnabled = true
            self.setDataCountForLineGraph(chartDataEntry: allEntries, view:view)
            
            // this sets the mini/max  visible points on graph
           view.setVisibleXRangeMaximum(6)
           view.setVisibleXRangeMinimum(6)
            
            view.highlightPerTapEnabled = true
            view.highlightPerDragEnabled = false
            xAxis.avoidFirstLastClippingEnabled = true
            
            
        case .averageOfGames:
            
            var arrXAxisLabelName = [String]()
            
            var arrAvgRating = self.dashBoarddata?.avgGraph?.map({$0.myAvgRating})
            
            var  valuesMineAvg = (0..<(^arrAvgRating?.count)).map { (i) -> ChartDataEntry in
                
                if L102Language.isRTL {
                    arrXAxisLabelName.append("مباراه\(i + 1)")
                }
                else{
                    arrXAxisLabelName.append("G\(i + 1)")
                }
                
                return ChartDataEntry(x: Double(i), y: Double(^arrAvgRating?[i]) , icon: nil)
            }
            
            if ^arrAvgRating?.count == 0{
                // this is done to add dummy data if 0 rating is received or no one rated the player
                let arr = 0...9
                valuesMineAvg = (0..<(^arr.count)).map { (i) -> ChartDataEntry in
                    //                    arrXAxisLabelName.append("G\(i + 1)")
                    
                    if L102Language.isRTL {
                        arrXAxisLabelName.append("مباراه\(i + 1)")
                    }
                    else{
                        arrXAxisLabelName.append("G\(i + 1)")
                    }
                    
                    
                    return ChartDataEntry(x:Double(i), y: 0.0 , icon: nil)
                }
                
                valuesMineAvg.insert(ChartDataEntry(x: 0.0, y: 0.0 , icon: nil), at: 0)
            }
            else{
                valuesMineAvg.insert(ChartDataEntry(x: 0.0, y: Double(^arrAvgRating?[0]) , icon: nil), at: 0)
            }
            
            let arrAvgRatingOthers = self.dashBoarddata?.avgGraph?.map({$0.othersRating})
            var  valuesOthersAvg = (0..<(^arrAvgRatingOthers?.count)).map { (i) -> ChartDataEntry in
                return ChartDataEntry(x: Double(i), y: Double(^arrAvgRatingOthers?[i]) , icon: nil)
            }
            
            if ^arrAvgRatingOthers?.count == 0{
                
                let arr = 0...9
                valuesOthersAvg = (0..<(^arr.count)).map { (i) -> ChartDataEntry in
                    
                    if L102Language.isRTL {
                        arrXAxisLabelName.append("مباراه\(i + 1)")
                    }
                    else{
                        arrXAxisLabelName.append("G\(i + 1)")
                    }
                    
                    return ChartDataEntry(x:Double(i), y: 0.0 , icon: nil)
                }
                
                valuesOthersAvg.insert(ChartDataEntry(x: 0.0, y: 0.0 , icon: nil), at: 0)
            }
            else{
                valuesOthersAvg.insert(ChartDataEntry(x: 0.0, y: Double(^arrAvgRatingOthers?[0]) , icon: nil), at: 0)
            }
            
            let xAxis = view.xAxis
            xAxis.valueFormatter = IndexAxisValueFormatter(values:arrXAxisLabelName)
            xAxis.setLabelCount(^arrXAxisLabelName.count, force: false)
            self.setDataCountForLineGraph(chartDataEntry: [valuesMineAvg,valuesOthersAvg], view:view)
            view.dragEnabled = true
            view.leftAxis.axisMinimum = -1.0
            //view.leftAxis.axisMaximum = 6.0
            
            // this sets the mini/max  visible points on graph
            
            view.setVisibleXRangeMaximum(9)
            view.setVisibleXRangeMinimum(9)
            
            view.highlightPerTapEnabled = true
            view.highlightPerDragEnabled = false
            xAxis.avoidFirstLastClippingEnabled = false
            
        case .gamesPerTime:
            
            var allEntries = [[ChartDataEntry]]()
            var arrSorted = [TimeGraph]()
            
            arrXAxisLabelsGamesPerTime.forEach { (item) in
                let indx = self.dashBoarddata?.timeGraph?.firstIndex{$0._id == item}
                arrSorted.append((self.dashBoarddata?.timeGraph?[indx!])!)
            }
            
            let arrTime = arrSorted.compactMap({$0._id})
            let xAxis = view.xAxis
            xAxis.valueFormatter = IndexAxisValueFormatter(values:arrTime)
            xAxis.setLabelCount(^arrTime.count, force: true)
            
            let arrGames = arrSorted.compactMap({$0.games})
            var  values = (0..<(^arrGames.count)).map { (i) -> ChartDataEntry in
                return ChartDataEntry(x: Double(i), y: Double(^arrGames[i]) , icon: nil)
            }
            values.insert(ChartDataEntry(x: 0.0, y: Double(^arrGames[0]) , icon: nil), at: 0)
            allEntries.append(values)
            
            if isComparingGamePerTime{
                
                var arrSortedOther = [TimeGraph]()
                arrXAxisLabelsGamesPerTime.forEach { (item) in
                    let indx = self.dashBoarddata?.myTimeGraph?.firstIndex{$0._id == item}
                    arrSortedOther.append((self.dashBoarddata?.myTimeGraph?[indx!])!)
                }
                
                let arrTimeOther = arrSortedOther.compactMap({$0._id})
                let arrGamesOther = arrSortedOther.compactMap({$0.games})
                var   valuesOther = (0..<(^arrTimeOther.count)).map { (i) -> ChartDataEntry in
                    return ChartDataEntry(x: Double(i), y: Double(^arrGamesOther[i]) , icon: nil)
                }
                valuesOther.insert(ChartDataEntry(x: 0.0, y: Double(^arrGamesOther[0]) , icon: nil), at: 0)
                
                allEntries.append(valuesOther)
            }
            view.leftAxis.axisMinimum = -1.0
            self.setDataCountForLineGraph(chartDataEntry: allEntries, view:view)
            
           // view.leftAxis.axisMaximum = 6.0
            
            view.highlightPerTapEnabled = true
            view.highlightPerDragEnabled = false
        }
    }
    
    private  func setDataCountForLineGraph(chartDataEntry:[[ChartDataEntry]],view:LineChartView) {
        
        let values =  chartDataEntry
        var sets = [LineChartDataSet]()
        
        for (indx,item) in values.enumerated(){
            let set = LineChartDataSet(entries: item, label: "")
            set.mode = .cubicBezier
            set.cubicIntensity = 0.18
            set.drawFilledEnabled = true
            set.axisDependency = .left
            self.lblAvgText1.isHidden = false
            self.lblAvgText2.isHidden = false
            if indx == 0{
//                set.setColor(UIColor(red:0.99, green:0.2, blue:0.2, alpha:1))
//                set.setCircleColor(UIColor(red:0.99, green:0.2, blue:0.2, alpha:1))
                set.setColor(UIColor(hexString: "42C55A"))
                set.setCircleColor(UIColor(hexString: "42C55A"))
                self.imgMyRatingAverage.backgroundColor = UIColor(hexString: "42C55A")//UIColor(red:0.99, green:0.2, blue:0.2, alpha:1)
            }
            else{
                set.setColor(UIColor(red:1, green:0.65, blue:0, alpha:1))
                set.setCircleColor(UIColor(red:1, green:0.65, blue:0, alpha:1))
                self.imgOthersRatingAverage.backgroundColor = UIColor(red:1, green:0.65, blue:0, alpha:1)
            }
            set.valueTextColor = .white
            set.lineWidth = 3.0
            set.drawCirclesEnabled = true
            set.drawValuesEnabled = false
            set.highlightEnabled = true
            set.setDrawHighlightIndicators(false)
            set.drawCircleHoleEnabled = true
            set.circleRadius = 6.0
            set.circleHoleRadius = 4.0
            set.circleHoleColor = UIColor.white
            
            let gradientColors = [UIColor.init(r: 34.0/255.0, g: 34.0/255.0, b: 34.0/255.0, a: 0.5).cgColor,UIColor.white.cgColor]
            let gradient = CGGradient(colorsSpace: nil, colors: gradientColors as CFArray, locations: nil)!
            set.fillAlpha = 0.2
            set.fill = LinearGradientFill(gradient: gradient,angle:90) //Fill(linearGradient: gradient, angle: 90) //.linearGradient(gradient, angle: 90)
            
            set.drawFilledEnabled = true
            sets.append(set)
        }
        
        let data = LineChartData(dataSets: sets)
        let pFormatter = NumberFormatter()
        pFormatter.numberStyle = .decimal
        pFormatter.maximumFractionDigits = 1
        pFormatter.multiplier = 1
        data.setValueFormatter(DefaultValueFormatter(formatter: pFormatter))
        view.data = data
        view.animate(xAxisDuration: 1.5, yAxisDuration: 1.5)
        
        //this moves the graph to extreme right for rating average graph
        if view ==  lineGraphView2{
            view.moveViewToAnimated(xValue: ^view.lineData?.xMax, yValue: ^view.lineData?.yMax, axis:  .right, duration: 2)
        }
    }
    
    func updateEditInfo() {
        let isMe = ^profileModel?.data?._id?.isMe
        
        ez.runThisAfterDelay(seconds: 1.0, after: {
            if isMe{
               // self.btnCompareGamePerTime.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
               // self.btnCompareNoOfGames.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
                self.btnCompareNoOfGames.isUserInteractionEnabled = false
                self.btnCompareGamePerTime.isUserInteractionEnabled = false
                self.imgCheckGamesPerTime.isHidden = true
                self.imgCheckNumberOfGame.isHidden = true
                self.btnCompareNoOfGames.isHidden = true
                self.btnCompareGamePerTime.isHidden = true
                self.lblNoOfGameCompare.isHidden = true
                self.lblGamePerTimeCompare.isHidden = true

            }
            if  self.dashBoarddata == nil{
                self.getDashBoardData(compare: false, gameNoGraph: nil, avgGraph: nil, percentGraph: nil, timeGraph: nil)
            }
        })
    }
    
    @IBAction func didTapViewPlans(_ sender: Any) {
        
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if (UserSingleton.isClubAccount){
            return
        }
        
        EventsManager.logEvent(withNameString: "profile_dashboard_subscribe", infoDictionary: nil)
        
        let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
        vc.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(vc)

    }
    
    //MARK:- API NETWORK REQUEST TO GET DASHBOARD DATA
    
    private func getDashBoardData(compare:Bool, gameNoGraph:String?,avgGraph:String?,percentGraph:String?,timeGraph:String?){
        
        APIManager.shared.request(with: LoginEndpoint.getDashBoard(playerId: profileModel?.data?._id, compare: compare, gameNoGraph: gameNoGraph, avgGraph: avgGraph, percentGraph: percentGraph, timeGraph: timeGraph  ) , completion: {[weak self] (response) in
            
            switch response {
            case .success(let responseValue):
                guard let responses = responseValue  as? DashBoard else {return}
                self?.dashBoarddata = responses.data
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    private func setDataInView(){
        
        // Setting Data in Pie Chart
        
        self.setDataInPieChart()
        
        // Setting Data in Line Chart 3 (Games Per Time)
        
        self.setDataForGamePerTimeLineChartThree()
        
        // Setting Data in Line Chart 2 (Rating Average)
        
        self.setDataForRatingAverageLineChartTwo()
        
        // Setting Data in Line Chart 1 (Number Of Games)
        
        self.setDataForNumberOfGamesLineChartOne()
        
        // Setting Data on top Bar labels
        
        self.setAverageStatisticOnTopBar()
        
    }
    
    //MARK:- BUTTON ACTIONS
    
    @IBAction func actionDropDown(_ sender: UIButton) {
        // tag is set for dropdown on each graph for differentaition
        self.setDashboardDataAccToDropDownSelected(DropDownPosition: sender.tag,sender:sender)
    }
    
    @IBAction func actionCompareNumberOfGames(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            
            return
        }

        isComparingNoOfGames = !isComparingNoOfGames
        let image = isComparingNoOfGames ? UIImage(named: "checkbox_selected") : UIImage(named: "checkboxGreenunfill")//(R.image.ic_checkmark_selected()) : (  R.image.ic_checkbox())
        imgCheckNumberOfGame.image = image
        self.getDashBoardData(compare: self.isComparingNoOfGames, gameNoGraph: self.arrGameNoGraphSelectionValues[dropDownPositions.noOfgames], avgGraph: nil, percentGraph: nil, timeGraph: nil)
    }
    
    @IBAction func actionCompareGamePerTime(_ sender: UIButton) {
        isComparingGamePerTime = !isComparingGamePerTime
        let  image  = isComparingGamePerTime ? UIImage(named: "checkbox_selected") : UIImage(named: "checkboxGreenunfill")//(R.image.ic_checkmark_selected()) : (R.image.ic_checkbox())
        imgCheckGamesPerTime.image = image
        self.getDashBoardData(compare: self.isComparingGamePerTime, gameNoGraph: nil, avgGraph: nil, percentGraph: nil, timeGraph: self.arrOtherGraphSelectionValues[dropDownPositions.gamePerTime])
    }
    
    @IBAction func actionViewInfoView(_ sender: Any) {
        let nc = NotificationCenter.default
        nc.post(name: Notification.Name(NotificationNames.showInfoView.get()), object: nil)
    }
    
}

extension ProfileDashboardVC:UIScrollViewDelegate{
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if  scrollView == scrollViewDash {
            print("scrollview content y",scrollView.contentOffset.y)
         //   print("topButtonView content y",self.topButtonView.frame.origin.y)
         //   print("bannerView content y",self.bannerView.frame.origin.y)
            if scrollView.contentOffset.y < 0{
                scrollViewDash.isScrollEnabled = false
                clouserScroll?()
            }else{
                scrollViewDash.isScrollEnabled = true
            }
        }else if scrollView == scrollViewSubscription {
            print("scrollview content y",scrollView.contentOffset.y)
         //   print("topButtonView content y",self.topButtonView.frame.origin.y)
         //   print("bannerView content y",self.bannerView.frame.origin.y)
            if scrollView.contentOffset.y < 0{
                scrollViewSubscription.isScrollEnabled = false
                clouserScroll?()
            }else{
                scrollViewSubscription.isScrollEnabled = true
            }
        }
    }
}


//MARK: - SETTING DATA IN ALL LINE CHARTS AND CREATING ENTRIES FOR ALL LINE CHARTS

extension ProfileDashboardVC{
    
    private func setDataForNumberOfGamesLineChartOne(){
        
        if let _ = self.dashBoarddata?.gamesGraph{
            if !(^self.dashBoarddata?.gamesGraph?.isEmpty){
                
                emptyView1.isHidden = true
                
                // Resetting the variables which signifies  whether data found in auto fetch scenarios
                isDataExistNoOfGamesMonth = false
                isDataExistNoOfGamesYear = false
                
                self.showHideCompareButtonInNumberOfGames()
                
                self.createDataEntriesForLineChart(view: lineGraphView1, chartType: .numberOfGames)
                
            }else{
                
                // auto fetch data from picker (month, year) if week data is empty
                self.autoFetchDataForNumberOfGames()
            }
        }
    }
    
    
    private func setDataForRatingAverageLineChartTwo(){
        if let _ = self.dashBoarddata?.avgGraph{
            if !(^self.dashBoarddata?.avgGraph?.isEmpty){
                emptyView2.isHidden = true
                self.createDataEntriesForLineChart(view: lineGraphView2, chartType: .averageOfGames)
            }else{
                lineGraphView2.clear()
                emptyView2.isHidden = false
            }
        }
    }
    
    private func setDataForGamePerTimeLineChartThree(){
        if let _ = self.dashBoarddata?.timeGraph{
            if !(^self.dashBoarddata?.timeGraph?.isEmpty){
                emptyView3.isHidden = true
                createDataEntriesForLineChart(view: lineGraphView3, chartType: .gamesPerTime)
            }
            else{
                lineGraphView3.clear()
                emptyView3.isHidden = false
                //self.btnCompareGamePerTime.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
            }
        }
    }
    
    
    // MARK: - AUTO SELECT NUMBER OF GAMES DROPDOWN MENU OPTIONS IF LAST WEEK DATA IS EMPTY
    private func autoFetchDataForNumberOfGames(){
        
        lineGraphView1.clear()
        emptyView1.isHidden = false
        
       // self.btnCompareNoOfGames.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        self.btnCompareNoOfGames.isUserInteractionEnabled = false
        
        // hit last month or last year sequentialy  api if initial last week is empty and load data untill the data exist in some dropdown option
        
        if isDataExistNoOfGamesMonth{
            isDataExistNoOfGamesMonth = false
            self.autoFetchDataforMonthAndYear(autoSelectIndex: 1)
        }
        else if isDataExistNoOfGamesYear{
            isDataExistNoOfGamesYear = false
            self.autoFetchDataforMonthAndYear(autoSelectIndex: 2)
        }

    }
    
    private func autoFetchDataforMonthAndYear(autoSelectIndex:Int){
        
        self.isWeekDaysNumberOfGames = false
        dropDownPositions.noOfgames = autoSelectIndex
        let arr =  dropDownTypeDashBoard.numberOfGames.getDropDownValues()
        btnNoOfGamesDropDownButton.setTitle(arr[autoSelectIndex], for: .normal)
        self.getDashBoardData(compare: self.isComparingNoOfGames, gameNoGraph: self.arrGameNoGraphSelectionValues[autoSelectIndex], avgGraph: nil, percentGraph: nil, timeGraph: nil)
    }
    
    private func showHideCompareButtonInNumberOfGames(){
        
        let isMe = ^profileModel?.data?._id?.isMe
        if !isMe{
            self.btnCompareNoOfGames?.isHidden = false
            self.lblNoOfGameCompare?.isHidden = false
            self.btnCompareNoOfGames.backgroundColor = .clear
            self.btnCompareNoOfGames.isUserInteractionEnabled = true
        }
        else{
           /// self.btnCompareNoOfGames.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
            self.btnCompareNoOfGames?.isHidden = true
            self.lblNoOfGameCompare?.isHidden = true
            self.btnCompareNoOfGames.isUserInteractionEnabled = false
        }
    }
    
}

//MARK: - SETTING DATA IN PIE CHART AND CREATING ENTRIES FOR PIE CHART

extension ProfileDashboardVC{
    
    private func setDataInPieChart(){
        if let arrPie = self.dashBoarddata?.percentGraph{
            if !(^self.dashBoarddata?.percentGraph?.isEmpty){
                emptyView4.isHidden = true
                self.setDataCountInPieChart(percentageGraph: arrPie)
            }
            else{
                self.pieChartView.clear()
                emptyView4.isHidden = false
            }
        }
    }
    
    private  func setDataCountInPieChart(percentageGraph:[PercentGraph]) {
        let percent = percentageGraph.compactMap({$0.percentage})
        var pieColors = [UIColor]()
        var  entries = [PieChartDataEntry]()
        
    let colorsAccToPerc = percent.sorted(by: >)
        
        var dicColorForday = [String:UIColor]()
        
        for (indx,val) in  colorsAccToPerc.enumerated(){
            if val != 0{
                dicColorForday["\(val)"] = getPieSectionColor(for:indx)
            }
        }
        
        for (indx,val) in percent.enumerated(){
//            pieColors.append(getPieSectionColor(for:indx))

            if val != 0{

                if let color = dicColorForday["\(val)"]{
                    pieColors.append(color)
                }
                
                entries.append(PieChartDataEntry(value: Double(percent[indx]),
                                                 label: DashBoardDays.init(rawValue: indx)?.getDay(),
                                                 icon: nil))
            }
        }
        
        let set = PieChartDataSet(entries: entries, label: "")
        set.drawIconsEnabled = false
        set.sliceSpace = 1
        set.iconsOffset = CGPoint.init(x: 0.0, y: 80.0)
        set.selectionShift = 5.0
        set.valueLineColor = UIColor.white.withAlphaComponent(0.5)
        set.valueLinePart1Length =  0.3
        set.valueLinePart2Length =  0.2
        set.valueLineWidth = 1.0
        
        set.xValuePosition = PieChartDataSet.ValuePosition.outsideSlice
        set.yValuePosition = PieChartDataSet.ValuePosition.outsideSlice
        set.colors = pieColors
        let  data = PieChartData.init(dataSet: set)
        let pFormatter = NumberFormatter()
        pFormatter.numberStyle = .percent
        pFormatter.maximumFractionDigits = 1
        pFormatter.multiplier = 1
        pFormatter.percentSymbol = " %"
        data.setValueFormatter(DefaultValueFormatter(formatter: pFormatter))
        data.setValueFont(.systemFont(ofSize: 11, weight: .light))
        data.setValueFont(R.font.circularStdMedium(size: 12.0)!)
        data.setValueTextColor(.white)
        pieChartView.data = data
        pieChartView.highlightValues(nil)
    }
    
}


//MARK: - SETIING DATA IN TOP AVERAGE STATISTIC BAR

extension ProfileDashboardVC{
    
    private func setAverageStatisticOnTopBar(){
        
        if let keyData = self.dashBoarddata?.keys{
            self.lblFavTime.text = keyData.favTime ?? "-"
            if keyData.favDay != nil{
                if L102Language.isRTL{
                    self.lblFavoriteDay.text =  DashBoardDays.init(rawValue: ^keyData.favDay - 1)?.getDay()
                }
                else{
                    self.lblFavoriteDay.text =  DashBoardDays.init(rawValue: ^keyData.favDay - 1 )?.getDay()[0..<3]
                }
            }
            else{
                self.lblFavoriteDay.text = "-"
            }
            
            self.lblAvgGamesMonthly.text = keyData.avgGamesMonthly?.toString ?? "-"
            self.lblAvgRatingPergame.text = keyData.avgRating?.toString ?? "-"
            if self.lblAvgRatingPergame.text != "-"{
                self.lblAvgRatingPergame.text = (keyData.avgRating ?? 0.0).ratingMultiplyTwenty
            }
        }
        
    }
}

//MARK: - CHART PICKER ACTIONS AND PICKER SELECTION HANDLING METHODS
extension ProfileDashboardVC{
    
    private func setDashboardDataAccToDropDownSelected(DropDownPosition:Int,sender:UIButton){
        
        /** 0 tag- Number of games (first chart)
         1 tag - Rating Average (Second chart)
         2 tag- Game Per Time (Third chart)
         3 tag- Percentage Game Per Time (Fourth Pie chart) **/
        
        switch DropDownPosition {
            
        case 0:
            self.updatePickerDataSelectionfromNumberofGamesChart(sender: sender.self)
            
        case 1:
            self.updatePickerDataSelectionfromRatingAverageGamesChart(sender: sender.self)
            
        case 2:
            self.updatePickerDataSelectionfromGamesPerTimeChart(sender: sender.self)
            
        default:
            self.updatePickerDataSelectionfromGamesPercentagePerDayChart(sender: sender.self)
        }
    }
    
    private func updatePickerDataSelectionfromNumberofGamesChart(sender:UIButton){
        dropDown.anchorView =  L102Language.isRTL ? lblAnchor1 : sender.plainView
        dropDown.dataSource = dropDownTypeDashBoard.numberOfGames.getDropDownValues()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if ^sender.titleLabel?.text  == item{return}
            self.isWeekDaysNumberOfGames = false
            if index == 0{
                self.isWeekDaysNumberOfGames = true
            }
            dropDownPositions.noOfgames = index
            self.getDashBoardData(compare: self.isComparingNoOfGames, gameNoGraph: self.arrGameNoGraphSelectionValues[index], avgGraph: nil, percentGraph: nil, timeGraph: nil)
            sender.setTitle(item, for: .normal)
            self.dropDown.hide()
        }
        dropDown.show()
    }
    
    private func updatePickerDataSelectionfromRatingAverageGamesChart(sender:UIButton){
        dropDown.anchorView =  L102Language.isRTL ? lblAnchor2 : sender.plainView
        dropDown.dataSource = dropDownTypeDashBoard.averageOfGames.getDropDownValues()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if ^sender.titleLabel?.text  == item{return}
            self.getDashBoardData(compare: false, gameNoGraph: nil, avgGraph: self.arrOtherGraphSelectionValues[index], percentGraph: nil, timeGraph: nil)
            sender.setTitle(item, for: .normal)
            self.dropDown.hide()
        }
        dropDown.show()
    }
    
    private func updatePickerDataSelectionfromGamesPerTimeChart(sender:UIButton){
        dropDown.anchorView =  L102Language.isRTL ? lblAnchor3 : sender.plainView
        dropDown.dataSource = dropDownTypeDashBoard.gamesPerTime.getDropDownValues()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if ^sender.titleLabel?.text  == item{return}
            dropDownPositions.gamePerTime = index
            self.getDashBoardData(compare: self.isComparingGamePerTime, gameNoGraph: nil, avgGraph: nil, percentGraph: nil, timeGraph: self.arrOtherGraphSelectionValues[index])
            sender.setTitle(item, for: .normal)
            self.dropDown.hide()
        }
        dropDown.show()
    }
    
    private func updatePickerDataSelectionfromGamesPercentagePerDayChart(sender:UIButton){
        
        dropDown.anchorView =  L102Language.isRTL ? lblAnchor4 : sender.plainView
        dropDown.dataSource = dropDownTypeDashBoard.percentageGame.getDropDownValues()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if ^sender.titleLabel?.text  == item{return}
            self.getDashBoardData(compare: false, gameNoGraph: nil, avgGraph: nil, percentGraph: self.arrOtherGraphSelectionValues[index], timeGraph: nil)
            sender.setTitle(item, for: .normal)
            self.dropDown.hide()
        }
        dropDown.show()
    }
}

//MARK: - CUSTOMISE VIEW OF LINE AND PIE CHART INITIALLY

extension ProfileDashboardVC{
    
    private func viewSetupForLineGraph(view:LineChartView, name: lineChartType){
        //todo live 110
        view.delegate = self
        view.chartDescription.enabled = false
        view.isUserInteractionEnabled = true
        view.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        view.pinchZoomEnabled = false
        view.setScaleEnabled(false)
        view.leftAxis.enabled = false
        view.rightAxis.enabled = false
        view.drawMarkers = true
        view.noDataTextColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)


        let dailyMarker: DashBoardMarker = (DashBoardMarker.viewFromXib() as? DashBoardMarker)!
        dailyMarker.chartView = view
        dailyMarker.lineGraphName = name
        view.marker = dailyMarker

        view.dragEnabled = true
        view.drawGridBackgroundEnabled = false
        let legend = view.legend
        legend.enabled = false

        view.setExtraOffsets(left: 10.0, top: 0.0, right: 10.0, bottom: 10.0)

        let  xAxis = view.xAxis
        xAxis.centerAxisLabelsEnabled = false
        xAxis.granularity = 1.0
        xAxis.labelTextColor = UIColor.white
        xAxis.drawAxisLineEnabled = false
        xAxis.drawGridLinesEnabled = false
        xAxis.labelPosition = .bottom

        xAxis.labelFont = R.font.circularStdMedium(size: 8.0)!
        xAxis.drawLimitLinesBehindDataEnabled = true
        xAxis.avoidFirstLastClippingEnabled = true
        view.legend.form = .line
        view.animate(xAxisDuration: 1.0)
    }
    
    private func setUpPieChart(){
//        
        pieChartView.chartDescription.enabled = false
        pieChartView.setExtraOffsets(left: 20.0, top: 20.0, right: 20.0, bottom: 20.0)
        pieChartView.dragDecelerationFrictionCoef = 0.95
        pieChartView.centerText = ""
        pieChartView.noDataTextColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        pieChartView.drawHoleEnabled = true
        pieChartView.holeColor = UIColor.clear
        pieChartView.transparentCircleColor = .white
        pieChartView.holeRadiusPercent = 0.8
        pieChartView.transparentCircleRadiusPercent = 0.0
        pieChartView.drawCenterTextEnabled = false
        pieChartView.rotationAngle = 0.0
        pieChartView.legend.enabled = false
        pieChartView.backgroundColor = #colorLiteral(red: 0.1777849495, green: 0.1777901053, blue: 0.1777873635, alpha: 1)
        pieChartView.animate(xAxisDuration: 1.0, easingOption: .easeOutBack)
        
    }
}

//MARK:- GET PIE CHART COLOR ACC TO PERCENTAGE

extension ProfileDashboardVC{
    
    
    func getPieSectionColor(for value: Int) -> UIColor {
        
//        let arrColors = [0xA00000,0xBF0000,0xF00000,0xFF3939,0xFF5858,0xFF8686,0xFFBDBD]
        let arrColors = ["0D2712","8EDC9C","68D17B","42C55A","359E48","287636","1A4F24"]
      //  return UIColor.init(hex: arrColors[value])
        return UIColor.init(hexString: arrColors[value], alpha: 1) ?? UIColor.clear
      //  return UIColor(hexString: arrColors[value])

        359E48
//        switch value {
//        case 0...10:
//            return UIColor.init(hex: 0xA00000)
//        case 10...20:
//            return UIColor.init(hex: 0xBF0000)
//        case 20...30:
//            return UIColor.init(hex: 0xF00000)
//        case 30...40:
//            return UIColor.init(hex: 0xFF3939)
//        case 40...50:
//            return UIColor.init(hex: 0xFF5858)
//        case 50...60:
//            return UIColor.init(hex: 0xFF8686)
//        case 60...70:
//            return UIColor.init(hex: 0xFFBDBD)
//        case 70...80:
//            return UIColor.init(hex: 0xFD5858)
//        case 80...90:
//            return UIColor.init(hex: 0xFE3C3C)
//        case 90...100:
//            return UIColor.init(hex: 0xFD3333)
//        default:
//            return UIColor.init(hex: 0xFFD5D5)
//
//        }
    }
}





