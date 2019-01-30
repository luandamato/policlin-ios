//
//  MedicalGuideListViewController.swift
//  Project
//
//  Created by Victor Catão on 07/01/19.
//  Copyright (c) 2019 Victor Catao. All rights reserved.
//

import UIKit

class MedicalGuideListViewController: UIViewController {
    
    // MARK: - Constants
    private let CELL_IDENTIFIER = "MedicalGuideTableViewCell"
    private let CELL_LEGENDA_IDENTIFIER = "QualificationLabelTableViewCell"
    
    // MARK: - Outlets
    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Init
    convenience required init(list: [MedicalGuideModel], qualifications: [QualificacaoLista]?) {
        self.init()
        self.viewModel.list = list
        self.viewModel.qualifications = qualifications
    }
    
    // MARK: - Variables
    private let viewModel = MedicalGuideListViewModel()
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Lista Guia Médico"
        setupBack()
        verifyEmptyList()
        setupTableView()
        setupNav()
    }
    
    func setupNav() {
        let sidemenuBtn: UIButton = UIButton(type: .custom)
        sidemenuBtn.setImage(UIImage(named: "ic_maps_white")!, for: .normal)
        sidemenuBtn.addTarget(self, action: #selector(self.didTapMap), for: .touchUpInside)
        sidemenuBtn.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        let sideMenuBarBtn = UIBarButtonItem(customView: sidemenuBtn)
        
        self.navigationItem.setRightBarButtonItems([sideMenuBarBtn], animated: false)
    }
    
    func setupTableView() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.estimatedRowHeight = 100
        self.tableView.rowHeight = UITableViewAutomaticDimension
        self.tableView.registerNib(named: CELL_IDENTIFIER)
        self.tableView.registerNib(named: CELL_LEGENDA_IDENTIFIER)
        
        // footer (legenda)
        let cell = tableView.dequeueReusableCell(withIdentifier: CELL_LEGENDA_IDENTIFIER) as! QualificationLabelTableViewCell
        cell.setup(qualifications: self.viewModel.getQualifications())
        let heightCell = CGFloat((Int(QualificationLabelTableViewCell().CELL_HEIGHT) * (self.viewModel.getQualifications()?.count ?? 0))) + 180
        cell.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.size.width, height: heightCell)
        self.tableView.tableFooterView = cell
    }
    
    func verifyEmptyList() {
        if self.viewModel.list.count == 0 {
            self.showAlert(title: "Guia Médico", message: "Não houve nenhum resultado em sua busca", okBlock: {
                self.navigationController?.popViewController(animated: true)
            }, cancelBlock: nil)
        }
    }
    
    @objc func didTapMap() {
        self.navigationController?.pushViewController(MapViewController(pins: self.viewModel.getMapItems(), viewControllerTitle: "Prestadores Plano Saúde"), animated: true)
    }
    
}

// MARK: - TableView
extension MedicalGuideListViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CELL_IDENTIFIER) as! MedicalGuideTableViewCell
        cell.selectionStyle = .none
        cell.setup(medicalGuide: self.viewModel.list[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.navigationController?.pushViewController(MedicalGuideDetailViewController(medicalGuide: self.viewModel.list[indexPath.row]), animated: true)
    }
    
}
