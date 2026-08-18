//
//  MAPPManager.swift
//  Catao
//
//  Created by Policlin on 30/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import Foundation

private func decode<T: Decodable>(_ type: T.Type, from json: String) -> T? {
    guard let data = json.data(using: .utf8) else {
        print("❌ [Decode] Falha ao converter JSON para Data — tipo: \(T.self)")
        return nil
    }

    let decoder = JSONDecoder()
//    decoder.keyDecodingStrategy = .convertFromSnakeCase

    do {
        return try decoder.decode(type, from: data)
    } catch let DecodingError.keyNotFound(key, context) {
        print("❌ [Decode] Chave não encontrada: '\(key.stringValue)'")
        print("   Caminho: \(context.codingPath.map(\.stringValue).joined(separator: " → "))")
        print("   Descrição: \(context.debugDescription)")
    } catch let DecodingError.typeMismatch(type, context) {
        print("❌ [Decode] Tipo incompatível: esperado \(type)")
        print("   Caminho: \(context.codingPath.map(\.stringValue).joined(separator: " → "))")
        print("   Descrição: \(context.debugDescription)")
    } catch let DecodingError.valueNotFound(type, context) {
        print("❌ [Decode] Valor ausente para tipo \(type)")
        print("   Caminho: \(context.codingPath.map(\.stringValue).joined(separator: " → "))")
        print("   Descrição: \(context.debugDescription)")
    } catch let DecodingError.dataCorrupted(context) {
        print("❌ [Decode] JSON corrompido ou inválido")
        print("   Caminho: \(context.codingPath.map(\.stringValue).joined(separator: " → "))")
        print("   Descrição: \(context.debugDescription)")
    } catch {
        print("❌ [Decode] Erro desconhecido: \(error.localizedDescription)")
    }

    return nil
}

private func handleError(
    _ err: String,
    _ statusCode: Int,
    _ errorCallback: ((String, Int) -> Void)?
) {
    print(err, statusCode)

    let erro = decode(ErrorResponse.self, from: err)

    errorCallback?(
        erro?.msgExterna ?? "Verifique a sua conexão", erro?.codAcao ?? -1
    )
}

class MAPPManager: APIManager {
    
