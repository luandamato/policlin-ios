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
    @IBOutlet weak var lblAnoMEs: UILabel!
    @IBOutlet weak var lblAno: UILabel!
    @IBOutlet weak var btnFiltrarAberto: CataoUIButton!
    @IBOutlet weak var btnAno: UIButton!
    @IBOutlet weak var btnAnoMes: UIButton!
    
    
    
    @IBOutlet weak var viewArredondar3: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    
    
    private var boletos: [BoletosResponse] = []
    var permiteDetalhe = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "2ª VIA BOLETO"
        self.setup()
        self.setupTableView()
        self.getBoletos()
    }
    
    func setup(){
    
        viewArredondar3.clipsToBounds = true
        viewArredondar3.layer.cornerRadius = 20
        self.btnAnoMes.setTitleColor(.white, for: .normal)
        self.btnAno.setTitleColor(.white, for: .normal)
        
    }
    
    @IBAction func filtrarAno(_ sender: Any) {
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
                self.lblAno.text = "\(anos[index])"
                self.lblAnoMEs.text = "Ano/Mês"
                self.getBoletos(opcao: 3, pAno: anos[index])
            },
            cancel: { (picker) in },
            origin: self.btnFiltrarAberto)
    }
    
    @IBAction func filtrarAnoMes(_ sender: Any) {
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
                        self.lblAnoMEs.text = "\(meses[index])/\(anos[indexAno])"
                        self.lblAno.text = "Ano"
                        self.getBoletos(opcao: 2, pAno: anos[indexAno], mes: meses[index])
                    },
                    cancel: { (picker) in },
                    origin: self.btnFiltrarAberto)
            },
            cancel: { (picker) in },
            origin: self.btnFiltrarAberto)
    }
    
    @IBAction func filtrarAberto(_ sender: Any) {
        self.getBoletos()
        self.lblAno.text = "Ano"
        self.lblAnoMEs.text = "Ano/Mês"
    }
    
    func setupTableView() {
        self.tableView.registerNib(named: "boletosCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    func getBoletos(opcao: Int = 1, pAno: Int = 0, mes: Int = 0){
        let year = Calendar.current.component(.year, from: Date())
        var ano = pAno
        
        if ano == 0{
            ano = year
        }
        self.showLoader()
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            print(token)
            p["token"] = token
        }
        p["opcao"] = opcao
        p["ano"] = ano
        p["mes"] = mes
        MAPPManager.getBoletos(params: p, success: { (network) in
            self.boletos = network.sdtBoleto ?? []
            self.hideLoader()
            self.tableView.reloadData()
            self.corBotoes(opcao: opcao, ano: pAno, mes: mes)
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func corBotoes(opcao: Int, ano: Int, mes: Int){
        self.btnFiltrarAberto.setTitleColor(Colors.hexStringToUIColor(hex: "#9E2535"), for: .normal)
        self.btnFiltrarAberto.backgroundColor = .white
        
        self.btnAnoMes.backgroundColor = .clear
        self.btnAnoMes.setTitle(" ", for: .normal)
        
        self.btnAno.backgroundColor = .clear
        self.btnAno.setTitle(" ", for: .normal)
        
        if opcao == 1{
            self.btnFiltrarAberto.backgroundColor = Colors.hexStringToUIColor(hex: "#9E2535")
            self.btnFiltrarAberto.setTitleColor(.white, for: .normal)
        }
        else if opcao == 2{
            self.btnAnoMes.backgroundColor = Colors.hexStringToUIColor(hex: "#9E2535")
            self.btnAnoMes.setTitle("\(mes)/\(ano)", for: .normal)
        }
        else if opcao == 3{
            self.btnAno.backgroundColor = Colors.hexStringToUIColor(hex: "#9E2535")
            self.btnAno.setTitle("\(ano)", for: .normal)
        }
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
