//
//  LinksViewController.swift
//  Project
//
//  Created by Victor Catão on 13/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class LinksViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var policlinView: UIView!
    @IBOutlet weak var groupPoliclinView: UIView!
    
    @IBOutlet weak var cibView: UIView!
    @IBOutlet weak var ouvidoriaView: UIView!
    @IBOutlet weak var phonesView: UIView!
    
    @IBOutlet weak var abramgeView: UIView!
    @IBOutlet weak var ansView: UIView!
    
    // MARK: - Variables
    private let viewModel = LinksViewModel()
    
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Links"
        self.setupTaps()
    }
    
    func setupTaps() {
        self.policlinView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPoliclinView)))
        self.groupPoliclinView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapGroupPoliclinView)))
        self.cibView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapCIBView)))
        self.ouvidoriaView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapOuvidoriaView)))
        self.phonesView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhonesView)))
        self.abramgeView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapAbramgeView)))
        self.ansView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapANSView)))
    }
    
    @objc func didTapPoliclinView() {
        self.open(url: "https://www.policlinsaude.com.br")
    }
    
    @objc func didTapGroupPoliclinView() {
        self.open(url: "http://grupo.policlin.com.br/grupo/")
    }
    
    @objc func didTapCIBView() {
        self.open(url: "https://policlinsaude.com.br/cib.html")
    }
    
    @objc func didTapOuvidoriaView() {
        self.open(url: "https://policlinsaude.com.br/ouvidoria.html")
    }
    
    @objc func didTapPhonesView() {
        self.open(url: "https://policlinsaude.com.br/unidades.html")
    }
    
    @objc func didTapAbramgeView() {
        self.open(url: "http://www.policlinsaude.com.br/abramge.html")
    }
    
    @objc func didTapANSView() {
        self.open(url: "http://www.ans.gov.br")
    }
    
    private func open(url: String) {
        if let url = URL(string: url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
}
