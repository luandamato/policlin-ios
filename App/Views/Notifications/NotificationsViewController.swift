//
//  NotificationsViewController.swift
//  Policlin
//
//  Created by Policlin on 18/09/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import UIKit

class NotificationsViewController: UIViewController {

    @IBOutlet weak var emptyView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var selectAllView: UIView!
    @IBOutlet weak var selectAllCheckbox: CheckboxButton!
    @IBOutlet weak var deleteButton: CataoUIButton!

    private let viewModel = NotificationsViewModel()
    
    private var isEditingActive = false {
        didSet {
            setupEditButton()
            setupDeleteButton()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Notificações"
        setupTableView()
        setupEditButton()
        setupEmptyView()
        setupSelectAllView()
        fetchData()
        
        UIApplication.shared.applicationIconBadgeNumber = 0
    }
    
    private func fetchData() {
        self.showLoader()
        viewModel.fetchNotifications {
            self.hideLoader()
            self.setupEmptyView()
            self.setupEditButton()
            self.tableView.reloadData()
        } error: { message in
            self.hideLoader()
            self.showErrorAlert(message: message)
        }
    }
    
    private func setupTableView() {
        tableView.registerNib(named: "NotificationTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
    }

    private func setupEditButton() {
        guard viewModel.didFetchData, viewModel.numberOfRows > 0 else {
            selectAllView.isHidden = true
            navigationItem.rightBarButtonItem = .none
            return
        }
        selectAllView.isHidden = !isEditingActive
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: isEditingActive ? "Cancelar" : "Editar", style: .plain, target: self, action: #selector(didTapEdit))
        tableView.reloadData()
        viewModel.cleanSelectedNotifications()
    }
    
    private func setupEmptyView() {
        emptyView.isHidden = !(viewModel.didFetchData == true && viewModel.numberOfRows == 0)
    }
    
    private func setupDeleteButton() {
        deleteButton.isHidden = !isEditingActive
    }
    
    private func setupSelectAllView() {
        selectAllView.isUserInteractionEnabled = true
        selectAllView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapSelectAll)))
    }
    
    @objc private func didTapEdit() {
        isEditingActive.toggle()
    }
    
    @objc private func didTapSelectAll() {
        selectAllCheckbox.isSelected.toggle()
        viewModel.didTapSelectAll(isSelected: selectAllCheckbox.isSelected)
        tableView.reloadData()
    }

    @IBAction func didTapDelete(_ sender: Any) {
        let alert = UIAlertController(title: "Apagar Notificações",
                                      message: "Tem certeza que deseja apagar essas notificações?",
                                      preferredStyle: .actionSheet)
            
        alert.addAction(UIAlertAction(title: "Apagar", style: .destructive , handler:{ (UIAlertAction) in
            self.showLoader()
            self.viewModel.deleteSelectedNotifications {
                self.hideLoader()
                self.isEditingActive = false
                self.fetchData()
            } error: { msg in
                self.hideLoader()
                self.showErrorAlert(message: msg)
            }
        }))
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .default , handler:{ (UIAlertAction) in
            
        }))
        
        self.present(alert, animated: true, completion: {
            print("completion block")
        })
    }

}

extension NotificationsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRows
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationTableViewCell", for: indexPath) as! NotificationTableViewCell
        cell.selectionStyle = .none
        cell.setup(isEditing: isEditingActive,
                   isSelected: viewModel.isSelected(index: indexPath.row),
                   notificaton: viewModel.getNotification(at: indexPath.row))
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditingActive {
            viewModel.select(index: indexPath.row)
            tableView.reloadRows(at: [indexPath], with: .none)
        } else if let link = viewModel.getNotification(at: indexPath.row).link, let url = URL(string: link) {
            UIApplication.shared.open(url)
        } else if let phone = viewModel.getNotification(at: indexPath.row).telefone?.cleanPhone {
            if phone.isValidPhone(){
                if let url = URL(string: "tel://+55\(phone)"), UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url)
                }
            }
        }
    }
}
