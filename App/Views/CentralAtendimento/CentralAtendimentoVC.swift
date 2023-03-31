//
//  CentralAtendimentoVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 29/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class CentralAtendimentoVC: UIViewController {

    @IBOutlet weak var viewWpp: UIView!
    @IBOutlet weak var btnEmail: CataoUIButton!
    @IBOutlet weak var btnWpp: CataoUIButton!
    @IBOutlet weak var btnLigar: CataoUIButton!
    @IBOutlet weak var lbl: UILabel!
    
    var dados: CentralResponse?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Central de Agendamento"
        self.getDados()
    }
    
    func getDados(){
            self.showLoader()
            MAPPManager.getDadosCentralAtendimento(success: { (network) in
                self.dados = network
                self.hideLoader()
                
                self.lbl.text = self.dados?.mensagem
                self.btnWpp.isHidden = (self.dados?.whatsapp?.isEmpty ?? true)
                self.btnEmail.isHidden = (self.dados?.email?.isEmpty ?? true)
                self.btnLigar.isHidden = (self.dados?.telefone?.isEmpty ?? true)
                
            }) { (msg, status) in
                self.hideLoader()
                self.showErrorAlert(message: msg)
            }
    }

    
    private func call(to number: String) {
        let cleanNumber = number
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        if let url = URL(string: "tel://\(cleanNumber)") {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    @IBAction func chamarWpp(_ sender: Any) {
        guard let url = URL(string: "https://wa.me/+55\(self.dados?.whatsapp ?? "")") else {
            return
        }
        UIApplication.shared.open(url)
    }
    
    @IBAction func abrirWpp(_ sender: Any) {
        guard let url = URL(string: "https://wa.me/+55\(self.dados?.whatsapp ?? "")") else {
            return
        }
        UIApplication.shared.open(url)
    }
    
    @IBAction func abrirEmail(_ sender: Any) {
        let email = self.dados?.email ?? ""
        if let url = URL(string: "mailto:\(email)") {
          if #available(iOS 10.0, *) {
            UIApplication.shared.open(url)
          } else {
            UIApplication.shared.openURL(url)
          }
        }
    }
    
    @IBAction func ligar(_ sender: Any) {
        self.call(to: self.dados?.telefone ?? "")
    }
}
