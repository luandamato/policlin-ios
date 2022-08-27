//
//  valorCopCell.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

class valorCopCell: UITableViewCell {

    @IBOutlet weak var lblCodigo: UILabel!
    @IBOutlet weak var lblProcedimento: UILabel!
    @IBOutlet weak var lblValor: UILabel!
    @IBOutlet weak var viewCopart: UIView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.layer.cornerRadius = 8
    }
    
    func setup(model: ValoresCopartResponse, copart: Bool){
        self.lblCodigo.text = "\(model.tussCod ?? "") - \(model.tussDes ?? "")"
        self.lblProcedimento.text = "\(model.copartCod ?? "-") - \(model.copartDes ?? "-")"
        self.lblValor.text = "R$ \(model.valor ?? "0,00")"
        self.viewCopart.isHidden = copart
    }
    
    
//    func setupValores(model: itensExtratoCopart){
//        self.lblCodigo.text = model.codigo
//        self.lblDescricao.text = "\(model.copartCod ?? "-") - \(model.copartDes ?? "-")"
//        self.lblProcedimento.text = model.descricao
//        self.lblValor.text = "R$ \(model.valor ?? "0,00")"
//    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
