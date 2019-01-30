//
//  HealthInsuranceViewController.swift
//  Project
//
//  Created by Victor Catão on 13/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class HealthInsuranceViewController: UIViewController {
    
    let CELL_IDENTIFIER = "ImageCollectionViewCell"
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var backImageView: UIImageView!
    
    // MARK: - Variables
    private let viewModel = HealthInsuranceViewModel()
    
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
        self.downloadData()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Carteirinha"
        self.backImageView.isHidden = true
        self.setupCollectionView()
        setupNav()
    }
    
    func setupCollectionView() {
        self.collectionView.registerNib(named: CELL_IDENTIFIER)
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
    }
    
    func setupNav() {
        let sidemenuBtn: UIButton = UIButton(type: .custom)
        sidemenuBtn.setImage(UIImage(named: "ic_carteirinha_verso")!, for: .normal)
        sidemenuBtn.addTarget(self, action: #selector(self.didTapRotate), for: .touchUpInside)
        sidemenuBtn.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        let sideMenuBarBtn = UIBarButtonItem(customView: sidemenuBtn)
        
        self.navigationItem.setRightBarButtonItems([sideMenuBarBtn], animated: false)
    }
    
    func downloadData() {
        self.showLoader()
        self.viewModel.fetchHealthInsuranceCards(success: {
            self.hideLoader()
            self.collectionView.reloadData()
            self.backImageView.setRotadedBlobImage(string: self.viewModel.getBackImage())
            self.pageControl.numberOfPages = self.viewModel.getNumberOfItems()
            self.pageControl.currentPage = 0
            
            if(APIManager.isConnectedToInternet == false) {
                self.showAlert(title: "Aviso", message: "Você não está conectado à internet.", okBlock: nil, cancelBlock: nil)
            }
            
        }) { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    @objc func didTapRotate(){
        self.viewModel.isBackView = !self.viewModel.isBackView
        self.backImageView.isHidden = !self.viewModel.isBackView
        self.collectionView.isHidden = !self.backImageView.isHidden
    }
    
}

extension HealthInsuranceViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.viewModel.getNumberOfItems()
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CELL_IDENTIFIER, for: indexPath) as! ImageCollectionViewCell
        cell.setup(img: self.viewModel.getPicture(index: indexPath.item), rotate: true)

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        self.pageControl.currentPage = indexPath.item
    }
    
    
}
