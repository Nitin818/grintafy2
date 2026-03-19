
//
//  ChatTableViewDataSource.swift
//  ArabLife
//
//  Created by OSX on 02/01/18.
//  Copyright © 2018 OSX. All rights reserved.
//

import Foundation
import UIKit

class ChatTableViewDataSource : TableViewDataSource {
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let identifier: String = SwitchCellIdentifier(indexPath: indexPath) else{
            fatalError("Cell identifier not provided")
        }
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: identifier , for: indexPath) as UITableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        if let block = self.configureCellBlock , let item: Any = self.items?[indexPath.row]{
            block(cell , item , indexPath as IndexPath?)
        }
        return cell
    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150;
    }
    
    func SwitchCellIdentifier(indexPath : IndexPath) -> String? {
        
        // rohit choosing cell side
        guard let msgType = (items?[indexPath.row] as? ChatMessage)?.type else { return nil }
        
        let senderId = (items?[indexPath.row] as? ChatMessage)?.senderId?._id ?? (items?[indexPath.row] as? ChatMessage)?.senderId2
        let isMyMessage = senderId == UserSingleton.shared.loggedInUser?.data?._id
        
//        var isMyMessage = true
//
//        if let myMessage = (items?[indexPath.row] as? ChatMessage)?.myMessage{
//            isMyMessage = myMessage
//        }
        
        switch msgType {
        case .info:
            return CellIdentifiers.infoMessageCell.rawValue
            
        case .text:
            return /isMyMessage ? CellIdentifiers.textSenderTableViewCell.rawValue : CellIdentifiers.textRecieverTableViewCell.rawValue
            
        case .image, .video:
            return /isMyMessage ? CellIdentifiers.imageSenderCell.rawValue : CellIdentifiers.imageReceiverCell.rawValue
            
        case .location:
            return /isMyMessage ? CellIdentifiers.locationSenderCell.rawValue : CellIdentifiers.locationReceiverCell.rawValue
            
        case .audio:
            return /isMyMessage ? CellIdentifiers.audioSenderCell.rawValue : CellIdentifiers.audioReceiverCell.rawValue
            
        case .links :
            return /isMyMessage ? CellIdentifiers.textSenderTableViewCell.rawValue : CellIdentifiers.textRecieverTableViewCell.rawValue

        }
    }
}

