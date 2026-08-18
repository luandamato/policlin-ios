//
//  FavoritesResponse.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct FavoritesResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var lista: [InfFavorite]?
}

struct InfFavorite: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var inf: MedicalGuide?
}


