//
//  MedicalGuideDetailViewModel.swift
//  Project
//
//  Created by Victor Catão on 09/01/19.
//  Copyright (c) 2019 Victor Catao. All rights reserved.
//

import UIKit

struct Information {
    var title: String?
    var information: String?
}

class MedicalGuideDetailViewModel {
    
    var medicalGuide: MedicalGuideModel? {
        didSet {
            setup()
        }
    }
    var infos: [Information] = []
    var phones: [MedicalGuideDetailPhone] = []
    var hideFavorite: Bool = false
    var hideFooterView: Bool = false
    var qualifications: [QualificationGuide] = []
    
    func setup() {
        if (self.medicalGuide?.socialReason != nil) {
            infos.append(Information(title: "Razão Social", information: self.medicalGuide?.socialReason))
        }
        
        if (self.medicalGuide?.cnpj != nil) {
            infos.append(Information(title: "CNPJ", information: self.medicalGuide?.cnpj))
        }
        
        if (self.medicalGuide?.stablishment != nil) {
            infos.append(Information(title: "Tipo de estabelecimento", information: self.medicalGuide?.stablishment))
        }
        
        if (self.medicalGuide?.address != nil) {
            infos.append(Information(title: "Endereço", information: self.medicalGuide?.address))
        }
        
        if (self.medicalGuide?.cityDetail != nil) {
            infos.append(Information(title: "Cidade", information: self.medicalGuide?.cityDetail))
        }
        
        if (self.medicalGuide?.phone != nil) {
            infos.append(Information(title: "Telefones", information: self.medicalGuide?.phone))
        }
        
        if (self.medicalGuide?.qualifications != nil && self.medicalGuide!.qualifications!.count > 0) {
            infos.append(Information(title: "Qualificações", information: nil))
            self.qualifications = self.medicalGuide?.qualifications ?? []
        }
        
        if let phone1 = self.medicalGuide?.phone1, phone1 != "" {
            self.phones.append(
                MedicalGuideDetailPhone(phone: phone1, isWhatsApp: medicalGuide?.phone1Type == "2")
            )
        }
        
        if let phone2 = self.medicalGuide?.phone2, phone2 != "" {
            self.phones.append(
                MedicalGuideDetailPhone(phone: phone2, isWhatsApp: medicalGuide?.phone2Type == "2")
            )
        }
    }
    
    func isPhoneCell(at index: Int) -> Bool {
        return infos[index].title?.contains("elefone") == true
    }
    
    func getPicture() -> String? {
        return self.medicalGuide?.fotoFachada
    }
    
    func getName() -> String? {
        return self.medicalGuide?.title
    }
    
    func getTitle(atIndex: Int) -> String? {
        return self.infos[atIndex].title
    }
    
    func getInfo(atIndex: Int) -> String? {
        return self.infos[atIndex].information
    }
    
    func getNumberOfRows() -> Int {
        return self.infos.count
    }
    
    func hasQualifications() -> Bool {
        return self.qualifications.count > 0
    }
    
    func getQualifications() -> [QualificationGuide] {
        return self.qualifications
    }
    
    func getNumberToCall() -> String? {
        return self.medicalGuide?.phone?.cleanPhone
    }
    
    func getShareMessage() -> String? {
        let str = "\(self.medicalGuide?.title ?? "")\n\(self.medicalGuide?.address ?? "")\nhttps://google.com/maps?q=\(self.medicalGuide?.lat ?? ""),\(self.medicalGuide?.long ?? "")"
        return str
    }
    
    func isFavorite() -> Bool {
        return self.medicalGuide?.isFavorite == true
    }
    
    func getNumberOfPhones() -> Int {
        return phones.count
    }
    
    func isPhoneCell(index: Int) -> Bool {
        return self.getTitle(atIndex: index)?.contains("elefone") == true
    }
    
    func hasWhatsApp() -> Bool {
        return medicalGuide?.hasWhatsApp == true
    }
    
    func getWhatsAppNumbers() -> [MedicalGuideDetailPhone] {
        return phones.filter({$0.isWhatsApp == true})
    }
    
    func getServedPlans(success: @escaping ([String])->(), error: @escaping (String)->()) {
        let req = ServedPlansRequest()
        req.PROCLS = (medicalGuide?.procls == "") ? " ": medicalGuide?.procls
        req.PROUF = (medicalGuide?.prouf == "") ? " ": medicalGuide?.prouf
        req.PROCOD = (medicalGuide?.procod == "") ? " ": medicalGuide?.procod
        req.PRSCOD = (medicalGuide?.prscod == "") ? " ": medicalGuide?.prscod
        
        MAPPManager.getServedPlans(request: req, success: { (response) in
            success(response.lista?.map({ $0.desc ?? "" }) ?? [])
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func updateFavorite(success: @escaping ()->(), error: @escaping (String)->()) {
        let req = FavoriteRequest()
        req.metodo = (self.medicalGuide?.isFavorite == true) ? "DELETAR":"INSERIR"
        req._PROCLS = medicalGuide?.procls
        req._PROCOD = medicalGuide?.procod
        req._PROUF = medicalGuide?.prouf //
        req._PRSCOD = medicalGuide?.prscod
        req._PRSSEQ = medicalGuide?.prsseq
        req._ESCOD = medicalGuide?.escod
        req._Tipo = medicalGuide?.serviceOrSpecialty
        
        MAPPManager.favorite(request: req, success: {
            if self.medicalGuide?.isFavorite == false {
                self.medicalGuide?.isFavorite = true
                self.medicalGuide?.original?._Favorito = NSNumber(booleanLiteral: true)
            } else {
                self.medicalGuide?.isFavorite = false
                self.medicalGuide?.original?._Favorito = NSNumber(booleanLiteral: false)
            }
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
}

extension String {
    var cleanPhone: String {
        return self
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "+", with: "")
    }
}

struct MedicalGuideDetailPhone {
    var phone: String
    var isWhatsApp: Bool
}
