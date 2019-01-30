//
//  PreferencesViewModel.swift
//  Project
//
//  Created by Victor Catão on 12/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class PreferencesViewModel {
    
    func logoff() {
        UserDefaults.standard.set(nil, forKey: KEY_USER_TOKEN)
        UserDefaults.standard.set(nil, forKey: KEY_USER_NAME)
        UserDefaults.standard.set(nil, forKey: KEY_USER_PLAN_DESC)
        UserDefaults.standard.set(nil, forKey: LAST_ASK_UPDATE)
        UserDefaults.standard.set(nil, forKey: KEY_USER_PICTURE)
        UserDefaults.standard.set(nil, forKey: KEY_USER_FAVORITES)
        UserDefaults.standard.set(nil, forKey: KEY_USER_CARTEIRINHA)
        UserDefaults.standard.set(false, forKey: KEY_PREFERENCES_NOTIFICATIONS)
        UserDefaults.standard.set(false, forKey: KEY_PREFERENCES_LOCATION)
        
        let loginVC = LoginViewController()
        let nav = UINavigationController(rootViewController: loginVC)
        nav.navigationBar.tintColor = UIColor.white
        UIApplication.shared.windows.first?.rootViewController = nav
    }
    
    func isNotificationActive() -> Bool {
        return UserDefaults.standard.bool(forKey: KEY_PREFERENCES_NOTIFICATIONS) == true
    }
    
    
    func isLocationActive() -> Bool {
        return UserDefaults.standard.bool(forKey: KEY_PREFERENCES_LOCATION) == true
    }
    
    func changeNotificationStatus() {
        UserDefaults.standard.set(!isNotificationActive(), forKey: KEY_PREFERENCES_NOTIFICATIONS)
    }
    
    func changeLocationStatus() {
        UserDefaults.standard.set(!isLocationActive(), forKey: KEY_PREFERENCES_LOCATION)
    }
    
}
