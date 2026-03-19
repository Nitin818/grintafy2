//
//  DashBoardMarker.swift
//  Grintafy
//
//  Created by Apple on 09/09/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import Foundation
import Charts

open class DashBoardMarker: MarkerView {
    
    var lineGraphName: lineChartType?
    @IBOutlet weak var lblValue: UILabel!
    
    override open func awakeFromNib() {
        self.offset.x = -self.frame.size.width / 2.0
        self.offset.y = -self.frame.size.height - 7.0
    }
    open override func refreshContent(entry: ChartDataEntry, highlight: Highlight) {
        
        if entry.y.truncatingRemainder(dividingBy: 1) == 0 {
            
            if lineGraphName == lineChartType.averageOfGames {
                lblValue?.text = String.init(format: "%.f", (entry.y) * 20)
            } else {
                lblValue?.text = String.init(format: "%.f", entry.y)
            }
        }
        else{
            if lineGraphName == lineChartType.averageOfGames {
                lblValue?.text = String.init(format: "%.0f", (entry.y) * 20)
            } else {
                lblValue?.text = String.init(format: "%.1f", entry.y)
            }
            

        }
        
        
        
//        if entry.y % 1 == 0{
//            lblValue?.text = String.init(format: "%.f", entry.y)
//
//        }
//        else{
//            lblValue?.text = String.init(format: "%.1f", entry.y)
//
//        }
        
        
        layoutIfNeeded()
    }
}
