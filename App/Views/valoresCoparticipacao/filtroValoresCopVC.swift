//
//  filtroValoresCopVC.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0

class filtroValoresCopVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var lblAno: UILabel!
    @IBOutlet weak var lblMes: UILabel!
    @IBOutlet weak var viewVazio: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var btnFiltrar: CataoUIButton!
    var lista1: [itensExtratoCopart] = []
    
    var ano = Calendar.current.component(.year, from: Date())
    var mes = 0
    override func viewDidLoad() {
        super.viewDidLoad()

        self.tableView.registerNib(named: "valorCopCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.reloadData()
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
                    self.lblAno.text = "\(str!)"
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
                self.lblMes.text = "\(str!)"
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func pesquisar(_ sender: Any) {
        if self.viewVazio.isHidden{
            self.ano = Calendar.current.component(.year, from: Date())
            self.lblAno.text = "Selecione"
            
            self.mes = 0
            self.lblMes.text = "Selecione"
            self.btnFiltrar.setTitle("Filtrar", for: .normal)
            
            self.viewVazio.isHidden = false
            self.tableView.isHidden =  true
            
            return
        }
        self.showLoader()
        self.lista1 = []
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        p["ano"] = self.ano
        p["mes"] = self.mes
        
        
        MAPPManager.getExtratoCoparticipacao(params: p, success: { (network) in
            self.lista1 = network.extratoCopart?[0].itens ?? []
            self.tableView.reloadData()
            self.hideLoader()
            self.exibirLista()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
        
    }
    
    func exibirLista(){
        if lista1.count > 0{
            self.viewVazio.isHidden = true
            self.tableView.isHidden = false
            self.btnFiltrar.setTitle("Limpar", for: .normal)
        }
        else{
            self.viewVazio.isHidden = false
            self.tableView.isHidden = true
            self.btnFiltrar.setTitle("Filtrar", for: .normal)
        }
        
    }
    
    
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return self.lista1.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "valorCopCell") as! valorCopCell
        cell.selectionStyle = .none
        cell.setupValores(model: self.lista1[indexPath.row])
        return cell
    }


}

