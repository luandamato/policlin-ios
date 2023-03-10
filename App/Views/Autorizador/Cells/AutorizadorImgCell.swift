//
//  AutorizadorImgCell.swift
//  Project
//
//  Created by Luan Rocha Damato on 09/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorImgCell: UICollectionViewCell {

    @IBOutlet weak var img: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        img.layer.cornerRadius = 8
    }

    @IBAction func cancel(_ sender: Any) {
        
    }
}
