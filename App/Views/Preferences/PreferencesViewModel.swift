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
        AppDelegate.logoff()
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
