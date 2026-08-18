//
//  CreateAccountRequest.swift
//  Catao
//
//  Created by Policlin on 31/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import Foundation

struct CreateAccountRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var matricula: String?
    var ordem: String?
    var cpf: String?
    var contrato: String?
    var email: String?
    var nome: String?
    var ddd: String?
    var celular: String?
    var senha: String?
    var aceiteTermo: String?
    var dtaNasc: String?
    var metodo: String?
    var avatar: String?
    var validacao: Bool?
    var nomeMae: String?
}
