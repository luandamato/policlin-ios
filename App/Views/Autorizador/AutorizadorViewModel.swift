//
//  AutorizadorViewModel.swift
//  Project
//
//  Created by Luan Rocha Damato on 08/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation
import UIKit
import TLCustomMask

class AutorizadorViewModel{
    
    var req = CabecalhoAutorizador()
    var imagens = [UIImage]()
    private var user: ProfileResponse?
    
//MARK: User - novo autorizador
    func fetchUser(success: @escaping()->(), error: @escaping(String)->()) {
        MAPPManager.getUser(success: { (response) in
            self.user = response
            self.req.interlocutor = self.getName()
            self.req.telefone = self.getPhone()
            self.req.email = self.getMail()
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    func getName() -> String? {
        return (req.interlocutor != nil) ? req.interlocutor : user?.nome
    }
    
    func getMail() -> String? {
        return (req.email != nil) ? req.email : user?.email
    }
    
    func getPhone() -> String? {
        if (req.telefone != nil){
            return req.telefone
        }
        let customMask = TLCustomMask()
        customMask.formattingPattern = "($$) $$$$$-$$$$"
        return customMask.formatString(string: "\(user?.ddd ?? "")\(user?.celular ?? "")")
    }
    
    func getMatricula() -> String? {
        return "\(user?.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")"
    }
    
    func getOrdem() -> String? {
        return "\(user?.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
    }
    
    
    func getMatriculaOrdem() -> String? {
        return "\(user?.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")-\(user?.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
    }
    

    //MARK: novo autorizador
    
    func getPrazo(success: @escaping(PrazosAutorizador)->(), error: @escaping(String)->()){
        MAPPManager.getPrazoAutorizador(success: { prazo in
            success(prazo)
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func addImage(image: UIImage){
        imagens.append(image)
    }
    
    func uploadPhotos(numeroWeb: String, success: @escaping()->(), error: @escaping(String)->()){
        for image in self.imagens{
//            let imageData:Data =  UIImageJPEGRepresentation(image, 0.3)!
//            let base64Image = imageData.base64EncodedData(options: Data.Base64EncodingOptions.lineLength64Characters)
//            anexo.arquivo = String(decoding: base64Image, as: UTF8.self)
            
            let imageData:Data =  UIImageJPEGRepresentation(image, 0.1)!
            
            let anexo = AutorizadorAnexoArquivo()
            anexo.arquivoBase64 = imageData.base64EncodedString()
            
            let req = AutorizadorAnexo()
            req.numeroWEB = numeroWeb
            req.sdtAutAnexo = anexo
            
            MAPPManager.AddAnexoAutorizador(obj: req, success: {
                success()
            }) { (msg, status) in
                error(msg)
            }
        }
    }
    

        
    func sendAutorizador(success: @escaping()->(), complete: @escaping(String)->(), error: @escaping(String)->()) {
        let obj = NovoAutorizador()
        obj.sdtAutCabecalho = req
        MAPPManager.GravarAutorizador(obj: obj, success: { (response) in
            if let numero = response.sdtAutCabecalho?.numeroWEB{
                complete("Ordem criada com sucesso, fazendo upload dos documentos")
                self.uploadPhotos(numeroWeb: numero, success: success, error: error)
                
            }
            else{
                error("Ocorreu um erro inesperado")
            }
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
}
