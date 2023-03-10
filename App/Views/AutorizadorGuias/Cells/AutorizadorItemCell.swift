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
        checkButton.isHidden = !isEditing
        checkButton.isUserInteractionEnabled = false
        checkButton.isSelected = isSelected
        
        lblNumero.text = "Número: \(item.numeroWEB ?? "0")"
        lblData.text = "Número: \(item.data ?? "")"
        lblStatus.text = "Número: \(item.statusDes ?? "")"
        LblNome.text = "Número: \(item.nome ?? "")"
        
        viewStatus.layer.cornerRadius = 8
        if item.statusCod == "1"{
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#31C719").cgColor
        }
        else if item.statusCod == "2"{
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#db7d09").cgColor
        }
        else if item.statusCod == "7"{
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#ff0000").cgColor
        }
        else{
            self.viewStatus.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#160394").cgColor
        }
        
    }

    
}
