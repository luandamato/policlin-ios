//
//  ProfileViewModel.swift
//  Project
//
//  Created by Victor Catão on 14/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit
import TLCustomMask

class ProfileViewModel {

    private var user: ProfileResponse?
    
    func fetchUser(success: @escaping()->(), error: @escaping(String)->()) {
        MAPPManager.getUser(success: { (response) in
            self.user = response
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func setupUser() {
        user = ProfileResponse()
        user?.nome = UserDefaults.standard.string(forKey: KEY_USER_NAME)
        user?.email = UserDefaults.standard.string(forKey: KEY_USER_EMAIL)
        user?.ddd = UserDefaults.standard.string(forKey: KEY_USER_DDD)
        user?.celular = UserDefaults.standard.string(forKey: KEY_USER_CELULAR)
        user?.cpf = UserDefaults.standard.string(forKey: KEY_USER_CPF)
        user?.dtaNasc = UserDefaults.standard.string(forKey: KEY_USER_DTANASC)
        user?.matricula = UserDefaults.standard.string(forKey: KEY_USER_MATRICULA)
        user?.ordem = UserDefaults.standard.string(forKey: KEY_USER_ORDEM)
        user?.foto_Perfil = UserDefaults.standard.string(forKey: KEY_USER_PICTURE)
    }
    
    func uploadNewPhoto(image: UIImage, success: @escaping()->(), error: @escaping(String)->()) {
        let imageData:Data =  UIImageJPEGRepresentation(image, 0.3)!
        let req = AvatarRequest()
        req.avatar = imageData.base64EncodedString()
        
        MAPPManager.updateAvatar(request: req, success: {
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getPicture() -> String? {
        return user?.foto_Perfil
    }
    
    func getName() -> String? {
        return user?.nome
    }
    
    func getMail() -> String? {
        return user?.email
    }
    
    func getPhone() -> String? {
        let customMask = TLCustomMask()
        customMask.formattingPattern = "($$) $$$$$-$$$$"
        return customMask.formatString(string: "\(user?.ddd ?? "")\(user?.celular ?? "")")
    }
    
    func getCPF() -> String? {
        let customMask = TLCustomMask()
        customMask.formattingPattern = "$$$.$$$.$$$-$$"
        return customMask.formatString(string: user?.cpf ?? "")
    }
    
    func getBirthday() -> String? {
        guard let str = user?.dtaNasc?.split(separator: " ").first else { return nil }
        return String(str)
    }
    
    func getMatriculaOrdem() -> String? {
        return "\(user?.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")-\(user?.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
    }
    
    
}
