//
//  ServedPlansResponse.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

class ServedPlansResponse: CataoModel {
    var lista: [DescriptionModel]?
}

class DescriptionModel: CataoModel {
    var desc: String?
}
