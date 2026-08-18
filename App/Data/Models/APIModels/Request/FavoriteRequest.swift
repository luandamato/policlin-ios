//
//  FavoriteRequest.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct FavoriteRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var metodo: String?
    var _PROCLS: String?
    var _PROCOD: String?
    var _PROUF: String?
    var _PRSCOD: String?
    var _PRSSEQ: String?
    var _ESCOD: String?
    var _Tipo: String?
}
