//
//  ForgotPasswordViewController.swift
//  Catao
//
//  Created by Catao on 20/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit

class ForgotPasswordViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var matriculaTextField: CataoTextFieldClass!
    @IBOutlet weak var ordemTextField: CataoTextFieldClass!
    @IBOutlet weak var emailTextField: CataoTextFieldClass!
    
    private let viewModel = ForgotPasswordViewModel()
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBack()
        setupAutoScrollWhenKeyboardShowsUp()
        setupTextFields()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        removeObservers()
        self.navigationController?.navigationBar.isHidden = false
    }
    
    // MARK: - Setups
    func setupTextFields() {
        matriculaTextField.keyboardType = .numberPad
        matriculaTextField.validateBlock = {
            return (self.matriculaTextField.text?.count ?? 0) >= 5
        }
        
        ordemTextField.keyboardType = .numberPad
        ordemTextField.validateBlock = {
            return (self.ordemTextField.text?.count ?? 0) == 2
        }
        
        emailTextField.setup(textFieldType: .EMAIL)
    }
    
    // MARK:- Scroll View Content Inset
    override func setScrollViewContentInset(_ inset: UIEdgeInsets) {
        scrollView.contentInset = inset
    }
    
    // MARK: - UITextFieldDelegate
    @IBAction func didTapRecoverPassword(_ sender: Any) {
        if(self.viewModel.validateTextFields([matriculaTextField, ordemTextField, emailTextField])) {
            let req = RecoverPasswordRequest()
            req.matricula = self.matriculaTextField.text
            req.ordem = self.ordemTextField.text
            req.email = self.emailTextField.text
            
            self.showLoader()
            self.viewModel.recoverPassword(request: req, success: {
                self.hideLoader()
                self.showSuccessAlert(message: "Você receberá um e-mail com informações para redefinir a sua senha", okBlock: {
                    self.navigationController?.popViewController(animated: true)
                }, cancelBlock: nil)
            }) { (msg) in
                self.hideLoader()
                self.showErrorAlert(message: msg)
            }
        }
    }
    
    @IBAction func didTapBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    
}


