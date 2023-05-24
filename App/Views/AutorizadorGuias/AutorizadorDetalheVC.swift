//
//  AutorizadorDetalheVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 13/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

protocol sendAnswerProtocol{
    func didComeBack()
}
class AutorizadorDetalheVC: UIViewController {

    @IBOutlet weak var viewGuias: UIStackView!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var viewPrazos: UIView!
    @IBOutlet weak var lblStatusNumero: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var imgGuias: UIImageView!
    @IBOutlet weak var stackGuias: UIStackView!
    @IBOutlet weak var lblObs: UILabel!
    @IBOutlet weak var lblProtocolo: UILabel!
    @IBOutlet weak var tableViewPerguntas: UITableView!
    @IBOutlet weak var imgPerguntas: UIImageView!
    
    @IBOutlet weak var viewPerguntas: UIView!
    @IBOutlet weak var viewAnexo: UIStackView!
    @IBOutlet weak var viewObs: UIStackView!
    @IBOutlet weak var lblPerguntas: UILabel!
    @IBOutlet weak var alturaLista: NSLayoutConstraint!
    
    var id = ""
    var autorizador: CabecalhoAutorizadorResponse?
    var imagens: [ImagemAutorizador] = []
    var guias = [GuiasAutorizador]()
    var perguntas = [PerguntaAutorizador]()
    var aguardandoResposta = false
    
    @IBOutlet weak var collectionImgs: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.setupViews()
        self.title = "Detalhe"
    }
    
    
    func setupViews(){
        viewPrazos.isUserInteractionEnabled = true
        viewPrazos.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(gotoPrazos)))
        self.showLoader()
        self.getDados()
        self.getImagens()
        self.getGuias()
        self.getPerguntas()
        
        if aguardandoResposta{
            self.scrollView.scrollRectToVisible(tableViewPerguntas.frame, animated: true)
            self.lblPerguntas.textColor = Colors.hexStringToUIColor(hex: "#f07d11")
        }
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
        viewGuias.isHidden = guias.isEmpty
        for view in self.stackGuias.subviews {
            view.removeFromSuperview()
        }
        
        if !guias.isEmpty{
            self.stackGuias.isHidden = false
            for guia in self.guias{
                let stackInfos = UIStackView()
                stackInfos.axis = .horizontal
                stackInfos.distribution = .fillProportionally
                stackInfos.spacing = 10
                stackInfos.alignment = .center
                stackInfos.heightAnchor.constraint(equalToConstant: 40).isActive = true
                stackInfos.layer.borderWidth = 0
                stackInfos.layer.borderColor = Colors.hexStringToUIColor(hex: "#858585").cgColor
                stackInfos.layer.cornerRadius = 8
                
                let icon = UIImage(named: "ic_ir")
                let image = UIImageView()
                image.heightAnchor.constraint(equalToConstant: 25).isActive = true
                image.widthAnchor.constraint(equalToConstant: 25).isActive = true
                image.contentMode = .scaleAspectFit
                image.backgroundColor = Colors.hexStringToUIColor(hex: "#9E2535").withAlphaComponent(0.5)
                image.layer.cornerRadius = 5
                image.image = icon
                
                let titulo = UILabel()
                titulo.text = guia.nome
                titulo.textAlignment = .left
                titulo.font = UIFont.systemFont(ofSize: 14)
                
                let data = UILabel()
                data.textAlignment = .right
                data.text = guia.data?.components(separatedBy: "T")[0].toDateBR()
                data.font = UIFont.systemFont(ofSize: 14)
                
                stackInfos.addArrangedSubview(image)
                stackInfos.addArrangedSubview(titulo)
                stackInfos.addArrangedSubview(data)
                stackInfos.isUserInteractionEnabled = true
                
                let tapGesture = CustomTapGestureRecognizer(target: self, action: #selector(gotoPdf(sender:)))
                tapGesture.linkPdf = guia.link
                stackInfos.addGestureRecognizer(tapGesture)
                
                self.stackGuias.addArrangedSubview(stackInfos)
            }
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
            self.alturaLista.constant = CGFloat(self.perguntas.count * 150)
            self.tableViewPerguntas.isHidden = self.perguntas.isEmpty
            self.viewPerguntas.isHidden = self.perguntas.isEmpty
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
            self.viewAnexo.isHidden = self.imagens.isEmpty
            self.collectionImgs.reloadData()
        }) { (msg, status) in
            self.showErrorAlert(message: msg)
        }
        
    }
    
    func preencherDados(){
        lblStatusNumero.text = "Status da solicitção N° WEB: \(self.autorizador?.numeroWEB ?? "")"
        lblStatus.text = self.autorizador?.statusDes
        lblObs.text = self.autorizador?.observacao
        viewObs.isHidden = self.autorizador?.observacao?.isEmpty ?? true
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
        let vc = AutorizadorDadosDetalheVC()
        vc.autorizador = self.autorizador
        self.navigationController?.pushViewController(vc, animated: true)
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
            cell.setup(pergunta: pergunta)
            return cell
        }
        return UITableViewCell()
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let pergunta = self.perguntas[indexPath.row]
        let vc = AutorizadorPerguntaVC()
        vc.numeroWeb = self.id
        vc.delegate = self
        vc.respondido = pergunta.isRespondida()
        vc.pergunta = pergunta
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

class CustomTapGestureRecognizer: UITapGestureRecognizer {
    var linkPdf: String?
}

extension AutorizadorDetalheVC: sendAnswerProtocol{
    func didComeBack() {
        self.setupViews()
    }
}
