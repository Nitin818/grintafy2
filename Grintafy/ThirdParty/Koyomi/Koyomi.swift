//
//  Koyomi.swift
//  Pods
//
//  Created by Shohei Yokoyama on 2016/10/09.
//
//

import UIKit

// MARK: - KoyomiDelegate -
@objc public protocol KoyomiDelegate: class {
    
    /**
     Tells the delegate that the date at the specified index path was selected.
     
     - Parameter koyomi:    The current Koyomi instance.
     - Parameter date:      The date of the cell that was selected.
     - Parameter indexPath: The index path of the cell that was selected.
     */
    
    @objc optional func koyomi(_ koyomi: Koyomi, didSelect date: Date?, forItemAt indexPath: IndexPath ,completion: @escaping (Bool)->())
    /**
     Tells the delegate that the displayed month is changed.
     
     - Parameter koyomi:     The current Koyomi instance.
     - Parameter dateString: The current date string.
     */
    @objc optional func koyomi(_ koyomi: Koyomi, currentDateString dateString: String)

    /**
     The koyomi calls this method before select days
     
     - Parameter koyomi:  The current Koyomi instance.
     - Parameter date:    The first date in selected date.
     - Parameter toDate:  The end date in selected date.
     - Parameter length:  The length of selected date.
     
     - Returns: true if the item should be selected or false if it should not.
     */
    @objc optional func koyomi(_ koyomi: Koyomi, shouldSelectDates date: Date?, to toDate: Date?, withPeriodLength length: Int) -> Bool

    /**
     Returns selection color for individual cells.
    
     - Parameter koyomi:    The current Koyomi instance.
     - Parameter indexPath: The index path of the cell that was selected.
     - Parameter date:      The date representing current item.
     
     - Returns: A color for selection background for item at the `indexPath` or nil for default selection color.
     */
    @objc optional func koyomi(_ koyomi: Koyomi, selectionColorForItemAt indexPath: IndexPath, date: Date) -> UIColor?
    
    /**
     Returns font for individual cells.
     
     - Parameter koyomi:    The current Koyomi instance.
     - Parameter indexPath: The index path of the cell that was selected.
     - Parameter date:      The date representing current item.
     
     - Returns: A font for item at the indexPath or nil for default font.
     */
    @objc optional func koyomi(_ koyomi: Koyomi, fontForItemAt indexPath: IndexPath, date: Date) -> UIFont?

}

// MARK: - KoyomiStyle -

public enum KoyomiStyle {
    // Basic color
    case monotone, standard, red, orange, yellow, tealBlue, blue, purple, green, pink
    // Deep color
    case deepBlack, deepRed, deepOrange, deepYellow, deepTealBlue, deepBlue, deepPurple, deepGreen, deepPink
    
