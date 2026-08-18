//
//  BoletosResponse.swift
//  Policlin
//
//  Created by Luan Damato on 14/06/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation

struct BoletosResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var nossoNumero: String?
    var vencimento: String?
    var informacoes: String?
    var linhaDigitavel: String?
    var link: String?
    var valor: String?
}


struct ListaBoletos: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtBoleto: [BoletosResponse]?
}

struct acessoBotoes: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var boleto: Bool?
    var IR: Bool?
    var central: Bool?
    var gerarToken: Bool?
    var autorizador: Bool?
    var selecaoBeneficiarioAutorizador: Bool?
    var copartFM: String?
}

struct ListaIR: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var listaIR: [ItemIR]?
}

struct ItemIR: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var ano: String?
    var descricao: String?
    var link: String?
}
