//
//  MedicalGuideModel.swift
//  Policlin
//
//  Created by Policlin on 20/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import Foundation

struct MedicalGuideModel: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    var plan: String?
    var city: String?
    var service: String?
    var specialty: String?
    var title: String?
    var subtitle: String?
    var desc: String?
    var distance: Float?
    var qualifications: [QualificationGuide]?
    var socialReason: String?
    var cnpj: String?
    var stablishment: String?
    var address: String?
    var cityDetail: String?
    var phone: String?
    var phone1: String?
    var phone2: String?
    var phone1Type: String?
    var phone2Type: String?
    var lat: String?
    var long: String?
    var prouf: String?
    var prscod: String?
    var procls: String?
    var procod: String?
    var prsseq: String?
    var escod: String?
    var fotoFachada: String?
    var serviceOrSpecialty: String?
    var isFavorite: Bool = false
    
    var original: MedicalGuide?
    
    var hasWhatsApp: Bool {
        return whatsAppNumber != nil
    }
    
    var whatsAppNumber: String? {
        if phone1Type == "2" {
            return "+55" + (phone1?.cleanPhone ?? "")
        }
        if phone2Type == "2" {
            return "+55" + (phone2?.cleanPhone ?? "")
        }
        return nil
    }
}
