//
//  HealthInsuranceViewModel.swift
//  Project
//
//  Created by Policlin on 13/01/19.
//  Copyright (c) 2019 Policlin. All rights reserved.
//

import UIKit

class HealthInsuranceViewModel {
    
    var isBackView = false
    var carteirinhas: HealthInsuranceCardResponse?
    
    func fetchHealthInsuranceCards(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getCarteirinha(success: { (response) in
            self.carteirinhas = response
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getNumberOfItems() -> Int {
        return self.carteirinhas?.listaimgFrente?.count ?? 0
    }
    
    func getPicture(index: Int) -> String? {
        return self.carteirinhas?.listaimgFrente?[index].imgFrente
    }
    
    func getBackImage() -> String? {
        return self.carteirinhas?.imgVerso
    }
    
}
