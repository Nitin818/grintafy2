//
//  NotificationTableDataSource.swift
//  Grintafy
//
//  Created by Aseem 14 on 04/08/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class NotificationTableDataSource: TableViewDataSource {
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let model = self.items?[indexPath.row] as? NotificationListModel else { return UITableViewCell()}
        guard let cellType = model.type else { return UITableViewCell() }
        
        let cell : UITableViewCell
        
        switch cellType {
          
        case "PROFILE_VISITS":
            cellIdentifier = NotificationSubscribeTableViewCell.className

            
        case "ADMIN_GRINTAFY":
            
            switch (model.localGetAdminType){
                
            case "ADMIN_POST","ADMIN_IMAGE":
                cellIdentifier = CellIdentifiers.NotificationLikeCell.rawValue

            case "ADMIN_NORMAL_TEXT":
                cellIdentifier = CellIdentifiers.NotificationFollowingCell.rawValue

            case "ADMIN_GAME":
                cellIdentifier = CellIdentifiers.NotifcationRequestCell.rawValue//AdminGameNotificationTableViewCell.className

            default:
                cellIdentifier = CellIdentifiers.NotificationFollowingCell.rawValue

            }

            
        case "FOLLOWING" , "PROMO_ADDED" , "RATE_PLAYER" , "RATE_FIELD" ,"BOOKING_CANCELLED" ,  "BOOKING_REJECTED" , "BOOKING_ACCEPTED" , "CASH" , "WITHDRAW_GAME":
            
            if (model.PostData?._id != nil){
                
                cellIdentifier = CellIdentifiers.NotificationLikeCell.rawValue
                
            }else{
                
                cellIdentifier = CellIdentifiers.NotificationFollowingCell.rawValue
                
            }
            
            
        case "REQUEST_ACTION" ,"JOIN_REQUEST" ,"JOIN_INVITE" , "PLAYERS_FULL" , "STANDBY_JOIN" , "STANDBY_ASK" , "GAME_MODIFIED" , "CASH_PAID" , "GAME_START" , "GAME_BROADCAST" , "MAN_OF_MATCH", "NO_SHOW_GAME", "CHECK_REQUESTS","GAME_AROUND","STANDBY_MOVED","GAME_CANCELLED","GAME_START_SOON","NEW_TRYOUT":
            
            
            
            if cellType == "JOIN_INVITE" && /((self.items?[indexPath.row] as? NotificationListModel)?.gameId?.isStcPay){
                
                //cellIdentifier = CellIdentifiers.stcNotificationRequestTableCell.rawValue
                cellIdentifier = CellIdentifiers.NotifcationRequestCell.rawValue
                
            }else{
                
                cellIdentifier = CellIdentifiers.NotifcationRequestCell.rawValue
//                if model.gameId?.captainVsCaptain == true || model.gameId?.captainSet == true{
//                    
//                    cellIdentifier = NotificationGameCaptainVSCaptainTVCell.className//CellIdentifiers.NotifcationRequestCell.rawValue
//                }else{
//                    cellIdentifier = NotificationGameNewTVCell.className//CellIdentifiers.NotifcationRequestCell.rawValue
//
//                }
                
            }
            
        case "PAY_STC_TO_JOIN":
            
            cellIdentifier = CellIdentifiers.NotifcationRequestCell.rawValue
            
        case "POST_LIKE" ,"POST_COMMENT":
            cellIdentifier = CellIdentifiers.NotificationLikeCell.rawValue

            
        case "GROUND_ADDED" , "TAGS", "ADMIN_DELETE_POST" :
            cellIdentifier = CellIdentifiers.NotificationLikeCell.rawValue
        
//        case "BOOKING_REJECTED"  , "BOOKING_ACCEPTED": // accept & rejected same
//            cellIdentifier = CellIdentifiers.NotiUpcomingBookingCell.rawValue
            
//        case "PLAYER_FULL":
//            cellIdentifier = CellIdentifiers.NotificationFollowingCell.rawValue

        case "PEOPLE_IN_GAME" :
            cellIdentifier = CellIdentifiers.NotificationFollowingCell.rawValue
            
        case "WISH_FOR_BDAY":
            cellIdentifier = CellIdentifiers.BirthdayNotificationTableViewCell.rawValue

        case "CONTACT_REGISTERED":
            cellIdentifier = CellIdentifiers.FollowNotificationTableViewCell.rawValue
        case "INVITE_CHALLENGE":
            cellIdentifier = NotificationChallengeTVC.className
            
        default:
            cellIdentifier = CellIdentifiers.NotificationFollowingCell.rawValue
        }
        
        
        let myCustomCell:UITableViewCell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier!, for: indexPath)
        
        if let block = self.configureCellBlock , let item = self.items?[indexPath.row]{
            block(myCustomCell , item , indexPath as IndexPath?)
        }
                
        return myCustomCell;
    }

}





