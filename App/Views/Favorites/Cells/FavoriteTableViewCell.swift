//
//  FavoriteTableViewCell.swift
//  Policlin
//
//  Created by Policlin on 10/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import UIKit

class FavoriteTableViewCell: UITableViewCell {

    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func setup(title: String?) {
        self.titleLabel.text = title
    }
    
}
