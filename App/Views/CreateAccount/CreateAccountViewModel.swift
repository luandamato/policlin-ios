//
//  CreateAccountViewModel.swift
//  Catao
//
//  Created by Victor Catão on 30/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import Foundation

protocol CreateAccountViewModelDelegate {
    func goToStep(_ step: Step)
    func buildRequest(isValidation: Bool)
}

class CreateAccountViewModel {
    var delegate: CreateAccountViewModelDelegate!
    var currentStep: Step!
    var avatar: String?
    
    func onClickNext(stepTextFields: [CataoTextFieldClass]) {
        if(validateStep(stepTextFields)){
            if (currentStep == .STEP_1) {
                self.delegate.goToStep(.STEP_2)
            } else if (currentStep == .STEP_2) {
                self.delegate.buildRequest(isValidation: true)
            } else {
                self.delegate.buildRequest(isValidation: false)
            }
        }
    }
    
    private func validateStep(_ textFields: [CataoTextFieldClass]) -> Bool {
        var isValid = true
        for tf in textFields {
            tf.validate()
            if tf.isValid() == false {
                isValid = false
            }
        }
        return isValid
    }
    
    func createAccount(request: CreateAccountRequest, success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.userMaintenance(request: request, success: { 
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getFormattedDate(_ string: String?) -> String? {
        guard let str = string else { return nil }
        let split = str.split(separator: "/")
        return "\(split[2])-\(split[1])-\(split[0]) 00:00:00.000"
    }
    
}
