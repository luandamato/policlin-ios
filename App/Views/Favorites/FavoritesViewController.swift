//
//  FavoritesViewController.swift
//  Project
//
//  Created by Victor Catão on 10/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class FavoritesViewController: UIViewController {
    
    private let CELL_IDENTIFIER = "FavoriteTableViewCell"
    
    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Variables
    private let viewModel = FavoritesViewModel()
    
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        downloadData()
    }
    
    // MARK: - Download
    func downloadData() {
        self.showLoader()
        self.viewModel.fetchFavorites(success: {
            self.hideLoader()
            self.tableView.reloadData()
            
            if(APIManager.isConnectedToInternet == false) {
                self.showAlert(title: "Sem conexão", message: "Você não está conectado à internet. As informações a seguir são de armazenamento local, conforme últimas ações em Favoritos.", okBlock: nil, cancelBlock: nil)
            }
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Favoritos"
        setupBack()
        setupTableView()
    }
    
    func setupTableView() {
        self.tableView.registerNib(named: CELL_IDENTIFIER)
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
}

// MARK: - TableView
extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let label = UILabel(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.size.width, height: 20))
        label.backgroundColor = .lightGray
        label.textColor = .white
        label.text = " \(self.viewModel.getHeaderTitle(forSection: section))"
        return label
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.viewModel.getNumberOfSections()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.getNumberOfRows(section: section)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CELL_IDENTIFIER) as! FavoriteTableViewCell
        cell.selectionStyle = .none
        cell.setup(title: self.viewModel.getTitle(indexPath: indexPath))
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let model = self.viewModel.getModel(forIndexPath: indexPath) {
            let vc = MedicalGuideDetailViewController(medicalGuide: model)
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}
