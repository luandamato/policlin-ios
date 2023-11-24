//
//  DeleteUserViewModel.swift
//  Project
//
//  Created by Luan Rocha Damato on 14/08/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation
class deleteUserViewModel{
    func delete(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.deleteUser(success: {
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func logoff() {
        AppDelegate.logoff()
    }
}
