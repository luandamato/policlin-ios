//
//  OwnNetworkViewController.swift
//  Project
//
//  Created by Victor Catão on 12/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class OwnNetworkViewController: UIViewController {
    
    private let CELL_IDENTIFIER = "MedicalGuidePhotoTableViewCell"
    private let COLLECTION_CELL_IDENTIFIER = "SelectLabelCollectionViewCell"
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Variables
    private let viewModel = OwnNetworkViewModel()
    private var lastSelectedIndexPath: IndexPath?
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.downloadData()
        self.setup()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.moveToLastSelectedIndexPath()
    }
    
    // MARK: - Download
    func downloadData() {
        self.showLoader()
        self.viewModel.fetchNetworks(success: {
            self.hideLoader()
            self.collectionView.reloadData()
            self.tableView.reloadData()
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Rede Própria"
        setupCollectionView()
        setupTableView()
        setupBack()
    }
    
    func setupCollectionView() {
        self.collectionView.registerNib(named: COLLECTION_CELL_IDENTIFIER)
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
    }
    
    func setupTableView() {
        self.tableView.registerNib(named: CELL_IDENTIFIER)
        self.tableView.rowHeight = UITableViewAutomaticDimension
        self.tableView.estimatedRowHeight = 100
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
    
    // MARK: - Helpers
    func moveToLastSelectedIndexPath() {
        if let ip = self.lastSelectedIndexPath {
            self.collectionView.scrollToItem(at: ip, at: .centeredHorizontally, animated: true)
        }
    }
    
}

// MARK: - CollectionView
extension OwnNetworkViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 120, height: self.collectionView.bounds.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.viewModel.getNumberOfTitles()
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: COLLECTION_CELL_IDENTIFIER, for: indexPath) as! SelectLabelCollectionViewCell
        cell.setup(name: self.viewModel.getTitle(index: indexPath.item), isSelected: self.viewModel.isSelected(index: indexPath.item))
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        self.viewModel.moveToIndex(indexPath.item)
        self.collectionView.reloadData()
        self.tableView.reloadData()
        self.lastSelectedIndexPath = indexPath
        self.moveToLastSelectedIndexPath()
    }
    
}

// MARK: - TableView
extension OwnNetworkViewController: UITableViewDelegate, UITableViewDataSource {
    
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
        self.navigationController?.pushViewController(MedicalGuideDetailViewController(medicalGuide: self.viewModel.getMedicalGuide(index: indexPath.item) ?? MedicalGuideModel()), animated: true)
    }
    
}
