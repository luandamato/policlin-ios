//
//  ServedPlansResponse.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct ServedPlansResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var msgExternaExibir: String?
    var lista: [DescriptionModel]?
}

struct DescriptionModel: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var desc: String?
}