    var colors: Koyomi.Colors {
        switch self {
            
        // Basic color style
        case .monotone: return .init(dayBackgrond: UIColor.lightGray.withAlphaComponent(0.5), weekBackgrond: .white, holiday: (UIColor.KoyomiColor.black, UIColor.KoyomiColor.black))
        case .standard: return .init(dayBackgrond: .white, weekBackgrond: .white, holiday: (UIColor.KoyomiColor.blue, UIColor.KoyomiColor.red))
        case .red:      return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.red, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.red)
        case .orange:   return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.orange, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.orange)
        case .yellow:   return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.yellow, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.yellow)
        case .tealBlue: return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.tealBlue, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.tealBlue)
        case .blue:     return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.blue, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.blue)
        case .purple:   return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.purple, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.purple)
        case .green:    return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.green, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.green)
        case .pink:     return .init(dayBackgrond: .white, weekBackgrond: UIColor.KoyomiColor.pink, week: .white, holiday: (UIColor.KoyomiColor.darkGray, UIColor.KoyomiColor.darkGray), separator: UIColor.KoyomiColor.pink)
            
        // Deep color style
        case .deepBlack:    return .init(dayBackgrond: UIColor.KoyomiColor.black, weekBackgrond: UIColor.KoyomiColor.black, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.darkBlack)
        case .deepRed:      return .init(dayBackgrond: UIColor.KoyomiColor.red, weekBackgrond: UIColor.KoyomiColor.red, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.orange)
        case .deepOrange:   return .init(dayBackgrond: UIColor.KoyomiColor.orange, weekBackgrond: UIColor.KoyomiColor.orange, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.yellow)
        case .deepYellow:   return .init(dayBackgrond: UIColor.KoyomiColor.yellow, weekBackgrond: UIColor.KoyomiColor.yellow, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.lightYellow)
        case .deepTealBlue: return .init(dayBackgrond: UIColor.KoyomiColor.tealBlue, weekBackgrond: UIColor.KoyomiColor.tealBlue, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.blue)
        case .deepBlue:     return .init(dayBackgrond: UIColor.KoyomiColor.blue, weekBackgrond: UIColor.KoyomiColor.blue, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.tealBlue)
        case .deepPurple:   return .init(dayBackgrond: UIColor.KoyomiColor.purple, weekBackgrond: UIColor.KoyomiColor.purple, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.lightPurple)
        case .deepGreen:    return .init(dayBackgrond: UIColor.KoyomiColor.green, weekBackgrond: UIColor.KoyomiColor.green, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.lightGreen)
        case .deepPink:     return .init(dayBackgrond: UIColor.KoyomiColor.pink, weekBackgrond: UIColor.KoyomiColor.pink, week: .white, weekday: .white, holiday: (.white, .white), otherMonth: UIColor.KoyomiColor.lightGray, separator: UIColor.KoyomiColor.lightPink)
        }
    }
}

// MARK: - SelectionMode -

public enum SelectionMode {
    
    case single(style: Style), multiple(style: Style), sequence(style: SequenceStyle), none
    
    public enum SequenceStyle { case background, circle, line, semicircleEdge }
    public enum Style { case background, circle, line }
}

// MARK: - ContentPosition -

public enum ContentPosition {
    
    case topLeft, topCenter, topRight
    case left, center, right
    case bottomLeft, bottomCenter, bottomRight
    case custom(x: CGFloat, y: CGFloat)
}

// MARK: - Koyomi - //naveen

@IBDesignable
final public class Koyomi: UICollectionView {
    
    struct Colors {
        
        let dayBackgrond, weekBackgrond: UIColor
        let week, weekday: UIColor
        let holiday: (saturday: UIColor, sunday: UIColor)
        let otherMonth: UIColor
        let separator: UIColor
        
        init(dayBackgrond: UIColor, weekBackgrond: UIColor, week: UIColor = UIColor.KoyomiColor.black, weekday: UIColor = UIColor.KoyomiColor.black, holiday: (saturday: UIColor, sunday: UIColor) = (UIColor.KoyomiColor.blue, UIColor.KoyomiColor.red), otherMonth: UIColor = UIColor.white, separator: UIColor = UIColor.white) {
            
            self.dayBackgrond  = dayBackgrond
            self.weekBackgrond = weekBackgrond
            
            self.week = week
            self.weekday = weekday
            self.holiday.saturday = holiday.saturday
            self.holiday.sunday   = holiday.sunday
            self.otherMonth = otherMonth
            self.separator  = separator
        }
    }
    
    public var style: KoyomiStyle = .standard {
        didSet {
            dayBackgrondColor  = .clear//UIColor(hexString: "dayBackgrond")//style.colors.dayBackgrond
            weekBackgrondColor = .clear//AppMode.isDarkMode ? .clear : style.colors.weekBackgrond
            weekColor = style.colors.week
            weekdayColor = style.colors.weekday
            holidayColor = style.colors.holiday
            otherMonthColor = .clear//AppMode.isDarkMode ? .clear : style.colors.otherMonth
            backgroundColor = .clear//AppMode.isDarkMode ? .clear : UIColor.white
            sectionSeparator.backgroundColor = AppMode.isDarkMode ? .clear : style.colors.separator
        }
    }
    
    public var myTextColor : UIColor = UIColor.black
    
