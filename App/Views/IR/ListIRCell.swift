//
//  ListIRCell.swift
//  Policlin
//
//  Created by Luan Damato on 23/01/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class ListIRCell: UITableViewCell {

    @IBOutlet weak var imgArredondar: UIImageView!
    @IBOutlet weak var lblAno: UILabel!
    @IBOutlet weak var lblDescricao: UILabel!
    var link = ""
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    func setup(item: ItemIR){
        imgArredondar.clipsToBounds = true
        imgArredondar.layer.cornerRadius = 8
        
        lblAno.text = item.descricao
//        lblDescricao.text = item.descricao
        self.link = item.link ?? ""
    }

    @IBAction func abrirPdf(_ sender: Any) {
        if let url = URL(string: self.link) {
            print("abrindo \(self.link)")
            UIApplication.shared.open(url)
        }
    }
    
}
