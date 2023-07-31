//
//  TokenViewModel.swift
//  Project
//
//  Created by Luan Rocha Damato on 20/07/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation

class TokenViewModel{
    var dependets: [BeneficiarioTokenResponse] = []
    var token = ""
    var validade = Float(1)
    var userSelected = BeneficiarioTokenResponse()
    
    required init(){
        userSelected.Nome_Beneficiario = UserDefaults.standard.string(forKey: KEY_USER_NAME) ?? ""
        userSelected.matricula = UserDefaults.standard.string(forKey: KEY_USER_MATRICULA) ?? ""
        userSelected.ordem = UserDefaults.standard.string(forKey: KEY_USER_ORDEM) ?? ""
    }
    
    func fetchInfos(success: @escaping ()->(), error: @escaping (String)->()) {
        let ordem = userSelected.ordem ?? "0"
        MAPPManager.getTokenAtendimento(ordem: ordem, success: { (response) in
            self.token = response.tokenAtendimento ?? "ERRO"
            self.validade = Float(truncating: response.minutosValidade ?? 3)
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getDependents(success: @escaping ([BeneficiarioTokenResponse])->(), error: @escaping (String)->()) {
        MAPPManager.getBeneficiariosToken(success: { (response) in
            self.dependets = response.listaBeneficiario ?? []
            success(self.dependets)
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
    
    func setUserSelected(user: BeneficiarioTokenResponse){
        self.userSelected = user
    }
    
    func getUserSelected() -> String{
        let matricula = "\(userSelected.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")-\(userSelected.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
        return "\(userSelected.Nome_Beneficiario ?? "") \(matricula)"
    }
}