    public var selectionMode: SelectionMode = .single(style: .circle) {
        didSet {
            model.selectionMode = {
                switch selectionMode {
                case .single(_):   return .single
                case .multiple(_): return .multiple
                case .sequence(_): return .sequence
                case .none:        return .none
                }
            }()
        }
    }
    
    public struct LineView {
        
        public enum Position { case top, center, bottom }
        public var height: CGFloat    = 1
        public var widthRate: CGFloat = 1
        public var position: Position = .center
    }
    public var lineView: LineView = .init()
    
    @IBInspectable public var isHiddenOtherMonth: Bool = true
    
    // Layout properties
    @IBInspectable public var sectionSpace: CGFloat = 1.5 {
        didSet {
            sectionSeparator.frame.size.height = sectionSpace
        }
    }
    @IBInspectable public var cellSpace: CGFloat = 0.5 {
        didSet {
            if let layout = collectionViewLayout as? KoyomiLayout, layout.cellSpace != cellSpace {
                setCollectionViewLayout(self.layout, animated: false)
            }
        }
    }
    @IBInspectable public var weekCellHeight: CGFloat = 25 {
        didSet {
            sectionSeparator.frame.origin.y = inset.top + weekCellHeight
            if let layout = collectionViewLayout as? KoyomiLayout, layout.weekCellHeight != weekCellHeight {
                setCollectionViewLayout(self.layout, animated: false)
            }
        }
    }
    @IBInspectable public var circularViewDiameter: CGFloat = 0.75 {
        didSet {
            reloadData()
        }
    }

    public var inset: UIEdgeInsets = .zero {
        didSet {
            if let layout = collectionViewLayout as? KoyomiLayout, layout.inset != inset {
                setCollectionViewLayout(self.layout, animated: false)
            }
        }
    }
    public var dayPosition : ContentPosition  = .center
    public var weekPosition: ContentPosition = .center
    
    // Week cell text
    public var weeks: (String, String, String, String, String, String, String) {
        get {
            return model.weeks
        }
        set {
            model.weeks = newValue
            reloadData()
        }
    }
    @IBInspectable public var currentDateFormat: String = "M/yyyy"
    
    // Color properties of the appearance
    @IBInspectable public var sectionSeparatorColor: UIColor = UIColor.KoyomiColor.lightGray {
        didSet {
            sectionSeparator.backgroundColor = sectionSeparatorColor
        }
    }
    @IBInspectable public var separatorColor: UIColor = UIColor.KoyomiColor.lightGray {
        didSet {
            backgroundColor = separatorColor
        }
    }
    @IBInspectable public var weekColor: UIColor    = UIColor.KoyomiColor.black
    @IBInspectable public var weekdayColor: UIColor = UIColor.KoyomiColor.black
    @IBInspectable public var otherMonthColor: UIColor = UIColor.KoyomiColor.lightGray
    @IBInspectable public var dayBackgrondColor: UIColor  = .white
    @IBInspectable public var weekBackgrondColor: UIColor = .white
    public var holidayColor: (saturday: UIColor, sunday: UIColor) = (UIColor.KoyomiColor.blue, UIColor.KoyomiColor.red)
    
    @IBInspectable public var selectedStyleColor: UIColor = UIColor.KoyomiColor.red
    
    public enum SelectedTextState { case change(UIColor), keeping }
    public var  selectedDayTextState: SelectedTextState = .change(.white)
    
    // KoyomiDelegate
    public weak var calendarDelegate: KoyomiDelegate?

    // Fileprivate properties
    fileprivate var highlightedDayColor = UIColor.KoyomiColor.black
    fileprivate var highlightedDayBackgrondColor: UIColor = .white
    
    fileprivate lazy var model: DateModel    = .init()
    fileprivate let sectionSeparator: UIView = .init()
    
    // naveen modiifcation over differrent Month
    var maintainSelectedDate : [Date] = []
    
    // Book A Field USes
    var unAvailableDate : [String] = []
    
    
    //Game Calender
    var availableGameDates : [GameDates] = []
    
