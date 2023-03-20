//
//  PerguntaAutorizadorCell.swift
//  Project
//
//  Created by Luan Rocha Damato on 16/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class PerguntaAutorizadorCell: UITableViewCell {

    @IBOutlet weak var viewArredondar: UIView!
    @IBOutlet weak var lblData: UILabel!
    
    @IBOutlet weak var lblPerguntas: UILabel!
    @IBOutlet weak var lblResposta: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        viewArredondar.layer.cornerRadius = CGFloat(viewArredondar.frame.height / 2)
    }

    
}
