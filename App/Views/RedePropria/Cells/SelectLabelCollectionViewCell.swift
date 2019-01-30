//
//  SelectLabelCollectionViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 12/01/19.
//  Copyright © 2019 Mobile2You. All rights reserved.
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
