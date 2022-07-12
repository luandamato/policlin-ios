//
//  LoginViewController.swift
//  Catao
//
//  Created by Catao on 18/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit


class LoginViewController: UIViewController {
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var matriculaTextField: CataoTextFieldClass!
    @IBOutlet weak var ordemTextField: CataoTextFieldClass!
    @IBOutlet weak var passwordTextField: CataoTextFieldClass!
    @IBOutlet weak var privacyLabel: UILabel!
    @IBOutlet weak var termsLabel: UILabel!
    
    let loginModel = LoginViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBack()
//        setupAutoScrollWhenKeyboardShowsUp()
        setupTextFields()
        setupLabels()
        
//        matriculaTextField.text = "880510"
//        ordemTextField.text = "00"
//        passwordTextField.text = "PS52779720"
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
    
    // MARK:- Scroll View Content Inset
    override func setScrollViewContentInset(_ inset: UIEdgeInsets) {
        scrollView.contentInset = inset
    }
    
    // MARK: - Setups
    func setupTextFields() {
        
        matriculaTextField.keyboardType = .numberPad
        matriculaTextField.validateBlock = {
            return (self.matriculaTextField.text?.count ?? 0) >= 1
        }
        
        ordemTextField.keyboardType = .numberPad
        ordemTextField.validateBlock = {
            return (self.ordemTextField.text?.count ?? 0) >= 1
        }
        
        passwordTextField.setup(textFieldType: .PASSWORD)
        
        passwordTextField.validateBlock = {
            return (self.passwordTextField.text?.count ?? 0) >= 4
        }
    }
    
    func setupLabels() {
        self.termsLabel.underline()
        self.privacyLabel.underline()
        
        self.termsLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapTerms)))
        self.privacyLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPrivacy)))
    }
    
    // MARK:- Taps
    @IBAction func didTapForgotPassword(_ sender: Any) {
        let vc = ForgotPasswordViewController()
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func didTapDontHavePassword(_ sender: Any) {
        let vc = CreateAccountViewController()
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func didTapLoginButton(_ sender: Any) {
        if matriculaTextField.isValid() == false {
            showErrorAlert(message: "Preencha a matrícula corretamente")
            return
        }
        
        if ordemTextField.isValid() == false {
            showErrorAlert(message: "Preencha a ordem corretamente")
            return
        }
        
        if passwordTextField.isValid() == false {
            showErrorAlert(message: "Preencha a senha corretamente")
            return
        }
        
        self.showLoader()
        self.loginModel.loginRequest(matricula: matriculaTextField.text, ordem: ordemTextField.text, password: passwordTextField.text, success: {
            self.hideLoader()
            self.openHome()
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    @IBAction func didTapNotClient(_ sender: Any) {
        openHome()
    }
    
    @objc func didTapTerms() {
        let url = URL(string: "https://policlinsaude.com.br/termos-de-uso-e-politica-de-privacidade.html")!
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }
    
    @objc func didTapPrivacy() {
        let url = URL(string: "https://policlinsaude.com.br/termos-de-uso-e-politica-de-privacidade.html")!
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }
    
    // MARK: - Helpers
    private func openHome() {
        let home = AppDelegate().getHomeViewController()
        UIApplication.shared.windows.first?.rootViewController = home
    }
    
}
