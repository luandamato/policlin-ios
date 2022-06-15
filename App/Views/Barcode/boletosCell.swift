//
//  boletosCell.swift
//  Policlin
//
//  Created by Luan Damato on 14/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

class boletosCell: UITableViewCell {

    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var lblBalor: UILabel!
    
    @IBOutlet weak var arredondar0: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }
    
    func setup(boleto: BoletosResponse){
        arredondar0.clipsToBounds = true
        arredondar0.layer.cornerRadius = 10
        
        self.lblData.text = boleto.vencimento?.dateToMonthYear()
        self.lblBalor.text = formatCurrency(value: Double((boleto.valor)!), moeda: "R$")
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
