//
//  SideMenuViewController.swift
//  Catao
//
//  Created by Policlin on 03/01/19.
//  Copyright © 2019 Catao. All rights reserved.
//

import UIKit
import LGSideMenuController

class SideMenuViewController: LGSideMenuController {

    // MARK: - Outlets
    @IBOutlet weak var userPictureImageView: CataoUIImageView!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userPlanLabel: UILabel!
    
    @IBOutlet weak var deleteView: UIView!
    @IBOutlet weak var homeView: UIView!
    @IBOutlet weak var profileView: UIView!
    @IBOutlet weak var preferencesView: UIView!
    @IBOutlet weak var informationsView: UIView!
    @IBOutlet weak var unitsView: UIView!
    @IBOutlet weak var linksView: UIView!
    @IBOutlet weak var cibView: UIView!
    @IBOutlet weak var logoffView: UIView!
    
    private let viewModel = SideMenuViewModel()
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        NotificationCenter.default.addObserver(self,
                                       selector: #selector(updatePicture),
                                       name: NSNotification.Name.init(KEY_USER_PICTURE),
                                       object: nil)
    }
    
    // MARK: - Setups
    func setup() {
        setupUserInformations()
        setupTaps()
    }
    
    func setupUserInformations() {
        self.userPictureImageView.setBlobImage(string: self.viewModel.getUserPicture())
        self.userNameLabel.text = self.viewModel.getUserName()
        self.userPlanLabel.text = self.viewModel.getUserPlan()
    }
    
    func setupTaps() {
        self.homeView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapHome)))
        self.profileView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapProfile)))
        self.deleteView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapDelete)))
        self.preferencesView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPreferences)))
        self.informationsView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapInformations)))
        self.unitsView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapUnits)))
        self.linksView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapLinks)))
        self.cibView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapCIB)))
        self.logoffView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapLogoff)))
    }
    
    // MARK: - Actions
    @objc func updatePicture() {
        self.userPictureImageView.setBlobImage(string: self.viewModel.getUserPicture())
    }
    
    @objc func didTapHome() {
        self.hideLeftView()
    }
    
    @objc func didTapProfile() {
        self.verifyUserLoggedAlert {
            self.hideLeftView()
            let nav = ((UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.rootViewController as? UINavigationController)
            nav?.pushViewController(ProfileViewController(), animated: true)
        }
    }
    
    @objc func didTapDelete() {
        self.verifyUserLoggedAlert {
            self.hideLeftView()
            let nav = ((UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.rootViewController as? UINavigationController)
            nav?.pushViewController(DeleteUserVC(), animated: true)
        }
    }
    
    @objc func didTapPreferences() {
        self.verifyUserLoggedAlert {
            self.hideLeftView()
            let nav = ((UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.rootViewController as? UINavigationController)
            nav?.pushViewController(PreferencesViewController(), animated: true)
        }
    }
    
    @objc func didTapInformations() {
        self.hideLeftView()
        let nav = ((UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.rootViewController as? UINavigationController)
        nav?.pushViewController(InformationsViewController(), animated: true)
    }
    
    @objc func didTapUnits() {
        self.hideLeftView()
        let nav = ((UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.rootViewController as? UINavigationController)
        nav?.pushViewController(PoliclinUnitsViewController(), animated: true)
    }
    
    @objc func didTapLinks() {
        self.hideLeftView()
        let nav = ((UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.rootViewController as? UINavigationController)
        nav?.pushViewController(LinksViewController(), animated: true)
    }
    
    @objc func didTapCIB() {
        if let url = URL(string: "tel://1221392599") {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    private func hideLeftView() {
        (UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.hideLeftView()
    }
    
    @objc func didTapLogoff() {
        self.showAlert(title: "Efetuar Logoff", message: "Deseja realmente sair do aplicativo?", okBlock: {
            self.viewModel.logoff()
        }) {
            
        }
    }

}
