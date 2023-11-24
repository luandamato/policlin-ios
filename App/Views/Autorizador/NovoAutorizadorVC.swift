//
//  NovoAutorizadorVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 08/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0
import MobileCoreServices
import UniformTypeIdentifiers

protocol BeneficiarioDelegate{
    func comeBack(texto: String)
}

class NovoAutorizadorVC: UIViewController {
    @IBOutlet weak var lblPrazo: UILabel!
    @IBOutlet weak var lblNome: UILabel!
    @IBOutlet weak var viewAviso: UIView!
    @IBOutlet weak var viewFoto: UIView!
    @IBOutlet weak var collectionImgs: UICollectionView!
    var vm = AutorizadorViewModel()
    
    @IBOutlet weak var lblCovid: UILabel!
    @IBOutlet weak var lblAgendou: UILabel!
    @IBOutlet weak var lblData: UILabel!
    @IBOutlet weak var lblCidade: UILabel!
    @IBOutlet weak var txtPrestador: CataoTextFieldClass!
    @IBOutlet weak var txtCidade: CataoTextFieldClass!
    
    
    @IBOutlet weak var viewCarrossel: UIView!
    @IBOutlet weak var viewDisableData: UIView!
    @IBOutlet weak var btnEnviar: CataoUIButton!
    
    private var listaSimNao: [CombosResponse] = []
    private var listaCidade: [CombosResponse] = []
    private var gotoListDepedents = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Solicitacao de Exame e Procedimento"
        
