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
    var anexos = [AutorizadorAnexoV2]()
    var sucesso = 0
    var falha = 0
    private var user: ProfileResponse?
    
//MARK: User - novo autorizador
    func fetchUser(success: @escaping()->(), error: @escaping(String)->()) {
        MAPPManager.getUser(success: { (response) in
            self.user = response
//            self.req.interlocutor = self.getName()
//            self.req.telefone = self.getPhone()
//            self.req.email = self.getMail()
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
    
    func addImage(image: UIImage, error: @escaping()->()){
        let imageData:Data =  UIImageJPEGRepresentation(image, 0.05)!
        
        let imageSize: Int = imageData.count
//        print("size of image in KB: %f ", Double(imageSize) / 1000.0)
        if (Double(imageSize) / 1000.0) > 2000{
            error()
            return
        }
        let anexo = AutorizadorAnexoV2()
        anexo.arquivo = imageData.base64EncodedString()
        anexos.append(anexo)
    }
    
    func addDocument(url: URL, errorAction: @escaping(String)->(), succes: @escaping()->()){
        do {
            if url.startAccessingSecurityScopedResource(){
                let fileData = try Data.init(contentsOf: url)
                let fileSize: Int = fileData.count
                if (Double(fileSize) / 1000.0) > 2000 {
                    errorAction("Documento maior que o permitido")
                    return
                }
                let fileStream:String = fileData.base64EncodedString()
                url.stopAccessingSecurityScopedResource()
                
                let anexo = AutorizadorAnexoV2()
                anexo.arquivo = fileStream
                anexo.extensao = ".pdf"
                
                self.anexos.append(anexo)
                succes()
            }
            DispatchQueue.main.async { url.stopAccessingSecurityScopedResource() }
        } catch {
            errorAction(error.localizedDescription)
            print("error")
            print(error.localizedDescription)
        }
    
    }
    
    
    func uploadAnexos(numeroWeb: String, success: @escaping()->(), error: @escaping(String)->(), finish: @escaping(String)->()){
        for anexo in self.anexos{
            anexo.numeroWEB = numeroWeb
            
            MAPPManager.AddAnexoAutorizadorV2(obj: anexo, success: {
                self.sucesso += 1
                if anexo == self.anexos.last{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }) { (msg, status) in
                self.falha += 1
                if anexo == self.anexos.last{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }
        }
    }
    
    func showMessageFinish( msg: @escaping(String)->()){
//        let frase = "\(sucesso) de \(anexos.count) anexos enviados com sucesso. \(falha) falharam ao serem enviadas"
        let frase = "Autorizador enviado"
        msg(frase)
    }
    

        
    func sendAutorizador(success: @escaping()->(), complete: @escaping(String)->(), error: @escaping(String)->(), finish: @escaping(String)->()) {
        let obj = NovoAutorizador()
        obj.sdtAutCabecalho = req
        MAPPManager.GravarAutorizador(obj: obj, success: { (response) in
            if let numero = response.sdtAutCabecalho?.numeroWEB{
                //complete("Solicitação de Autorização criada com sucesso, fazendo upload dos documentos")
                self.uploadAnexos(numeroWeb: numero, success: success, error: error, finish: finish)
                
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
