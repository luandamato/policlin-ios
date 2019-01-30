//
//  MedicalGuideViewController.swift
//  Catao
//
//  Created by Victor Catão on 31/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0
import MapKit

class MedicalGuideViewController: UIViewController {

    private let QUALIFICATION_CELL_IDENTIFIER = "QualificationCollectionViewCell"
    private let QUALIFICATION_LABEL_CELL_IDENTIFIER = "QualificationLabelTableViewCell"
    
    private let viewModel = MedicalGuideViewModel()

    private let locationManager = CLLocationManager()
    
    @IBOutlet weak var qualificationsCollectionView: UICollectionView!
    @IBOutlet weak var selectedPlanLabel: UILabel!
    @IBOutlet weak var selectedCityLabel: UILabel!
    @IBOutlet weak var selectedSpecialtyLabel: UILabel!
    @IBOutlet weak var selectedProfessionalClassLabel: UILabel!
    @IBOutlet weak var selectedServiceTypeAdvancedLabel: UILabel!
    @IBOutlet weak var selectedEstablishmentTypeLabel: UILabel!
    
    @IBOutlet weak var addressTextField: CataoTextFieldClass!
    @IBOutlet weak var neighborhoodTextField: CataoTextFieldClass!
    @IBOutlet weak var cepTextField: CataoTextFieldClass!
    @IBOutlet weak var numberBoardTextField: CataoTextFieldClass!
    @IBOutlet weak var professionalNameTextField: CataoTextFieldClass!
    @IBOutlet weak var cnpjTextField: CataoTextFieldClass!
    @IBOutlet weak var phoneTextField: CataoTextFieldClass!
    
    @IBOutlet weak var advancedFilterView: UIView!
    @IBOutlet weak var advancedFilterStackView: UIStackView!
    
    @IBOutlet weak var advancedLegendaView: UIView!
    @IBOutlet weak var legendaTableView: UITableView!
    @IBOutlet weak var legendaTableViewHeight: NSLayoutConstraint!
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    
    // MARK: - Setups
    
    func setup() {
        self.title = "Guia Médico"
        self.viewModel.delegate = self
        didTapAdvancedFilter() // hide
        setupBack()
        setupTextFields()
        setupCollectionView()
        setupTableView()
        setupTaps()
        downloadData()
        setupLocationManager()
    }
    
    func setupTextFields() {
        self.cnpjTextField.keyboardType = .numbersAndPunctuation
//        self.cnpjTextField.setup(textFieldType: .MASK)
        self.cnpjTextField.setMask(mask: "$$.$$$.$$$/$$$$-$$")
        self.cepTextField.setup(textFieldType: .CEP)
        self.phoneTextField.setup(textFieldType: .PHONE)
    }
    
    func setupLocationManager() {
        if UserDefaults.standard.bool(forKey: KEY_PREFERENCES_LOCATION) {
            locationManager.delegate = self
            locationManager.requestAlwaysAuthorization()
            locationManager.distanceFilter = kCLDistanceFilterNone
            locationManager.desiredAccuracy = kCLLocationAccuracyBest
            locationManager.requestLocation()
            locationManager.startUpdatingLocation()
        }
    }
    
