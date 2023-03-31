//
//  AutorizadorPerguntaVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 16/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorPerguntaVC: UIViewController {
    
    
    @IBOutlet weak var viewResposta: UIStackView!
    
    @IBOutlet weak var txtResponder: UITextView!
    @IBOutlet weak var campoResponder: UIView!
    @IBOutlet weak var viewResponder: UIStackView!
    @IBOutlet weak var viewFoto: UIView!
    @IBOutlet weak var viewCarrossel: UIView!
    @IBOutlet weak var collectionImgs: UICollectionView!
    
    @IBOutlet weak var lblPergunta: UILabel!
    @IBOutlet weak var lblDataPErgunta: UILabel!
    
    @IBOutlet weak var lblDataResposta: UILabel!
    @IBOutlet weak var lblResposta: UILabel!
    var sucesso = 0
    var falha = 0
    
    var respondido = false
    
    
    var pergunta = PerguntaAutorizador()
    var numeroWeb = ""
    var delegate: sendAnswerProtocol?
    
    var imagens = [UIImage]()
    var documentos = [URL]()
    var indexDocumentos = [Int]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        campoResponder.isHidden = self.respondido
        viewResponder.isHidden = self.respondido
        viewResposta.isHidden = !self.respondido
        
        viewFoto.layer.cornerRadius = 30
        
        collectionImgs.delegate = self
        collectionImgs.dataSource = self
        collectionImgs.registerNib(named: "AutorizadorImgCell")
        if self.respondido{
            collectionImgs.reloadData()
            self.lblResposta.text = self.pergunta.resposta
            let dataResposta = pergunta.dataResposta?.components(separatedBy: "T")
            self.lblDataResposta.text = "Data: \(dataResposta?.first?.toDateBR() ?? "-") Hora \(dataResposta?.last ?? "-")"
        }
        
        self.lblPergunta.text = self.pergunta.pergunta
        let dataHora = pergunta.dataPergunta?.components(separatedBy: "T")
        self.lblDataPErgunta.text = "Data: \(dataHora?.first?.toDateBR() ?? "-") Hora: \(dataHora?.last ?? "-")"
        
        self.txtResponder.layer.borderColor = Colors.hexStringToUIColor(hex: "#858585").cgColor
        self.txtResponder.layer.borderWidth = 1
        self.txtResponder.layer.cornerRadius = 8
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIInputViewController.dismissKeyboard))
        view.addGestureRecognizer(tap)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func addImage(image: UIImage){
        imagens.append(image)
    }
    
    func uploadPhotos(success: @escaping()->(), error: @escaping(String)->(), finish: @escaping(String)->()){
        self.uploadDocs()
        for i in indexDocumentos{
            imagens.remove(at: i)
        }
        for image in self.imagens{
            let imageData:Data =  UIImageJPEGRepresentation(image, 0.1)!
            let anexo = AutorizadorAnexoArquivo()
            anexo.arquivoBase64 = imageData.base64EncodedString()
            
            let req = AutorizadorRespostaAnexo()
            req.numeroWEB = self.numeroWeb
            req.perguntaID = self.pergunta.perguntaID
            req.sdtAutResposta = anexo
            
            MAPPManager.AddAnexoRespostaAutorizador(obj: req, success: {
                self.sucesso += 1
                if image == self.imagens.last{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }) { (msg, status) in
                self.falha += 1
                if image == self.imagens.last{
                    self.showMessageFinish(msg: finish)
                    success()
                }
            }
        }
    }
    
    func uploadDocs(){
        for filePath in documentos {
            
//            let fileData = NSData(contentsOf: filePath)
//            let fileStream:String = fileData?.base64EncodedString(options: NSData.Base64EncodingOptions.init(rawValue: 0)) ?? "Erro"
//
            do {
                let fileData = try Data.init(contentsOf: filePath)
                let fileStream:String = fileData.base64EncodedString()
                print(fileStream)
                
                let anexo = AutorizadorAnexoArquivo()
                anexo.arquivoBase64 = fileStream
                anexo.extensao = ".pdf"
                
                let req = AutorizadorAnexo()
                req.numeroWEB = numeroWeb
                req.sdtAutAnexo = anexo
                
                MAPPManager.AddAnexoAutorizador(obj: req, success: {
                    self.sucesso += 1
                }) { (msg, status) in
                    self.falha += 1
                }
            } catch {
                print("error")
                print(error.localizedDescription)
            }
        }
    }
    
    
    func showMessageFinish( msg: @escaping(String)->()){
        let frase = "\(sucesso) de \(imagens.count + documentos.count) anexos enviados com sucesso. \(falha) falharam ao serem enviadas"
        msg(frase)
    }
    

        
    func sendResposta(success: @escaping()->(), complete: @escaping(String)->(), error: @escaping(String)->()) {
        let obj = RespostaAutorizador()
        obj.numeroWEB = self.numeroWeb
        obj.perguntaID = self.pergunta.perguntaID
        obj.resposta = self.txtResponder.text
        MAPPManager.ResponderAutorizador(obj: obj, success: {
            complete("Resposta enviada com sucesso, fazendo upload dos documentos")
            self.uploadPhotos( success: success, error: error, finish: { msg in
                
                self.showAlert(title: "Atenção", message: msg, okBlock: {
                    self.delegate?.didComeBack()
                    self.navigationController?.popViewController(animated: true)
                }, cancelBlock: nil)
            })
        }) { (msg, status) in
            error(msg)
        }
    }
    
    
    @IBAction func enviar(_ sender: Any) {
        if txtResponder.text.count < 5 && self.imagens.isEmpty{
            self.showSuccessAlert(message: "Preencha sua resposta ou anexo")
            return
        }
        self.showLoader()
        self.sendResposta(success: {
            self.hideLoader()
        },complete: { (msg) in
            self.showSuccessAlert(message: msg)
        }, error: { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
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
        
        if #available(iOS 14.0, *) {
            actionSheet.addAction(UIAlertAction(title: "Documento", style: .default, handler: { (action) in
                    let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: [.jpeg, .png, .pdf])
                    documentPicker.delegate = self
                    documentPicker.modalPresentationStyle = .overFullScreen
                    documentPicker.allowsMultipleSelection = false
                    self.present(documentPicker, animated: true)

            }))
        }
        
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
extension AutorizadorPerguntaVC : UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [String : Any]) {
        let img = info[UIImagePickerControllerEditedImage] as! UIImage
        picker.dismiss(animated: true, completion: {
            self.viewCarrossel.isHidden = false
            self.addImage(image: img)
            self.collectionImgs.reloadData()
        })
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}


extension AutorizadorPerguntaVC : UIDocumentPickerDelegate{
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentAt url: URL) {
        //print("import result : \(url)")
        documentos.append(url)
        indexDocumentos.append(imagens.count)
        imagens.append(UIImage(named: "ic_pdf")!)
        self.viewCarrossel.isHidden = false
        self.collectionImgs.reloadData()
    }


}


extension AutorizadorPerguntaVC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if self.respondido{
            return self.pergunta.anexos?.count ?? 0
        }
        else{
            return self.imagens.count
        }
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AutorizadorImgCell", for: indexPath) as? AutorizadorImgCell{
            if self.respondido{
                let anexo = self.pergunta.anexos?[indexPath.row]
                cell.setImageFromStringrURL(stringUrl: anexo?.link ?? "")
            }
            else{
                cell.img.image = self.imagens[indexPath.row]
            }
            return cell
        }

        return UICollectionViewCell()
    }


    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if !self.respondido{
            self.imagens.remove(at: indexPath.row)
            self.collectionImgs.reloadData()
            self.viewCarrossel.isHidden = self.imagens.isEmpty
        }
        else{
            guard let url = URL(string: self.pergunta.anexos?[indexPath.row].link ?? "") else { return }
            UIApplication.shared.open(url)
        }
    }

}

