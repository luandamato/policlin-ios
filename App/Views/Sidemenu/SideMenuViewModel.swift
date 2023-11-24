//
//  SideMenuViewModel.swift
//  Catao
//
//  Created by Policlin on 04/01/19.
//  Copyright © 2019 Catao. All rights reserved.
//

import Foundation

class SideMenuViewModel {
    
    func getUserPicture() -> String? {
        return UserDefaults.standard.string(forKey: KEY_USER_PICTURE)
    }
    
    func getUserName() -> String? {
        return UserDefaults.standard.string(forKey: KEY_USER_NAME)
    }
    
    func getUserPlan() -> String? {
        return UserDefaults.standard.string(forKey: KEY_USER_PLAN_DESC)
    }
    
    func logoff() {
        AppDelegate.logoff()
    }
    
}
