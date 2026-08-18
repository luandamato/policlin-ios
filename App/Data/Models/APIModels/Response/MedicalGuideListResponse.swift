//
//  MedicalGuideListResponse.swift
//  Policlin
//
//  Created by Policlin on 07/01/19.
//  Copyright © 2019 Victor Catao. All rights reserved.
//

import Foundation

struct MedicalGuideListResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var planos: [PlanList]?
    var legenda: [QualificationGuide]?
}

struct PlanList: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var PlanoNome: String?
    var _PlanoCod: String?
    var cidades: [Cities]?
}

struct Cities: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var CidadeNome: String?
    var _CIDCOD: String?
    var tiposervico: [ServiceType]?
}

struct ServiceType: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var TIPOSERV: String?
    var especialidade: [Specialty]?
}

struct Specialty: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var EspecialidadeNome: String?
    var _ESCOD: String?
    var _Ent_Tipo: String?
    var guiamedico: [MedicalGuide]?
}

struct MedicalGuide: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var redePropria: Bool?
    var nome: String?
    var razao: String?
    var cnpj: String?
    var qualificacao: [QualificationGuide]?
    var tipoEstabelecimento: String?
    var titulo: String?
    var subTitulo: String?
    var especialidade: String?
    var logrodouro: String?
    var numero: String?
    var bairro: String?
    var cep: String?
    var complemento: String?
    var cidade: String?
    var uf: String?
    var telefone1: String?
    var telefone2: String?
    var tipoTelefone1: String?
    var tipoTelefone2: String?
    var latitude: String?
    var longitude: String?
    var obs: String?
    var email: String?
    var distancia: Float?
    var fotoFachada: String?
    var _Favorito: Bool?
    var _SEQ: Int?
    var _ORDENACAO: Int?
    var _CIDCOD: String?
    var _ESCOD: String?
    var _PlanoCod: String?
    var _PRSCOD: String?
    var _PRSSEQ: String?
    var _PROUF: String?
    var _PROCLS: String?
    var _PROCOD: String?
    var _PROTIT: String?
    var _PROCLN: String?
    var _Tipo: String?
}

struct QualificationGuide: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var imgQualificacao: String?
    var sigla: String?
}
