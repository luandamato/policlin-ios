//
//  ProfileViewController.swift
//  Project
//
//  Created by Policlin on 14/01/19.
//  Copyright (c) 2019 Policlin. All rights reserved.
//

import UIKit

class ProfileViewController: UIViewController {
    
    @IBOutlet weak var pictureImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var mailLabel: UILabel!
    @IBOutlet weak var phoneLabel: UILabel!
    @IBOutlet weak var passwordLabel: UILabel!
    @IBOutlet weak var cpfLabel: UILabel!
    @IBOutlet weak var birthdayLabel: UILabel!
    @IBOutlet weak var matriculaOrdemLabel: UILabel!
    
    @IBOutlet weak var phoneView: UIView!
    @IBOutlet weak var passwordView: UIView!
    @IBOutlet weak var deleteAccountView: UIView!
    
    // MARK: - Variables
    private let viewModel = ProfileViewModel()
    
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
        self.downloadData()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Perfil"
        self.viewModel.setupUser()
        setupBack()
        setupTaps()
        setupView()
    }
    
    func setupTaps() {
        self.phoneView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone)))
        self.passwordView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPassword)))
        self.pictureImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPicture)))
        self.deleteAccountView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapDelete)))
    }
    
    private func setupView() {
        self.pictureImageView.setBlobImage(string: self.viewModel.getPicture())
        self.nameLabel.text = self.viewModel.getName()
        self.mailLabel.text = self.viewModel.getMail()
        self.phoneLabel.text = self.viewModel.getPhone()
        self.passwordLabel.text = "*******"
        self.cpfLabel.text = self.viewModel.getCPF()
        self.birthdayLabel.text = self.viewModel.getBirthday()
        self.matriculaOrdemLabel.text = self.viewModel.getMatriculaOrdem()
    }
    
    func downloadData() {
        self.showLoader()
        self.viewModel.fetchUser(success: {
            self.hideLoader()
            self.setupView()
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    
    // MARK: - Actions
    @objc func didTapPhone() {
        self.navigationController?.pushViewController(ChangeDataViewController(type: .PHONE), animated: true)
    }
    
    @objc func didTapPassword() {
        self.navigationController?.pushViewController(ChangeDataViewController(type: .PASSWORD), animated: true)
    }
    
    @objc func didTapPicture() {
        self.openPhotoSheet()
    }
    
    @objc func didTapDelete() {
        self.navigationController?.pushViewController(DeleteUserVC(), animated: true)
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
        
        actionSheet.addAction(UIAlertAction(title: "Cancelar", style: .destructive, handler: nil))
        present(actionSheet, animated: true, completion: nil)
    }
    
    func openCamera(){
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.allowsEditing = true
        picker.delegate = self
        picker.modalPresentationStyle = .overFullScreen
        present(picker, animated: true, completion: nil)
    }
    
    func openPhotoLibrary(){
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        picker.delegate = self
        picker.modalPresentationStyle = .overFullScreen
        present(picker, animated: true, completion: nil)
    }
    
}

// MARK: - Image Picker
extension ProfileViewController : UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [String : Any]) {
        let img = info[UIImagePickerControllerEditedImage] as! UIImage
        picker.dismiss(animated: true, completion: {
            self.showLoader()
            self.viewModel.uploadNewPhoto(image: img, success: {
                self.pictureImageView.image = img
                self.hideLoader()
            }, error: { (msg) in
                self.hideLoader()
                self.showErrorAlert(message: msg)
            })
        })
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}

extension StringProtocol {
    func paddingToLeft(upTo length: Int, using element: Element) -> String {
        return String(repeatElement(element, count: Swift.max(0, length-count))) + suffix(Swift.max(count, count-length))
    }
}
