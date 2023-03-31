//
//  PerguntaAutorizadorself.swift
//  Project
//
//  Created by Luan Rocha Damato on 16/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class PerguntaAutorizadorCell: UITableViewCell {

    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var viewPergunta: UIView!
    @IBOutlet weak var viewResposta: UIView!
    
    @IBOutlet weak var lblPerguntas: UILabel!
    @IBOutlet weak var lblResposta: UILabel!
    @IBOutlet weak var lblDataResposta: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setup(pergunta: PerguntaAutorizador){
        let dataHora = pergunta.dataPergunta?.components(separatedBy: "T")
        self.lblData.text = "\(dataHora?.first?.toDateBR() ?? "-") às \(dataHora?.last ?? "-")"
        self.lblPerguntas.text = "\(pergunta.pergunta ?? "")"
        let dataResposta = pergunta.dataResposta?.components(separatedBy: "T")
        self.lblDataResposta.text = "\(dataResposta?.first?.toDateBR() ?? "-") às \(dataResposta?.last ?? "-")"
        self.lblDataResposta.isHidden = !pergunta.isRespondida()
        self.lblResposta.text = pergunta.isRespondida() ? pergunta.resposta : "Aguardando Resposta..."
        
        
//        self.viewPergunta.backgroundColor = Colors.hexStringToUIColor(hex: "#31C719")
        self.viewPergunta.layer.cornerRadius = 8
        
        self.viewResposta.layer.cornerRadius = 8
        if !pergunta.isRespondida(){
            self.viewResposta.backgroundColor = .clear
        }
    }

    
}
