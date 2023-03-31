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
    var documentos = [URL]()
    var indexDocumentos = [Int]()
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
    
    func addImage(image: UIImage){
        imagens.append(image)
    }
    
    func addDocument(url: URL){
        documentos.append(url)
        indexDocumentos.append(imagens.count)
        imagens.append(UIImage(named: "ic_pdf")!)
    }
    
    func uploadDocs(numeroWeb: String){
        for filePath in documentos {
            
//            let fileData = NSData(contentsOf: filePath)
//            let fileStream:String = fileData?.base64EncodedString(options: NSData.Base64EncodingOptions.init(rawValue: 0)) ?? "Erro"
//
            do {
                let fileData = try Data.init(contentsOf: filePath)
                let fileStream:String = fileData.base64EncodedString()
                print(fileStream)
                
                let anexo = AutorizadorAnexoArquivo()
                anexo.arquivoBase64 = fileStream
                anexo.extensao = ".pdf"
                
                let req = AutorizadorAnexo()
                req.numeroWEB = numeroWeb
                req.sdtAutAnexo = anexo
                
                MAPPManager.AddAnexoAutorizador(obj: req, success: {
                    self.sucesso += 1
                }) { (msg, status) in
                    self.falha += 1
                }
            } catch {
                print("error")
                print(error.localizedDescription)
            }
        }
    }
    
    func uploadPhotos(numeroWeb: String, success: @escaping()->(), error: @escaping(String)->(), finish: @escaping(String)->()){
        self.uploadDocs(numeroWeb: numeroWeb)
        for i in indexDocumentos{
            imagens.remove(at: i)
        }
        for image in self.imagens{
            
            let imageData:Data =  UIImageJPEGRepresentation(image, 0.05)!
            
            let anexo = AutorizadorAnexoArquivo()
            anexo.arquivoBase64 = imageData.base64EncodedString()
            
            let req = AutorizadorAnexo()
            req.numeroWEB = numeroWeb
            req.sdtAutAnexo = anexo
            
            MAPPManager.AddAnexoAutorizador(obj: req, success: {
                self.sucesso += 1
                if image == self.imagens.last{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }) { (msg, status) in
                self.falha += 1
                if image == self.imagens.last{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }
        }
    }
    
    func showMessageFinish( msg: @escaping(String)->()){
        let frase = "\(sucesso) de \(imagens.count + documentos.count) anexos enviados com sucesso. \(falha) falharam ao serem enviadas"
        msg(frase)
    }
    

        
    func sendAutorizador(success: @escaping()->(), complete: @escaping(String)->(), error: @escaping(String)->(), finish: @escaping(String)->()) {
        let obj = NovoAutorizador()
        obj.sdtAutCabecalho = req
        MAPPManager.GravarAutorizador(obj: obj, success: { (response) in
            if let numero = response.sdtAutCabecalho?.numeroWEB{
                //complete("Solicitação de Autorização criada com sucesso, fazendo upload dos documentos")
                self.uploadPhotos(numeroWeb: numero, success: success, error: error, finish: finish)
                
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
