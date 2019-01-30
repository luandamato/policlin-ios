//
//  FavoriteTableViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 10/01/19.
//  Copyright © 2019 Mobile2You. All rights reserved.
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