    static func signIn(
        request: LoginRequest,
        success: ((UserResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_LOGIN,
            params: request.toDictionary(),
            success: { response in
                
                guard let user = decode(UserResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                UserDefaults.standard.set(user.token, forKey: KEY_USER_TOKEN)
                UserDefaults.standard.set(user.inf?.descricaoPlano, forKey: KEY_USER_PLAN_DESC)
                UserDefaults.standard.set(user.inf?.nome, forKey: KEY_USER_NAME)
                UserDefaults.standard.set(user.inf?.foto_Perfil, forKey: KEY_USER_PICTURE)
                UserDefaults.standard.set(user.inf?.email, forKey: KEY_USER_EMAIL)
                UserDefaults.standard.set(user.inf?.ddd, forKey: KEY_USER_DDD)
                UserDefaults.standard.set(user.inf?.celular, forKey: KEY_USER_CELULAR)
                UserDefaults.standard.set(user.inf?.cpf, forKey: KEY_USER_CPF)
                UserDefaults.standard.set(user.inf?.dtaNasc, forKey: KEY_USER_DTANASC)
                UserDefaults.standard.set(request.matricula, forKey: KEY_USER_MATRICULA)
                UserDefaults.standard.set(request.ordem, forKey: KEY_USER_ORDEM)
                UserDefaults.standard.set(true, forKey: KEY_PREFERENCES_NOTIFICATIONS)
                UserDefaults.standard.set(true, forKey: KEY_PREFERENCES_LOCATION)
                
                success?(user)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getBanners(
        success: ((BannersResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: "http://mpoli.tangram.net.br/appplcsa/api",
            service: GET_BANNERS,
            params: ["retornaFoto": true, "id": 0],
            success: { response in
                
                guard let result = decode(BannersResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func userMaintenance(
        request: CreateAccountRequest,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_USER_MAINTENANCE,
            params: request.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func recoverPassword(
        request: RecoverPasswordRequest,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_RECOVER_PASSWORD,
            params: request.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getMedicalFilter(
        success: ((MedicalGuideFilterResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        getToAPIService(
            service: GET_MEDICAL_GUIDE_FILTER,
            params: nil,
            success: { response in
                
                guard let result = decode(MedicalGuideFilterResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getMedicalList(
        request: MedicalGuideRequest,
        success: ((MedicalGuideListResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        getToAPIService(
            service: GET_MEDICAL_GUIDE_LIST,
            params: request.toDictionary(),
            success: { response in
                
                guard let result = decode(MedicalGuideListResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getServedPlans(
        request: ServedPlansRequest,
        success: ((ServedPlansResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        getToAPIService(
            service: GET_MEDICAL_GUIDE_SERVED_PLANS,
            params: request.toDictionary(),
            success: { response in
                
                guard let result = decode(ServedPlansResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func favorite(
        request: FavoriteRequest,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_FAVORITE,
            params: request.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getFavorite(
        success: ((FavoritesResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: GET_FAVORITES,
            params: nil,
            success: { response in
                
                UserDefaults.standard.set(response, forKey: KEY_USER_FAVORITES)
                
                guard let result = decode(FavoritesResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            
            if let localResponse = UserDefaults.standard.string(forKey: KEY_USER_FAVORITES),
               statusCode == ERROR_NOT_CONNECTED {
                
                guard let result = decode(FavoritesResponse.self, from: localResponse) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            } else {
                error?(err, statusCode)
            }
        }
    }
    
    static func getOwnNetwork(
        success: ((OwnNetworkResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        getToAPIService(
            service: GET_OWN_NETWORK,
            params: nil,
            success: { response in
                
                guard let result = decode(OwnNetworkResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getCarteirinha(
        success: ((HealthInsuranceCardResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: GET_CARTEIRINHA,
            params: nil,
            success: { response in
                
                UserDefaults.standard.set(response, forKey: KEY_USER_CARTEIRINHA)
                
                guard let result = decode(HealthInsuranceCardResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            
            if let localResponse = UserDefaults.standard.string(forKey: KEY_USER_CARTEIRINHA),
               statusCode == ERROR_NOT_CONNECTED {
                
                guard let result = decode(HealthInsuranceCardResponse.self, from: localResponse) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            } else {
                error?(err, statusCode)
            }
        }
    }
    
    static func getUnits(
        success: ((OwnNetworkResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        getToAPIService(
            service: GET_UNITS,
            params: nil,
            success: { response in
                
                guard let result = decode(OwnNetworkResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getUser(
        success: ((ProfileResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_RETURN_BENEFICIARIO,
            params: nil,
            success: { response in
                
                guard let user = decode(ProfileResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                UserDefaults.standard.set(user.email, forKey: KEY_USER_EMAIL)
                UserDefaults.standard.set(user.ddd, forKey: KEY_USER_DDD)
                UserDefaults.standard.set(user.celular, forKey: KEY_USER_CELULAR)
                UserDefaults.standard.set(user.cpf, forKey: KEY_USER_CPF)
                UserDefaults.standard.set(user.dtaNasc, forKey: KEY_USER_DTANASC)
                UserDefaults.standard.set(user.matricula, forKey: KEY_USER_MATRICULA)
                UserDefaults.standard.set(user.ordem, forKey: KEY_USER_ORDEM)
                UserDefaults.standard.set(user.foto_Perfil, forKey: KEY_USER_PICTURE)
                
                success?(user)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func updateAvatar(
        request: AvatarRequest,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_UPDATE_AVATAR,
            params: request.toDictionary(),
            success: { response in
                
                UserDefaults.standard.set(request.avatar, forKey: KEY_USER_PICTURE)
                
                NotificationCenter.default.post(
                    name: NSNotification.Name.init(KEY_USER_PICTURE),
                    object: nil
                )
                
                success?()
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func updatePhone(
        request: UpdatePhoneRequest,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_UPDATE_PHONE,
            params: request.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func updatePassword(
        request: UpdatePasswordRequest,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_UPDATE_PASSWORD,
            params: request.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func checkUserLogged(
        request: CheckSessionRequest,
        success: ((CheckSessionResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: POST_VALIDA_BENEFICIARIO,
            params: request.toDictionary(),
            success: { response in
                
                guard let result = decode(CheckSessionResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getBoletos(
        params: [String: Any]?,
        success: ((ListaBoletos) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_BOLETOS,
            params: params,
            success: { response in
                
                guard let result = decode(ListaBoletos.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getPermissao(
        success: ((acessoBotoes) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_PERMISSAO,
            params: nil,
            success: { response in
                
                guard let result = decode(acessoBotoes.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getCombos(
        params: [String: Any]?,
        success: ((ListaCombos) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_COMBOS,
            params: params,
            success: { response in
                
                guard let result = decode(ListaCombos.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getValoresCoparticipacao(
        params: [String: Any]?,
        success: ((ListaValoresCopart) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_VALORES_COPARTICIPACAO,
            params: params,
            success: { response in
                
                guard let result = decode(ListaValoresCopart.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getAnosCombo(
        success: ((ListaCombosInt) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiExtratoCopartComboAno",
            params: nil,
            success: { response in
                
                guard let result = decode(ListaCombosInt.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getMesesCombo(
        ano: Int,
        success: ((ListaCombosInt) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let params = ["ano": ano]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiExtratoCopartComboMes",
            params: params,
            success: { response in
                
                guard let result = decode(ListaCombosInt.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getExtratoCoparticipacao(
        params: [String: Any]?,
        success: ((ListaExtratoCopart) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiExtratoCoparticipacao",
            params: params,
            success: { response in
                
                guard let result = decode(ListaExtratoCopart.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getNotifications(
        success: ((NotificationResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        getToAPIService(
            service: "/MAPP_Notificacoes",
            params: nil,
            success: { response in
                
                guard let result = decode(NotificationResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func deleteNotifications(
        ids: [String],
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            service: "/MAPP_Notificacoes",
            params: ["id": ids.joined(separator: ",")],
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getListIR(
        success: ((ListaIR) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_IR,
            params: nil,
            success: { response in
                
                guard let result = decode(ListaIR.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getListAutorizador(
        success: ((ListaAutorizadores) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_AUTORIZADOR,
            params: nil,
            success: { response in
                
                guard let result = decode(ListaAutorizadores.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getCidadesAutorizador(
        success: ((ListaCidade) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_CIDADES,
            params: nil,
            success: { response in
                
                guard let result = decode(ListaCidade.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func GravarAutorizador(
        obj: NovoAutorizador,
        success: ((NovoAutorizadorResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorGravarCabecalho",
            params: obj.toDictionary(),
            success: { response in
                
                guard let result = decode(NovoAutorizadorResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func AddAnexoAutorizador(
        obj: AutorizadorAnexo,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorGravarAnexo",
            params: obj.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func AddAnexoAutorizadorV2(
        obj: AutorizadorAnexoV2,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_MAPP,
            service: "/apiAutorizadorGravarAnexo",
            params: obj.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func DeleteAutorizador(
        id: String,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let p = ["numeroWEB": id]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: DELETE_AUTORIZADOR,
            params: p,
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getPrazoAutorizador(
        success: ((PrazosAutorizador) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: GET_PRAZO_AUTORIZADOR,
            params: nil,
            success: { response in
                
                guard let result = decode(PrazosAutorizador.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func GetAutorizador(
        id: String,
        success: ((NovoAutorizadorResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let p = ["numeroWEB": id]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorBuscaCabecalho",
            params: p,
            success: { response in
                
                guard let result = decode(NovoAutorizadorResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func GetAutorizadorImagens(
        id: String,
        success: ((ListaImagensAutorizador) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let p = ["numeroWEB": id]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorBuscaAnexos",
            params: p,
            success: { response in
                
                guard let result = decode(ListaImagensAutorizador.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func GetAutorizadorGuias(
        id: String,
        success: ((ListaGuiasAutorizador) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let p = ["numeroWEB": id]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorBuscaGuias",
            params: p,
            success: { response in
                
                guard let result = decode(ListaGuiasAutorizador.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func GetAutorizadorPerguntas(
        id: String,
        success: ((ListaPerguntasAutorizador) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let p = ["numeroWEB": id]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorBuscaPerguntas",
            params: p,
            success: { response in
                
                guard let result = decode(ListaPerguntasAutorizador.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func ResponderAutorizador(
        obj: RespostaAutorizador,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorGravarResposta",
            params: obj.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func AddAnexoRespostaAutorizador(
        obj: AutorizadorRespostaAnexo,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiAutorizadorGravarRespostaAnexo",
            params: obj.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func AddAnexoRespostaAutorizadorV2(
        obj: AutorizadorRespostaAnexoV2,
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_MAPP,
            service: "/apiAutorizadorGravarRespostaAnexo",
            params: obj.toDictionary(),
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getDadosCentralAtendimento(
        success: ((CentralResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiGetDadosCentral",
            params: nil,
            success: { response in
                
                guard let result = decode(CentralResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getTokenAtendimento(
        ordem: String,
        success: ((TokenAtendimentoResponse) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        let p = ["ordemToken": ordem]
        
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiTokenAtendimento",
            params: p,
            success: { response in
                
                guard let result = decode(TokenAtendimentoResponse.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func getBeneficiariosToken(
        success: ((listaBeneficiario) -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiListaBeneficiario",
            params: nil,
            success: { response in
                
                guard let result = decode(listaBeneficiario.self, from: response) else {
                    error?("Erro ao processar resposta", -1)
                    return
                }
                
                success?(result)
                
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
    
    static func deleteUser(
        success: (() -> Void)?,
        error: ((String, Int) -> Void)?
    ) {
        postToAPIService(
            baseURL: API_URL_APIAPP,
            service: "/apiExcluirCadastroApp",
            params: nil,
            success: { response in
                success?()
            }
        ) { err, statusCode in
            error?(err, statusCode)
        }
    }
}
