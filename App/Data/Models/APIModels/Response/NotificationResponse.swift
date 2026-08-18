//
//  Notification.swift
//  Project
//
//  Created by Policlin on 18/09/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation

struct NotificationResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var lista: [NotificationApp]?
}

struct NotificationApp: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var id: String?
    var titulo: String?
    var descricao: String?
    var dataHoraEnvio: String?
    var link: String?
    var telefone: String?
}
