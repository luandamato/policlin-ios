//
//  LoginRequest.swift
//  Catao
//
//  Created by Catao on 18/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit
import Firebase
import FirebaseMessaging

struct LoginRequest: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var matricula: String?
    var ordem: String?
    var senha: String?
    
    let firebaseToken = Messaging.messaging().fcmToken
}
