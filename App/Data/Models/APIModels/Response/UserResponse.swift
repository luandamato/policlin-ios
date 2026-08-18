//
//  UserResponse.swift
//  Catao
//
//  Created by Catao on 18/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit

struct UserResponse: Codable, BaseResponseProtocol {
    var token: String?
    var inf: Inf?
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    
}

struct Inf: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var nome, contrato, cpf, dtaNasc: String?
    var ddd, celular, email, validadeCarterinha: String?
    var codigoPlano, descricaoPlano: String?
    var matricula, ordem: Int?
    var foto_Perfil: String?
    
}
