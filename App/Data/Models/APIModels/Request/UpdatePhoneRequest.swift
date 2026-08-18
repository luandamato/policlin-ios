//
//  UpdatePhoneRequest.swift
//  Policlin
//
//  Created by Policlin on 14/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct UpdatePhoneRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var DDD: String?
    var telefone: String?
}
