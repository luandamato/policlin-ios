//
//  BoletosResponse.swift
//  Policlin
//
//  Created by Luan Damato on 14/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import Foundation

class BoletosResponse: CataoModel {
    var nossoNumero: String?
    var vencimento: String?
    var informacoes: String?
    var linhaDigitavel: String?
    var link: String?
    var valor: String?
}


class ListaBoletos: CataoModel {
    var sdtBoleto: [BoletosResponse]?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}

class acessoBotoes: CataoModel {
    var boleto: String?
    var copartFM: String?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}
