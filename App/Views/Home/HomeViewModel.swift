//
//  HomeViewModel.swift
//  Catao
//
//  Created by Catao on 19/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import Foundation

class HomeViewModel {
    
    var banners: [Banner] = []
    
    func fetchBanners(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getBanners(success: { (response) in
            self.banners = response.lista ?? []
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getNumberOfBanners() -> Int {
        return self.banners.count
    }
    
    func getBanner(atIndex: Int) -> Banner {
        return banners[atIndex]
    }
    
    func getUserInfos() -> String {
        if let name = UserDefaults.standard.string(forKey: KEY_USER_NAME), let planDesc = UserDefaults.standard.string(forKey: KEY_USER_PLAN_DESC) {
            return ("\(name) - \(planDesc)")
        }
        return "Usuário não logado"
    }
    
}
