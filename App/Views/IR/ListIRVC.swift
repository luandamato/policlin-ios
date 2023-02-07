//
//  ListIRVC.swift
//  Policlin
//
//  Created by Luan Damato on 23/01/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class ListIRVC: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    private var itens: [ItemIR] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupTableView()
        self.getList()
        
        self.title = "Informe de Imposto de Renda"
    }
    
    
    func setupTableView() {
        self.tableView.registerNib(named: "ListIRCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    func getList(){
        self.showLoader()
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            print(token)
            p["token"] = token
        }
        MAPPManager.getListIR(success: { (network) in
            self.itens = network.listaIR ?? []
            self.hideLoader()
            self.tableView.reloadData()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }

}

extension ListIRVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.itens.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ListIRCell") as! ListIRCell
        cell.selectionStyle = .none
        cell.setup(item: self.itens[indexPath.row])
        return cell
    }
    
}
