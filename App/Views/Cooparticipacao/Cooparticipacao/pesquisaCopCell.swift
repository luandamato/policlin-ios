//
//  pesquisaCopCell.swift
//  Policlin
//
//  Created by Luan Damato on 05/07/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

class pesquisaCopCell: UITableViewCell {

    @IBOutlet weak var viewPrincipal: UIView!
    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var lblPrestador: UILabel!
    @IBOutlet weak var stack: UIStackView!
    override func awakeFromNib() {
        super.awakeFromNib()
        self.layer.cornerRadius = 8
        self.viewPrincipal.layer.cornerRadius = 8
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configCell(extrato: ExtratoCopartResponse){
        lblData.text = extrato.data?.toDateBR()
        lblPrestador.text = extrato.prestador

        for view in self.stack.subviews {
            view.removeFromSuperview()
        }
        
        var count = 1
        if let itens = extrato.itens{
            for item in itens{
                if let view = Bundle.main.loadNibNamed("viewPesquisaCop", owner: self, options: nil)?.first as? viewPesquisaCop  {
                    view.lblTuss.text = "\(item.codigo ?? "-") - \(item.descricao ?? "-")"
                    view.lblGrupo.text = "\(item.copartCod ?? "-") - \(item.copartDes ?? "-")"
                    view.lblValor.text = "R$ \(item.valor ?? "00,00")"
                    view.viewCop.isHidden = (item.copartDes?.isEmpty ?? true)
                    view.viewSeparator.isHidden = extrato.itens!.count <= count
                    count += 1

                    self.stack.addArrangedSubview(view)
                }
            }
        }
        
    }
    
}
