//
//  boletoDetalheVC.swift
//  Policlin
//
//  Created by Luan Damato on 14/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

class boletoDetalheVC: UIViewController {

    @IBOutlet weak var viewArredondar: UIView!
    @IBOutlet weak var viewBorda: UIView!
    @IBOutlet weak var viewCopiar: UIView!
    @IBOutlet weak var lblValor: UILabel!
    @IBOutlet weak var lblVencimento: UILabel!
    @IBOutlet weak var lblLinhaDIgitavel: UILabel!
    
    @IBOutlet weak var btnCopiar: CataoUIButton!
    @IBOutlet weak var btnPdf: CataoUIButton!
    
    var boleto: BoletosResponse?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "DETALHE"
        self.setup()
        
    }
    
    func setup(){
        self.viewBorda.layer.cornerRadius = 8
        
        self.viewArredondar.layer.cornerRadius = 8
        
        self.lblValor.text = formatCurrency(value: Double((boleto?.valor)!), moeda: "R$")
        self.lblVencimento.text = "Vencimento \(self.boleto?.vencimento?.toDateBR() ?? "")"
        
        self.lblLinhaDIgitavel.text = self.boleto?.linhaDigitavel
        if ((self.boleto?.linhaDigitavel?.isEmpty) ?? true){
            self.lblLinhaDIgitavel.text = self.boleto?.informacoes
            self.btnCopiar.isHidden = true
            self.btnPdf.isHidden = true
            self.viewCopiar.isHidden = true
        }
    }

    @IBAction func copiarCodigo(_ sender: Any) {
        UIPasteboard.general.string = self.lblLinhaDIgitavel.text
        self.btnCopiar.setTitle("Código Copiado", for: .normal)
        self.btnCopiar.backgroundColor = Colors.hexStringToUIColor(hex: "#31C719")
    }
    
    @IBAction func verPdf(_ sender: Any) {
        print(self.boleto?.link as Any)
        guard let url = URL(string: self.boleto?.link ?? "") else { return }
        UIApplication.shared.open(url)
    }
    
}
