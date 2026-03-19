//
//  ChatGroupDataController.swift
//  Grintafy
//
//  Created by sandeep on 18/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class ChatGroupDataController: NSObject {
    
    static let shared = ChatGroupDataController()
    
    var selectedPlayers: [GroupMember] = []
    var groupName: String?
    var groupImage: UIImage?
    
    func clearData() {
        self.selectedPlayers.removeAll()
        self.groupImage = nil
        self.groupName = nil
    }
}
