//
//  BannersResponse.swift
//  Catao
//
//  Created by Policlin on 30/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import Foundation

struct BannersResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var lista: [Banner]?
}

struct Banner: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var id: String?
    var imagem: String?
    var url: String?
}

struct CellHome{
    var id: Int?
    var imagem: String?
    
    init(id: Int, img: String){
        self.id = id
        self.imagem = img
    }
}
