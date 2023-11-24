//
//  AutorizadorBeneficiarioVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 09/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorBeneficiarioVC: UIViewController {

    @IBOutlet weak var lblMatricula: UILabel!
    @IBOutlet weak var lblOrdem: UILabel!
    @IBOutlet weak var lblNome: UILabel!
    @IBOutlet weak var lblInterlocutor: UILabel!
    @IBOutlet weak var txtEmai: CataoTextFieldClass!
    @IBOutlet weak var txtTelefone: CataoTextFieldClass!
    @IBOutlet weak var txtSemana: CataoTextFieldClass!
    
    
    var delegate: BeneficiarioDelegate!
    var vm: AutorizadorViewModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        txtSemana.keyboardType = .asciiCapableNumberPad
        self.preencherInfos()
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIInputViewController.dismissKeyboard))
       view.addGestureRecognizer(tap)
   }

   @objc func dismissKeyboard() {
       view.endEditing(true)
   }
    
    func preencherInfos(){
        self.lblNome.text = self.vm?.getBeneficiaryName()
        self.txtEmai.text = self.vm?.getMail()
        self.txtTelefone.text = self.vm?.getPhone()
        self.txtSemana.text = "\(self.vm?.req.semanaGestacional ?? 0)"
        self.lblMatricula.text = self.vm?.getMatricula()
        self.lblOrdem.text = self.vm?.getOrdem()
        self.lblInterlocutor.text = self.vm?.getName()
        
        self.txtTelefone.setup(textFieldType: .PHONE)
        self.txtEmai.setup(textFieldType: .EMAIL)
    }

    @IBAction func confirmar(_ sender: Any) {
        self.txtEmai.validate()
        self.txtTelefone.validate()
        if !txtEmai.isValid() || !txtTelefone.isValid(){
            return
        }
        self.vm?.req.interlocutor = self.lblInterlocutor.text
        self.vm?.req.telefone = self.txtTelefone.text
        self.vm?.req.email = self.txtEmai.text
        self.vm?.req.semanaGestacional = Int(self.txtSemana.text ?? "0")
        self.vm?.req.ordem = self.lblOrdem.text
        
        self.delegate.comeBack(texto: self.vm?.getUserSelected() ?? "Erro")
        self.navigationController?.popViewController(animated: true)
    }
}
