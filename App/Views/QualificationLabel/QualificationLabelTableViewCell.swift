//
//  QualificationLabelTableViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 12/01/19.
//  Copyright © 2019 Mobile2You. All rights reserved.
//

import UIKit

class QualificationLabelTableViewCell: UITableViewCell {

    let CELL_IDENTIFIER = "ImageDescTableViewCell"
    let CELL_HEIGHT: CGFloat = 35.0
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeight: NSLayoutConstraint!
    @IBOutlet weak var bottomLabel: UILabel!
    
    var qualifications: [QualificacaoLista]?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.tableView.registerNib(named: CELL_IDENTIFIER)
    }
    
    func setup(qualifications: [QualificacaoLista]?){
        self.qualifications = qualifications
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.reloadData()
        self.tableViewHeight.constant = CGFloat((Int(CELL_HEIGHT) * (self.qualifications?.count ?? 0)))
        
        
        let string = "Legenda e descrição pormenorizada para ícones dos atributos de qualificação dos prestadores de serviço na saúde suplementar, clique aqui para visualizar."
        let range = (string as NSString).range(of: "clique aqui")
        let attributedString = NSMutableAttributedString(string: string)
        
        attributedString.addAttribute(NSAttributedStringKey.link, value: URL(string: "https://policlinsaude.com.br/legenda_pormenorizada.html")!, range: range)
        attributedString.addAttribute(NSAttributedStringKey.underlineStyle, value: NSNumber(value: 1), range: range)
        attributedString.addAttribute(NSAttributedStringKey.underlineColor, value: UIColor.blue, range: range)
        
        self.bottomLabel.attributedText = attributedString
        
        self.bottomLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapBottomLabel)))
        
    }
    
    @objc func didTapBottomLabel() {
        UIApplication.shared.open(URL(string: "https://policlinsaude.com.br/legenda_pormenorizada.html")!, options: [:], completionHandler: nil)
    }
}

extension QualificationLabelTableViewCell: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return CELL_HEIGHT
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return qualifications?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CELL_IDENTIFIER) as! ImageDescTableViewCell
        cell.setup(qualification: self.qualifications?[indexPath.row])
        return cell
    }
    
    
}
