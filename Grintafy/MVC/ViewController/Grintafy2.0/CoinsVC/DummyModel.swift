//  pressure_tik_tok
//
//  Created by CBL-MAC-PC16 on 01/07/22.
//

import Foundation
import UIKit
class DummyModel: NSObject {
    var title: String?
    var image : UIImage?
    
    init(_ _title: String) {
        title = _title
      
        
    }
    class func getArray() -> [DummyModel] {
        var items = [DummyModel]()
        items = [DummyModel("Indian Polity"),
                 DummyModel("Geography"),
                 DummyModel("History"),
                 DummyModel("Economy"),
                 DummyModel("Science"),
                ]
        
        return items
    }
   
   
}


