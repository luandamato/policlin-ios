//
//  Notification.swift
//  Project
//
//  Created by Policlin on 18/09/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation

class NotificationResponse: CataoModel {
    var lista: [NotificationApp]?
}

class NotificationApp: CataoModel {
    var id: String?
    var titulo: String?
    var descricao: String?
    var dataHoraEnvio: String?
    var link: String?
    var telefone: String?
}
