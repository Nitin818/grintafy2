//
//  Theme.swift
//  Grintafy
//
//  Created by Gagandeep Singh on 12/06/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import RxSwift
import RxTheme

typealias Color = UIColor
typealias Attributes = [NSAttributedString.Key: Any]

protocol Theme {
    var backgroundColor: Color { get }
    var cellBackgroundColor: Color { get }
    var cellLabelBackgroundColor: Color { get }
    var cellLabelTitleColor: Color { get }
    var tableBackgroundColor: Color { get }
    var tableSeparatorColor: Color { get }
    var notificationTableSeparatorColor: Color { get }
    var tableHeaderTopAndBottomColor: Color { get }
    var tableHeaderBackgroundColor: Color { get }
    var headerViewBackgroundColor: Color { get }
    var otherHeaderViewBackgroundColor: Color { get }
    var headerViewTitleColor: Color { get }
    var headerProfilePicBorderColor: CGColor { get }
    var editProfileTextColor: Color { get }
    var editProfileButtonTitleColor: Color { get }
    var editProfileButtonBackgroundColor: Color { get }
    var discoverJoinButtonBorderColor: CGColor { get }
    var discoverJoinButtonBackgroundColor: Color { get }
    var discoverlblNoAroundColor: Color { get }
    var discoverCreateGameBackgoundColor: Color { get }
    var discoverHorizontalVerticalLineColor: Color { get }
    var notificationCellTextColor: Color { get }
    var chatSliderColor: Color { get }
    var searchCellSeparatorColor: Color { get }
    var vwDetails: Color { get }
    var myGamesCardBgColor: Color { get }
    var myGamesSubSubBgColor: Color { get }
    var myGamesGameRequestTextColor: Color { get }
    var myGamesVwDateTimeColor: Color { get }
    var gameDetailsVwTopDetailsBg: Color { get }
    var gameDetailsVwTopDetailsSubBg: Color { get }
    var discoverWhereTopBgColor: Color { get }
    var discoverFieldLblPriceColor: Color { get }
    var discoverFieldLblCurrencyColor: Color { get }
    var postFeedSelectBtnColor: Color { get }
    var popUpBackgroundColor: Color { get }
    var gameDetailsJoinedPlayerPositonTextColor: Color { get }
    var yellowColor: Color { get }
    var academyTitleColor: Color { get }
}

struct LightTheme: Theme {
    
    var academyTitleColor: Color = UIColor(hexString: "#1C1C1C") //pure black
    var backgroundColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
    var cellBackgroundColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
    var cellLabelBackgroundColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
    let cellLabelTitleColor: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    let tableBackgroundColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
    let tableSeparatorColor: Color = #colorLiteral(red:0.67, green:0.67, blue:0.67, alpha:1)
    let tableHeaderTopAndBottomColor: Color = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
    let tableHeaderBackgroundColor: Color = #colorLiteral(red: 0.9332545996, green: 0.9333854318, blue: 0.9332134128, alpha: 1)
    var headerViewBackgroundColor: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    var otherHeaderViewBackgroundColor: Color = #colorLiteral(red: 0.9332545996, green: 0.9333854318, blue: 0.9332134128, alpha: 1)
    var headerViewTitleColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var headerProfilePicBorderColor: CGColor = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1).cgColor
    var editProfileTextColor: Color = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
    var editProfileButtonTitleColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //pure black
    var editProfileButtonBackgroundColor: Color = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    var discoverJoinButtonBorderColor: CGColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1).cgColor
    var discoverJoinButtonBackgroundColor: Color = .clear
    var discoverlblNoAroundColor: Color = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0.44)
    var discoverCreateGameBackgoundColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var discoverHorizontalVerticalLineColor: Color = #colorLiteral(red: 0.8784313725, green: 0.8784313725, blue: 0.8784313725, alpha: 0.54)
    var notificationCellTextColor: Color = #colorLiteral(red: 0.5019607843, green: 0.5019607843, blue: 0.5019607843, alpha: 0.77)
    var chatSliderColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var searchCellSeparatorColor: Color = #colorLiteral(red: 0.5019607843, green: 0.5019607843, blue: 0.5019607843, alpha: 0.77)
    var vwDetails: Color = #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1)
    var myGamesCardBgColor: Color = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    var myGamesSubSubBgColor: Color = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    var myGamesGameRequestTextColor: Color = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    var myGamesVwDateTimeColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var gameDetailsVwTopDetailsBg: Color = #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1)//#colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1)
    var gameDetailsVwTopDetailsSubBg: Color = #colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1)//#colorLiteral(red: 0.831372549, green: 0.8666666667, blue: 0.8, alpha: 1)
    var discoverWhereTopBgColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
    var discoverFieldLblPriceColor: Color = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
    var discoverFieldLblCurrencyColor: Color = #colorLiteral(red: 1.0, green: 0.2941176471, blue: 0.3843137255, alpha: 1)
    var notificationTableSeparatorColor: Color = #colorLiteral(red:0.67, green:0.67, blue:0.67, alpha:1)
    var postFeedSelectBtnColor: Color = #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
    var popUpBackgroundColor: Color = #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
    var gameDetailsJoinedPlayerPositonTextColor: Color = #colorLiteral(red: 0.3607843137, green: 0.3607843137, blue: 0.3607843137, alpha: 1)
    var yellowColor = #colorLiteral(red: 1, green: 0.9324658513, blue: 0.8336573243, alpha: 1)

}

