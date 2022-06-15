//
//  barcodeVC.swift
//  Policlin
//
//  Created by Luan Damato on 13/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

class barcodeVC: UIViewController {

    @IBOutlet weak var viewFiltro: UIView!
    
    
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
        self.getPermisao()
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
        
    }
    
    func setupTableView() {
        self.tableView.registerNib(named: "boletosCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    func getPermisao(){
        MAPPManager.getPermissao(success: { (network) in
            let b = network.boleto?.toBool() ?? false
            self.permiteDetalhe = b
            self.setupButton()
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func setupButton(){
        if !self.permiteDetalhe{
            self.btnDetalhe.backgroundColor = .gray
        }
    }
    
    func getBoletos(){
        self.showLoader()
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        p["opcao"] = 3
        p["ano"] = 2022
        p["mes"] = 3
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
        let boleto = self.boletos[0]
        self.lblData1.text = boleto.vencimento?.dateToMonthYear()
        self.lblData2.text = boleto.vencimento?.toDateBR()
    }

    @IBAction func verDetalhe(_ sender: Any) {
        let vc = boletoDetalheVC()
        vc.boleto = self.boletos[0]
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
    
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        self.navigationController?.pushViewController(MedicalGuideDetailViewController(medicalGuide: self.viewModel.getMedicalGuide(index: indexPath.item) ?? MedicalGuideModel()), animated: true)
//    }
    
}