    var isGameCalender = false
    var isFromBookAField = false

    
    fileprivate var layout: UICollectionViewLayout {
        return KoyomiLayout(inset: inset, cellSpace: cellSpace, sectionSpace: sectionSpace, weekCellHeight: weekCellHeight)
    }
    
    fileprivate var dayLabelFont: UIFont?
    fileprivate var weekLabelFont: UIFont?

    // MARK: - Initialization -
    required public init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        configure()
        collectionViewLayout = layout
    }
    
    // Internal initializer for @IBDesignable
    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)
    }
    
    public init(frame: CGRect, sectionSpace: CGFloat = 1.5, cellSpace: CGFloat = 0.5, inset: UIEdgeInsets = .zero, weekCellHeight: CGFloat = 25) {
        super.init(frame: frame, collectionViewLayout: KoyomiLayout(inset: inset, cellSpace: cellSpace, sectionSpace: sectionSpace, weekCellHeight: weekCellHeight))
        self.sectionSpace = sectionSpace
        self.cellSpace = cellSpace
        self.inset = inset
        self.weekCellHeight = weekCellHeight
        configure()
    }
    
    // MARK: - Public Methods -
    
    public func display(in month: MonthType) {
        
        model.display(in: month)
//        reloadData()
        calendarDelegate?.koyomi?(self, currentDateString: model.dateString(in: .current, withFormat: currentDateFormat))
        retainDateSelection()
    }
    
    
    // MARK: - Navi's Function 
    func retainDateSelection () {
    
        for  date in maintainSelectedDate {
        
            model.selectedDates[date] = model.selectedDates.contains(where: { (date1 , false) -> Bool in
                
                if(date == date1) {
                    return true
                    
                }else {
                    return false
                }
                
            })
        }
    }
    
    @discardableResult
    public func setDayFont(fontName name: String = ".SFUIText-Medium", size: CGFloat) -> Self {
        dayLabelFont =  UIFont(name: name, size: size)
        return self
    }
    
    @discardableResult
    public func setWeekFont(fontName name: String = ".SFUIText-Medium", size: CGFloat) -> Self {
        weekLabelFont = UIFont(name: name, size: size)
        return self
    }
    
    public func currentDateString(withFormat format: String = "M/yyyy") -> String {
        return model.dateString(in: .current, withFormat: format)
    }
    
    @discardableResult
    public func select(date: Date, to toDate: Date? = nil) -> Self {
        model.select(from: date, to: toDate)
        return self
    }
    
    @discardableResult
    public func select(dates: [Date]) -> Self {
        dates.forEach { [weak self] date in self?.select(date: date) }
        return self
    }
    
    @discardableResult
    public func unselect(date: Date, to toDate: Date? = nil) -> Self {
        model.unselect(from: date, to: toDate)
        return self
    }
    
    @discardableResult
    public func unselect(dates: [Date]) -> Self {
        dates.forEach { [weak self] date in self?.unselect(date: date) }
        return self
    }
    
    @discardableResult
    public func unselectAll() -> Self {
        model.unselectAll()
        return self
    }
    
    @discardableResult
    public func setDayColor(_ dayColor: UIColor, of date: Date, to toDate: Date? = nil) -> Self {
        model.setHighlightedDates(from: date, to: toDate)
        highlightedDayColor = dayColor
        return self
    }
    
    @discardableResult
    public func setDayBackgrondColor(_ backgroundColor: UIColor, of date: Date, to toDate: Date? = nil) -> Self {
        model.setHighlightedDates(from: date, to: toDate)
        highlightedDayBackgrondColor = backgroundColor
        return self
    }
    
    // MARK: - Override Method -
    override public func reloadData() {
        
        super.reloadData()
        setCollectionViewLayout(layout, animated: false)
    }
    
    override public func layoutSubviews() {
        
        super.layoutSubviews()
        
        sectionSeparator.frame = CGRect(x: inset.left, y: inset.top + weekCellHeight, width: frame.width - (inset.top + inset.left), height: sectionSpace)
    }
}

// MARK: - Private Methods -
private extension Koyomi {
    
