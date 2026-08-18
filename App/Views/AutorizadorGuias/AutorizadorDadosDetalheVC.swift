//
//  AutorizadorDadosDetalheVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 16/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorDadosDetalheVC: UIViewController {

    @IBOutlet weak var lblMatricula: UILabel!
    @IBOutlet weak var lblOrdem: UILabel!
    @IBOutlet weak var lblNome: UILabel!
    @IBOutlet weak var lblInterlocutor: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblProtocolo: UILabel!
    @IBOutlet weak var lblCovid: UILabel!
    @IBOutlet weak var lblTelefone: UILabel!
    @IBOutlet weak var lblAgendado: UILabel!
    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var lblCidade: UILabel!
    @IBOutlet weak var lblPrestador: UILabel!
    @IBOutlet weak var lblSemanaGestacional: UILabel!
    
    
    var autorizador: CabecalhoAutorizadorResponse?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let covid = (autorizador?.referenteCOVID?.lowercased() == "s") ? "Sim" : "Não"
        let agendado = (autorizador?.agendado?.lowercased() == "s") ? "Sim" : "Não"
        self.title = "Dados da Solicitação"
        lblMatricula.text = String(autorizador?.matricula ?? "")
        lblOrdem.text = "\(String(autorizador?.ordem ?? ""))"
        lblNome.text = autorizador?.nome
        lblInterlocutor.text = autorizador?.interlocutor
        lblEmail.text = autorizador?.email
        lblTelefone.text = autorizador?.telefone
        lblSemanaGestacional.text = "\(autorizador?.semanaGestacional ?? 0)"
        lblProtocolo.text = autorizador?.protocolo
        lblCovid.text = covid
        lblAgendado.text = agendado
        var data = autorizador?.dataAtendimento?.components(separatedBy: "T")[0].toDateBR() ?? ""
        if data == "00/00/0000"{
            data = "--"
        }
        lblData.text = data
        lblCidade.text = (autorizador?.cidadeAtendimento?.isEmpty ?? true) ? autorizador?.cidadeDes : autorizador?.cidadeAtendimento
        lblPrestador.text = autorizador?.prestador
    }


}
