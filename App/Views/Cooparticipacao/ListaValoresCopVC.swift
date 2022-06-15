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
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if pesquisa{
            self.title = "VALORES DE COPARTICIPAÇÃO"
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
            cell.setup(model: self.lista[indexPath.row])
        }
        else{
            cell.setupValores(model: self.lista1[indexPath.row])
        }
        return cell
    }


}
