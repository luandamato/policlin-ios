//
//  HealthInsuranceCardResponse.swift
//  Policlin
//
//  Created by Policlin on 13/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct HealthInsuranceCardResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var listaimgFrente: [HealthInsurance]?
    var imgVerso: String?
}

struct HealthInsurance: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var imgFrente: String?
}
