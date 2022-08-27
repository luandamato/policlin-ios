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
    @IBOutlet weak var lblDetalhe: UILabel!
    
    @IBOutlet weak var arredondar0: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }
    
    func setup(boleto: BoletosResponse){
        arredondar0.clipsToBounds = true
        arredondar0.layer.cornerRadius = 4
        
        lblDetalhe.text = boleto.informacoes
        self.lblData.text = boleto.vencimento?.dateToMonthYear()
        self.lblBalor.text = formatCurrency(value: Double((boleto.valor)!), moeda: "R$")
        
        //if boleto.linhaDigitavel?.isEmpty ?? true{
        if !(boleto.informacoes?.contains("aberto") ?? true){
            self.lblBalor.textColor = Colors.hexStringToUIColor(hex: "#31C719")
            self.arredondar0.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#31C719").cgColor
        }
        else{
            self.lblBalor.textColor = Colors.hexStringToUIColor(hex: "#FB9E14")
            self.arredondar0.layer.backgroundColor = Colors.hexStringToUIColor(hex: "#FB9E14").cgColor
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
