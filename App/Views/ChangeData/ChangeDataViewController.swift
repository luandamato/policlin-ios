//
//  ChangeDataViewController.swift
//  Project
//
//  Created by Victor Catão on 14/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

enum ChangeDataType {
    case PASSWORD
    case PHONE
}

class ChangeDataViewController: UIViewController {
    
    @IBOutlet weak var newPasswordTextField: CataoTextFieldClass!
    @IBOutlet weak var confirmNewPasswordTextField: CataoTextFieldClass!
    @IBOutlet weak var newNumberTextField: CataoTextFieldClass!
    
    // MARK: - Variables
    private let viewModel = ChangeDataViewModel()
    private var type: ChangeDataType!
    
    convenience required init(type: ChangeDataType) {
        self.init()
        self.type = type
    }
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        setupBack()
        setupView()
        setupTextFields()
    }
    
    func setupTextFields() {
        newPasswordTextField.setup(textFieldType: .PASSWORD)
        newPasswordTextField.errorMessage = "Deve incluir números e letras, sendo de 8 a 32 caracteres"
        newPasswordTextField.validateBlock = {
            guard let txt = self.newPasswordTextField.text else { return false }
            return txt.count >= 8 && txt.count <= 32 && txt.range(of: "^(?=.*[0-9])(?=.*[a-zA-Z])([a-zA-Z0-9]+)$", options: .regularExpression) != nil
        }
        
        confirmNewPasswordTextField.setup(textFieldType: .PASSWORD)
        confirmNewPasswordTextField.validateBlock = {
            return self.confirmNewPasswordTextField.text == self.newPasswordTextField.text
        }
        
        
        self.newNumberTextField.setup(textFieldType: .PHONE)
    }
    
    func setupView() {
        if(self.type == .PASSWORD){
            self.title = "Alterar senha"
            self.newNumberTextField.isHidden = true
        } else {
            self.title = "Alterar celular"
            self.newPasswordTextField.isHidden = true
            self.confirmNewPasswordTextField.isHidden = true
        }
    }
    
    @IBAction func didTapSendButton(_ sender: Any) {
        if(self.type == .PASSWORD){
            self.newPasswordTextField.validate()
            self.confirmNewPasswordTextField.validate()
            
            if(self.newPasswordTextField.isValid() && self.confirmNewPasswordTextField.isValid()) {
                self.showLoader()
                self.viewModel.updatePassword(password: self.newPasswordTextField.text, success: {
                    self.hideLoader()
                    self.showSuccessAlert(message: "Senha atualizada com sucesso!", okBlock: {
                        self.navigationController?.popToRootViewController(animated: true)
                    }, cancelBlock: nil)
                }) { (msg) in
                    self.hideLoader()
                    self.showErrorAlert(message: msg)
                }
            }
            
        } else {
            self.newNumberTextField.validate()
            
            if(self.newNumberTextField.isValid()) {
                self.showLoader()
                self.viewModel.updatePhone(phone: self.newNumberTextField.text, success: {
                    self.hideLoader()
                    self.showSuccessAlert(message: "Telefone atualizado com sucesso!", okBlock: {
                        self.navigationController?.popToRootViewController(animated: true)
                    }, cancelBlock: nil)
                }) { (msg) in
                    self.hideLoader()
                    self.showErrorAlert(message: msg)
                }
            }
            
        }
    }
    
}
