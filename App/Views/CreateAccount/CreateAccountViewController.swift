//
//  CreateAccountViewController.swift
//  Catao
//
//  Created by Victor Catão on 30/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import UIKit

enum Step {
    case STEP_1
    case STEP_2
    case STEP_3
}

class CreateAccountViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var nextButton: UIButton!
    @IBOutlet weak var headerStep1RoundedView: CataoUIView!
    @IBOutlet weak var headerStep1NumberLabel: UILabel!
    @IBOutlet weak var headerStep1NameLabel: UILabel!
    
    @IBOutlet weak var headerStep2RoundedView: CataoUIView!
    @IBOutlet weak var headerStep2NumberLabel: UILabel!
    @IBOutlet weak var headerStep2NameLabel: UILabel!
    
    @IBOutlet weak var headerStep3RoundedView: CataoUIView!
    @IBOutlet weak var headerStep3NameLabel: UILabel!
    
    @IBOutlet weak var instructionLabel: UILabel!
    
    // Step 1
    @IBOutlet weak var step1StackView: UIStackView!
    @IBOutlet weak var step1NameTextField: CataoTextFieldClass!
    @IBOutlet weak var step1CPFTextField: CataoTextFieldClass!
    @IBOutlet weak var step1BirthdayTextField: CataoTextFieldClass!
    @IBOutlet weak var step1PhoneTextField: CataoTextFieldClass!
    @IBOutlet weak var step1MailTextField: CataoTextFieldClass!
    @IBOutlet weak var step1ConfirmMailTextField: CataoTextFieldClass!
    @IBOutlet weak var step1ValidImageView: UIImageView!
    
    // Step 2
    @IBOutlet weak var step2StackView: UIStackView!
    @IBOutlet weak var step2MatriculaTextField: CataoTextFieldClass!
    @IBOutlet weak var step2OrdemTextField: CataoTextFieldClass!
    @IBOutlet weak var step2ContractTextField: CataoTextFieldClass!
    @IBOutlet weak var step2ValidityTextField: CataoTextFieldClass!
    @IBOutlet weak var termsCheckbox: UIButton!
    @IBOutlet weak var step2ValidImageView: UIImageView!
    @IBOutlet weak var agreeTermsLabel: UILabel!
    @IBOutlet weak var termsLinkLabel: UILabel!
    @IBOutlet weak var invisibleButtonTerms: UIButton!
    
    
    // Step 3
    @IBOutlet weak var step3StackView: UIStackView!
    @IBOutlet weak var step3PictureImageView: UIImageView!
    @IBOutlet weak var step3Password: CataoTextFieldClass!
    @IBOutlet weak var step3ConfirmPassword: CataoTextFieldClass!
    @IBOutlet weak var step3PictureView: UIView!
    
    let viewModel = CreateAccountViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.viewModel.delegate = self
        setupBack()
        setupLabels()
        setupAutoScrollWhenKeyboardShowsUp()
        setupTextFields()
        setupTaps()
        goToStep(.STEP_1)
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
        
        // STEP 1
        step1NameTextField.setup(textFieldType: .NAME)
        
        step1CPFTextField.setup(textFieldType: .CPF)
        
        step1PhoneTextField.setup(textFieldType: .PHONE)
        
        step1BirthdayTextField.setup(textFieldType: .BIRTHDAY)
        
        step1MailTextField.setup(textFieldType: .EMAIL)
        
        step1ConfirmMailTextField.setup(textFieldType: .EMAIL)
        step1ConfirmMailTextField.validateBlock = {
            return self.step1ConfirmMailTextField.text == self.step1MailTextField.text
        }
        
        
        // STEP 2
        step2MatriculaTextField.keyboardType = .numberPad
        step2MatriculaTextField.validateBlock = {
            return (self.step2MatriculaTextField.text?.count ?? 0) >= 5
        }
        
        step2OrdemTextField.keyboardType = .numberPad
        step2OrdemTextField.validateBlock = {
            return (self.step2OrdemTextField.text?.count ?? 0) == 2
        }
        
        step2ContractTextField.keyboardType = .numberPad
        step2ContractTextField.maxLength = 4
        step2ContractTextField.validateBlock = {
            return (self.step2ContractTextField.text?.count ?? 0) >= 4
        }
        
        step2ValidityTextField.setup(textFieldType: .FUTURE_DATE)
        
        // STEP 3
        step3Password.setup(textFieldType: .PASSWORD)
        step3Password.errorMessage = "Deve incluir números e letras, sendo de 8 a 32 caracteres"
        step3Password.validateBlock = {
            guard let txt = self.step3Password.text else { return false }
            return txt.count >= 8 && txt.count <= 32 && txt.range(of: "^(?=.*[0-9])(?=.*[a-zA-Z])([a-zA-Z0-9]+)$", options: .regularExpression) != nil
        }
        step3ConfirmPassword.setup(textFieldType: .PASSWORD)
        step3ConfirmPassword.validateBlock = {
            return self.step3ConfirmPassword.text == self.step3Password.text
        }
    }
    
    func setupLabels() {
        self.agreeTermsLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapCheckbox)))
        
        self.termsLinkLabel.underline()
        self.termsLinkLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapTerms)))
    }
    
    func setupTaps() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(didTapPicture))
        self.step3PictureView.addGestureRecognizer(tap)
    }
    
    // MARK: - Taps
    @IBAction func didTapNext(_ sender: Any) {
        
        if(self.viewModel.currentStep == .STEP_1) {
            self.viewModel.onClickNext(stepTextFields: [step1NameTextField, step1CPFTextField, step1MailTextField, step1ConfirmMailTextField, step1BirthdayTextField, step1PhoneTextField])
        } else if(self.viewModel.currentStep == .STEP_2) {
            if(self.termsCheckbox.isSelected == false) {
                self.showErrorAlert(message: "É necessário concordar com os Termos de uso antes de prosseguir.")
            } else {
                self.viewModel.onClickNext(stepTextFields: [step2MatriculaTextField, step2OrdemTextField, step2ValidityTextField, step2ContractTextField])
            }
        } else { // 3
            self.viewModel.onClickNext(stepTextFields: [step3Password, step3ConfirmPassword])
        }
        
    }
    
    @IBAction func didTapBack(_ sender: Any) {
        if(self.viewModel.currentStep == .STEP_1) {
            self.navigationController?.popViewController(animated: true)
        } else if(self.viewModel.currentStep == .STEP_2) {
            self.goToStep(.STEP_1)
        } else { // 3
            self.goToStep(.STEP_2)
        }
    }
    
    @objc func didTapPicture() {
        openPhotoSheet()
    }
    
    @objc func didTapCheckbox() {
        termsCheckbox.sendActions(for: .touchUpInside)
    }
    
    @IBAction func didTapInvisibleButtonTerms(_ sender: Any) {
        self.termsCheckbox.sendActions(for: .touchUpInside)
    }
    
    @objc func didTapTerms() {
        let url = URL(string: "https://policlinsaude.com.br/termos-de-uso-e-politica-de-privacidade.html")!
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }
    
    @IBAction func didTapOpenDateForBirthday(_ sender: Any) {
        let modal = DatePickerModalViewController(minDate: Calendar.current.date(byAdding: .year, value: -100, to: Date()), maxDate: Date()) { (selectedDate) in
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd/MM/yyyy"
            self.step1BirthdayTextField.setTextWithMask(dateFormatter.string(from: selectedDate))
        }
        
        self.showModal(viewController: modal)
    }
    
    @IBAction func didTapOpenDateForValidity(_ sender: Any) {
        let modal = DatePickerModalViewController(minDate: Date(), maxDate: Calendar.current.date(byAdding: .year, value: 20, to: Date())) { (selectedDate) in
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd/MM/yyyy"
            self.step2ValidityTextField.setTextWithMask(dateFormatter.string(from: selectedDate))
        }
        self.showModal(viewController: modal)
    }
    
    // MARK: - Actions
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

