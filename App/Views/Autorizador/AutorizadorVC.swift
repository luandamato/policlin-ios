//
//  AutorizadorVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 08/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorVC: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    private var itens: [AutorizadorItem] = []
    private var itensCancelar: [AutorizadorItem] = []
    
    @IBOutlet weak var lblVazio: UILabel!
    @IBOutlet weak var viewInformacoes: UIView!
    
    @IBOutlet weak var stack: UIStackView!
    @IBOutlet weak var btnNovoVazio: CataoUIButton!
    @IBOutlet weak var btnNovo: CataoUIButton!
    @IBOutlet weak var btnApagar: CataoUIButton!
    @IBOutlet weak var viewSelecionarTudo: UIView!
    @IBOutlet weak var checkSelecionarTudo: CheckboxButton!
    
    private var isEditingActive = false {
        didSet {
            setupEditButton()
            setupView()
        }
    }
    
    
    private var selectedSolicitationsIndex: [Int] = []
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupTableView()
        self.title = "Autorizador de Guias"
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.getList()
    }
    
    func setupView(){
        if isEditingActive{
            btnApagar.isHidden = false
            viewSelecionarTudo.isHidden = false
            btnNovo.isHidden = true
        }
        else{
            btnApagar.isHidden = true
            viewSelecionarTudo.isHidden = true
            btnNovo.isHidden = false
        }
    }
    
    
    private func setupEditButton() {
        viewSelecionarTudo.isHidden = !isEditingActive
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: isEditingActive ? "Cancelar" : "Editar", style: .plain, target: self, action: #selector(didTapEdit))
        tableView.reloadData()
        self.cleanSelectedNotifications()
        
        viewSelecionarTudo.isUserInteractionEnabled = true
        viewSelecionarTudo.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapSelectAll)))
    }
    
    
    @objc private func didTapEdit() {
        isEditingActive.toggle()
    }
    
    
    @objc private func didTapSelectAll() {
        checkSelecionarTudo.isSelected.toggle()
        SelecionarTudo(isSelected: checkSelecionarTudo.isSelected)
        tableView.reloadData()
    }
    
    
    @objc private func didTapInfos() {
        guard let url = URL(string: "https://policlinsaude.com.br/infoAutorizador.html") else { return }
        UIApplication.shared.open(url)
    }
    
    
    private func setupDeleteButton() {
        btnApagar.isHidden = !isEditingActive
    }
    
    
    func setupTableView() {
        self.tableView.registerNib(named: "AutorizadorItemCell")
        self.tableView.delegate = self
        self.tableView.dataSource = self
        
        viewInformacoes.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapInfos)))
    }
    
    func getList(){
        self.showLoader()
        MAPPManager.getListAutorizador(success: { (network) in
            self.stack.isHidden = false
            self.lblVazio.isHidden = false
            self.btnNovoVazio.isHidden = false
            
            self.itens = network.sdtAutPesq ?? []
            self.itensCancelar = self.itens.filter{item in
                return item.statusCod == "1"
            }
            if self.itens.isEmpty{
                self.setupEmptyList()
            }
            self.tableView.reloadData()
            self.isEditingActive = false
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.setupEmptyList()
            //self.showErrorAlert(message: msg)
        }
    }
    
    func setupEmptyList(){
//        viewSelecionarTudo.isHidden = true
//        tableView.isHidden = true
//        btnApagar.isHidden = true
//        btnNovo.isHidden = true
        stack.isHidden = true
        
        lblVazio.isHidden = false
        btnNovoVazio.isHidden = false
    }

    @IBAction func apagar(_ sender: Any) {
        print("Apagar itens dos index \(self.selectedSolicitationsIndex)")
        let ids: [String] = self.selectedSolicitationsIndex
            .map({self.itensCancelar[$0].numeroWEB})
            .compactMap({$0})
        
        
        print("Apagar itens dos index \(ids)")
        self.showLoader()
        for id in ids{
            MAPPManager.DeleteAutorizador(id: id,success: {
                self.getList()
                self.hideLoader()
            }) { (msg, status) in
                self.hideLoader()
                self.showErrorAlert(message: msg)
            }
        }
//        let alert = UIAlertController(title: "Apagar Solicitações",
//                                      message: "Tem certeza que deseja apagar essas Solicitações?",
//                                      preferredStyle: .actionSheet)
//
//        alert.addAction(UIAlertAction(title: "Apagar", style: .destructive , handler:{ (UIAlertAction) in
//
//            let ids: [String] = self.selectedSolicitationsIndex
//                .map({self.itensCancelar[$0].numeroWEB})
//                .compactMap({$0})
//
//
//            print("Apagar itens dos index \(ids)")
//            self.showLoader()
//            for id in ids{
//                MAPPManager.DeleteAutorizador(id: id,success: {
//                    self.getList()
//                    self.hideLoader()
//                }) { (msg, status) in
//                    self.hideLoader()
//                    self.showErrorAlert(message: msg)
//                }
//            }
//        }))
//
//        alert.addAction(UIAlertAction(title: "Cancelar", style: .default , handler:{ (UIAlertAction) in
//
//        }))
//
//        self.present(alert, animated: true, completion: {
//            print("completion block")
//        })
    }
    
    @IBAction func novaSolicitacao(_ sender: Any) {
        self.navigationController?.pushViewController(NovoAutorizadorVC(), animated: true)
    }
}

extension AutorizadorVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if !isEditingActive{
            return self.itens.count
        }
        return self.itensCancelar.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if let cell = tableView.dequeueReusableCell(withIdentifier: "AutorizadorItemCell") as? AutorizadorItemCell{
            if !isEditingActive{
                cell.selectionStyle = .none
                cell.setup(isEditing: isEditingActive,
                           isSelected: self.isSelected(index: indexPath.row),item: self.itens[indexPath.row])
                return cell
            }
            else{
                cell.selectionStyle = .none
                cell.setup(isEditing: isEditingActive,
                           isSelected: self.isSelected(index: indexPath.row),item: self.itensCancelar[indexPath.row])
                return cell
            }
        }
        return UITableViewCell()
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditingActive {
            if self.itensCancelar[indexPath.row].statusCod == "1"{
                self.select(index: indexPath.row)
                tableView.reloadRows(at: [indexPath], with: .none)
            }
        }
        else{
            let vc = AutorizadorDetalheVC()
            vc.id = self.itens[indexPath.row].numeroWEB ?? ""
            vc.aguardandoResposta = self.itens[indexPath.row].statusCod == "5"
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func isSelected(index: Int) -> Bool {
        return selectedSolicitationsIndex.contains(index)
    }
    
    func cleanSelectedNotifications() {
        selectedSolicitationsIndex.removeAll()
    }
    
    func SelecionarTudo(isSelected: Bool) {
        selectedSolicitationsIndex.removeAll()
        if isSelected {
            selectedSolicitationsIndex = itensCancelar.enumerated().map({$0.offset})
        }
    }
    
    func select(index: Int) {
        if selectedSolicitationsIndex.contains(index) {
            selectedSolicitationsIndex.removeAll(where: {$0 == index})
        } else {
            selectedSolicitationsIndex.append(index)
        }
    }
}
