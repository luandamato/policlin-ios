//
//  filtroValoresCopVC.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0

class filtroValoresCopVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var viewAno: UIView!
    @IBOutlet weak var viewMes: UIView!
    @IBOutlet weak var lblAno: UILabel!
    @IBOutlet weak var lblMes: UILabel!
    @IBOutlet weak var viewVazio: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var btnFiltrar: CataoUIButton!
    @IBOutlet weak var viewBloquearAno: UIView!
    @IBOutlet weak var viewBloquearMes: UIView!
    @IBOutlet weak var lblMatricula: UILabel!
    
    @IBOutlet weak var lblValorMatricula: UILabel!
    @IBOutlet weak var lblValorDeps: UILabel!
    @IBOutlet weak var lblValor: UILabel!
    @IBOutlet weak var viewValor: UIView!
    
    var lista1: [ExtratoCopartResponse]?
    var pesquisar = true
    var valorTotal = ""
    var valorGeral = ""
    var valorDeps = ""
    
    var ano = 0
    var mes = 0
    override func viewDidLoad() {
        super.viewDidLoad()

        self.tableView.registerNib(named: "pesquisaCopCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.viewValor.isHidden = true
        self.viewValor.layer.cornerRadius = 5
        self.viewBloquearAno.layer.cornerRadius = 8
        self.viewBloquearMes.layer.cornerRadius = 8
        self.viewAno.layer.cornerRadius = 5
        self.viewMes.layer.cornerRadius = 5
        self.title = "Extrato Coparticipação"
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
                self.pesquisar = true
                self.btnFiltrar.setTitle("Filtrar", for: .normal)
                self.lblAno.text = "\(str!)"
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func comboMes(_ sender: Any) {
        if self.ano == 0{
            self.showErrorAlert(message: "Selecione o ano")
            return
        }
        
        var meses: [String] = []
        self.showLoader()
        MAPPManager.getMesesCombo(ano: self.ano, success: { (network) in
            if let res = network.sdtValores{
                for mes in res{
                    meses.append(String(mes.valor ?? -1))
                }
            }
            ActionSheetStringPicker.show(
                withTitle: "Selecione o Mês",
                rows:  meses,
                initialSelection: 0,
                doneBlock: { (picker, index, str) in
                    self.mes = Int(meses[index]) ?? 1
                    self.lblMes.text = "\(str!)"
                    self.pesquisar = true
                    self.btnFiltrar.setTitle("Filtrar", for: .normal)
                },
                cancel: { (picker) in },
                origin: sender)
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
        
        
    }
    
    @IBAction func pesquisar(_ sender: Any) {
        if !self.pesquisar{
            self.ano = 0
            self.lblAno.text = "Ano"
            
            self.mes = 0
            self.lblMes.text = "Mês"
            self.btnFiltrar.setTitle("Filtrar", for: .normal)
            
            self.viewVazio.isHidden = false
            self.viewBloquearAno.isHidden = true
            self.viewBloquearMes.isHidden = true
            self.tableView.isHidden =  true
            self.viewValor.isHidden = true
            
            return
        }
        if self.ano == 0 && self.mes == 0{
            self.showErrorAlert(message: "Selecione um filtro")
            return
        }
        self.showLoader()
        self.lista1 = []
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        p["ano"] = self.ano
        if mes != 0 {
            p["mes"] = self.mes
        }
        
        MAPPManager.getExtratoCoparticipacao(params: p, success: { (network) in
            self.lista1 = network.extratoCopart
            self.tableView.reloadData()
            self.hideLoader()
            self.valorGeral = network.valorGeral ?? "00,00"
            self.valorDeps = network.valorTotalDep ?? "00,00"
            self.valorTotal = network.valorTotal ?? "00,00"
            self.pesquisar = false
            self.exibirLista()
        }) { (msg, status) in
            self.tableView.reloadData()
            self.hideLoader()
            self.exibirLista()
            self.showErrorAlert(message: msg)
        }
        
    }
    
    func exibirLista(){
        if (lista1?.count ?? 0) > 0{
            self.viewVazio.isHidden = true
            self.viewBloquearAno.isHidden = false
            self.viewBloquearMes.isHidden = false
            self.tableView.isHidden = false
            self.viewValor.isHidden = false
            self.lblValor.text = "R$ \(self.valorGeral)"
            self.lblValorMatricula.text = "R$ \(self.valorTotal)"
            self.lblValorDeps.text = "R$ \(self.valorDeps)"
            let matricula = UserDefaults.standard.string(forKey: KEY_USER_MATRICULA) ?? ""
            self.lblMatricula.text = "Valor Total da Matrícula : \(matricula)"
            self.btnFiltrar.setTitle("Limpar", for: .normal)
        }
        else{
            self.ano = 0
            self.lblAno.text = "Ano"
            
            self.mes = 0
            self.lblMes.text = "Mês"
            self.btnFiltrar.setTitle("Filtrar", for: .normal)
            
            self.viewVazio.isHidden = false
            self.viewBloquearAno.isHidden = true
            self.viewBloquearMes.isHidden = true
            self.tableView.isHidden =  true
            self.viewValor.isHidden = true
        }
        
    }
    
    
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return (self.lista1?.count ?? 0)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "pesquisaCopCell") as! pesquisaCopCell
        cell.selectionStyle = .none
        cell.configCell(extrato: self.lista1![indexPath.row])
        return cell
    }


}

