//
//  CentralResponse.swift
//  Project
//
//  Created by Luan Rocha Damato on 29/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation

struct CentralResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var mensagem: String?
    var telefone: String?
    var email: String?
    var whatsapp: String?
}
