//
//  barcodeVC.swift
//  Policlin
//
//  Created by Luan Damato on 13/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0

class barcodeVC: UIViewController {

    @IBOutlet weak var viewFiltro: UIView!
    @IBOutlet weak var viewPopUpFiltro: UIView!
    @IBOutlet weak var viewFiltroEmAberto: UIView!
    @IBOutlet weak var viewFiltroAnoMes: UIView!
    @IBOutlet weak var viewFiltroAno: UIView!
    
    
    @IBOutlet weak var btnDetalhe: CataoUIButton!
    @IBOutlet weak var viewArredondar0: UIView!
    @IBOutlet weak var viewArredondar1: UIView!
    @IBOutlet weak var viewArredondar2: UIView!
    
    @IBOutlet weak var viewArredondar3: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var lblData1: UILabel!
    @IBOutlet weak var lblValor: UILabel!
    @IBOutlet weak var lblData2: UILabel!
    
    
    private var boletos: [BoletosResponse] = []
    var permiteDetalhe = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "2º VIA BOLETO"
        self.setup()
        self.setupTableView()
        self.getBoletos()
    }
    
    func setup(){
        viewArredondar0.clipsToBounds = true
        viewArredondar0.layer.cornerRadius = 20
        
        viewArredondar1.clipsToBounds = true
        viewArredondar1.layer.cornerRadius = 5
        
        viewArredondar2.clipsToBounds = true
        viewArredondar2.layer.cornerRadius = 5
    
        viewArredondar3.clipsToBounds = true
        viewArredondar3.layer.cornerRadius = 20
        
        let copTap = UITapGestureRecognizer(target: self, action: #selector(filtrarAberto))
        self.viewFiltroEmAberto.addGestureRecognizer(copTap)
        
        let copAno = UITapGestureRecognizer(target: self, action: #selector(filtrarAno))
        self.viewFiltroAno.addGestureRecognizer(copAno)
        
        let copMes = UITapGestureRecognizer(target: self, action: #selector(filtrarAnoMes))
        self.viewFiltroAnoMes.addGestureRecognizer(copMes)
        
    }
    
    @objc func filtrarAberto() {
        self.viewPopUpFiltro.isHidden = true
        self.getBoletos(opcao: 1)
    }
    
    @objc func filtrarAno() {
        self.viewPopUpFiltro.isHidden = true
        let year = Calendar.current.component(.year, from: Date())
        var anos: [Int] = []
        
        for ano in (year - 5)...year{
            anos.append(ano)
        }
        
        ActionSheetStringPicker.show(
            withTitle: "Ano",
            rows: anos ,
            initialSelection: 5,
            doneBlock: { (picker, index, str) in
                self.getBoletos(opcao: 3, pAno: anos[index])
            },
            cancel: { (picker) in },
            origin: self.viewPopUpFiltro)
    }
    
    @objc func filtrarAnoMes() {
        self.viewPopUpFiltro.isHidden = true
        let year = Calendar.current.component(.year, from: Date())
        var anos: [Int] = []
        
        for ano in (year - 5)...year{
            anos.append(ano)
        }
        
        ActionSheetStringPicker.show(
            withTitle: "Ano",
            rows: anos ,
            initialSelection: 5,
            doneBlock: { (picker, indexAno, str) in
                let meses = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
                ActionSheetStringPicker.show(
                    withTitle: "Mês",
                    rows:  meses,
                    initialSelection: 0,
                    doneBlock: { (picker, index, str) in
                        self.getBoletos(opcao: 2, pAno: anos[indexAno], mes: meses[index])
                    },
                    cancel: { (picker) in },
                    origin: self.viewPopUpFiltro)
            },
            cancel: { (picker) in },
            origin: self.viewPopUpFiltro)
    }
    
    func setupTableView() {
        self.tableView.registerNib(named: "boletosCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    func getBoletos(opcao: Int = 3, pAno: Int = 0, mes: Int = 0){
        let year = Calendar.current.component(.year, from: Date())
        var ano = pAno
        
        if ano == 0{
            ano = year
        }
        self.showLoader()
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        p["opcao"] = opcao
        p["ano"] = ano
        p["mes"] = mes
        MAPPManager.getBoletos(params: p, success: { (network) in
            self.boletos = network.sdtBoleto ?? []
            self.hideLoader()
            self.preencherBoleto()
            self.tableView.reloadData()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func preencherBoleto(){
        let boleto = self.boletos.last
        self.lblData1.text = boleto!.vencimento?.dateToMonthYear()
        self.lblData2.text = boleto!.vencimento?.toDateBR()
        self.lblValor.text = formatCurrency(value: Double((boleto?.valor)!), moeda: "R$")
    }
    @IBAction func abrirFiltros(_ sender: Any) {
        self.viewPopUpFiltro.isHidden = !self.viewPopUpFiltro.isHidden
    }
    
    @IBAction func verDetalhe(_ sender: Any) {
        let vc = boletoDetalheVC()
        vc.boleto = self.boletos.last
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
extension barcodeVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.boletos.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "boletosCell") as! boletosCell
        cell.selectionStyle = .none
        cell.setup(boleto: self.boletos[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = boletoDetalheVC()
        vc.boleto = self.boletos[indexPath.row]
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
