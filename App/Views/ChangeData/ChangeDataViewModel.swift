//
//  ChangeDataViewModel.swift
//  Project
//
//  Created by Victor Catão on 14/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class ChangeDataViewModel {
    
    func updatePhone(phone: String?, success: @escaping()->(), error: @escaping(String)->()) {
        let req = UpdatePhoneRequest()
        let phone = phone?.replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "").replacingOccurrences(of: " ", with: "").replacingOccurrences(of: "-", with: "")
        req.DDD = String(phone![0..<2])
        req.telefone = String(phone![2..<phone!.count])
        MAPPManager.updatePhone(request: req, success: {
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func updatePassword(password: String?, success: @escaping()->(), error: @escaping(String)->()) {
        let req = UpdatePasswordRequest()
        req.senha = password
        
        MAPPManager.updatePassword(request: req, success: {
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
}
