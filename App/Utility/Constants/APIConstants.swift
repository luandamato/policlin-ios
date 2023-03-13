//
//  APIConstants.swift
//  Catao
//
//  Created by Catao on 18/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import Foundation

#if PROD_ENVEIRONMENT
let API_URL_MAPP = "http://policlinsaude.com.br/mapp/api"
let API_URL_APIAPP = "http://policlinsaude.com.br/apiapp/rest"
#else
let API_URL_MAPP = "http://policlinsaude.com.br/mapp2/api"
let API_URL_APIAPP = "http://policlinsaude.com.br/apiapp_prot/rest"
#endif






// Login
let POST_LOGIN = "/MAPP_Login"

// Banners
let GET_BANNERS = "/Banner"

// User
let POST_USER_MAINTENANCE = "/MAPP_ManutencaoBeneficiario"
let POST_RETURN_BENEFICIARIO = "/MAPP_RetornaBeneficiario"
let POST_RECOVER_PASSWORD = "/MAPP_RecuperarSenha"

// Medical Guide
let GET_MEDICAL_GUIDE_FILTER = "/MAPP_RetornaGuiaMedicoFiltrov2"
let GET_MEDICAL_GUIDE_LIST = "/MAPP_Retorna_GuiaMedicov4"
let GET_MEDICAL_GUIDE_SERVED_PLANS = "/MAPP_RetornaGuiaMedicoDetalhes"
let POST_FAVORITE = "/MAPP_ManutencaoFavoritos"
let GET_FAVORITES = "/MAPP_RetornaFavoritos"

// Rede Própria
let GET_OWN_NETWORK = "/MAPP_RetornaRedePropria"


// Carteirinha
let GET_CARTEIRINHA = "/MAPP_CarterinhaVirtualv2"

// Unidades Policlin Saúde
let GET_UNITS = "/MAPP_RetornaRedeUnidades"

// Perfil
let POST_UPDATE_PASSWORD = "/MAPP_AtualizaSenha"
let POST_UPDATE_PHONE = "/MAPP_AtualizaTelefone"
let POST_UPDATE_AVATAR = "/MAPP_AtualizaAvatar"

// Sessao
let POST_VALIDA_BENEFICIARIO = "/MAPP_ValidaBeneficiario"


let GET_BOLETOS = "/apiBoletos"
let GET_PERMISSAO = "/apiAcessoBotoes"
let GET_COMBOS = "/APIValoresCopartCombos"
let GET_VALORES_COPARTICIPACAO = "/apiValoresCopart"
let GET_IR = "/apiIR"
let GET_AUTORIZADOR = "/apiAutorizadorPesquisa"
let GET_CIDADES = "/apiAutorizadorCombo"
let DELETE_AUTORIZADOR = "/apiAutorizadorCancelar"
let GET_PRAZO_AUTORIZADOR = "/apiAutorizadorPrazoResposta"

