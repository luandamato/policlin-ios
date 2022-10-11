//
//  FavoritesResponse.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

class FavoritesResponse: CataoModel {
    var lista: [InfFavorite]?
}

class InfFavorite: CataoModel {
    var inf: MedicalGuide?
}


