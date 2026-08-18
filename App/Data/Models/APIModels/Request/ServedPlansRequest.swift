//
//  ServedPlansRequest.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import UIKit

struct ServedPlansRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var PROUF: String?
    var PRSCOD: String?
    var PROCLS: String?
    var PROCOD: String?
}
