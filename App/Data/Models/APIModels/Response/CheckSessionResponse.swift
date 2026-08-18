//
//  CheckSessionResponse.swift
//  Policlin
//
//  Created by Policlin on 28/05/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation

struct CheckSessionResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
}
