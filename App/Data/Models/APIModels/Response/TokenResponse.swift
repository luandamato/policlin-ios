//
//  TokenResponse.swift
//  Project
//
//  Created by Luan Rocha Damato on 20/07/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation

struct TokenAtendimentoResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var tokenAtendimento: String?
    var minutosValidade: Int?
}

struct BeneficiarioTokenResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    @StringOrInt var matricula: String?
    @StringOrInt var ordem: String?
    var Nome_Beneficiario: String?
}
struct listaBeneficiario: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var listaBeneficiario:[BeneficiarioTokenResponse]?
}
