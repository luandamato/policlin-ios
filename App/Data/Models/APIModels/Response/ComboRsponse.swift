//
//  ComboRsponse.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation
class CombosResponse: CataoModel {
    var codigo: String?
    var descricao: String?
    var outra: String?
}


class ListaCombos: CataoModel {
    var sdtVC_Combos: [CombosResponse]?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}

class ListaCombosInt: CataoModel {
    var sdtValores: [Valor]?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}

class Valor: CataoModel {
    var valor: String?
}


class ValoresCopartResponse: CataoModel {
    var tussCod: String?
    var tussDes: String?
    var copartCod: String?
    var copartDes: String?
    var valor: String?
}


class ListaValoresCopart: CataoModel {
    var sdtValoresCopart: [ValoresCopartResponse]?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}

class ExtratoCopartResponse: CataoModel {
    var prestador: String?
    var data: String?
    var itens: [itensExtratoCopart]?
}

class itensExtratoCopart: CataoModel{
    var tabela: String?
    var codigo: String?
    var descricao: String?
    var quantidade: String?
    var valor: String?
    var copartCod: String?
    var copartDes: String?
}


class ListaExtratoCopart: CataoModel {
    var extratoCopart: [ExtratoCopartResponse]?
    var valorTotalDep: String?
    var valorGeral: String?
    var valorTotal: String?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}
