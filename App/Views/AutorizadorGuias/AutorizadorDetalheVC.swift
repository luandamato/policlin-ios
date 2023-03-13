//
//  AutorizadorDetalheVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 13/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorDetalheVC: UIViewController {

    @IBOutlet weak var lblNumero: UILabel!
    @IBOutlet weak var lblProtocolo: UILabel!
    @IBOutlet weak var lblPRestador: UILabel!
    @IBOutlet weak var lblCidade: UILabel!
    @IBOutlet weak var lblNome: UILabel!
    @IBOutlet weak var lblTelefone: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblData: UILabel!
    
    var id = ""
    var autorizador: CabecalhoAutorizadorResponse?
    var imagens: [ImagemAutorizador] = []
    
    @IBOutlet weak var collectionImgs: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Detalhe"
        self.getDados()
        self.getImagens()
    }
    
    func getDados(){
        self.showLoader()
        MAPPManager.GetAutorizador(id: self.id, success: { (network) in
            self.autorizador = network.sdtAutCabecalho
            self.preencherDados()
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func getImagens(){
        collectionImgs.delegate = self
        collectionImgs.dataSource = self
        collectionImgs.registerNib(named: "AutorizadorImgCell")
        
        
        self.showLoader()
        MAPPManager.GetAutorizadorImagens(id: self.id, success: { (network) in
            self.imagens = network.sdtAutAnexos ?? []
            self.collectionImgs.reloadData()
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
        
    }
    
    func preencherDados(){
        lblNumero.text = self.autorizador?.numeroWEB
        lblProtocolo.text = self.autorizador?.protocolo
        lblPRestador.text = self.autorizador?.prestador
        lblCidade.text = self.autorizador?.cidadeDes
        lblNome.text = self.autorizador?.interlocutor
        lblTelefone.text = self.autorizador?.telefone
        lblEmail.text = self.autorizador?.email
        lblData.text = self.autorizador?.dataAtendimento?.components(separatedBy: "T")[0].toDateBR()
    }

    @IBAction func relatorio(_ sender: Any) {
        guard let url = URL(string: self.autorizador?.linkRelatorio ?? "") else { return }
        UIApplication.shared.open(url)
    }
    
}



extension AutorizadorDetalheVC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.imagens.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AutorizadorImgCell", for: indexPath) as? AutorizadorImgCell{
            let item = self.imagens[indexPath.row]
            cell.setImageFromStringrURL(stringUrl: item.link ?? "")
            return cell
        }

        return UICollectionViewCell()
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let url = URL(string: self.imagens[indexPath.row].link ?? "") else { return }
        UIApplication.shared.open(url)
    }

}
