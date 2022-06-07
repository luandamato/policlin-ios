//
//  LoginRequest.swift
//  Catao
//
//  Created by Catao on 18/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit
import EVReflection
import Firebase
import FirebaseMessaging

class LoginRequest: CataoModel {
    var matricula: String?
    var ordem: String?
    var senha: String?
    
    let firebaseToken = Messaging.messaging().fcmToken
}
