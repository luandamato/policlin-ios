//
//  PreferencesViewController.swift
//  Project
//
//  Created by Victor Catão on 12/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class PreferencesViewController: UIViewController {
    
    // MARK: - Variables
    private let viewModel = PreferencesViewModel()
    
    
    @IBOutlet weak var notificationsSwitch: UISwitch!
    @IBOutlet weak var locationSwitch: UISwitch!
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = "Preferências"
        setupBack()
        setupView()
    }
    
    func setupView() {
        self.notificationsSwitch.isOn = self.viewModel.isNotificationActive()
        self.locationSwitch.isOn = self.viewModel.isLocationActive()
    }
    
    @IBAction func didTapLogoff(_ sender: Any) {
        self.showAlert(title: "Efetuar Logoff", message: "Deseja realmente sair do aplicativo?", okBlock: {
            self.viewModel.logoff()
        }) {
            
        }
        
    }
    
    @IBAction func didTapLocation(_ sender: Any) {
        self.viewModel.changeLocationStatus()
    }
    @IBAction func didTapNotifications(_ sender: Any) {
        self.viewModel.changeNotificationStatus()
    }
    
}
