//
//  TokenResponse.swift
//  Project
//
//  Created by Luan Rocha Damato on 20/07/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation

class TokenAtendimentoResponse: CataoModel{
    var tokenAtendimento: String?
    var minutosValidade: NSNumber?
}

class BeneficiarioTokenResponse: CataoModel{
    var matricula: String?
    var ordem: String?
    var Nome_Beneficiario: String?
}
class listaBeneficiario: CataoModel{
    var listaBeneficiario:[BeneficiarioTokenResponse]?
}
