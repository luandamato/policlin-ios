//
//  ForgotPasswordViewModel.swift
//  Catao
//
//  Created by Catao on 20/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit

class ForgotPasswordViewModel {
    
    func validateTextFields(_ textFields: [CataoTextFieldClass]) -> Bool {
        var isValid = true
        for tf in textFields {
            tf.validate()
            if tf.isValid() == false {
                isValid = false
            }
        }
        return isValid
    }
    
    func recoverPassword(request: RecoverPasswordRequest, success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.recoverPassword(request: request, success: {
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
}
