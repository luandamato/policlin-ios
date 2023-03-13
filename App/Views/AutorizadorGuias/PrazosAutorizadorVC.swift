//
//  PrazosAutorizadorVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 12/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class PrazosAutorizadorVC: UIViewController {

    @IBOutlet weak var lblDescricao: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    var itens = [ItemPrazoAutorizador]()
    var descricao = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Consultar Prazos"
        self.lblDescricao.text = descricao
        self.tableView.registerNib(named: "PrazoAutorizadorCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.reloadData()
    }


}



extension PrazosAutorizadorVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.itens.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PrazoAutorizadorCell") as! PrazoAutorizadorCell
        var item = self.itens[indexPath.row]
        cell.selectionStyle = .none
        cell.lblPrazo.text = "Prazo: \(item.prazo ?? "") Dias"
        cell.lblServico.text = "Serviço: \(item.servico ?? "")"
        return cell
    }
    
}
