//
//  MedicalGuideDetailViewController.swift
//  Project
//
//  Created by Victor Catão on 09/01/19.
//  Copyright (c) 2019 Victor Catao. All rights reserved.
//

import UIKit

class MedicalGuideDetailViewController: UIViewController {
    
    private let CELL_IDENTIFIER = "InformationTableViewCell"
    private let CELL_PHONE_IDENTIFIER = "InformationPhoneTableViewCell"
    
    convenience required init(medicalGuide: MedicalGuideModel, hideFavorite: Bool = false, hideFooterView: Bool = false) {
        self.init()
        self.viewModel.medicalGuide = medicalGuide
        self.viewModel.hideFavorite = hideFavorite
        self.viewModel.hideFooterView = hideFooterView
    }
    
    // MARK: - Variables
    private let viewModel = MedicalGuideDetailViewModel()
    
    @IBOutlet weak var pictureImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var favoriteView: UIView!
    @IBOutlet weak var favoriteImageView: UIImageView!
    @IBOutlet weak var callView: UIView!
    @IBOutlet weak var mapView: UIView!
    @IBOutlet weak var whatsappView: UIView!
    @IBOutlet weak var shareView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var footerView: UIView!
    @IBOutlet weak var footerViewHeightConstraint: NSLayoutConstraint!
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Detalhe"
        setupHeader()
        setupTaps()
        setupTableView()
        setupBack()
        setupFavorite()
        setupView()
    }
    
    // MARK: - Setups
    func setupTaps() {
        self.favoriteView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapFavorite)))
        self.callView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapCall)))
        self.mapView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapMap)))
        self.pictureImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapMap)))
        self.shareView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapShare)))
        self.footerView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapFooter)))
        self.whatsappView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapWhatsApp)))
    }
    
    func setupHeader() {
        self.nameLabel.text = self.viewModel.getName()
        if let picture = self.viewModel.getPicture() {
            self.pictureImageView.setBlobImage(string: picture)
            self.pictureImageView.contentMode = .scaleAspectFill
        }
        
    }
    
    func setupTableView() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.estimatedRowHeight = 100
        self.tableView.rowHeight = UITableViewAutomaticDimension
        self.tableView.registerNib(named: CELL_IDENTIFIER)
        self.tableView.registerNib(named: CELL_PHONE_IDENTIFIER)
    }
    
    func setupView(){
        self.footerView.isHidden = self.viewModel.hideFooterView
        self.whatsappView.isHidden = !viewModel.hasWhatsApp()
        if self.viewModel.hideFooterView {
            self.footerViewHeightConstraint.constant = 0
        }
    }
    
    func setupFavorite() {
        self.favoriteView.isHidden = self.viewModel.hideFavorite
        self.favoriteImageView.image = self.viewModel.isFavorite() ? UIImage(named: "ic_favorite_full") : UIImage(named: "ic_favorite_outline")
    }
    
    // MARK: - Taps
    @objc func didTapFavorite() {
        self.verifyUserLoggedAlert {
            self.viewModel.updateFavorite(success: {
                self.setupFavorite()
                if self.viewModel.isFavorite() {
                    self.showSuccessAlert(message: "Adicionado aos favoritos com sucesso")
                } else {
                    self.showSuccessAlert(message: "Removido dos favoritos com sucesso")
                }
            }, error: { (msg) in
                self.showErrorAlert(message: msg)
            })
        }
    }
    
    @objc func didTapWhatsApp() {
        guard viewModel.getWhatsAppNumbers().isEmpty == false else { return }
        let numbers = viewModel.getWhatsAppNumbers()
        
        if numbers.count == 1 {
            self.openWhatsApp(number: numbers[0].phone)
        } else {
            let actionSheet = UIAlertController(title: "WhatsApp", message: "Qual número deseja entrar em contato via WhatsApp?", preferredStyle: .actionSheet)
            
            if let popoverController = actionSheet.popoverPresentationController {
                popoverController.sourceView = self.view
                popoverController.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.midY, width: 0, height: 0)
                popoverController.permittedArrowDirections = []
            }
            
            actionSheet.addAction(UIAlertAction(title: numbers[0].phone, style: .default, handler: { (action) in
                self.openWhatsApp(number: numbers[0].phone)
            }))
            
            actionSheet.addAction(UIAlertAction(title: numbers[1].phone, style: .default, handler: { (action) in
                self.openWhatsApp(number: numbers[1].phone)
            }))
            
            actionSheet.addAction(UIAlertAction(title: "Cancelar", style: .destructive, handler: nil))
            present(actionSheet, animated: true, completion: nil)
        }
    }
    
    private func openWhatsApp(number: String) {
        guard let url = URL(string: "https://wa.me/+55\(number.cleanPhone)") else {
            return
        }
        UIApplication.shared.open(url)
    }
    
    @objc func didTapCall() {
        if self.viewModel.getNumberOfPhones() > 0 {
            openPhone()
        }
    }
    
    @objc func didTapMap() {
        if let lat = self.viewModel.medicalGuide?.lat?.replacingOccurrences(of: ",", with: "."), let long = self.viewModel.medicalGuide?.long?.replacingOccurrences(of: ",", with: ".") {
            if UIApplication.shared.canOpenURL(URL(string: "comgooglemaps://")!) {
                let urlString = "http://maps.google.com/?daddr=\(lat),\(long)"
                UIApplication.shared.open(URL(string: urlString)!, options: [:], completionHandler: nil)
            } else {
                let urlString = "http://maps.apple.com/maps?daddr=\(lat),\(long)"
                UIApplication.shared.open(URL(string: urlString)!, options: [:], completionHandler: nil)
            }
        } else {
            self.showErrorAlert(message: "Não foi possível encontrar a localização")
        }
    }
    
    @objc func didTapShare() {
        let shareString = self.viewModel.getShareMessage()
        
        let activityViewController: UIActivityViewController = UIActivityViewController(activityItems: [shareString], applicationActivities: nil);
        self.present(activityViewController, animated: true, completion: nil)
    }
    
    @objc func didTapFooter() {
        self.showLoader()
        self.viewModel.getServedPlans(success: { (response) in
            self.hideLoader()
            self.showModal(viewController: StringListModalViewController(strings: response))
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    func openPhone() {
        if (self.viewModel.getNumberOfPhones() == 1) {
            self.call(to: self.viewModel.phones[0].phone)
        } else {
            
            let actionSheet = UIAlertController(title: "Ligação", message: "Qual número deseja ligar?", preferredStyle: .actionSheet)
            
            if let popoverController = actionSheet.popoverPresentationController {
                popoverController.sourceView = self.view
                popoverController.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.midY, width: 0, height: 0)
                popoverController.permittedArrowDirections = []
            }
            
            actionSheet.addAction(UIAlertAction(title: self.viewModel.phones[0].phone, style: .default, handler: { (action) in
                self.call(to: self.viewModel.phones[0].phone)
            }))
            
            actionSheet.addAction(UIAlertAction(title: self.viewModel.phones[1].phone, style: .default, handler: { (action) in
                self.call(to: self.viewModel.phones[1].phone)
            }))
            
            actionSheet.addAction(UIAlertAction(title: "Cancelar", style: .destructive, handler: nil))
            present(actionSheet, animated: true, completion: nil)
        }
        
    }
    
    private func call(to number: String) {
        let cleanNumber = number
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        if let url = URL(string: "tel://\(cleanNumber)") {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
}

// MARK: - TableView
extension MedicalGuideDetailViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.getNumberOfRows()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if viewModel.isPhoneCell(at: indexPath.row) {
            let cell = tableView.dequeueReusableCell(withIdentifier: CELL_PHONE_IDENTIFIER) as! InformationPhoneTableViewCell
            cell.selectionStyle = .none
            cell.setup(phones: viewModel.phones)
            return cell
        }
        
        let cell = tableView.dequeueReusableCell(withIdentifier: CELL_IDENTIFIER) as! InformationTableViewCell
        cell.selectionStyle = .none
        
        if (self.viewModel.hasQualifications() && indexPath.row == self.viewModel.getNumberOfRows() - 1) { // ultimo
            cell.setup(title: self.viewModel.getTitle(atIndex: indexPath.row), qualifications: self.viewModel.getQualifications())
        } else {
            cell.setup(title: self.viewModel.getTitle(atIndex: indexPath.row), information: self.viewModel.getInfo(atIndex: indexPath.row))
        }
        
        return cell
    }
    
}
