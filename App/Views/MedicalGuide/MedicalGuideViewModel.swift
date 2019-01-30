//
//  MedicalGuideViewModel.swift
//  Catao
//
//  Created by Victor Catão on 01/01/19.
//  Copyright © 2019 Catao. All rights reserved.
//

import Foundation

protocol MedicalGuideViewModelDelegate {
    func showPlan(_ plan: String?)
}
class MedicalGuideViewModel {
    
    var filter = MedicalGuideRequest()
    private var filterResponse: MedicalGuideFilterResponse?
    
    var userLat: Double?
    var userLong: Double?
    
    var delegate: MedicalGuideViewModelDelegate?
    
    func fetchFilter(success: @escaping()->(), error: @escaping(String)->()) {
        MAPPManager.getMedicalFilter(success: { (response) in
            self.filterResponse = response
            if let planDesc = UserDefaults.standard.string(forKey: KEY_USER_PLAN_DESC) {
                for plan in response.plano?.lista ?? [] {
                    if plan.Descricao_Plano == planDesc {
                        self.filter.codigo_Plano = plan.Codigo_Plano
                        self.delegate?.showPlan(plan.Descricao_Plano)
                    }
                }
            }
            
            success()
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getQualifications() -> [QualificacaoLista] {
        return self.filterResponse?.qualificacao?.lista ?? []
    }
    
    func getNumberOfQualifications() -> Int {
        return self.filterResponse?.qualificacao?.lista?.count ?? 0
    }
    
    func getQualifition(at index: Int) -> QualificacaoLista? {
        return filterResponse?.qualificacao?.lista?[index]
    }
    
    func selectQualification(at index: Int) {
        filterResponse?.qualificacao?.lista?[index].isSelected = !(filterResponse?.qualificacao?.lista?[index].isSelected ?? true)
    }
    
    func getSelectedQualifications() -> [String]? {
        return self.filterResponse?.qualificacao?.lista?.filter{ $0.isSelected == true }.map({ $0.cod ?? ""})
    }
    
    func resetQualificationsSelection() {
        for qualific in self.filterResponse?.qualificacao?.lista ?? [] {
            qualific.isSelected = false
        }
    }
    
    // pickers
    func getPlans() -> [String] {
        return self.filterResponse?.plano?.lista?.map({ $0.Descricao_Plano ?? "" }) ?? []
    }
    
    func selectPlan(index: Int?) {
        if let i = index {
            self.filter.codigo_Plano = self.filterResponse?.plano?.lista?[i].Codigo_Plano
        } else {
            self.filter.codigo_Plano = nil
        }
    }
    
    func getCities() -> [String] {
        return self.filterResponse?.cidade?.lista?.map({ $0.descricao_Cidade ?? "" }) ?? []
    }
    
    func selectCity(index: Int?) {
        if let i = index {
            self.filter.codigo_Cidade = self.filterResponse?.cidade?.lista?[i].codigo_Cidade
        } else {
            self.filter.codigo_Cidade = nil
        }
    }
    
    func getSpecialties() -> [String] {
        return self.filterResponse?.especialidadeServico?.lista?.map({ $0.Descricao_Especialidade_Servicos ?? "" }) ?? []
    }
    
    func selectSpecialty(index: Int?) {
        if let i = index {
            let specialtyOrService = self.filterResponse?.especialidadeServico?.lista?[i]
            self.filter.codigo_Especialidade_Servico = self.filterResponse?.especialidadeServico?.lista?[i].Codigo_Especialidade_Servicos
            self.filter.Ent_Tipo = specialtyOrService?.Tipo_Especialidade_Servicos
        } else {
            self.filter.codigo_Especialidade_Servico = nil
            self.filter.Ent_Tipo = nil
        }
    }

//    func getServices() -> [String] {
//        return self.filterResponse?.especialidadeServico?.lista?.filter({$0.Tipo_Especialidade_Servicos == "S"}).map({ $0.Descricao_Especialidade_Servicos ?? "" }) ?? []
//    }
//
//    func selectService(index: Int?) {
//        if let i = index {
//            self.filter.codigo_Especialidade_Servico = self.filterResponse?.especialidadeServico?.lista?.filter({$0.Tipo_Especialidade_Servicos == "S"})[i].Codigo_Especialidade_Servicos
//            self.filter.Ent_Tipo = "S"
//        } else {
//            self.filter.codigo_Especialidade_Servico = nil
//            self.filter.Ent_Tipo = nil
//        }
//    }
    
    func getServicesForAdvanced() -> [String] {
        return self.filterResponse?.tipoServico?.lista?.map({ $0.Descricao_TipoServico ?? "" }) ?? []
    }
    
    func selectServiceForAdvanced(index: Int?) {
        if let i = index {
            self.filter.FilAvanc_TipoServico = self.filterResponse?.tipoServico?.lista?[i].Codigo_TipoServico
        } else {
            self.filter.FilAvanc_TipoServico = nil
        }
    }
    
    func getProfessionalClasses() -> [String] {
        return self.filterResponse?.classeProfissional?.lista?.map({ $0.Descricao_ClasseProfissional ?? "" }) ?? []
    }
    
    func selectProfessionalClass(index: Int?) {
        if let i = index {
            self.filter.FilAvanc_ClasseProfissional = self.filterResponse?.classeProfissional?.lista?[i].Codigo_ClasseProfissional
        } else {
            self.filter.FilAvanc_ClasseProfissional = nil
        }
    }
    
    func getEstablishmentTypes() -> [String] {
        return self.filterResponse?.tipoEstabelecimento?.lista?.map({ $0.Descricao_TipoEstabelecimento ?? "" }) ?? []
    }
    
    func selecEstablishmentType(index: Int?) {
        if let i = index {
            self.filter.FilAvanc_TipoEstabelecimentoCNES = self.filterResponse?.tipoEstabelecimento?.lista?[i].Codigo_TipoEstabelecimento
        } else {
            self.filter.FilAvanc_TipoEstabelecimentoCNES = nil
        }
    }

    
    
    func hasWarning() -> Bool {
        var nilCounter = 0
        if self.filter.codigo_Plano == nil { nilCounter += 1 }
        if self.filter.codigo_Cidade == nil { nilCounter += 1 }
        if self.filter.codigo_Especialidade_Servico == nil { nilCounter += 1 }
        return nilCounter >= 1
    }
    
    
    
    func getList(success: @escaping([MedicalGuideModel])->(), error: @escaping(String)->()) {
        if let lat = userLat {
            self.filter.locLatitude = "\(lat)"
        }
        if let long = userLong {
            self.filter.locLongitude = "\(long)"
        }
        
        self.filter.FilAvanc_Qualificacoes = self.getQualifications().filter({ $0.isSelected }).map({ $0.cod ?? "" }).joined(separator: ";")
        
        MAPPManager.getMedicalList(request: self.filter, success: { response in
            var medicalList: [MedicalGuideModel] = []
            
            
            for (planCount, plan) in (response.planos ?? []).enumerated() {
                var model = MedicalGuideModel()
                model.plan = plan.PlanoNome
                
                for (cityCount, city) in (plan.cidades ?? []).enumerated() {
                    model.city = city.CidadeNome
                    
                    for (serviceCount, service) in (city.tiposervico ?? []).enumerated() {
                        model.service = service.TIPOSERV
                        
                        for (specialtyCount, specialty) in (service.especialidade ?? []).enumerated() {
                            model.specialty = specialty.EspecialidadeNome
                            
                            for (guideCount, guide) in (specialty.guiamedico ?? []).enumerated() {
                                if(guideCount != 0) {
                                    model = MedicalGuideModel()
                                }
                                
                                model.title = guide.titulo
                                model.subtitle = guide.subTitulo
                                model.desc = "Tipo de estabelecimento: \(guide.tipoEstabelecimento ?? "")\nEspecialidade/Serviço: \(guide.especialidade ?? "")\n\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")\n\(guide.cidade ?? "") - \(guide.uf ?? "")\n\(guide.telefone1 ?? "")"
                                model.distance = guide.distancia == "0" ? nil : guide.distancia
                                model.qualifications = guide.qualificacao
                                model.phone1 = guide.telefone1
                                model.phone2 = guide.telefone2
                                
                                model.socialReason = guide.razao
                                model.cnpj = guide.cnpj
                                model.stablishment = guide.tipoEstabelecimento
                                model.address = "\(guide.logrodouro ?? ""), \(guide.numero ?? "") - \(guide.bairro ?? "") - CEP \(guide.cep ?? "")"
                                model.phone = "\(guide.telefone1 ?? "") \(guide.telefone2 ?? "")"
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
                                
                                medicalList.append(model)
                                
                                if guideCount == (specialty.guiamedico ?? []).count - 1 {
                                    model = MedicalGuideModel()
                                }
                            }
                        }
                        
                    }
                    
                }
                
            }
            success(medicalList)
        }) { (msg, _) in
            error(msg)
        }
    }
    
}
