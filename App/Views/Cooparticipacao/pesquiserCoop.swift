//
//  pesquiserCoop.swift
//  Policlin
//
//  Created by Luan Damato on 15/06/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0

class pesquiserCoop: UIViewController {

    @IBOutlet weak var viewCodCopart: UIView!
    @IBOutlet weak var viewDescCopart: UIView!
    @IBOutlet weak var lblTuss: UILabel!
    @IBOutlet weak var lblGrupo: UILabel!
    @IBOutlet weak var lblDescricao: UILabel!
    @IBOutlet weak var txtProcedimento: CataoTextFieldClass!
    
    private var listaTuss: [CombosResponse] = []
    private var listaCodCop: [CombosResponse] = []
    private var listaDescCop: [CombosResponse] = []
    
    var codTussSelecionado = ""
    var codCopSelecionado = ""
    var codDescCopSelecionado = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "PESQUISA DE VALORES DE COPARTICIPAÇÃO"
        
        self.getCombo(combo: 1)
        self.setup()
    }
    
    func setup(){
        self.viewDescCopart.isHidden = true
        MAPPManager.getPermissao(success: { (network) in
            let copart = (network.copartFM ?? "") == "FM"
            if copart{
                self.viewCodCopart.isHidden = true
                self.viewDescCopart.isHidden = true
            }
            else{
                self.viewCodCopart.isHidden = false
                //self.viewDescCopart.isHidden = false
                self.getCombo(combo: 2)
                //self.getCombo(combo: 3)
            }
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func getCombo(combo: Int){
        self.showLoader()
        
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        p["combo"] = combo
        
        MAPPManager.getCombos(params: p, success: { (network) in
            if combo == 1{
                self.listaTuss = network.sdtVC_Combos ?? []
            }
            else if combo == 2{
                self.listaCodCop = network.sdtVC_Combos ?? []
            }
            else if combo == 3{
                self.listaDescCop = network.sdtVC_Combos ?? []
            }
            
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }

    @IBAction func selecionarTuss(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha Código TUSS 22",
            rows: self.listaTuss.map({ $0.descricao ?? "" }) ,
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.lblTuss.text = str as? String
                self.codTussSelecionado = self.listaTuss[index].codigo ?? ""
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func selecionarGrupo(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha Grupo Copartipação",
            rows: self.listaCodCop.map({ $0.descricao ?? "" }) ,
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.lblGrupo.text = str as? String
                self.codCopSelecionado = self.listaCodCop[index].codigo ?? ""
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func selecionarDescricao(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha Descrição do Grupo Copartipação",
            rows: self.listaDescCop.map({ $0.descricao ?? "" }) ,
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.lblDescricao.text = str as? String
                self.codDescCopSelecionado = self.listaDescCop[index].codigo ?? ""
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func pesquisar(_ sender: Any) {
        let procedimento = self.txtProcedimento.text ?? ""
        if self.codCopSelecionado.isEmpty() && self.codTussSelecionado.isEmpty() && self.codDescCopSelecionado.isEmpty() && procedimento.isEmpty(){
            self.showErrorAlert(message: "Adicione um filtro")
            return
        }
        self.showLoader()
        var p: [String: Any] = [:]
        if let token = UserDefaults.standard.string(forKey: KEY_USER_TOKEN) {
            p["token"] = token
        }
        if !self.codTussSelecionado.isEmpty{
            p["tussCod"] = self.codTussSelecionado
        }
        if !self.codCopSelecionado.isEmpty{
            p["copartCod"] = self.codCopSelecionado
        }
        if !self.codDescCopSelecionado.isEmpty{
            p["copartDes"] = procedimento
        }
        
        MAPPManager.getValoresCoparticipacao(params: p, success: { (network) in
            let valores = network.sdtValoresCopart ?? []
            let vc = ListaValoresCopVC()
            vc.lista = valores
            self.navigationController?.pushViewController(vc, animated: true)
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    @IBAction func limpar(_ sender: Any) {
        self.lblTuss.text = "Selecione"
        self.codTussSelecionado = ""
        self.lblGrupo.text = "Selecione"
        self.codCopSelecionado = ""
        self.lblDescricao.text = "Selecione"
        self.codDescCopSelecionado = ""
        
        self.txtProcedimento.text = nil
    }
}