// MARK: - CreateAccountViewModelDelegate
extension CreateAccountViewController: CreateAccountViewModelDelegate {
    
    func buildRequest(isValidation: Bool) {
        let req = CreateAccountRequest()
        req.matricula = step2MatriculaTextField.text
        req.ordem = step2OrdemTextField.text
        req.cpf = step1CPFTextField.text?.replacingOccurrences(of: ".", with: "").replacingOccurrences(of: "-", with: "")
        req.contrato = step2ContractTextField.text
        req.email = step1MailTextField.text
        req.nome = step1NameTextField.text
        req.ddd = "\(step1PhoneTextField.text?.charAt(index: 1) ?? "")\(step1PhoneTextField.text?.charAt(index: 2) ?? "")"
        req.celular = step1PhoneTextField.text?.replacingOccurrences(of: "(\(req.ddd ?? "")) ", with: "").replacingOccurrences(of: "-", with: "")
        req.validadeCarterinha = self.viewModel.getFormattedDate(step2ValidityTextField.text)
        req.senha = step3Password.text
        req.aceiteTermo = "1"
        req.dtaNasc = self.viewModel.getFormattedDate(step1BirthdayTextField.text)
        req.metodo = isValidation ? "Validar" : nil
        req.validacao = isValidation
        req.avatar = self.viewModel.avatar
        
        self.showLoader()
        self.viewModel.createAccount(request: req, success: {
            self.hideLoader()
            if(self.viewModel.currentStep == .STEP_2) {
                self.goToStep(.STEP_3)
            } else {
                let home = AppDelegate().getHomeViewController()
                UIApplication.shared.windows.first?.rootViewController = home
            }
            
        }, error: {(msg) in
            self.hideLoader()
            if(msg.contains("ativar seu cadastro")) { // SUCESSO
                // GOTO HOME
                self.showSuccessAlert(message: msg, okBlock: {
                    self.navigationController?.popToRootViewController(animated: true)
                }, cancelBlock: nil)
            } else {
                self.showErrorAlert(message: msg)
            }
        })
        
    }
    
