//
//  DeleteUserVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 10/08/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class DeleteUserVC: UIViewController {

    let model = deleteUserViewModel()
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Excluir Cadastro"
    }

    @IBAction func deleteUser(_ sender: Any) {
        self.showAlert(title: "Confirmar Exclusão", message: "Essa ação excluirá o seu cadastro no App e PIN-SS, Deseja continuar?", okBlock: {
            self.deleteUser()
        }) {
            
        }
    }
    
    func deleteUser(){
        self.showLoader()
        model.delete(success: {
            self.hideLoader()
            self.userDeleted()
        }, error: { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        })
    }
    
    func userDeleted(){
        self.showAlert(title: "Cadastro excluido com sucesso", message: "", okBlock: {
            self.model.logoff()
        })
    }
}
