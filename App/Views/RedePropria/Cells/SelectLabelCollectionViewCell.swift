//
//  SelectLabelCollectionViewCell.swift
//  Policlin
//
//  Created by Policlin on 12/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import UIKit

class SelectLabelCollectionViewCell: UICollectionViewCell {

    // MARK: - Outlets
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var selectedView: UIView!
    
    func setup(name: String?, isSelected: Bool) {
        self.nameLabel.text = name
        self.selectedView.isHidden = !isSelected
    }

}
