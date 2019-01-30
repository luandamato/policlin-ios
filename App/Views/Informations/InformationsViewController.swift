//
//  InformationsViewController.swift
//  Project
//
//  Created by Victor Catão on 13/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class InformationsViewController: UIViewController {
    
    @IBOutlet weak var reviewExplanationView: UIView!
    @IBOutlet weak var policyView: UIView!
    @IBOutlet weak var termsView: UIView!
    @IBOutlet weak var versionLabel: UILabel!
    
    
    // MARK: - Variables
    private let viewModel = InformationsViewModel()
    
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Informações"
        setupTaps()
        setupVersion()
    }
    
    func setupTaps() {
        self.reviewExplanationView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapReview)))
        self.policyView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPolicy)))
        self.termsView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapTerms)))
    }
    
    func setupVersion() {
        let appVersionString: String = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as! String
        self.versionLabel.text = "v.\(appVersionString)"
    }
    
    @objc func didTapReview() {
        
    }
    
    @objc func didTapPolicy() {
        self.open(url: "https://policlinsaude.com.br/termos-de-uso-e-politica-de-privacidade.html")
    }
    
    @objc func didTapTerms() {
        self.open(url: "https://policlinsaude.com.br/termos-de-uso-e-politica-de-privacidade.html")
    }
    
    private func open(url: String) {
        if let url = URL(string: url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
}