    func setupTaps() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(didTapAdvancedFilter))
        self.advancedFilterView.addGestureRecognizer(tap)
    }
    
    func setupCollectionView() {
        self.qualificationsCollectionView.registerNib(named: QUALIFICATION_CELL_IDENTIFIER)
        self.qualificationsCollectionView.delegate = self
        self.qualificationsCollectionView.dataSource = self
    }
    
    func setupTableView() {
        self.legendaTableView.registerNib(named: QUALIFICATION_LABEL_CELL_IDENTIFIER)
        self.legendaTableView.delegate = self
        self.legendaTableView.dataSource = self
    }
    
    // MARK: - Download
    func downloadData() {
        self.showLoader()
        self.viewModel.fetchFilter(success: {
            self.hideLoader()
            self.qualificationsCollectionView.reloadData()
            self.legendaTableView.reloadData()
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    // MARK: - Taps
    
    @objc func didTapAdvancedFilter() {
        UIView.animate(withDuration: 0.3,
                       delay: 0.0,
                       usingSpringWithDamping: 0.9,
                       initialSpringVelocity: 1,
                       options: [],
                       animations: {
                        self.advancedFilterStackView.isHidden = !(self.advancedFilterStackView.isHidden)
                        for v in self.advancedFilterStackView.subviews {
                            v.isHidden = self.advancedFilterStackView.isHidden
                        }
                        self.advancedFilterStackView.layoutIfNeeded()
        },
                       completion: nil)
    }
    
    @IBAction func didTapPlan(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha o plano",
            rows: self.viewModel.getPlans(),
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.selectedPlanLabel.text = str as? String
                self.viewModel.selectPlan(index: index)
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func didTapCity(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha a cidade",
            rows: self.viewModel.getCities(),
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.selectedCityLabel.text = str as? String
                self.viewModel.selectCity(index: index)
            },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func didTapSpecialty(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha a especialidade",
            rows: self.viewModel.getSpecialties(),
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.selectedSpecialtyLabel.text = str as? String
                self.viewModel.selectSpecialty(index: index)
        },
            cancel: { (picker) in },
            origin: sender)
    }
    
//    @IBAction func didTapService(_ sender: Any) {
//        ActionSheetStringPicker.show(
//            withTitle: "Escolha o serviço",
//            rows: self.viewModel.getServices(),
//            initialSelection: 0,
//            doneBlock: { (picker, index, str) in
//                self.selectedServiceLabel.text = str as? String
//                self.viewModel.selectService(index: index)
//        },
//            cancel: { (picker) in },
//            origin: sender)
//    }
    
    @IBAction func didTapServiceAdvanced(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha o serviço",
            rows: self.viewModel.getServicesForAdvanced(),
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.selectedServiceTypeAdvancedLabel.text = str as? String
                self.viewModel.selectServiceForAdvanced(index: index)
        },
            cancel: { (picker) in },
            origin: sender)
    }
    
    
    @IBAction func didTapProfessionalClass(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha a classe do profissional",
            rows: self.viewModel.getProfessionalClasses(),
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.selectedProfessionalClassLabel.text = str as? String
                self.viewModel.selectProfessionalClass(index: index)
        },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func didTapEstablishmentType(_ sender: Any) {
        ActionSheetStringPicker.show(
            withTitle: "Escolha o tipo de estabelecimento",
            rows: self.viewModel.getEstablishmentTypes(),
            initialSelection: 0,
            doneBlock: { (picker, index, str) in
                self.selectedEstablishmentTypeLabel.text = str as? String
                self.viewModel.selecEstablishmentType(index: index)
        },
            cancel: { (picker) in },
            origin: sender)
    }
    
    @IBAction func didTapSearch(_ sender: Any) {
        
        if(self.viewModel.hasWarning()) {
            self.showAlert(title: "Atenção", message: "Poucos parâmetros no filtro podem trazer vários resultados, consumindo seu pacote de dados. Continuar mesmo assim?", okBlock: {
                self.searchMedicalGuides()
            }) {
                
            }
        } else {
            self.searchMedicalGuides()
        }
        
    }
    
    func searchMedicalGuides() {
        self.showLoader()
        
        self.viewModel.filter.locLatitude = (self.viewModel.userLat != nil) ? "\(self.viewModel.userLat!)" : nil
        self.viewModel.filter.locLongitude = (self.viewModel.userLong != nil) ? "\(self.viewModel.userLong!)" : nil
        self.viewModel.filter.FilAvanc_Endereco = self.addressTextField.text
        self.viewModel.filter.FilAvanc_Bairro = self.neighborhoodTextField.text
        self.viewModel.filter.FilAvanc_CEP = self.cepTextField.text
        self.viewModel.filter.FilAvanc_NumeroConselho = self.numberBoardTextField.text
        self.viewModel.filter.FilAvanc_NomeProfissional_NomeFantasia_RazaoSocial = self.professionalNameTextField.text
        self.viewModel.filter.FilAvanc_CNPJ = self.cnpjTextField.text
        self.viewModel.filter.FilAvanc_Telefone = self.phoneTextField.text
        
        self.viewModel.getList(success: { response in
            self.hideLoader()
            self.navigationController?.pushViewController(MedicalGuideListViewController(list: response, qualifications: self.viewModel.getQualifications()), animated: true)
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    @IBAction func didTapClean(_ sender: Any) {
        self.view.endEditing(true)
        self.viewModel.filter = MedicalGuideRequest()
        self.viewModel.resetQualificationsSelection()
        
        self.selectedPlanLabel.text = "Selecione"
        self.selectedCityLabel.text = "Selecione"
        self.selectedSpecialtyLabel.text = "Selecione"
//        self.selectedServiceLabel.text = "Selecione"
        self.selectedProfessionalClassLabel.text = "Selecione"
        self.selectedServiceTypeAdvancedLabel.text = "Selecione"
        self.selectedEstablishmentTypeLabel.text = "Selecione"
        
        self.addressTextField.text = nil
        self.neighborhoodTextField.text = nil
        self.cepTextField.text = nil
        self.numberBoardTextField.text = nil
        self.professionalNameTextField.text = nil
        self.cnpjTextField.text = nil
        self.phoneTextField.text = nil
        
        self.qualificationsCollectionView.reloadData()
    }
    
}

extension MedicalGuideViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.viewModel.getNumberOfQualifications()
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: QUALIFICATION_CELL_IDENTIFIER, for: indexPath) as! QualificationSelectCollectionViewCell
        cell.setup(qualification: self.viewModel.getQualifition(at: indexPath.row), index: indexPath.item, delegate: self)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        self.viewModel.selectQualification(at: indexPath.item)
        self.qualificationsCollectionView.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 50, height: 30)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 2
    }
    
    
}

extension MedicalGuideViewController: QualificationSelectCollectionViewCellDelegate {
    func didSelect(index: Int) {
        self.viewModel.selectQualification(at: index)
        self.qualificationsCollectionView.reloadData()
    }
}

// MARK: - TableView
extension MedicalGuideViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: QUALIFICATION_LABEL_CELL_IDENTIFIER) as! QualificationLabelTableViewCell
        let qualifications = self.viewModel.getQualifications()
        cell.setup(qualifications: qualifications)
        self.legendaTableViewHeight.constant = CGFloat((Int(cell.CELL_HEIGHT) * (qualifications.count))) + 180
        return cell
    }
    
}

// MARK: - CLLocationManagerDelegate
extension MedicalGuideViewController: CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print(error)
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        locationManager.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let lat = locations.last?.coordinate.latitude {
            self.viewModel.userLat = Double(lat)
        }
        if let long = locations.last?.coordinate.longitude {
            self.viewModel.userLong = Double(long)
        }
    }
}

// MARK: - MedicalGuideViewModelDelegate
extension MedicalGuideViewController: MedicalGuideViewModelDelegate {
    func showPlan(_ plan: String?) {
        self.selectedPlanLabel.text = plan
    }
}
