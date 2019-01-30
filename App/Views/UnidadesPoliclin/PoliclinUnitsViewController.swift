//
//  PoliclinUnitsViewController.swift
//  Project
//
//  Created by Victor Catão on 14/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class PoliclinUnitsViewController: UIViewController {
    
    private let CELL_IDENTIFIER = "MedicalGuidePhotoTableViewCell"
    
    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Variables
    private let viewModel = PoliclinUnitsViewModel()
    
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.downloadData()
        self.setup()
    }
    
    // MARK: - Download
    func downloadData() {
        self.showLoader()
        self.viewModel.fetchUnits(success: {
            self.hideLoader()
            self.tableView.reloadData()
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Unidades Policlin Saúde"
        setupTableView()
        setupBack()
    }
    
    func setupTableView() {
        self.tableView.registerNib(named: CELL_IDENTIFIER)
        self.tableView.rowHeight = UITableViewAutomaticDimension
        self.tableView.estimatedRowHeight = 100
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    
}

// MARK: - TableView
extension PoliclinUnitsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.getNumberOfRows()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CELL_IDENTIFIER) as! MedicalGuidePhotoTableViewCell
        cell.selectionStyle = .none
        cell.setup(medicalGuide: self.viewModel.getMedicalGuide(index: indexPath.item) ?? MedicalGuideModel())
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.navigationController?.pushViewController(MedicalGuideDetailViewController(medicalGuide: self.viewModel.getMedicalGuide(index: indexPath.item) ?? MedicalGuideModel(), hideFavorite: true, hideFooterView: true), animated: true)
    }
    
}
