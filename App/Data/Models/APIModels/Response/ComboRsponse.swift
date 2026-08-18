//
//  ComboRsponse.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation
struct CombosResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    @StringOrInt var codigo: String?
    var descricao: String?
    var outra: String?
}


struct ListaCombos: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtVC_Combos: [CombosResponse]?
}

struct ListaCombosInt: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtValores: [Valor]?
}

struct Valor: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var valor: Int?
}


struct ValoresCopartResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var tussCod: String?
    var tussDes: String?
    var copartCod: Int?
    var copartDes: String?
    var valor: String?
}


struct ListaValoresCopart: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtValoresCopart: [ValoresCopartResponse]?
}

struct ExtratoCopartResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var prestador: String?
    var data: String?
    var itens: [itensExtratoCopart]?
}

struct itensExtratoCopart: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var tabela: Int?
    var codigo: String?
    var descricao: String?
    var quantidade: Int?
    var valor: String?
    var copartCod: Int?
    var copartDes: String?
}


struct ListaExtratoCopart: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var extratoCopart: [ExtratoCopartResponse]?
    var valorTotalDep: String?
    var valorGeral: String?
    var valorTotal: String?
}
