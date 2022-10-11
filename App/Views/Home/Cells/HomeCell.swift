//
//  HomeCell.swift
//  Project
//
//  Created by Luan Damato on 01/07/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import UIKit

class HomeCell: UICollectionViewCell {

    @IBOutlet weak var img: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        print("altura = \(self.frame.height)")
        // Initialization code
    }

}
