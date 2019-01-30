//
//  StringListModalViewController.swift
//  Project
//
//  Created by Victor Catão on 10/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit

class StringListModalViewController: UIViewController {
    
    // MARK: - Outlet
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var bgView: UIView!
    
    // MARK: - Variables
    private let viewModel = StringListModalViewModel()
    private var strings: [String] = []
    
    // MARK: - Init
    convenience required init(strings: [String]) {
        self.init()
        self.strings = strings
    }
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    // MARK: - Setups
    private func setup() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        
        self.bgView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapDismiss)))
    }
    
    @objc func didTapDismiss() {
        self.dismiss(animated: true, completion: nil)
    }
    
}

// MARK: - TableView
extension StringListModalViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.strings.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.textLabel?.numberOfLines = 0
        cell.textLabel?.text = self.strings[indexPath.row]
        cell.selectionStyle = .none
        return cell
    }
    
    
}
