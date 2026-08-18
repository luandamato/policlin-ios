//
//  AutorizadorViewModel.swift
//  Project
//
//  Created by Luan Rocha Damato on 08/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation
import TLCustomMask
import UIKit

class AutorizadorViewModel{
    
    var req = CabecalhoAutorizador()
    var anexos = [AutorizadorAnexoV2]()
    var sucesso = 0
    var falha = 0
    private var user: ProfileResponse?
    var dependets: [BeneficiarioTokenResponse] = []
    var userSelected = BeneficiarioTokenResponse()
    
//MARK: User - novo autorizador
    func fetchUser(success: @escaping()->(), error: @escaping(String)->()) {
        MAPPManager.getUser(success: { (response) in
            self.user = response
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
        return "\(userSelected.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")"
    }
    
    func getOrdem() -> String? {
        return "\(userSelected.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
    }
    
    func getBeneficiaryName() -> String {
        return userSelected.Nome_Beneficiario ?? ""
    }
    
    func getMatriculaOrdem() -> String {
        let matricula = user?.matricula.map(String.init)?.paddingToLeft(upTo: 10, using: "0") ?? ""
        let ordem = user?.ordem.map(String.init)?.paddingToLeft(upTo: 2, using: "0") ?? ""

        return "\(matricula)-\(ordem)"
    }
    
    func getDependents(success: @escaping ([BeneficiarioTokenResponse])->(), error: @escaping (String)->()) {
        MAPPManager.getBeneficiariosToken(success: { (response) in
            self.dependets = response.listaBeneficiario ?? []
            success(self.dependets)
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func setDefaultUser(){
        var u = BeneficiarioTokenResponse()
        u.Nome_Beneficiario = user?.nome
        u.matricula = String(user?.matricula ?? 0)
        u.ordem = String(user?.ordem ?? 0)
        userSelected = u
    }
    
    func setUserSelected(user: BeneficiarioTokenResponse){
        self.userSelected = user
    }
    
    func getUserSelected() -> String{
        let matricula = "\(userSelected.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")-\(userSelected.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
        return "\(userSelected.Nome_Beneficiario ?? "") \(matricula)"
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
        var anexo = AutorizadorAnexoV2()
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
                
                var anexo = AutorizadorAnexoV2()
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
            //TODO: atualizacao xcode26
//            anexo.numeroWEB = numeroWeb
            
            MAPPManager.AddAnexoAutorizadorV2(obj: anexo, success: {
                self.sucesso += 1
                if anexo.arquivo == self.anexos.last?.arquivo{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }) { (msg, status) in
                self.falha += 1
                if anexo.arquivo == self.anexos.last?.arquivo{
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
        var obj = NovoAutorizador()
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
