//
//  RecoverPasswordRequest.swift
//  Catao
//
//  Created by Policlin on 03/01/19.
//  Copyright © 2019 Catao. All rights reserved.
//

import Foundation

struct RecoverPasswordRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var matricula: String?
    var ordem: String?
    var email: String?
}
