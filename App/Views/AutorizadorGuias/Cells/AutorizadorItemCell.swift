//
//  AutorizadorItemCell.swift
//  Project
//
//  Created by Luan Rocha Damato on 10/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorItemCell: UITableViewCell {

    @IBOutlet weak var checkButton: CheckboxButton!
    @IBOutlet weak var lblNumero: UILabel!
    @IBOutlet weak var LblNome: UILabel!
    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var viewStatus: UIView!
    
    func setup(isEditing: Bool, isSelected: Bool, item: AutorizadorItem) {
        checkButton.isHidden = !(isEditing && item.statusCod == "1")
        checkButton.isUserInteractionEnabled = false
        checkButton.isSelected = isSelected
        lblNumero.text = "Número WEB: \(item.numeroWEB ?? "0")"
        lblData.text = item.data?.components(separatedBy: "T")[0].toDateBR()
        lblStatus.text = item.statusDes
        LblNome.text = item.nome
        
        viewStatus.layer.cornerRadius = 8
        if item.statusCod == "1"{
            //verde - enviado
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#31C719").cgColor
        }
        else if item.statusCod == "2"{
            //amarelo - em analise
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#f5d505").cgColor
        }
        else if item.statusCod == "7"{
            //vermelho - cancelado
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#ff0000").cgColor
        }
        else if item.statusCod == "3"{
            //azul - finalizado
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#005fd4").cgColor
        }
        else if item.statusCod == "5"{
            //laranja - aguardando resposta
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#f07d11").cgColor
        }
        else if item.statusCod == "6"{
            //lilas - respondido
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#5a24b3").cgColor
        }
        
    }

    
}
