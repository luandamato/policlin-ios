//
//  FavoritesViewModel.swift
//  Project
//
//  Created by Victor Catão on 10/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class FavoritesViewModel {
    
    var favoritesResponse: FavoritesResponse?
    var favorites: [String : [MedicalGuide]] = [:]
    
    func fetchFavorites(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getFavorite(success: { (response) in
            self.favoritesResponse = response
            self.favorites = [:]
            // especialidade
            for guide in self.favoritesResponse?.lista ?? [] {
                if let especialidade = guide.inf?.especialidade {
                    if self.favorites.index(forKey: especialidade) != nil { // ja tem algo lá
                        if let e = guide.inf {
                            self.favorites[especialidade]?.append(e)
                        }
                    } else { // nao existe ainda
                        if let e = guide.inf {
                            self.favorites[especialidade] = [e]
                        }
                    }
                }
            }
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getNumberOfSections() -> Int {
        return favorites.count
    }
    
    func getNumberOfRows(section: Int) -> Int {
        let keys = Array(favorites.keys)
        let medicalGuide = favorites[keys[section]]
        return medicalGuide?.count ?? 0
    }
    
    func getTitle(indexPath: IndexPath) -> String? {
        let keys = Array(favorites.keys)
        let medicalGuide = favorites[keys[indexPath.section]]
        return medicalGuide?[indexPath.row].titulo
    }
    
    func getHeaderTitle(forSection section: Int) -> String {
        let keys = Array(favorites.keys)
        let medicalGuide = favorites[keys[section]]
        return medicalGuide?.first?.especialidade ?? ""
    }
    
    func getModel(forIndexPath indexPath: IndexPath) -> MedicalGuideModel? {
        let keys = Array(favorites.keys)
        guard let guide = favorites[keys[indexPath.section]]?[indexPath.row] else { return nil }
        
        let model = MedicalGuideModel()
        model.original = guide
        
        model.title = guide.titulo
        model.subtitle = guide.subTitulo
        model.desc = "Tipo de estabelecimento: \(guide.tipoEstabelecimento ?? "")\nEspecialidade/Serviço: \(guide.especialidade ?? "")\n\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")\n\(guide.cidade ?? "") - \(guide.uf ?? "")\n\(guide.telefone1 ?? "")"
        model.distance = guide.distancia == "0" ? nil : guide.distancia
        model.qualifications = guide.qualificacao
        
        model.socialReason = guide.razao
        model.cnpj = guide.cnpj
        model.stablishment = guide.tipoEstabelecimento
        model.address = "\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")"
        model.phone = "\(guide.telefone1 ?? "") \(guide.telefone2 ?? "")"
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
        model.serviceOrSpecialty = guide._Tipo
        
        return model
    }
    
}
