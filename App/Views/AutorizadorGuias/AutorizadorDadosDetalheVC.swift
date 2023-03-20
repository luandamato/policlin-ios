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
    @IBOutlet weak var lblProtocolo: UILabel!
    @IBOutlet weak var lblCovid: UILabel!
    @IBOutlet weak var lblAgendado: UILabel!
    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var lblCidade: UILabel!
    @IBOutlet weak var lblPrestador: UILabel!
    @IBOutlet weak var lblSemanaGestacional: UILabel!
    
    
    var autorizador: CabecalhoAutorizadorResponse?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Dados da Solicitação"
        lblMatricula.text = autorizador?.matricula
        lblOrdem.text = autorizador?.ordem
        lblNome.text = autorizador?.interlocutor
        lblSemanaGestacional.text = "\(autorizador?.semanaGestacional ?? 0)"
        lblProtocolo.text = autorizador?.protocolo
        lblCovid.text = autorizador?.referenteCOVID
        lblAgendado.text = autorizador?.agendado
        var data = autorizador?.dataAtendimento?.components(separatedBy: "T")[0].toDateBR() ?? ""
        if data == "00/00/0000"{
            data = "--"
        }
        lblData.text = data
        lblCidade.text = !(autorizador?.cidadeDes?.isEmpty ?? true) ? autorizador?.cidadeDes : autorizador?.cidadeAtendimento
        lblPrestador.text = autorizador?.prestador
    }


}
