//
//  TokenViewModel.swift
//  Project
//
//  Created by Luan Rocha Damato on 20/07/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation

class TokenViewModel{
    var token = ""
    var validade = Float(1)
    
    func fetchInfos(success: @escaping ()->(), error: @escaping (String)->()) {
        let ordem = UserDefaults.standard.string(forKey: KEY_USER_ORDEM) ?? ""
        MAPPManager.getTokenAtendimento(ordem: ordem, success: { (response) in
            self.token = response.tokenAtendimento ?? "ERRO"
            self.validade = Float(truncating: response.minutosValidade ?? 3)
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func GetToken() -> String{
        return token
    }
    
    func getValidade() -> Float{
        return validade
    }
}
