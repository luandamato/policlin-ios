//
//  CheckSession.swift
//  Policlin
//
//  Created by Policlin on 28/05/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation

struct CheckSessionRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var matricula: String?
    var ordem: String?
}
