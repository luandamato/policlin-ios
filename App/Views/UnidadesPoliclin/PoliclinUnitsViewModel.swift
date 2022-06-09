//
//  PoliclinUnitsViewModel.swift
//  Project
//
//  Created by Victor Catão on 14/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class PoliclinUnitsViewModel {
    
    private var units: [MedicalGuide] = []
    
    func fetchUnits(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getUnits(success: { (network) in
            self.units = network.lista ?? []
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    // MARK: - TableView
    func getNumberOfRows() -> Int {
        return self.units.count
    }
    
    func getMedicalGuide(index: Int) -> MedicalGuideModel {
        let guide = units[index]
        
        let model = MedicalGuideModel()
        model.original = guide
        
        model.title = guide.titulo
        model.subtitle = guide.subTitulo
        model.desc = "\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")\n\(guide.cidade ?? "") - \(guide.uf ?? "")\n\(guide.telefone1 ?? "")\n\(guide.telefone2 ?? "")"
        model.distance = guide.distancia == "0" ? nil : guide.distancia
        model.qualifications = guide.qualificacao
        
//        model.socialReason = guide.razao
//        model.cnpj = guide.cnpj
//        model.stablishment = guide.tipoEstabelecimento
        model.address = "\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")"
        model.phone1 = guide.telefone1
        model.phone2 = guide.telefone2
        model.phone1Type = guide.tipoTelefone1
        model.phone2Type = guide.tipoTelefone2
        model.cityDetail = "\(guide.cidade ?? "") - \(guide.uf ?? "")"
        model.lat = guide.latitude
        model.long = guide.longitude
        
        model.prouf = guide._PROUF
        model.prscod = guide._PRSCOD
        model.procls = guide._PROCLS
        model.procod = guide._PROCOD
        model.prsseq = guide._PRSSEQ
        model.escod = guide._ESCOD
        model.isFavorite = guide._Favorito?.boolValue ?? false
        model.fotoFachada = guide.fotoFachada
        
        if guide.telefone2 != nil {
            model.phone = "\(guide.telefone1 ?? "")\n\(guide.telefone2 ?? "")"
        } else {
            model.phone = "\(guide.telefone1 ?? "")"
        }
        
        model.serviceOrSpecialty = guide._Tipo
        
        return model
    }
    
}