        self.showLoader()
        self.initVm()
        self.setupView()
        self.setupCombos()
    }
    
    func initVm(){
        self.showLoader()
        self.vm.fetchUser(success: {
            self.hideLoader()
            self.verifyBeneficiary()
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func verifyBeneficiary(){
        if (UserDefaults.standard.bool(forKey: KEY_LISTA_USUARIOS)){
            self.showLoader()
            self.vm.getDependents(success: { (lista) in
                self.hideLoader()
                if (lista.count <= 1){
                    self.navigateToConfirmBeneficiary()
                }
                else{
                    self.gotoListDepedents = true
                    let vc = AutorizadorListaBeneficiariosVC()
                    vc.vm = self.vm
                    vc.delegate = self
                    vc.itens = self.vm.dependets
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }, error: {(msg) in
                self.hideLoader()
                self.showErrorAlert(message: msg)
            })
        } else{
            vm.setDefaultUser()
            navigateToConfirmBeneficiary()
        }
    }
    
    func navigateToConfirmBeneficiary(){
        self.gotoListDepedents = false
        let vc = AutorizadorBeneficiarioVC()
        vc.vm = self.vm
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func setupCombos(){
        let sim = CombosResponse()
        sim.codigo = "S"
        sim.descricao = "Sim"
        let nao = CombosResponse()
        nao.codigo = "N"
        nao.descricao = "Não"
        listaSimNao.append(sim)
        listaSimNao.append(nao)
        
        self.setupCidade()
    }
    
    func setupCidade(){
        MAPPManager.getCidadesAutorizador(success: { (network) in
            self.listaCidade = network.sdtAutCidades ?? []
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    
    
    func setupView(){
        viewAviso.layer.cornerRadius = 8
        viewFoto.layer.cornerRadius = 30
        
        
        collectionImgs.delegate = self
        collectionImgs.dataSource = self
        collectionImgs.registerNib(named: "AutorizadorImgCell")
        
        viewDisableData.isHidden = false
        self.viewCarrossel.isHidden = true
        
        lblPrazo.isUserInteractionEnabled = true
        lblPrazo.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPrazo)))
        self.verifyButton()
    }
    
    
    @objc private func didTapPrazo() {
        self.vm.getPrazo(success: { prazo in
            let vc = PrazosAutorizadorVC()
            vc.descricao = prazo.sdtAutPrazoResposta?.descricao ?? ""
            vc.itens = prazo.sdtAutPrazoResposta?.prazos ?? []
            self.navigationController?.pushViewController(vc, animated: true)
        }, error: { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        })
    }

    @IBAction func gotoDadosBeneficiario(_ sender: Any) {
        verifyBeneficiary()
    }
    
    @IBAction func openCovid(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Teste de COVID-19",
            rows: self.listaSimNao.map({ $0.descricao ?? "" }) ,
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.lblCovid.text = str as? String
                self.vm.req.referenteCOVID = self.listaSimNao[index].codigo ?? ""
                self.verifyButton()
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func openAgendou(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Ja agendou?",
            rows: self.listaSimNao.map({ $0.descricao ?? "" }) ,
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.lblAgendou.text = str as? String
                self.viewDisableData.isHidden = (str as? String) == "Sim"
                self.vm.req.agendado = self.listaSimNao[index].codigo ?? ""
                self.verifyButton()
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func openData(_ sender: Any) {
        let modal = DatePickerModalViewController(minDate: Date(), maxDate: Calendar.current.date(byAdding: .year, value: 20, to: Date())) { (selectedDate) in
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd/MM/yyyy"
            self.lblData.text = dateFormatter.string(from: selectedDate)
            dateFormatter.dateFormat = "yyyy-MM-dd"
            self.vm.req.dataAtendimento = dateFormatter.string(from: selectedDate)
            self.verifyButton()
        }

        self.showModal(viewController: modal)
    }
    
    @IBAction func openCidade(_ sender: Any) {
            ActionSheetStringPicker.show(
                withTitle: "Cidade",
                rows: self.listaCidade.map({ $0.descricao ?? "" }) ,
                initialSelection: 0,
                doneBlock: { (picker, index, str) in
                    self.lblCidade.text = str as? String
                    self.vm.req.cidadeCod = Int(self.listaCidade[index].codigo ?? "0")
                    self.vm.req.cidadeDes = self.listaCidade[index].descricao ?? ""
                    if (self.listaCidade[index].outra ?? "N") == "S"{
                        self.txtCidade.isHidden = false
                    }
                    else{
                        self.txtCidade.isHidden = true
                        self.txtCidade.text = ""
                    }
                    self.verifyButton()
                },
                cancel: { (picker) in },
                origin: sender)
    }
    
    func verifyButton(){
        
        btnEnviar.isEnabled = true
//        let outrosPreenchido = (!self.txtCidade.isHidden && !(self.txtCidade.text ?? "").isEmpty) || self.txtCidade.isHidden
//        self.btnEnviar.isEnabled = self.vm.req.verifyIsComplete() && !self.vm.anexos.isEmpty && outrosPreenchido
    }
    
    
    @IBAction func enviar(_ sender: Any) {
        vm.req.cidadeAtendimento = self.txtCidade.text ?? ""
        vm.req.prestador = self.txtPrestador.text ?? ""
        if !vm.req.getInfoFaltante().isEmpty{
            self.showAlert(title: "Atenção", message: "Para prosseguir preencha o campo \(vm.req.getInfoFaltante())", okBlock: nil, cancelBlock: nil)
            return
        }
        else if !self.txtCidade.isHidden && (self.txtCidade.text ?? "").isEmpty{
            self.showAlert(title: "Atenção", message: "Para prosseguir preencha o campo Cidade de Atendimento", okBlock: nil, cancelBlock: nil)
            return
        }
        else if self.vm.anexos.isEmpty{
            self.showAlert(title: "Atenção", message: "Para prosseguir anexe um arquivo", okBlock: nil, cancelBlock: nil)
            return
        }
        self.showLoader()
        self.vm.sendAutorizador(success: {
        },complete: { (msg) in
            self.showSuccessAlert(message: msg)
        }, error: { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }, finish: { (msg) in
            self.hideLoader()
            self.showAlert(title: "Atenção", message: msg, okBlock: {
                self.navigationController?.popViewController(animated: true)
            }, cancelBlock: nil)
        })
    }
    
    @IBAction func foto(_ sender: Any) {
        openPhotoSheet()
    }
    
    
    func openPhotoSheet(){
        let actionSheet = UIAlertController(title: "Foto", message: "O que deseja fazer?", preferredStyle: .actionSheet)
        
        if let popoverController = actionSheet.popoverPresentationController {
            popoverController.sourceView = self.view
            popoverController.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.midY, width: 0, height: 0)
            popoverController.permittedArrowDirections = []
        }
        
        actionSheet.addAction(UIAlertAction(title: "Tirar foto", style: .default, handler: { (action) in
            self.openCamera()
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Foto da galeria", style: .default, handler: { (action) in
            self.openPhotoLibrary()
        }))
        
        actionSheet.addAction(UIAlertAction(title: "Documento", style: .default, handler: { (action) in
            if #available(iOS 14.0, *) {
                let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: [.pdf])
                documentPicker.delegate = self
                documentPicker.modalPresentationStyle = .overFullScreen
                documentPicker.allowsMultipleSelection = false
                self.present(documentPicker, animated: true)

            }
        }))
        
        
        
        
        actionSheet.addAction(UIAlertAction(title: "Cancelar", style: .destructive, handler: nil))
        present(actionSheet, animated: true, completion: nil)
    }
    
    func openCamera(){
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.allowsEditing = false
        picker.delegate = self
        picker.modalPresentationStyle = .overFullScreen
        present(picker, animated: true, completion: nil)
    }
    
    func openPhotoLibrary(){
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.allowsEditing = false
        picker.delegate = self
        picker.modalPresentationStyle = .overFullScreen
        present(picker, animated: true, completion: nil)
    }
    
}

// MARK: - Image Picker
extension NovoAutorizadorVC : UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [String : Any]) {
//        let img = info[UIImagePickerControllerEditedImage] as! UIImage
        let img = info[UIImagePickerControllerOriginalImage] as! UIImage
        picker.dismiss(animated: true, completion: {
//            self.showLoader()
            self.viewCarrossel.isHidden = false
            self.vm.addImage(image: img, error: {
                self.showErrorAlert(message: "Imagem maior que o permitido")
                
            })
            self.collectionImgs.reloadData()
            self.verifyButton()
        })
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}

extension NovoAutorizadorVC : UIDocumentPickerDelegate{
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentAt url: URL) {
//        print("import result : \(url)")
        self.vm.addDocument(url: url, errorAction: { msg in
            self.showErrorAlert(message: msg)
        }, succes: {
            self.viewCarrossel.isHidden = false
            self.collectionImgs.reloadData()
            self.verifyButton()
        })
    }


}


extension NovoAutorizadorVC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.vm.anexos.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AutorizadorImgCell", for: indexPath) as? AutorizadorImgCell{
            let item = self.vm.anexos[indexPath.row]
            if item.extensao == ".pdf"{
                cell.img.image = UIImage(named: "ic_pdf")
            }
            else{
                cell.img.image = UIImage(data: Data(base64Encoded:item.arquivo ?? "") ?? Data())
            }
            return cell
        }

        return UICollectionViewCell()
    }


    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        self.vm.anexos.remove(at: indexPath.row)
        self.collectionImgs.reloadData()
        self.viewCarrossel.isHidden = self.vm.anexos.isEmpty
        self.verifyButton()
    }

}

extension NovoAutorizadorVC: BeneficiarioDelegate{
    func comeBack(texto: String) {
        if (gotoListDepedents){
            navigateToConfirmBeneficiary()
            return
        }
        self.verifyButton()
        self.lblNome.text = texto
        self.lblNome.isHidden = false
    }
}
