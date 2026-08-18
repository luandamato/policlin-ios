//
//  AutorizadorRequest.swift
//  Project
//
//  Created by Luan Rocha Damato on 10/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation

struct NovoAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutCabecalho: CabecalhoAutorizador?
}

struct CabecalhoAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var semanaGestacional: Int? = 0
    var cidadeCod: Int?
    var interlocutor: String?
    var ordem: String?
    var telefone: String?
    var email: String?
    var referenteCOVID = "N"
    var agendado: String?
    var dataAtendimento: String?
    var prestador: String?
    var cidadeDes: String?
    var cidadeAtendimento: String?
    
    func verifyIsComplete() -> Bool{
        return (semanaGestacional != nil && cidadeCod != nil && interlocutor != nil && telefone != nil && email != nil && referenteCOVID != nil  && cidadeDes != nil && agendado != nil) && ((agendado == "S" && dataAtendimento != nil) || agendado == "N")
    }
    
    func getInfoFaltante() -> String{
        var retorno = ""
        if interlocutor == nil{
            retorno = "Dados do beneficiário"
        }
        else if referenteCOVID == nil{
            retorno = "Referente Covid"
        }
        else if agendado == nil || (agendado == "S" && dataAtendimento == nil){
            retorno = "Agendamento"
        }
        else if cidadeDes == nil{
            retorno = "Local de Atendimento"
        }
        
        return retorno
    }
    
}

struct AutorizadorAnexoV2: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var numeroWEB: String?
    var arquivo: String?
    var extensao: String = ".jpg"
}


struct AutorizadorAnexo: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var numeroWEB: String?
    var sdtAutAnexo: AutorizadorAnexoArquivo?
}


struct AutorizadorAnexoArquivo: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var arquivoBase64: String?
    var extensao: String = ".jpg"
    var observacao = ""
    var CRMSolicitante = ""
    var medicoSolicitante = ""
}

struct RespostaAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var numeroWEB: String?
    var perguntaID: String?
    var resposta: String?
}

struct AutorizadorRespostaAnexo: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var numeroWEB: String?
    var perguntaID: String?
    var sdtAutResposta: AutorizadorAnexoArquivo?
}

struct AutorizadorRespostaAnexoV2: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var numeroWEB: String?
    var perguntaID: String?
    var arquivo: String?
    var extensao: String = ".jpg"
}
