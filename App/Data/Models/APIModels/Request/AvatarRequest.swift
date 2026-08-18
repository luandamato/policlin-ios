//
//  AvatarRequest.swift
//  Policlin
//
//  Created by Policlin on 14/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct AvatarRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var avatar: String?
}