    func goToStep(_ step: Step) {
        self.viewModel.currentStep = step
        switch step {
        case .STEP_1:
            step1StackView.isHidden = false
            step2StackView.isHidden = true
            step3StackView.isHidden = true
            step1ValidImageView.isHidden = true
            headerStep1NumberLabel.isHidden = false
            step2ValidImageView.isHidden = true
            headerStep2NumberLabel.isHidden = false
            nextButton.setTitle("Próximo", for: .normal)
            
            instructionLabel.isHidden = false
            headerStep1NameLabel.alpha = 1.0
            headerStep1RoundedView.alpha = 1.0
            headerStep2NameLabel.alpha = 0.6
            headerStep2RoundedView.alpha = 0.6
            headerStep3NameLabel.alpha = 0.6
            headerStep3RoundedView.alpha = 0.6
            break
            
        case .STEP_2:
            step1StackView.isHidden = true
            step2StackView.isHidden = false
            step3StackView.isHidden = true
            step1ValidImageView.isHidden = false
            headerStep1NumberLabel.isHidden = true
            step2ValidImageView.isHidden = true
            headerStep2NumberLabel.isHidden = false
            nextButton.setTitle("Próximo", for: .normal)
            
            instructionLabel.isHidden = false
            headerStep1NameLabel.alpha = 0.6
            headerStep1RoundedView.alpha = 0.6
            headerStep2NameLabel.alpha = 1.0
            headerStep2RoundedView.alpha = 1.0
            headerStep3NameLabel.alpha = 0.6
            headerStep3RoundedView.alpha = 0.6
            break
            
        default: // STEP_3
            step1StackView.isHidden = true
            step2StackView.isHidden = true
            step3StackView.isHidden = false
            step1ValidImageView.isHidden = false
            headerStep1NumberLabel.isHidden = true
            step2ValidImageView.isHidden = false
            headerStep2NumberLabel.isHidden = true
            nextButton.setTitle("Criar", for: .normal)
            
            instructionLabel.isHidden = true
            headerStep1NameLabel.alpha = 0.6
            headerStep1RoundedView.alpha = 0.6
            headerStep2NameLabel.alpha = 0.6
            headerStep2RoundedView.alpha = 0.6
            headerStep3NameLabel.alpha = 1.0
            headerStep3RoundedView.alpha = 1.0
        }
    }
}

// MARK: - Image Picker
extension CreateAccountViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
     func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [String : Any]) {
        let img = info[UIImagePickerControllerEditedImage] as! UIImage
        step3PictureImageView?.image = img
        picker.dismiss(animated: true, completion: {
            let imageData:Data =  UIImagePNGRepresentation(img)!
            self.viewModel.avatar = imageData.base64EncodedString()
        })
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}
