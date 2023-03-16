//
//  AutorizadorDetalheVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 13/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorDetalheVC: UIViewController {

    @IBOutlet weak var viewPrazos: UIView!
    @IBOutlet weak var lblStatusNumero: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var imgGuias: UIImageView!
    @IBOutlet weak var stackGuias: UIStackView!
    @IBOutlet weak var lblObs: UILabel!
    @IBOutlet weak var lblProtocolo: UILabel!
    @IBOutlet weak var tableViewPerguntas: UITableView!
    @IBOutlet weak var imgPerguntas: UIImageView!
    
    @IBOutlet weak var alturaLista: NSLayoutConstraint!
    
    var id = ""
    var autorizador: CabecalhoAutorizadorResponse?
    var imagens: [ImagemAutorizador] = []
    var guias = [GuiasAutorizador]()
    var perguntas = [PerguntaAutorizador]()
    
    @IBOutlet weak var collectionImgs: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Detalhe"
        self.showLoader()
        self.setupViews()
        self.getDados()
        self.getImagens()
        self.getGuias()
        self.getPerguntas()
        
    }
    
    func setupViews(){
        viewPrazos.isUserInteractionEnabled = true
        viewPrazos.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(gotoPrazos)))
    }


    @objc private func gotoPrazos() {
        self.showLoader()
        self.getPrazo(success: { prazo in
            self.hideLoader()
            let vc = PrazosAutorizadorVC()
            vc.descricao = prazo.sdtAutPrazoResposta?.descricao ?? ""
            vc.itens = prazo.sdtAutPrazoResposta?.prazos ?? []
            self.navigationController?.pushViewController(vc, animated: true)
        }, error: { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        })
    }
    
    func getPrazo(success: @escaping(PrazosAutorizador)->(), error: @escaping(String)->()){
        MAPPManager.getPrazoAutorizador(success: { prazo in
            success(prazo)
        }) { (msg, status) in
            error(msg)
        }
    }
    
    func getGuias(){
        self.showLoader()
        MAPPManager.GetAutorizadorGuias(id: self.id, success: { (network) in
            self.guias = network.sdtAutGuias ?? []
            self.preencherGuias()
        }) { (msg, status) in
            self.showErrorAlert(message: msg)
        }
    }
    
    func preencherGuias(){
        var count = 0
        for guia in self.guias{
            let stackInfos = UIStackView()
            stackInfos.axis = .horizontal
            stackInfos.distribution = .fill
            stackInfos.spacing = 10
            stackInfos.alignment = .center
            
            let titulo = UILabel()
            titulo.text = guia.nome
            titulo.textAlignment = .left
            titulo.font = UIFont.systemFont(ofSize: 14)
            
            let data = UILabel()
            data.textAlignment = .right
            data.text = guia.data?.components(separatedBy: "T")[0].toDateBR()
            data.font = UIFont.systemFont(ofSize: 14)
            
            stackInfos.addArrangedSubview(titulo)
            stackInfos.addArrangedSubview(data)
            stackInfos.isUserInteractionEnabled = true
            
            let tapGesture = CustomTapGestureRecognizer(target: self, action: #selector(gotoPdf(sender:)))
            tapGesture.linkPdf = guia.link
            stackInfos.addGestureRecognizer(tapGesture)
            
            self.stackGuias.addArrangedSubview(stackInfos)
            count += 1
        }
        
    }


    @objc private func gotoPdf(sender: CustomTapGestureRecognizer) {
        guard let url = URL(string: sender.linkPdf ?? "") else { return }
        UIApplication.shared.open(url)
    }
        
    func getPerguntas(){
        self.tableViewPerguntas.registerNib(named: "PerguntaAutorizadorCell")
        self.tableViewPerguntas.delegate = self
        self.tableViewPerguntas.dataSource = self
        
        self.showLoader()
        MAPPManager.GetAutorizadorPerguntas(id: self.id, success: { (network) in
            self.perguntas = network.sdtAutPerguntas ?? []
            self.tableViewPerguntas.reloadData()
            self.alturaLista.constant = CGFloat(self.perguntas.count * 70)
            self.hideLoader()
        }) { (msg, status) in
            self.showErrorAlert(message: msg)
            self.hideLoader()
        }
    }
    
    
    func getDados(){
        self.showLoader()
        MAPPManager.GetAutorizador(id: self.id, success: { (network) in
            self.autorizador = network.sdtAutCabecalho
            self.preencherDados()
        }) { (msg, status) in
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
        }) { (msg, status) in
            self.showErrorAlert(message: msg)
        }
        
    }
    
    func preencherDados(){
        lblStatusNumero.text = "Status da solicitção N° WEB: \(self.autorizador?.numeroWEB ?? "")"
        lblStatus.text = self.autorizador?.statusDes
        lblObs.text = self.autorizador?.observacao
        lblObs.isHidden = self.autorizador?.observacao?.isEmpty ?? true
        lblProtocolo.text = self.autorizador?.protocolo
    }

    @IBAction func relatorio(_ sender: Any) {
        guard let url = URL(string: self.autorizador?.linkRelatorio ?? "") else { return }
        UIApplication.shared.open(url)
    }
    
    @IBAction func expandirGuias(_ sender: Any) {
        self.stackGuias.isHidden = !self.stackGuias.isHidden
        self.imgGuias.image = !self.stackGuias.isHidden ? UIImage(named: "expand_less") : UIImage(named: "expand_more")
    }
    
    @IBAction func gotoDados(_ sender: Any) {
        print("Dados da solicitação")
    }
    
    @IBAction func expandirPerguntas(_ sender: Any) {
        self.tableViewPerguntas.isHidden = !self.tableViewPerguntas.isHidden
        self.imgPerguntas.image = !self.tableViewPerguntas.isHidden ? UIImage(named: "expand_less") : UIImage(named: "expand_more")
        self.tableViewPerguntas.reloadData()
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

extension AutorizadorDetalheVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.perguntas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "PerguntaAutorizadorCell") as? PerguntaAutorizadorCell{
            let pergunta = self.perguntas[indexPath.row]
            cell.selectionStyle = .none
            cell.lblSeq.text = "Seq: \(pergunta.perguntaID ?? "")"
            cell.lblData.text = "Data: \(pergunta.dataPergunta?.components(separatedBy: "T")[0].toDateBR() ?? "")"
            cell.lblPerguntas.text = "Pergunta: \(pergunta.pergunta ?? "")"
            cell.lblResposta.text = "Data da resposta: \(pergunta.dataResposta?.components(separatedBy: "T")[0].toDateBR() ?? "")"
            return cell
        }
        return UITableViewCell()
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let pergunta = self.perguntas[indexPath.row]
        if (pergunta.anexos?.isEmpty) ?? true && (pergunta.resposta?.isEmpty) ?? true{
            print("Encaminhar para responder")
        }
        else{
            print("encaminhar para resposta")
        }
        //        let vc = AutorizadorDetalheVC()
        //        vc.id = self.itens[indexPath.row].numeroWEB ?? ""
        //        self.navigationController?.pushViewController(vc, animated: true)
    }
}

class CustomTapGestureRecognizer: UITapGestureRecognizer {
    var linkPdf: String?
}
