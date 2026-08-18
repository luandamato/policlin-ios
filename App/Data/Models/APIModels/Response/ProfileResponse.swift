//
//  ProfileResponse.swift
//  Policlin
//
//  Created by Policlin on 14/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct ProfileResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var nome: String?
    var contrato: String?
    var cpf: String?
    var dtaNasc: String?
    var ddd: String?
    var celular: String?
    var email: String?
    var validadeCarterinha: String?
    var codigoPlano: String?
    var descricaoPlano: String?
    var matricula: Int?
    var ordem: Int?
    var foto_Perfil: String?
}
