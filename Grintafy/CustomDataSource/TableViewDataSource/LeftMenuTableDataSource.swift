//
//  LeftMenuTableDataSource.swift
//  Grintafy
//
//  Created by Aseem 14 on 19/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class LeftMenuTableDataSource: TableViewDataSource {

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return (indexPath.row == SideBar.Contact.index) ? (56 + 32) : (indexPath.row > SideBar.Contact.index) ? (56 - 8) : 56
    }

}


