//
//  OwnNetworkViewModel.swift
//  Project
//
//  Created by Victor Catão on 12/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class OwnNetworkViewModel {
    
    private var ownNetworks: [String : [MedicalGuide]] = [:]
    private(set) var currentIndex = 0
    
    func fetchNetworks(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getOwnNetwork(success: { (network) in
            for guide in network.lista ?? [] {
                if let cidade = guide.cidade {
                    if self.ownNetworks.index(forKey: cidade) != nil { // ja tem algo lá
                        self.ownNetworks[cidade]?.append(guide)
                    } else { // nao existe ainda
                        self.ownNetworks[cidade] = [guide]
                    }
                }
            }
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    // MARK: - Collection
    func getNumberOfTitles() -> Int {
        return self.ownNetworks.count
    }
    
    func getTitle(index: Int) -> String? {
        let keys = Array(ownNetworks.keys).sorted(by: <)
        return keys[index]
    }
    
    func moveToIndex(_ index: Int) {
        self.currentIndex = index
    }
    
    func isSelected(index: Int) -> Bool {
        return self.currentIndex == index
    }
    
    // MARK: - TableView
    func getNumberOfRows() -> Int {
        if Array(ownNetworks.keys).count == 0 { return 0 }
        let currentKey = Array(ownNetworks.keys).sorted(by: <)[currentIndex]
        return self.ownNetworks[currentKey]?.count ?? 0
    }
    
    func getMedicalGuide(index: Int) -> MedicalGuideModel? {
        let currentKey = Array(ownNetworks.keys).sorted(by: <)[currentIndex]
        guard let guide = ownNetworks[currentKey]?[index] else { return nil }
        
        let model = MedicalGuideModel()
        model.original = guide
        
        model.title = guide.titulo
        model.subtitle = guide.subTitulo
        model.desc = "Tipo de estabelecimento: \(guide.tipoEstabelecimento ?? "")\n\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")\n\(guide.cidade ?? "") - \(guide.uf ?? "")\n\(guide.telefone1 ?? "")"
        model.distance = guide.distancia == "0" ? nil : guide.distancia
        model.qualifications = guide.qualificacao
        
        model.socialReason = guide.razao
        model.cnpj = guide.cnpj
        model.stablishment = guide.tipoEstabelecimento
        model.address = "\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")"
//        model.phone = "\(guide.telefone1 ?? "") \(guide.telefone2 ?? "")"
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
        model.serviceOrSpecialty = guide._Tipo
        
        if guide.telefone2 != nil {
            model.phone = "\(guide.telefone1 ?? "")\n\(guide.telefone2 ?? "")"
        } else {
            model.phone = "\(guide.telefone1 ?? "")"
        }
        
        return model
    }
    
}
