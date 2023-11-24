//
//  AutorizadorResponse.swift
//  Project
//
//  Created by Luan Rocha Damato on 08/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import Foundation


class ListaAutorizadores: CataoModel {
    var sdtAutPesq: [AutorizadorItem]?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}


class AutorizadorItem: CataoModel {
    var numeroWEB: String?
    var data: String?
    var statusCod: String?
    var statusDes: String?
    var nome: String?
}

class ListaCidade: CataoModel {
    var sdtAutCidades: [CombosResponse]?
    var codAcao: Int?
    var msgInterna, msgExterna: String?
}


class NovoAutorizadorResponse: CataoModel {
    var sdtAutCabecalho: CabecalhoAutorizadorResponse?
}

class CabecalhoAutorizadorResponse: CataoModel {
    var semanaGestacional: Int?
    var matricula: String?
    var ordem: String?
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


class PrazosAutorizador: CataoModel{
    var sdtAutPrazoResposta: ListaPrazosAutorizador?
}

class ListaPrazosAutorizador: CataoModel{
    var descricao: String?
    var prazos: [ItemPrazoAutorizador]?
}

class ItemPrazoAutorizador: CataoModel{
    var servico: String?
    var prazo: String?
}

class ListaImagensAutorizador: CataoModel{
    var sdtAutAnexos: [ImagemAutorizador]?
}

class ImagemAutorizador: CataoModel{
    var link: String?
    var arquivoID, observacao, CRMSolicitante, medicoSolicitante: String?
}

class ListaGuiasAutorizador: CataoModel{
    var sdtAutGuias: [GuiasAutorizador]?
}

class GuiasAutorizador: CataoModel{
    var nome: String?
    var guiaID: String?
    var data: String?
    var link:String?
}

class ListaPerguntasAutorizador: CataoModel{
    var sdtAutPerguntas: [PerguntaAutorizador]?
}

class PerguntaAutorizador: CataoModel{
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

class PerguntaAutorizadorAnexo: CataoModel{
    var respostaID: String?
    var nome: String?
    var link: String?
}
