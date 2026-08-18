//
//  ProfileViewModel.swift
//  Project
//
//  Created by Policlin on 14/01/19.
//  Copyright (c) 2019 Policlin. All rights reserved.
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
        user?.matricula = Int(UserDefaults.standard.string(forKey: KEY_USER_MATRICULA) ?? "0")
        user?.ordem = Int(UserDefaults.standard.string(forKey: KEY_USER_ORDEM) ?? "0")
        user?.foto_Perfil = UserDefaults.standard.string(forKey: KEY_USER_PICTURE)
    }
    
    func uploadNewPhoto(image: UIImage, success: @escaping()->(), error: @escaping(String)->()) {
        let imageData:Data =  UIImageJPEGRepresentation(image, 0.3)!
        var req = AvatarRequest()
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
        let matricula = user?.matricula.map(String.init)?.paddingToLeft(upTo: 10, using: "0") ?? ""
        let ordem = user?.ordem.map(String.init)?.paddingToLeft(upTo: 2, using: "0") ?? ""

        return "\(matricula)-\(ordem)"
    }
    
    
}
