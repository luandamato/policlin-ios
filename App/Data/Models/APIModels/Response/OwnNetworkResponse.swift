//
//  OwnNetworkResponse.swift
//  Policlin
//
//  Created by Policlin on 12/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct OwnNetworkResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var lista: [MedicalGuide]?
}
