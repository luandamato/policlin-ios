//
//  AutorizadorListaBeneficiariosVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 02/10/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorListaBeneficiariosVC: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    var itens: [BeneficiarioTokenResponse] = []
    var delegate: BeneficiarioDelegate!
    var vm: AutorizadorViewModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupTableView()
        self.title = "Beneficiários"
    }
    
    
    func setupTableView() {
        self.tableView.registerNib(named: "DependentsCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.reloadData()
    }
    
    func getMatriculaOrdem(user: BeneficiarioTokenResponse) -> String {
        return "\(user.matricula?.paddingToLeft(upTo: 10, using: "0") ?? "")-\(user.ordem?.paddingToLeft(upTo: 2, using: "0") ?? "")"
    }
}
extension AutorizadorListaBeneficiariosVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.itens.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "DependentsCell") as! DependentsCell
        cell.selectionStyle = .none
        let user = itens[indexPath.row]
        cell.setup(nome: user.Nome_Beneficiario ?? "", matricula: self.getMatriculaOrdem(user: user))
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let user = itens[indexPath.row]
        self.vm?.setUserSelected(user: user)
        
        self.navigationController?.popViewController(animated: false)
        self.delegate.comeBack(texto: "")
    }
    
}
