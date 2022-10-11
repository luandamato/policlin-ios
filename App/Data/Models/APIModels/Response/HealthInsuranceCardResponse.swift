//
//  HealthInsuranceCardResponse.swift
//  Policlin
//
//  Created by Policlin on 13/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

class HealthInsuranceCardResponse: CataoModel {
    var listaimgFrente: [HealthInsurance]?
    var imgVerso: String?
}

class HealthInsurance: CataoModel {
    var imgFrente: String?
}
