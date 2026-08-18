//
//  AutorizadorResponse.swift
//  Project
//
//  Created by Luan Rocha Damato on 08/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation


struct ListaAutorizadores: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutPesq: [AutorizadorItem]?
}


struct AutorizadorItem: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var numeroWEB: String?
    var data: String?
    var statusCod: Int?
    var statusDes: String?
    var nome: String?
}

struct ListaCidade: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutCidades: [CombosResponse]?
}


struct NovoAutorizadorResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutCabecalho: CabecalhoAutorizadorResponse?
}

struct CabecalhoAutorizadorResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var semanaGestacional: Int?
    @StringOrInt var matricula: String?
    @StringOrInt var ordem: String?
    var cidadeCod: Int?
    var interlocutor: String?
    var nome: String?
    var telefone: String?
    var email: String?
    var referenteCOVID: String?
    var agendado: String?
    var dataAtendimento: String?
    var prestador: String?
    var cidadeDes: String?
    var cidadeAtendimento: String?
    
    var numeroWEB: String?
    var protocolo: String?
    var observacao: String?
    var statusDes: String?
    var dataStatus: String?
    var linkRelatorio: String?
    
}


struct PrazosAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutPrazoResposta: ListaPrazosAutorizador?
}

struct ListaPrazosAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var descricao: String?
    var prazos: [ItemPrazoAutorizador]?
}

struct ItemPrazoAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var servico: String?
    var prazo: String?
}

struct ListaImagensAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutAnexos: [ImagemAutorizador]?
}

struct ImagemAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var link: String?
    var arquivoID, observacao, CRMSolicitante, medicoSolicitante: String?
}

struct ListaGuiasAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutGuias: [GuiasAutorizador]?
}

struct GuiasAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var nome: String?
    var guiaID: String?
    var data: String?
    var link:String?
}

struct ListaPerguntasAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var sdtAutPerguntas: [PerguntaAutorizador]?
}

struct PerguntaAutorizador: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var perguntaID: String?
    var pergunta: String?
    var dataPergunta: String?
    var resposta: String?
    var dataResposta: String?
    var anexos: [PerguntaAutorizadorAnexo]?
    
    func isRespondida() -> Bool{
        return !(((self.anexos?.isEmpty) == nil) || (self.resposta?.isEmpty) ?? true)
    }
}

struct PerguntaAutorizadorAnexo: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var respostaID: String?
    var nome: String?
    var link: String?
}
