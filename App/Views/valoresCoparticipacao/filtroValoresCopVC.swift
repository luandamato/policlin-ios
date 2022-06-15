//
//  filtroValoresCopVC.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0

class filtroValoresCopVC: UIViewController {

    @IBOutlet weak var lblAno: UILabel!
    @IBOutlet weak var lblMes: UILabel!
    
    var ano = Calendar.current.component(.year, from: Date())
    var mes = 0
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    @IBAction func comboAno(_ sender: Any) {
        let year = Calendar.current.component(.year, from: Date())
        var anos: [Int] = []
        
        for ano in (year - 5)...year{
            anos.append(ano)
        }
        
        ActionSheetStringPicker.show(
            withTitle: "Selecione o Ano",
            rows: anos ,
            initialSelection: 5,
            doneBlock: { (picker, index, str) in
                    self.ano = anos[index]
                    self.lblMes.text = str as? String
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func comboMes(_ sender: Any) {
        let meses = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
        ActionSheetStringPicker.show(
            withTitle: "Selecione o Mês",
            rows:  meses,
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.mes = meses[index]
                self.lblMes.text = str as? String
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func pesquisar(_ sender: Any) {
        self.showLoader()
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        p["ano"] = self.ano
        p["mes"] = self.mes
        
        
        MAPPManager.getExtratoCoparticipacao(params: p, success: { (network) in
            let valores = network.extratoCopart?[0].itens ?? []
            let vc = ListaValoresCopVC()
            vc.lista1 = valores
            vc.pesquisa = false
            self.navigationController?.pushViewController(vc, animated: true)
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    @IBAction func limpar(_ sender: Any) {
        self.ano = Calendar.current.component(.year, from: Date())
        self.lblAno.text = "Selecione"
        
        self.mes = 0
        self.lblMes.text = "Selecione"
    }
}
