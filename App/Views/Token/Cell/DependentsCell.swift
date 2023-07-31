//
//  DependentsCell.swift
//  Project
//
//  Created by Luan Rocha Damato on 28/07/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class DependentsCell: UITableViewCell {

    @IBOutlet weak var lblNome: UILabel!
    @IBOutlet weak var lblMatricula: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func setup(nome: String, matricula: String){
        lblNome.text = nome
        lblMatricula.text = matricula
    }
    
}