    func configure() {
        
        isOpaque = true
        delegate   = self
        dataSource = self
        isScrollEnabled = false
    
        
        backgroundColor = UIColor.white
        
        register(KoyomiCell.self, forCellWithReuseIdentifier: KoyomiCell.identifier)
        
        sectionSeparator.backgroundColor = sectionSeparatorColor
        addSubview(sectionSeparator)
    }
    
    func configure(_ cell: KoyomiCell, at indexPath: IndexPath) {
        
        // Appearance properties
        let style: KoyomiCell.CellStyle
        let textColor: UIColor
        var isSelected: Bool
        let backgroundColor: UIColor
        let font: UIFont?
        let content: String
        let postion: ContentPosition
        
        let date = model.date(at: indexPath)
        
        let milliSecond = date.millisecondsSince1970 
        
        //=> This will work on device only, ignore odd behaviour on Simulator.
        #if TARGET_IPHONE_SIMULATOR
        let finalDate = milliSecond  + Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let dateInMillSecond = finalDate.abs
        let dateInMillSec = String(format: "%.0f", milliSecond)
        #else
        let finalDate = milliSecond  + Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let dateInMillSecond = finalDate.abs
        let dateInMillSec = String(format: "%.0f", dateInMillSecond)
        #endif
        
        if indexPath.section == 0 {
            
            // Configure appearance properties for week cell
            style = .standard
            textColor  = weekColor
            isSelected = false
            backgroundColor = weekBackgrondColor
            font = weekLabelFont
            content = model.week(at: indexPath.row)
            postion = weekPosition
            
        } else {

            // Configure appearance properties for day cell
            isSelected = model.isSelect(with: indexPath)
            
            if (isSelected == false && maintainSelectedDate.contains(date)) {
                isSelected = true
            }
            
            textColor = {
                
                var baseColor: UIColor {
                    
                    if let beginning = model.indexAtBeginning(in: .current), indexPath.row < beginning {
                        return otherMonthColor
                        
                    } else if let end = model.indexAtEnd(in: .current), indexPath.row > end {
                        return otherMonthColor
                        
                    } else if let type = DateModel.WeekType(indexPath), type == .sunday {
                        return holidayColor.sunday
                        
                    } else if let type = DateModel.WeekType(indexPath), type == .saturday {
                        return holidayColor.saturday
                        
                    } else {
                        
                        return weekdayColor
                    }
                }
                
                if isSelected {
                    
                    switch selectedDayTextState {
                        
                    case .change(let color): return color
                    case .keeping:           return baseColor
                        
                    }
                    
                } else if model.isHighlighted(with: indexPath) {
                    
                    return highlightedDayColor
                    
                } else {
                    
                    return baseColor
                }
            }()
            
            style = {
                var sequencePosition: KoyomiCell.CellStyle.SequencePosition {
                    
                    let date = model.date(at: indexPath)
                    if let start = model.sequenceDates.start, let _ = model.sequenceDates.end , date == start {
                        return .left
                    } else if let _ = model.sequenceDates.start, let end = model.sequenceDates.end , date == end {
                        return .right
                    } else {
                        return .middle
                    }
                }
                
                switch (selectionMode, isSelected) {
                //Not selected or background style of single, multiple, sequence mode
                case (_, false), (.single(style: .background), true), (.multiple(style: .background), true), (.sequence(style: .background), true):
                    return .standard
                    
                //Selected and circle style of single, multiple, sequence mode
                case (.single(style: .circle), true), (.multiple(style: .circle), true), (.sequence(style: .circle), true):
                    return .circle
                    
                //Selected and sequence mode, semicircleEdge style
                case (.sequence(style: .semicircleEdge), true):
                    return .semicircleEdge(position: sequencePosition)
                    
                case (.single(style: .line), true), (.multiple(style: .line), true):
                    // Position is always nil.
                    return .line(position: nil)
                    
                case (.sequence(style: .line), true):
                    return .line(position: sequencePosition)
                    
                default: return .standard
                }
            }()
            
            backgroundColor = model.isHighlighted(with: indexPath) ? highlightedDayBackgrondColor : dayBackgrondColor
            font    = calendarDelegate?.koyomi?(self, fontForItemAt: indexPath, date: date) ?? dayLabelFont
            content = model.dayString(at: indexPath, isHiddenOtherMonth: isHiddenOtherMonth)
            postion = dayPosition
        }
        
        
        // Set cell to appearance properties
        cell.content   = content
        cell.contentPosition = postion
        cell.circularViewDiameter = circularViewDiameter
        cell.textColor = textColor
        
        // naveen modifications
        cell.layer.borderWidth = 1.0
        
        if(cell.content.isEmpty || indexPath.section == 0) {
            
            cell.layer.borderColor = AppMode.isDarkMode ? UIColor.clear.cgColor : UIColor.white.cgColor
            
        }else {
            
            if ( cell.textColor == UIColor.white ) {
                
            }else {
                
                cell.textColor =  myTextColor
            }
            
//            print("data -- \(dateInMillSec)\n")
//            print("data -- \(unAvailableDate)\n")
            
            if (unAvailableDate.count != 0 && unAvailableDate.contains(dateInMillSec)) {
                
                cell.layer.borderColor = AppMode.isDarkMode ? UIColor.clear.cgColor : UIColor.white.cgColor
//                cell.textColor = .red
                
            }else {
                cell.layer.borderColor = myTextColor.cgColor
            }
            
            if isFromBookAField {
                
                let DateObj = finalDate / 1000
                
                let currentDateObj = Date().timeIntervalSince1970
                
                if  currentDateObj - DateObj > 86400 {
                    
                    cell.layer.borderColor = AppMode.isDarkMode ? UIColor.clear.cgColor :  UIColor.white.cgColor
                    cell.textColor = .gray
                    
                } else {
                    
                    cell.layer.borderColor = myTextColor.cgColor
                }
                
            }
        }
        
        cell.layer.cornerRadius = 4.0
        cell.clipsToBounds = true
        
        let selectionColor: UIColor = {
            
            if isSelected {
                
                return calendarDelegate?.koyomi?(self, selectionColorForItemAt: indexPath, date: date) ?? selectedStyleColor
                
            } else {
                return selectedStyleColor
            }
            
        }()
        
        if case .line = style {
            cell.lineViewAppearance = lineView
        }
        if let font = font {
            cell.setContentFont(fontName: font.fontName, size: font.pointSize,isBold: isSelected)
        }
        
        cell.configureAppearanse(of: style, withColor: selectionColor, backgroundColor: backgroundColor, isSelected: isSelected && !cell.content.isEmpty)
        
    }
    
    
    func configureForGame(_ cell: KoyomiCell, at indexPath: IndexPath) {
        
        // Appearance properties
        let style: KoyomiCell.CellStyle
        let textColor: UIColor
        var isSelected: Bool
        var backgroundColor: UIColor
        let font: UIFont?
        let content: String
        let postion: ContentPosition
        
        let date = model.date(at: indexPath)
        
        let milliSecond = date.millisecondsSince1970
        
        let finalDate = milliSecond + Double(NSTimeZone.local.secondsFromGMT() * 1000)
        let dateInMillSecond = finalDate.abs
        let dateInMillSec = String(format: "%.0f", dateInMillSecond)
        
        if indexPath.section == 0 {
            
            // Configure appearance properties for week cell
            style = .standard
            textColor  = weekColor
            isSelected = false
            backgroundColor = weekBackgrondColor
            font = weekLabelFont
            content = model.week(at: indexPath.row)
            postion = weekPosition
            
        } else {
            
            // Configure appearance properties for day cell
            isSelected = model.isSelect(with: indexPath)
            
//            if (isSelected == false && maintainSelectedDate.contains(date)) {
//                isSelected = true
//            }
            
            textColor = {
                
                var baseColor: UIColor {
                    
                    if let beginning = model.indexAtBeginning(in: .current), indexPath.row < beginning {
                        return otherMonthColor
                        
                    } else if let end = model.indexAtEnd(in: .current), indexPath.row > end {
                        return otherMonthColor
                        
                    } else if let type = DateModel.WeekType(indexPath), type == .sunday {
                        return holidayColor.sunday
                        
                    } else if let type = DateModel.WeekType(indexPath), type == .saturday {
                        return holidayColor.saturday
                        
                    } else {
                        
                        return weekdayColor
                    }
                }
                
                if isSelected {
                    
                    switch selectedDayTextState {
                        
                    case .change(let color): return color
                    case .keeping:           return baseColor
                        
                    }
                    
                } else if model.isHighlighted(with: indexPath) {
                    
                    return highlightedDayColor
                    
                } else {
                    
                    return baseColor
                }
            }()
            
            style = {
                var sequencePosition: KoyomiCell.CellStyle.SequencePosition {
                    
                    let date = model.date(at: indexPath)
                    if let start = model.sequenceDates.start, let _ = model.sequenceDates.end , date == start {
                        return .left
                    } else if let _ = model.sequenceDates.start, let end = model.sequenceDates.end , date == end {
                        return .right
                    } else {
                        return .middle
                    }
                }
                
                switch (selectionMode, isSelected) {
                //Not selected or background style of single, multiple, sequence mode
                case (_, false), (.single(style: .background), true), (.multiple(style: .background), true), (.sequence(style: .background), true):
                    return .standard
                    
                //Selected and circle style of single, multiple, sequence mode
                case (.single(style: .circle), true), (.multiple(style: .circle), true), (.sequence(style: .circle), true):
                    return .circle
                    
                //Selected and sequence mode, semicircleEdge style
                case (.sequence(style: .semicircleEdge), true):
                    return .semicircleEdge(position: sequencePosition)
                    
                case (.single(style: .line), true), (.multiple(style: .line), true):
                    // Position is always nil.
                    return .line(position: nil)
                    
                case (.sequence(style: .line), true):
                    return .line(position: sequencePosition)
                    
                default: return .standard
                }
            }()
            
            backgroundColor = model.isHighlighted(with: indexPath) ? highlightedDayBackgrondColor : dayBackgrondColor
            font    = calendarDelegate?.koyomi?(self, fontForItemAt: indexPath, date: date) ?? dayLabelFont
            content = model.dayString(at: indexPath, isHiddenOtherMonth: isHiddenOtherMonth)
            postion = dayPosition
        }
        
        
        // Set cell to appearance properties
        cell.content   = content
        cell.contentPosition = postion
        cell.circularViewDiameter = circularViewDiameter
        cell.textColor = textColor
        cell.borderView.frame = cell.frame
        
        // naveen modifications
        
        if(cell.content.isEmpty || indexPath.section == 0) {
            
            cell.gamesLabelCount.isHidden = true
            cell.borderView.isHidden = true
            cell.layer.borderColor = AppMode.isDarkMode ? UIColor.clear.cgColor : UIColor.white.cgColor
            
        }else {

            
            if (isSelected) {
                
                cell.borderView.layer.borderWidth = 1.0
                cell.borderView.isHidden = false
                cell.borderView.layer.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
//                cell.gamesLabelCount.isHidden = false
                cell.gamesLabelCount.layer.zPosition = CGFloat(FLT_MAX)

                
            } else {
            
                cell.borderView.isHidden = true
//                cell.gamesLabelCount.isHidden = true
                cell.gamesLabelCount.text = "1"
                cell.layer.borderWidth = 0.0
                cell.layer.borderColor = AppMode.isDarkMode ? UIColor.clear.cgColor : UIColor.white.cgColor
                cell.borderView.layer.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)


            }
            
            cell.clipsToBounds = false
            
            cell.textColor =  myTextColor
            cell.backgroundColor = .white
            cell.gamesLabelCount.isHidden = true

            
            for dateModel in availableGameDates {
                
                if dateInMillSecond == dateModel.date?.toDouble() {
                    
                    cell.textColor = isSelected ? UIColor.white : (AppMode.isDarkMode ? .white : .black)
                    backgroundColor = .clear //AppMode.isDarkMode ? .black : UIColor.clear
                    cell.borderView.layer.borderWidth = 0//1.0
                    cell.borderView.isHidden = false
                    cell.borderView.layer.borderColor =  AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
                    cell.gamesLabelCount.text = dateModel.count?.toString
                    cell.gamesLabelCount.isHidden = false
                    
                }
            }
        }
        
        
        cell.layer.cornerRadius = 4.0
        cell.clipsToBounds = true
        
