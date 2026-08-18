//
//  UpdatePasswordRequest.swift
//  Policlin
//
//  Created by Policlin on 14/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct UpdatePasswordRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var senha: String?
}
