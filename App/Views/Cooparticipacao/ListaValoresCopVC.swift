//
//  ListaValoresCopVC.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

class ListaValoresCopVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    
    var lista: [ValoresCopartResponse] = []
    var lista1: [itensExtratoCopart] = []
    var pesquisa = true
    var isFM = true
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.verifyCopart()
        if pesquisa{
            self.title = "VALORES DE COPARTICIPAÇÃO"

            var image = UIImage(named: "ic_nav_filtrar")
            image = image?.withRenderingMode(.alwaysOriginal)
            self.navigationItem.rightBarButtonItem = UIBarButtonItem(image: image, style:.plain, target: self, action: #selector(self.filtrar))
        }
        else{
            self.title = "EXTRATO FATOR COPARTICIPAÇÃO"
        }
        self.tableView.registerNib(named: "valorCopCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.reloadData()

        // Do any additional setup after loading the view.
    }
    
    @objc func filtrar(){
        self.navigationController?.popViewController(animated: false)
    }
    
    func verifyCopart(){
        MAPPManager.getPermissao(success: { (network) in
            self.isFM = network.copartFM == "FM"
            self.tableView.reloadData()
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.tableView.reloadData()
            self.showErrorAlert(message: msg)
        }
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if pesquisa{
            return self.lista.count
        }
        else{
            return self.lista1.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "valorCopCell") as! valorCopCell
        cell.selectionStyle = .none
        if pesquisa{
            cell.setup(model: self.lista[indexPath.row], copart: self.isFM)
        }
        else{
            //cell.setupValores(model: self.lista1[indexPath.row])
        }
        return cell
    }


}