        let selectionColor: UIColor = {
            
            if isSelected {
                
                return calendarDelegate?.koyomi?(self, selectionColorForItemAt: indexPath, date: date) ?? selectedStyleColor
                
            } else {
                
                return selectedStyleColor
            }
            
        }()
        
        if case .line = style {
            cell.lineViewAppearance = lineView
        }
        if let font = font {
            cell.setContentFont(fontName: font.fontName, size: font.pointSize)
        }
        
        cell.configureAppearanse(of: style, withColor: selectionColor, backgroundColor: backgroundColor, isSelected: isSelected && !cell.content.isEmpty)
        
        cell.bringSubviewToFront(cell.borderView)
        cell.bringSubviewToFront(cell.gamesLabelCount)
        
    }

}


// MARK: - UICollectionViewDelegate -

extension Koyomi: UICollectionViewDelegate {
    
    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        guard indexPath.section != 0 else { return }
    
        
        // Other month
        
        if isHiddenOtherMonth && model.isOtherMonth(at: indexPath) {
            return
        }
        
        let cell = collectionView.cellForItem(at: indexPath) as? KoyomiCell
        
        if (cell?.textColor == .red || cell?.textColor == .gray || cell?.textColor == UIColor.lightGray) {
            return
        }
        
        // KoyomiDelegate properties
        let date: Date?
        let toDate: Date?
        let length: Int
        
