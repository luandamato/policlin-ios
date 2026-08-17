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
    
    var isUserLogged: Bool {
        return UserDefaults.standard.string(forKey: KEY_USER_TOKEN) != nil
    }
    
    func fetchBanners(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getBanners(success: { (response) in
            self.banners = response.lista ?? []
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func checkUserLogged(completion: @escaping (Bool, String?, Bool, Bool) -> (), errorBlock: @escaping (String)->()) {
        guard let matricula = UserDefaults.standard.string(forKey: KEY_USER_MATRICULA),
              let ordem = UserDefaults.standard.string(forKey: KEY_USER_ORDEM) else {
            completion(false, "Você precisa fazer login.", false, false)
            return
        }
        let request = CheckSessionRequest()
        request.matricula = matricula
        request.ordem = ordem
        
        MAPPManager.checkUserLogged(request: request) { response in
            if response.codAcao == "5" {
                completion(false, response.msgExterna, false, false)
            } else {
                completion(true, nil, response.codAcao == "455", response.codAcao == "450")
            }
        } error: { (message, _) in
            completion(false, message, false, false)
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
    
    func makeLogoff() {
        AppDelegate.logoff()
    }
    
}