struct DarkTheme: Theme {
    
    var academyTitleColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) //#colorLiteral(red: 0.7526320815, green: 0.7526320815, blue: 0.7526320815, alpha: 0.6) //pure white

    var backgroundColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) //pure black
    var cellBackgroundColor: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)//#colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    var cellLabelBackgroundColor: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)//#colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    let cellLabelTitleColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) //pure white
    let tableBackgroundColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    let tableSeparatorColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) // #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    let tableHeaderTopAndBottomColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    let tableHeaderBackgroundColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    var headerViewBackgroundColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    var otherHeaderViewBackgroundColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    var headerViewTitleColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var headerProfilePicBorderColor: CGColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1).cgColor
    let editProfileTextColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) //pure white
    var editProfileButtonTitleColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) //#colorLiteral(red: 0.7526320815, green: 0.7526320815, blue: 0.7526320815, alpha: 0.6) //pure white
    var editProfileButtonBackgroundColor: Color = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    var discoverJoinButtonBorderColor: CGColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1).cgColor
    var discoverJoinButtonBackgroundColor: Color = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    var discoverlblNoAroundColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var discoverCreateGameBackgoundColor: Color = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)//#colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
    var discoverHorizontalVerticalLineColor: Color = #colorLiteral(red: 0.1568627451, green: 0.1568627451, blue: 0.1568627451, alpha: 1)//#colorLiteral(red: 0.1568627451, green: 0.1568627451, blue: 0.1568627451, alpha: 1)
    var notificationCellTextColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var chatSliderColor: Color = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    var searchCellSeparatorColor: Color = #colorLiteral(red:0.67, green:0.67, blue:0.67, alpha:1)//#colorLiteral(red:0.67, green:0.67, blue:0.67, alpha:1)
    var vwDetails: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)//#colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    var myGamesCardBgColor: Color = #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)//#colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
    var myGamesSubSubBgColor: Color = .clear
    var myGamesGameRequestTextColor: Color = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    var myGamesVwDateTimeColor: Color = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 0.5)//#colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 0.5)
    var gameDetailsVwTopDetailsBg: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)//#colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    var gameDetailsVwTopDetailsSubBg: Color = #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)//#colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
    var discoverWhereTopBgColor: Color = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)//#colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
    var discoverFieldLblPriceColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    var discoverFieldLblCurrencyColor: Color = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)//#colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
    var notificationTableSeparatorColor: Color = #colorLiteral(red:0.8784313725, green:0.8784313725, blue:0.8784313725, alpha:0.08)
    var postFeedSelectBtnColor: Color = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)//#colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
    var gameDetailsJoinedPlayerPositonTextColor: Color = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
    var popUpBackgroundColor: Color = #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)//#colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1)
    var yellowColor = #colorLiteral(red: 0.1607843137, green: 0.1607843137, blue: 0.1607843137, alpha: 1)//#colorLiteral(red: 0.1607843137, green: 0.1607843137, blue: 0.1607843137, alpha: 1)

}

enum ThemeType: ThemeProvider {
    case light, dark
    var associatedObject: Theme {
        switch self {
        case .light: return LightTheme()
        case .dark: return DarkTheme()
        }
    }
}

let themeService = ThemeType.service(initial: .light)
func themed<T>(_ mapper: @escaping ((Theme) -> T)) -> Observable<T> {
    return themeService.attrStream(mapper)
}


//        button.theme.borderColor = themed { $0.buttonBorderColor }


/*
 
 
 //    var navigationBarBarTintColor: Color { get }
 //    var navigationBarTintColor: Color { get }
 //    var navigationBarTitleTextAttributes: Attributes { get }
 //
 //    var buttonBackgroundColor: Color { get }
 //    var buttonTitleColor: Color { get }
 //    var buttonBorderColor: CGColor { get }
 //
 //    var textColor: Color { get }

 
 
 
 //    let navigationBarBarTintColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
 //    let navigationBarTintColor: Color = #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)
 //    let navigationBarTitleTextAttributes: Attributes = [NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)]
 //
 //    let buttonBackgroundColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
 //    let buttonTitleColor: Color = #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)
 //    let buttonBorderColor: CGColor = #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1).cgColor
 //
 //    var textColor: Color = #colorLiteral(red: 0.9607843161, green: 0.7058823705, blue: 0.200000003, alpha: 1)

 
 
 
 //    let navigationBarBarTintColor: Color = #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)
 //    let navigationBarTintColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
 //    let navigationBarTitleTextAttributes: Attributes = [NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)]
 //
 //    let buttonBackgroundColor: Color = #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)
 //    let buttonTitleColor: Color = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
 //    let buttonBorderColor: CGColor = #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1).cgColor
 //
 //    var textColor: Color = #colorLiteral(red: 0.5568627715, green: 0.3529411852, blue: 0.9686274529, alpha: 1)

  */