        switch selectionMode {
        case .single(_), .multiple(_):
            date   = model.date(at: indexPath)
            toDate = nil
            length = 1
            
        case .sequence(_):
            let willSelectDates = model.willSelectDates(with: indexPath)
            date   = willSelectDates.from
            toDate = willSelectDates.to
            length = model.selectedPeriodLength(with: indexPath)
            
        case .none: return
        }
        
    
        calendarDelegate?.koyomi?(self, didSelect: date, forItemAt: indexPath, completion: { (value) in
            
                if(value) {
                                    
                    if self.calendarDelegate?.koyomi?(self, shouldSelectDates: date, to: toDate, withPeriodLength: length) == false {
                        return
                    }
                    
                    self.model.select(with: indexPath)
                    self.maintainDateStatus(indexPath: indexPath , date: date!)
                    self.reloadData()
                }
            })
    }
    
    
    func maintainDateStatus (indexPath : IndexPath , date : Date) {
    
        if (self.model.selectionMode == .multiple) {
            
            self.model.selectedDates[self.model.date(at: indexPath)] == true ? self.maintainSelectedDate.append(date) : self.removeSelectedDate (date1: date)
            
        } else if (self.model.selectionMode == .single) {
            
            self.maintainSelectedDate = []
        
            if ( self.model.selectedDates[self.model.date(at: indexPath)] == true ) {
                
                self.maintainSelectedDate.append(date)
            }
        }
    }
    
    func removeSelectedDate (date1 : Date?) {
        
        if let date = date1 {
    
            if (maintainSelectedDate.contains(date)) {
                
                if let index = maintainSelectedDate.index(of:date) {
                    maintainSelectedDate.remove(at: index)
                    return
                }
            }
        }
    }
}


// MARK: - UICollectionViewDataSource

extension Koyomi: UICollectionViewDataSource {
    
    public func numberOfSections(in collectionView: UICollectionView) -> Int {
        
        return 2
    }
    
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return section == 0 ? DateModel.dayCountPerRow : DateModel.maxCellCount
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: KoyomiCell.identifier, for: indexPath) as? KoyomiCell else {
            return .init()
        }
        
        if L102Language.isRTL  {
            cell.transform = CGAffineTransform.init(scaleX: -1, y: 1)
        }
        
        isGameCalender ? configureForGame(cell, at: indexPath) :  configure(cell, at: indexPath)
        
        return cell
    }
}

