//
//  ErrorResponse.swift
//  Catao
//
//  Created by Marina Bearzi on 13/03/2018.
//  Copyright © 2018 Catao. All rights reserved.
//

import Foundation

struct ErrorResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var msgExternaExibir: String?
}
